const alumnoRepositorio = require("../data/alumnos.repositorio");
const { ErrorNoEncontrado, ErrorDeDatos } = require("./errores");

const EDAD_MINIMA = 5;
const EDAD_MAXIMA = 21;
const EDAD_MINIMA_RESPONSABLE = 18;

const OPCIONES = {
    genero: ["Femenino", "Masculino", "Otro"],
    relacion_jefe_hogar: ["Jefe/a", "Cónyuge", "Hijo/a", "Hermano/a", "Nieto/a", "Otro"],
    origen_tipo: ["Servicio Local", "Escuela", "Centro de salud", "Demanda espontánea", "Otro"],
    nivel_escolar: ["Inicial", "Primario", "Secundario", "Superior"],
    nivel_ultimo_completo: ["Inicial", "Primario", "Secundario", "Superior"],
};

const ETIQUETAS_OPCIONES = {
    genero: "El género",
    relacion_jefe_hogar: "La relación con el jefe/a de hogar",
    origen_tipo: "El tipo de origen",
    nivel_escolar: "El nivel escolar",
    nivel_ultimo_completo: "El nivel escolar último completo",
};

const OBLIGATORIOS_ALUMNO = ["nombre", "apellido", "dni"];
const OBLIGATORIOS_RESPONSABLE = {
    resp_nombre_apellido: "el nombre y apellido del responsable adulto",
    resp_telefono: "el teléfono del responsable adulto",
    resp_dni: "el DNI del responsable adulto",
    resp_parentesco: "el parentesco del responsable adulto",
};

//listarAlumnos()
async function listarAlumnos() {
    return alumnoRepositorio.listarAlumnos();
}

//obtenerAlumnoPorId()
async function obtenerAlumno(id) {
    const alumno = await alumnoRepositorio.obtenerAlumnoPorId(id);

    if (!alumno) {
        throw new ErrorNoEncontrado("Alumno no encontrado");
    }

    return alumno;
}

function vacio(valor) {
    return valor === undefined || valor === null || String(valor).trim() === "";
}

function validarFecha(valor, nombre) {
    if (vacio(valor)) return;

    const texto = String(valor).slice(0, 10);
    const fecha = new Date(`${texto}T00:00:00Z`);

    if (!/^\d{4}-\d{2}-\d{2}$/.test(texto) || Number.isNaN(fecha.getTime())) {
        throw new ErrorDeDatos(`${nombre} no es válida`);
    }

    if (fecha > new Date()) {
        throw new ErrorDeDatos(`${nombre} no puede ser futura`);
    }

    if (fecha.getUTCFullYear() < 1900) {
        throw new ErrorDeDatos(`${nombre} no es válida`);
    }
}

function validarFechaNacimiento(valor) {
    validarFecha(valor, "La fecha de nacimiento");
}

// Fecha de hoy en Argentina, para que la edad no cambie a las 21:00 por usar la hora UTC
function hoyEnArgentina() {
    const [anio, mes, dia] = new Date()
        .toLocaleDateString("en-CA", { timeZone: "America/Argentina/Buenos_Aires" })
        .split("-")
        .map(Number);
    return { anio, mes, dia };
}

function edadDe(valor, hoy = hoyEnArgentina()) {
    const [anio, mes, dia] = String(valor).slice(0, 10).split("-").map(Number);

    let edad = hoy.anio - anio;
    const cumplioEsteAnio = hoy.mes > mes || (hoy.mes === mes && hoy.dia >= dia);

    if (!cumplioEsteAnio) edad -= 1;

    return edad;
}

function validarRangoDeEdad(valor, hoy) {
    if (vacio(valor)) return;

    validarFechaNacimiento(valor);
    const edad = edadDe(valor, hoy);

    if (edad < EDAD_MINIMA) {
        throw new ErrorDeDatos(`La edad mínima es de ${EDAD_MINIMA} años`);
    }

    if (edad > EDAD_MAXIMA) {
        throw new ErrorDeDatos(`La edad máxima es de ${EDAD_MAXIMA} años`);
    }
}

function validarObligatorios(datos) {
    for (const campo of OBLIGATORIOS_ALUMNO) {
        if (vacio(datos[campo])) {
            throw new ErrorDeDatos(`El campo ${campo} es obligatorio`);
        }
    }
}

