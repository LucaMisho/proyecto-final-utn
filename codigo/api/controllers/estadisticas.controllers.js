const estadisticasService = require("../services/estadisticas.services");
const { responderError } = require("../middleware/errores");

async function obtener(req, res) {
    try {
        const estadisticas = await estadisticasService.obtenerEstadisticas();
        res.status(200).json(estadisticas);
    } catch (error) {
        responderError(res, error);
    }
}

module.exports = { obtener };
