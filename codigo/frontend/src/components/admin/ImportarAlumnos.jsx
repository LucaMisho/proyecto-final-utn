import { useState } from "react";
import readXlsxFile from "read-excel-file";
import { validarEdadAlumno, validarEdadResponsable } from "../../utils/edad";

const MAX_FILAS = 500;

const esSi = (v) => String(v).trim().toLowerCase() === "sí";

const SCHEMA = {
  Nombre: { prop: "nombre", type: String, required: true },
  Apellido: { prop: "apellido", type: String, required: true },
  DNI: { prop: "dni", type: String, required: true },
  "Fecha de nacimiento": { prop: "fecha_nacimiento", type: Date },
  Género: { prop: "genero", type: String },
  Teléfono: { prop: "telefono", type: String },
  Colegio: { prop: "colegio", type: String },
  Beca: { prop: "tiene_beca", type: esSi },
  "Estudios completos": { prop: "estudios_completos", type: esSi },
  "Responsable (nombre y apellido)": { prop: "resp_nombre_apellido", type: String, required: true },
  "Teléfono del responsable": { prop: "resp_telefono", type: String, required: true },
  "DNI del responsable": { prop: "resp_dni", type: String, required: true },
  Parentesco: { prop: "resp_parentesco", type: String, required: true },
  "Domicilio del responsable": { prop: "resp_domicilio", type: String },
  "Fecha de nacimiento del responsable": { prop: "resp_fecha_nacimiento", type: Date },
};

const COLUMNAS_OBLIGATORIAS = Object.entries(SCHEMA)
  .filter(([, definicion]) => definicion.required)
  .map(([titulo]) => titulo);

// Date de Excel -> "AAAA-MM-DD" (con campos locales para evitar el desfase de zona horaria)
function formatearFecha(fecha) {
  if (!(fecha instanceof Date)) return null;
  const m = String(fecha.getMonth() + 1).padStart(2, "0");
  const d = String(fecha.getDate()).padStart(2, "0");
  return `${fecha.getFullYear()}-${m}-${d}`;
}

function ImportarAlumnos({ alConfirmar }) {
  const [validas, setValidas] = useState([]);
  const [problemas, setProblemas] = useState([]);
  const [error, setError] = useState("");
  const [enviando, setEnviando] = useState(false);

  async function elegir(e) {
    const archivo = e.target.files?.[0];
    setError("");
    setValidas([]);
    setProblemas([]);
    if (!archivo) return;

    try {
      const { rows, errors } = await readXlsxFile(archivo, { schema: SCHEMA });

      if (rows.length > MAX_FILAS) {
        setError(`La planilla tiene más de ${MAX_FILAS} filas.`);
        return;
      }

      const ok = [];
      const mal = errors.map((er) => ({
        fila: er.row,
        motivo: `${er.column}: ${er.error === "required" ? "campo obligatorio" : "valor inválido"}`,
      }));
      const filasConError = new Set(mal.map((m) => m.fila));
      const dnis = new Map();

      rows.forEach((r, i) => {
        const fila = i + 2; // +1 por el encabezado, +1 porque Excel cuenta desde 1
        const alumno = {
          ...r,
          fecha_nacimiento: formatearFecha(r.fecha_nacimiento),
          resp_fecha_nacimiento: formatearFecha(r.resp_fecha_nacimiento),
        };

        if (filasConError.has(fila)) return;

        const motivo =
          validarEdadAlumno(alumno.fecha_nacimiento) ||
          validarEdadResponsable(alumno.resp_fecha_nacimiento) ||
          (dnis.has(alumno.dni) ? `el DNI ${alumno.dni} está repetido (fila ${dnis.get(alumno.dni)})` : null);

        dnis.set(alumno.dni, dnis.get(alumno.dni) ?? fila);

        if (motivo) mal.push({ fila, motivo });
        else ok.push(alumno);
      });

      setValidas(ok);
      setProblemas(mal.sort((a, b) => a.fila - b.fila));
    } catch {
      setError("No se pudo leer el archivo. Tiene que ser un .xlsx con los encabezados esperados.");
    }
  }

  async function confirmar() {
    setEnviando(true);
    try {
      await alConfirmar(validas);
      setValidas([]);
    } catch (err) {
      setError(err.message);
    } finally {
      setEnviando(false);
    }
  }

  return (
    <div className="admin-importar">
      <p>
        La primera fila del archivo .xlsx tiene que tener estos encabezados. Son obligatorios:{" "}
        {COLUMNAS_OBLIGATORIAS.join(", ")}, y la fecha de nacimiento. Los demás son opcionales:
        Género (Femenino, Masculino u Otro), Teléfono, Colegio, Beca, Estudios completos, Domicilio del responsable y Fecha de nacimiento
        del responsable. En Beca y Estudios completos escribí &quot;sí&quot; para marcar.
      </p>

      <div className="admin-campo">
        <label htmlFor="importar-archivo">Archivo de Excel (.xlsx)</label>
        <input id="importar-archivo" type="file" accept=".xlsx" onChange={elegir} />
      </div>

      {error && <p className="admin-error" role="alert">{error}</p>}

      {problemas.length > 0 && (
        <div role="alert">
          <p>
            {problemas.length === 1
              ? "Hay una fila con problemas y no se importará:"
              : `Hay ${problemas.length} problemas y esas filas no se importarán:`}
          </p>
          <ul>
            {problemas.map((p, i) => (
              <li key={i}>Fila {p.fila}: {p.motivo}</li>
            ))}
          </ul>
        </div>
      )}

      {validas.length > 0 && (
        <>
          <p role="status">
            {validas.length === 1
              ? "1 alumno listo para importar."
              : `${validas.length} alumnos listos para importar.`}
          </p>
          <button type="button" className="admin-boton" onClick={confirmar} disabled={enviando}>
            {enviando ? "Importando..." : "Importar"}
          </button>
        </>
      )}
    </div>
  );
}

export default ImportarAlumnos;
