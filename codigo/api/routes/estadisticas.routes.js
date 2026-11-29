const express = require("express");
const router = express.Router();

const estadisticasController = require("../controllers/estadisticas.controllers");
const { autenticarToken, autorizarRol } = require("../middleware/autenticacion");

router.get("/", autenticarToken, autorizarRol("ADMINISTRADOR"), estadisticasController.obtener);

module.exports = router;
