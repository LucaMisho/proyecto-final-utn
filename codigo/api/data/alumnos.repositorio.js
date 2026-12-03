const pool = require ("./conexion");

const FECHAS = ["fecha_nacimiento", "fecha_inicio_actividad"];
const CASILLAS_CON_FALSE = ["tiene_beca", "estudios_completos"];
const CASILLAS_SIN_DATO = ["escolarizado", "percibe_auh"];

const CAMPOS_ALUMNO = [
    "nombre", "apellido", "dni", "telefono", "tiene_beca", "estudios_completos", "colegio",
    "fecha_nacimiento", "direccion", "barrio_residencia", "localidad", "escolarizado",
    "situacion_social", "fecha_inicio_actividad", "relacion_jefe_hogar", "origen_tipo",
    "origen_servicio", "origen_profesional", "origen_motivo", "nivel_escolar", "anio_escolar",
    "percibe_auh", "motivo_no_estudia", "nivel_ultimo_completo", "anio_ultimo_completo"
];

const SELECCION = `
    a.id_alumno,
    ${CAMPOS_ALUMNO.map((c) => (FECHAS.includes(c) ? `to_char(a.${c}, 'YYYY-MM-DD') AS ${c}` : `a.${c}`)).join(",\n    ")},
    r.nombre_apellido AS resp_nombre_apellido,
    r.telefono AS resp_telefono,
    r.domicilio AS resp_domicilio,
    r.dni AS resp_dni,
    r.parentesco AS resp_parentesco,
    to_char(r.fecha_nacimiento, 'YYYY-MM-DD') AS resp_fecha_nacimiento,
    (EXTRACT(YEAR FROM AGE(CURRENT_DATE, a.fecha_nacimiento)))::int AS edad
`;

const DESDE = `FROM alumno a LEFT JOIN responsable_adulto r ON r.id_alumno = a.id_alumno`;

function valorDe(datos, campo) {
    const v = datos[campo];

    if (CASILLAS_CON_FALSE.includes(campo)) return Boolean(v);
    if (CASILLAS_SIN_DATO.includes(campo)) return v === undefined || v === null || v === "" ? null : Boolean(v);
    if (v === undefined || v === null) return null;
    if (typeof v === "string" && v.trim() === "") return null;
    return typeof v === "string" ? v.trim() : v;
}

function valoresAlumno(datos) {
    return CAMPOS_ALUMNO.map((c) => valorDe(datos, c));
}

function valoresResponsable(datos) {
    return [
        valorDe(datos, "resp_nombre_apellido"),
        valorDe(datos, "resp_telefono"),
        valorDe(datos, "resp_domicilio"),
        valorDe(datos, "resp_dni"),
        valorDe(datos, "resp_parentesco"),
        valorDe(datos, "resp_fecha_nacimiento"),
    ];
}

const GUARDAR_RESPONSABLE = `
    INSERT INTO responsable_adulto (id_alumno, nombre_apellido, telefono, domicilio, dni, parentesco, fecha_nacimiento)
    VALUES ($1, $2, $3, $4, $5, $6, $7)
    ON CONFLICT (id_alumno) DO UPDATE SET
        nombre_apellido = EXCLUDED.nombre_apellido,
        telefono = EXCLUDED.telefono,
        domicilio = EXCLUDED.domicilio,
        dni = EXCLUDED.dni,
        parentesco = EXCLUDED.parentesco,
        fecha_nacimiento = EXCLUDED.fecha_nacimiento
`;

async function enTransaccion(trabajo) {
    const cliente = await pool.connect();

    try {
        await cliente.query("BEGIN");
        const resultado = await trabajo(cliente);
        await cliente.query("COMMIT");
        return resultado;
    } catch (err) {
        await cliente.query("ROLLBACK");
        throw err;
    } finally {
        cliente.release();
    }
}

async function insertarAlumno(cliente, datos) {
    const columnas = CAMPOS_ALUMNO.join(", ");
    const marcas = CAMPOS_ALUMNO.map((_, i) => `$${i + 1}`).join(", ");

    const alumno = await cliente.query(
        `INSERT INTO alumno (${columnas}) VALUES (${marcas}) RETURNING id_alumno`,
        valoresAlumno(datos)
    );
    const id = alumno.rows[0].id_alumno;

    await cliente.query(GUARDAR_RESPONSABLE, [id, ...valoresResponsable(datos)]);
    return id;
}

//crearAlumno: guarda el alumno y su responsable adulto juntos
async function crearAlumno(datos){
    const id = await enTransaccion((cliente) => insertarAlumno(cliente, datos));
    return obtenerAlumnoPorId(id);
}

//eliminarAlumno (el responsable se borra con el alumno)
async function eliminarAlumno(id){
    const consulta = `
    DELETE FROM alumno
    WHERE id_alumno = $1
    RETURNING id_alumno;
    `;

    const resultado = await pool.query(consulta, [id]);
    return resultado.rowCount > 0;
}

//listarAlumnos()
async function listarAlumnos(){
    const consulta = `
    SELECT ${SELECCION}
    ${DESDE}
    ORDER BY a.id_alumno;
    `;

    const resultado = await pool.query(consulta);
    return resultado.rows;
}

//actualizarAlumno()
async function actualizarAlumno(id, datos){
    const asignaciones = CAMPOS_ALUMNO.map((c, i) => `${c} = $${i + 1}`).join(", ");

    const actualizado = await enTransaccion(async (cliente) => {
        const resultado = await cliente.query(
            `UPDATE alumno SET ${asignaciones} WHERE id_alumno = $${CAMPOS_ALUMNO.length + 1} RETURNING id_alumno`,
            [...valoresAlumno(datos), id]
        );

        if (resultado.rowCount === 0) return false;

        await cliente.query(GUARDAR_RESPONSABLE, [id, ...valoresResponsable(datos)]);
        return true;
    });

    return actualizado ? obtenerAlumnoPorId(id) : null;
}

//obtenerAlumnoPorId()
async function obtenerAlumnoPorId(id){
    const consulta = `
    SELECT ${SELECCION}
    ${DESDE}
    WHERE a.id_alumno = $1;
    `;

    const resultado = await pool.query(consulta, [id]);
    return resultado.rows[0] || null;
}

async function crearAlumnosEnLote(lista) {
    return enTransaccion(async (cliente) => {
        for (const a of lista) {
            await insertarAlumno(cliente, a);
        }

        return { importados: lista.length };
    });
}

module.exports = {listarAlumnos, eliminarAlumno, crearAlumno, actualizarAlumno, obtenerAlumnoPorId, crearAlumnosEnLote};
