const repositorio = require("../data/estadisticas.repositorio");

async function obtenerEstadisticas() {
    const [resumen, genero, edades, beca, escolaridad, territorio, ingreso, talleres, asistencia, seguimientos] =
        await Promise.all([
            repositorio.resumen(),
            repositorio.genero(),
            repositorio.edades(),
            repositorio.beca(),
            repositorio.escolaridad(),
            repositorio.territorio(),
            repositorio.ingreso(),
            repositorio.talleres(),
            repositorio.asistencia(),
            repositorio.seguimientos()
        ]);

    return {
        generadoEn: new Date().toISOString(),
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
}

module.exports = { obtenerEstadisticas };
