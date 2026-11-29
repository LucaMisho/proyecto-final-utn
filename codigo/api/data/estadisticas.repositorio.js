const pool = require("./conexion");

const DIAS_SIN_SEGUIMIENTO = 60;
const FALTAS_SEGUIDAS = 3;
const MESES_SEGUIMIENTOS = 12;

async function filas(consulta, parametros = []) {
    const resultado = await pool.query(consulta, parametros);
    return resultado.rows;
}

// Cuenta alumnos agrupados por una columna; los vacíos se agrupan como "Sin dato"
async function contarPor(columna) {
    return filas(`
        SELECT COALESCE(NULLIF(TRIM(${columna}), ''), 'Sin dato') AS valor, COUNT(*)::int AS cantidad
        FROM alumno
        GROUP BY 1
        ORDER BY cantidad DESC, valor;
    `);
}

async function resumen() {
    const [fila] = await filas(`
        SELECT
            (SELECT COUNT(*) FROM alumno)::int AS "totalAlumnos",
            (SELECT COUNT(*) FROM alumno WHERE tiene_beca)::int AS "conBeca",
            (SELECT COUNT(DISTINCT id_alumno) FROM inscripcion WHERE estado = 'aceptada')::int AS inscriptos,
            (SELECT COUNT(*) FROM taller WHERE estado = 'activo')::int AS "talleresActivos";
    `);
    return fila;
}

async function genero() {
    return filas(`
        SELECT COALESCE(genero, 'Sin especificar') AS valor, COUNT(*)::int AS cantidad
        FROM alumno
        GROUP BY 1
        ORDER BY cantidad DESC, valor;
    `);
}

async function edades() {
    const rangos = await filas(`
        SELECT rango, COUNT(*)::int AS cantidad
        FROM (
            SELECT CASE
                WHEN fecha_nacimiento IS NULL THEN 'Sin fecha de nacimiento'
                WHEN edad <= 7 THEN 'Hasta 7 años'
                WHEN edad <= 10 THEN '8 a 10 años'
                WHEN edad <= 13 THEN '11 a 13 años'
                WHEN edad <= 17 THEN '14 a 17 años'
                ELSE '18 años o más'
            END AS rango,
            CASE
                WHEN fecha_nacimiento IS NULL THEN 6
                WHEN edad <= 7 THEN 1
                WHEN edad <= 10 THEN 2
                WHEN edad <= 13 THEN 3
                WHEN edad <= 17 THEN 4
                ELSE 5
            END AS orden
            FROM (
                SELECT fecha_nacimiento, DATE_PART('year', AGE(CURRENT_DATE, fecha_nacimiento))::int AS edad
                FROM alumno
            ) a
        ) r
        GROUP BY rango, orden
        ORDER BY orden;
    `);
    const [promedio] = await filas(`
        SELECT ROUND(AVG(DATE_PART('year', AGE(CURRENT_DATE, fecha_nacimiento)))::numeric, 1)::float AS promedio
        FROM alumno
        WHERE fecha_nacimiento IS NOT NULL;
    `);
    return { rangos, promedio: promedio.promedio };
}

async function beca() {
    return filas(`
        SELECT CASE WHEN tiene_beca THEN 'Con beca' ELSE 'Sin beca' END AS valor, COUNT(*)::int AS cantidad
        FROM alumno
        GROUP BY 1
        ORDER BY 1 DESC;
    `);
}

async function escolaridad() {
    const escolarizado = await filas(`
        SELECT CASE
            WHEN escolarizado IS TRUE THEN 'Escolarizados'
            WHEN escolarizado IS FALSE THEN 'No escolarizados'
            ELSE 'Sin dato'
        END AS valor, COUNT(*)::int AS cantidad
        FROM alumno
        GROUP BY 1
        ORDER BY cantidad DESC;
    `);
    const niveles = await contarPor("nivel_escolar");
    const completos = await filas(`
        SELECT CASE WHEN estudios_completos THEN 'Con estudios completos' ELSE 'Sin estudios completos' END AS valor,
               COUNT(*)::int AS cantidad
        FROM alumno
        GROUP BY 1
        ORDER BY 1;
    `);
    return { escolarizado, niveles, completos };
}