function validarOpciones(datos) {
    for (const [campo, permitidas] of Object.entries(OPCIONES)) {
        if (!vacio(datos[campo]) && !permitidas.includes(datos[campo])) {
            throw new ErrorDeDatos(`${ETIQUETAS_OPCIONES[campo]} no es válido`);
        }
    }
}

function validarResponsable(datos) {
    for (const [campo, descripcion] of Object.entries(OBLIGATORIOS_RESPONSABLE)) {
        if (vacio(datos[campo])) {
            throw new ErrorDeDatos(`Falta ${descripcion}: un alumno no puede cargarse sin adulto responsable`);
        }
    }

    const nacimiento = datos.resp_fecha_nacimiento;

    if (!vacio(nacimiento)) {
        validarFecha(nacimiento, "La fecha de nacimiento del responsable");

        if (edadDe(nacimiento) < EDAD_MINIMA_RESPONSABLE) {
            throw new ErrorDeDatos(`El responsable adulto debe tener al menos ${EDAD_MINIMA_RESPONSABLE} años`);
        }
    }
}

// La fecha de nacimiento es obligatoria al crear. Al editar, el rango de edad se controla
// solo si la fecha cambió, para no trabar la edición de alumnos que ya estaban cargados.
function validarAlumnoNuevo(datos) {
    validarObligatorios(datos);

    if (vacio(datos.fecha_nacimiento)) {
        throw new ErrorDeDatos("La fecha de nacimiento es obligatoria");
    }

    validarRangoDeEdad(datos.fecha_nacimiento);
    validarFecha(datos.fecha_inicio_actividad, "La fecha de inicio de actividad");
    validarOpciones(datos);
    validarResponsable(datos);
}

//crearAlumno()
async function crearAlumno(datos) {
    validarAlumnoNuevo(datos);

    return alumnoRepositorio.crearAlumno(datos);
}

//actualizarAlumno
async function actualizarAlumno(id, datos) {
    const alumno = await alumnoRepositorio.obtenerAlumnoPorId(id);

    if (!alumno) {
        throw new ErrorNoEncontrado("Alumno no encontrado");
    }

    validarObligatorios(datos);

    const cambioLaFecha = String(datos.fecha_nacimiento ?? "").slice(0, 10) !== String(alumno.fecha_nacimiento ?? "");
    if (cambioLaFecha) {
        validarRangoDeEdad(datos.fecha_nacimiento);
    }

    validarFecha(datos.fecha_inicio_actividad, "La fecha de inicio de actividad");
    validarOpciones(datos);
    validarResponsable(datos);

    return alumnoRepositorio.actualizarAlumno(id, datos);
}

//borrarAlumno()
async function borrarAlumno(id) {
    const alumno = await alumnoRepositorio.obtenerAlumnoPorId(id);

    if (!alumno) {
        throw new ErrorNoEncontrado("Alumno no encontrado");
    }

    return alumnoRepositorio.eliminarAlumno(id);
}

const MAX_LOTE = 500;

async function importarAlumnos(lista) {
    if (!Array.isArray(lista) || lista.length === 0) {
        throw new ErrorDeDatos("No se recibieron alumnos para importar");
    }
    if (lista.length > MAX_LOTE) {
        throw new ErrorDeDatos(`No se pueden importar más de ${MAX_LOTE} alumnos a la vez`);
    }

    // Se valida todo antes de guardar: o entra todo o no entra nada
    const vistos = new Map();

    lista.forEach((datos, i) => {
        try {
            validarAlumnoNuevo(datos);

            const dni = String(datos.dni).trim();
            if (vistos.has(dni)) {
                throw new ErrorDeDatos(`el DNI ${dni} está repetido en el archivo (alumno ${vistos.get(dni)})`);
            }
            vistos.set(dni, i + 1);
        } catch (err) {
            if (err instanceof ErrorDeDatos) {
                throw new ErrorDeDatos(`Alumno ${i + 1}: ${err.message}`);
            }
            throw err;
        }
    });

    return alumnoRepositorio.crearAlumnosEnLote(lista);
}

module.exports = {
    listarAlumnos,
    obtenerAlumno,
    crearAlumno,
    actualizarAlumno,
    borrarAlumno,
    importarAlumnos,
    EDAD_MINIMA,
    EDAD_MAXIMA
};
