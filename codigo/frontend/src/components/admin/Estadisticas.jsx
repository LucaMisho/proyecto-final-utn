import { useEffect, useRef, useState } from "react";
import { pedir, ErrorDeSesion } from "./pedir";
import "../../styles/Estadisticas.css";

const MESES = [
  "enero", "febrero", "marzo", "abril", "mayo", "junio",
  "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre",
];

function numero(valor) {
  return Number(valor).toLocaleString("es-AR", { maximumFractionDigits: 1 });
}

function porcentaje(parte, total) {
  if (!total) return 0;
  return (parte / total) * 100;
}

function textoPorcentaje(parte, total) {
  return `${numero(porcentaje(parte, total))} %`;
}

function nombreDeMes(clave) {
  const [anio, mes] = clave.split("-");
  return `${MESES[Number(mes) - 1]} ${anio}`;
}

function Barra({ valor }) {
  return (
    <span className="estadisticas-barra" aria-hidden="true">
      <span style={{ width: `${Math.min(valor, 100)}%` }} />
    </span>
  );
}

function Bloque({ id, titulo, children }) {
  return (
    <section className="estadisticas-bloque" aria-labelledby={`estadisticas-${id}`}>
      <h3 id={`estadisticas-${id}`}>{titulo}</h3>
      {children}
    </section>
  );
}

// Tabla con cantidad y porcentaje sobre el total de las filas
function Distribucion({ titulo, filas, columna = "Categoría", formatoValor = (v) => v }) {
  const total = filas.reduce((suma, fila) => suma + fila.cantidad, 0);

  if (total === 0) {
    return <p className="admin-mensaje">Todavía no hay datos para mostrar en {titulo.toLowerCase()}.</p>;
  }

  return (
    <div className="admin-tabla-contenedor">
      <table className="admin-tabla estadisticas-tabla">
        <caption>{titulo}</caption>
        <thead>
          <tr>
            <th scope="col">{columna}</th>
            <th scope="col">Cantidad</th>
            <th scope="col">Porcentaje</th>
            <th scope="col" className="estadisticas-columna-barra">
              <span className="admin-solo-lectores">Gráfico</span>
            </th>
          </tr>
        </thead>
        <tbody>
          {filas.map((fila) => (
            <tr key={fila.valor ?? fila.rango}>
              <th scope="row">{formatoValor(fila.valor ?? fila.rango)}</th>
              <td>{fila.cantidad}</td>
              <td>{textoPorcentaje(fila.cantidad, total)}</td>
              <td className="estadisticas-columna-barra">
                <Barra valor={porcentaje(fila.cantidad, total)} />
              </td>
            </tr>
          ))}
        </tbody>
        <tfoot>
          <tr>
            <th scope="row">Total</th>
            <td>{total}</td>
            <td>100 %</td>
            <td className="estadisticas-columna-barra" />
          </tr>
        </tfoot>
      </table>
    </div>
  );
}

function Dato({ etiqueta, valor, detalle }) {
  return (
    <div className="estadisticas-dato">
      <dt>{etiqueta}</dt>
      <dd>
        <strong>{valor}</strong>
        {detalle && <span>{detalle}</span>}
      </dd>
    </div>
  );
}

