export const EDAD_MINIMA = 5;
export const EDAD_MAXIMA = 21;
export const EDAD_MINIMA_RESPONSABLE = 18;

// Devuelve un mensaje de error, o null si la fecha es válida
export function validarFechaNacimiento(valor, hoy = new Date(), nombre = "La fecha de nacimiento") {
  const texto = String(valor ?? "").slice(0, 10);
  const partes = /^(\d{4})-(\d{2})-(\d{2})$/.exec(texto);

  if (!partes) return `${nombre} no es válida`;

  const [, anio, mes, dia] = partes.map(Number);
  const fecha = new Date(anio, mes - 1, dia);

  // Detecta fechas inexistentes como 2020-02-31 (JS las "corrige" solas)
  const existe =
    fecha.getFullYear() === anio &&
    fecha.getMonth() === mes - 1 &&
    fecha.getDate() === dia;

  if (!existe || anio < 1900) return `${nombre} no es válida`;
  if (fecha > hoy) return `${nombre} no puede ser futura`;

  return null;
}

// Edad en años cumplidos a partir de "AAAA-MM-DD"; null si la fecha no es válida
export function calcularEdad(fechaNacimiento, hoy = new Date()) {
  if (validarFechaNacimiento(fechaNacimiento, hoy) !== null) return null;

  const [anio, mes, dia] = String(fechaNacimiento).slice(0, 10).split("-").map(Number);
  let edad = hoy.getFullYear() - anio;

  const cumplioEsteAnio =
    hoy.getMonth() + 1 > mes || (hoy.getMonth() + 1 === mes && hoy.getDate() >= dia);

  if (!cumplioEsteAnio) edad -= 1;

  return edad;
}

export function textoDeEdad(fechaNacimiento) {
  const edad = calcularEdad(fechaNacimiento);

  if (edad === null) return "Sin dato";

  return `${edad} ${edad === 1 ? "año" : "años"}`;
}

// Edad permitida para un alumno (entre EDAD_MINIMA y EDAD_MAXIMA). Devuelve un mensaje o null.
export function validarEdadAlumno(valor, hoy = new Date()) {
  const errorFecha = validarFechaNacimiento(valor, hoy);
  if (errorFecha) return errorFecha;

  const edad = calcularEdad(valor, hoy);

  if (edad < EDAD_MINIMA) return `La edad mínima es de ${EDAD_MINIMA} años`;
  if (edad > EDAD_MAXIMA) return `La edad máxima es de ${EDAD_MAXIMA} años`;

  return null;
}

// El responsable debe ser mayor de edad. Si no se completa la fecha, no se controla.
export function validarEdadResponsable(valor, hoy = new Date()) {
  if (!valor) return null;

  const errorFecha = validarFechaNacimiento(valor, hoy, "La fecha de nacimiento del responsable");
  if (errorFecha) return errorFecha;

  if (calcularEdad(valor, hoy) < EDAD_MINIMA_RESPONSABLE) {
    return `El responsable adulto debe tener al menos ${EDAD_MINIMA_RESPONSABLE} años`;
  }

  return null;
}