async function territorio() {
    return {
        barrios: await contarPor("barrio_residencia"),
        localidades: await contarPor("localidad")
    };
}

async function ingreso() {
    const origenes = await contarPor("origen_tipo");
    const porAnio = await filas(`
        SELECT COALESCE(EXTRACT(YEAR FROM fecha_inicio_actividad)::text, 'Sin dato') AS valor, COUNT(*)::int AS cantidad
        FROM alumno
        GROUP BY 1
        ORDER BY 1;
    `);
    return { origenes, porAnio };
}

async function talleres() {
    return filas(`
        SELECT t.id_taller, t.nombre, t.estado,
               COUNT(i.id_inscripcion) FILTER (WHERE i.estado = 'aceptada')::int AS inscriptos,
               COUNT(i.id_inscripcion) FILTER (WHERE i.estado = 'pendiente')::int AS pendientes
        FROM taller t
        LEFT JOIN inscripcion i ON i.id_taller = t.id_taller
        GROUP BY t.id_taller
        ORDER BY inscriptos DESC, t.nombre;
    `);
}

async function asistencia() {
    const [general] = await filas(`
        SELECT COUNT(*)::int AS registros, COUNT(*) FILTER (WHERE presente)::int AS presentes
        FROM asistencia;
    `);
    const porTaller = await filas(`
        SELECT t.id_taller, t.nombre, COUNT(a.id_asistencia)::int AS registros,
               COUNT(a.id_asistencia) FILTER (WHERE a.presente)::int AS presentes
        FROM taller t
        LEFT JOIN asistencia a ON a.id_taller = t.id_taller
        GROUP BY t.id_taller
        ORDER BY t.nombre;
    `);
    const [seguidas] = await filas(`
        SELECT COUNT(DISTINCT id_alumno)::int AS alumnos
        FROM (
            SELECT id_alumno, id_taller
            FROM (
                SELECT id_alumno, id_taller, presente,
                       ROW_NUMBER() OVER (PARTITION BY id_alumno, id_taller ORDER BY fecha DESC) AS posicion
                FROM asistencia
            ) ultimas
            WHERE posicion <= $1
            GROUP BY id_alumno, id_taller
            HAVING COUNT(*) = $1 AND BOOL_AND(NOT presente)
        ) ausentes;
    `, [FALTAS_SEGUIDAS]);
    return { general, porTaller, faltasSeguidas: { cantidad: FALTAS_SEGUIDAS, alumnos: seguidas.alumnos } };
}

async function seguimientos() {
    const [totales] = await filas(`SELECT COUNT(*)::int AS total FROM seguimiento;`);
    const porMes = await filas(`
        SELECT TO_CHAR(m.mes, 'YYYY-MM') AS mes, COUNT(s.id_seguimiento)::int AS cantidad
        FROM GENERATE_SERIES(
                 DATE_TRUNC('month', CURRENT_DATE) - ($1::int - 1) * INTERVAL '1 month',
                 DATE_TRUNC('month', CURRENT_DATE),
                 INTERVAL '1 month') AS m(mes)
        LEFT JOIN seguimiento s ON DATE_TRUNC('month', s.fecha) = m.mes
        GROUP BY m.mes
        ORDER BY m.mes;
    `, [MESES_SEGUIMIENTOS]);
    const [sin] = await filas(`
        SELECT
            COUNT(*) FILTER (WHERE ultimo IS NULL)::int AS nunca,
            COUNT(*) FILTER (WHERE ultimo IS NULL OR ultimo < CURRENT_DATE - $1::int)::int AS "sinReciente"
        FROM (
            SELECT a.id_alumno, MAX(s.fecha) AS ultimo
            FROM alumno a
            LEFT JOIN seguimiento s ON s.id_alumno = a.id_alumno
            GROUP BY a.id_alumno
        ) u;
    `, [DIAS_SIN_SEGUIMIENTO]);
    return {
        total: totales.total,
        porMes,
        sinSeguimiento: { dias: DIAS_SIN_SEGUIMIENTO, nunca: sin.nunca, sinReciente: sin.sinReciente }
    };
}

module.exports = {
    resumen,
    genero,
    edades,
    beca,
    escolaridad,
    territorio,
    ingreso,
    talleres,
    asistencia,
    seguimientos
};