export default function Estadisticas({ token, avisar, alFallarSesion }) {
  const [datos, setDatos] = useState(null);
  const [cargando, setCargando] = useState(true);
  const [error, setError] = useState("");
  const [intento, setIntento] = useState(0);
  const avisarAlTerminar = useRef(false);

  useEffect(() => {
    let vigente = true;

    pedir("estadisticas", { token })
      .then((respuesta) => {
        if (!vigente) return;
        setDatos(respuesta);
        setError("");
        setCargando(false);
        if (avisarAlTerminar.current) avisar?.("Estadísticas actualizadas.", "exito");
        avisarAlTerminar.current = false;
      })
      .catch((e) => {
        if (!vigente) return;
        avisarAlTerminar.current = false;
        if (e instanceof ErrorDeSesion) {
          alFallarSesion(e);
          return;
        }
        setError(e.message);
        setCargando(false);
      });

    return () => {
      vigente = false;
    };
  }, [token, alFallarSesion, avisar, intento]);

  function cargar() {
    setCargando(true);
    setError("");
    setIntento((n) => n + 1);
  }

  if (cargando && !datos) {
    return (
      <p className="admin-mensaje" role="status">
        Cargando estadísticas...
      </p>
    );
  }

  if (error && !datos) {
    return (
      <div className="admin-mensaje" role="alert">
        <p>{error}</p>
        <button type="button" className="admin-boton" onClick={cargar}>
          Reintentar
        </button>
      </div>
    );
  }

  const { resumen, genero, edades, beca, escolaridad, territorio, ingreso, talleres, asistencia, seguimientos } = datos;
  const asistenciaGeneral = asistencia.general;
  const sinSeg = seguimientos.sinSeguimiento;

  function actualizar() {
    avisarAlTerminar.current = true;
    cargar();
  }

  return (
    <div className="estadisticas">
      <div className="admin-barra">
        <p className="estadisticas-fecha">
          Última actualización: {new Date(datos.generadoEn).toLocaleString("es-AR", { dateStyle: "long", timeStyle: "short" })}
          {" "}(los porcentajes se calculan sobre los alumnos cargados).
        </p>
        <button type="button" className="admin-boton admin-boton--secundario" onClick={actualizar} disabled={cargando}>
          {cargando ? "Actualizando..." : "Actualizar"}
        </button>
      </div>

      {error && (
        <p className="admin-error" role="alert">
          {error}
        </p>
      )}

      <Bloque id="resumen" titulo="Resumen">
        <dl className="estadisticas-datos">
          <Dato etiqueta="Alumnos" valor={resumen.totalAlumnos} />
          <Dato
            etiqueta="Con beca"
            valor={resumen.conBeca}
            detalle={textoPorcentaje(resumen.conBeca, resumen.totalAlumnos)}
          />
          <Dato
            etiqueta="Inscriptos en algún taller"
            valor={resumen.inscriptos}
            detalle={textoPorcentaje(resumen.inscriptos, resumen.totalAlumnos)}
          />
          <Dato etiqueta="Talleres activos" valor={resumen.talleresActivos} />
        </dl>
      </Bloque>

      <Bloque id="genero" titulo="Género">
        <Distribucion titulo="Alumnos por género" filas={genero} columna="Género" />
      </Bloque>

      <Bloque id="edades" titulo="Edades">
        {edades.promedio !== null && (
          <p className="estadisticas-nota">Edad promedio: {numero(edades.promedio)} años.</p>
        )}
        <Distribucion titulo="Alumnos por rango de edad" filas={edades.rangos} columna="Rango de edad" />
      </Bloque>

      <Bloque id="beca" titulo="Beca">
        <Distribucion titulo="Alumnos con y sin beca" filas={beca} columna="Beca" />
      </Bloque>

      <Bloque id="escolaridad" titulo="Escolaridad">
        <Distribucion titulo="Alumnos escolarizados" filas={escolaridad.escolarizado} columna="Escolarización" />
        <Distribucion titulo="Alumnos por nivel escolar" filas={escolaridad.niveles} columna="Nivel escolar" />
        <Distribucion titulo="Alumnos con estudios completos" filas={escolaridad.completos} columna="Estudios" />
      </Bloque>

      <Bloque id="territorio" titulo="Territorio">
        <Distribucion titulo="Alumnos por barrio de residencia" filas={territorio.barrios} columna="Barrio" />
        <Distribucion titulo="Alumnos por localidad" filas={territorio.localidades} columna="Localidad" />
      </Bloque>

      <Bloque id="ingreso" titulo="Ingreso al programa">
        <Distribucion titulo="Alumnos según de dónde vienen" filas={ingreso.origenes} columna="Origen" />
        <Distribucion titulo="Alumnos por año de inicio de actividad" filas={ingreso.porAnio} columna="Año" />
      </Bloque>

      <Bloque id="talleres" titulo="Talleres">
        {talleres.length === 0 ? (
          <p className="admin-mensaje">Todavía no hay talleres.</p>
        ) : (
          <div className="admin-tabla-contenedor">
            <table className="admin-tabla estadisticas-tabla">
              <caption>Alumnos inscriptos por taller, de mayor a menor cantidad</caption>
              <thead>
                <tr>
                  <th scope="col">Taller</th>
                  <th scope="col">Estado</th>
                  <th scope="col">Inscriptos</th>
                  <th scope="col">Pendientes</th>
                  <th scope="col">Porcentaje de los alumnos</th>
                  <th scope="col" className="estadisticas-columna-barra">
                    <span className="admin-solo-lectores">Gráfico</span>
                  </th>
                </tr>
              </thead>
              <tbody>
                {talleres.map((t) => (
                  <tr key={t.id_taller}>
                    <th scope="row">{t.nombre}</th>
                    <td>{t.estado === "activo" ? "Activo" : "Inactivo"}</td>
                    <td>{t.inscriptos}</td>
                    <td>{t.pendientes}</td>
                    <td>{textoPorcentaje(t.inscriptos, resumen.totalAlumnos)}</td>
                    <td className="estadisticas-columna-barra">
                      <Barra valor={porcentaje(t.inscriptos, resumen.totalAlumnos)} />
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </Bloque>

      <Bloque id="asistencia" titulo="Asistencia">
        {asistenciaGeneral.registros === 0 ? (
          <p className="admin-mensaje">Todavía no hay asistencias registradas.</p>
        ) : (
          <>
            <dl className="estadisticas-datos">
              <Dato
                etiqueta="Asistencia general"
                valor={textoPorcentaje(asistenciaGeneral.presentes, asistenciaGeneral.registros)}
                detalle={`${asistenciaGeneral.presentes} presentes de ${asistenciaGeneral.registros} registros`}
              />
              <Dato
                etiqueta={`Alumnos con ${asistencia.faltasSeguidas.cantidad} faltas seguidas o más`}
                valor={asistencia.faltasSeguidas.alumnos}
                detalle="en alguno de sus talleres"
              />
            </dl>

            <div className="admin-tabla-contenedor">
              <table className="admin-tabla estadisticas-tabla">
                <caption>Asistencia por taller</caption>
                <thead>
                  <tr>
                    <th scope="col">Taller</th>
                    <th scope="col">Registros</th>
                    <th scope="col">Presentes</th>
                    <th scope="col">Asistencia</th>
                    <th scope="col" className="estadisticas-columna-barra">
                      <span className="admin-solo-lectores">Gráfico</span>
                    </th>
                  </tr>
                </thead>
                <tbody>
                  {asistencia.porTaller.map((t) => (
                    <tr key={t.id_taller}>
                      <th scope="row">{t.nombre}</th>
                      <td>{t.registros}</td>
                      <td>{t.presentes}</td>
                      <td>{t.registros === 0 ? "Sin registros" : textoPorcentaje(t.presentes, t.registros)}</td>
                      <td className="estadisticas-columna-barra">
                        <Barra valor={porcentaje(t.presentes, t.registros)} />
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </>
        )}
      </Bloque>

      <Bloque id="seguimientos" titulo="Seguimientos">
        <dl className="estadisticas-datos">
          <Dato etiqueta="Seguimientos cargados" valor={seguimientos.total} />
          <Dato
            etiqueta={`Alumnos sin seguimiento en los últimos ${sinSeg.dias} días`}
            valor={sinSeg.sinReciente}
            detalle={textoPorcentaje(sinSeg.sinReciente, resumen.totalAlumnos)}
          />
          <Dato etiqueta="Alumnos sin ningún seguimiento" valor={sinSeg.nunca} />
        </dl>

        <Distribucion
          titulo="Seguimientos por mes, últimos 12 meses"
          filas={seguimientos.porMes.map((m) => ({ valor: m.mes, cantidad: m.cantidad }))}
          columna="Mes"
          formatoValor={nombreDeMes}
        />
      </Bloque>
    </div>
  );
}
