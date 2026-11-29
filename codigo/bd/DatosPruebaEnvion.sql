SET client_encoding TO 'UTF8';
-- Datos de prueba para la base Envion / Barrio Cultura
-- Ejecutar DESPUES del script de tablas (con las tablas vacias).
-- Las columnas id son GENERATED ALWAYS, asi que no se insertan:

BEGIN;

-- ==========================================
-- BARRIO
-- ==========================================
INSERT INTO barrio (nombre, descripcion) VALUES
('Quequen Centro', 'Zona cercana al puerto y a la costanera de Quequen.'),
('Barrio Villa Zabala', 'Barrio residencial con sede comunitaria y plaza central.'),
('Barrio Docente', 'Barrio de Necochea con espacio cultural y deportivo.'),
('Barrio Las Margaritas', 'Zona periferica con fuerte participacion de las familias.');

-- ==========================================
-- SEDE
-- ==========================================
INSERT INTO sede (nombre, direccion, descripcion) VALUES
('Sede Quequen', 'Calle 509 N° 1234, Quequen', 'Sede principal del programa Envion en Quequen.'),
('Sede Barrio Cultura', 'Calle 62 N° 2500, Necochea', 'Espacio de talleres artisticos y culturales.');

-- ==========================================
-- NOTICIA
-- ==========================================
INSERT INTO noticia (titulo, contenido, fecha_publicacion, imagen, estado) VALUES
('Comienzan los talleres 2026', 'Se abre el ciclo de talleres en todos los barrios.', '2026-03-02 10:00', 'https://ejemplo.test/img/talleres-2026.jpg', 'activa'),
('Muestra de fin de ano', 'Los alumnos presentaran sus trabajos en la Sede Barrio Cultura.', '2026-10-15 18:30', 'https://ejemplo.test/img/muestra.jpg', 'activa'),
('Torneo de futbol interbarrial', 'Se suspende hasta nuevo aviso por mal tiempo.', '2026-09-20 09:00', NULL, 'inactiva'),
('Nuevo taller de robotica (borrador)', 'Estamos evaluando sumar un taller de robotica educativa.', '2026-10-25 12:00', NULL, 'borrador');

-- ==========================================
-- NOVEDADES
-- ==========================================
INSERT INTO novedades (titulo, descripcion, categoria, imagen, fecha) VALUES
  ('Nueva jornada de talleres en Barrio Cultura', 'Sumate este sábado a las actividades al aire libre.', 'Actividades', '/novedad1.png', '2026-11-10'),
  ('Nuevas propuestas para aprender', 'Conocé las actividades y talleres disponibles en nuestros barrios.', 'Talleres', '/novedad2.jpeg', '2026-11-08'),
  ('Seguimos creciendo juntos', 'Compartimos experiencias y momentos con nuestra comunidad.', 'Comunidad', '/novedad3.jpeg', '2026-11-05');
-- ==========================================
-- ALUMNO
-- ==========================================
INSERT INTO alumno (nombre, apellido, dni, telefono, tiene_beca, estudios_completos, colegio, fecha_nacimiento, genero, direccion, barrio_residencia, localidad, escolarizado, situacion_social, fecha_inicio_actividad, relacion_jefe_hogar, origen_tipo, origen_servicio, nivel_escolar, anio_escolar, percibe_auh, motivo_no_estudia, nivel_ultimo_completo, anio_ultimo_completo) VALUES
('Lucas', 'Martinez', '45123456', '2262-501001', TRUE, FALSE, 'EES N° 1 Quequen', CURRENT_DATE - INTERVAL '11 years 0 months', 'Masculino', 'Calle 500 Nº 100, Quequen', 'Quequen Centro', 'Quequén', TRUE, 'Vive con ambos padres.', '2023-03-01', 'Hijo/a', 'Escuela', NULL, 'Primario', '6°', TRUE, NULL, NULL, NULL),
('Valentina', 'Suarez', '46234567', '2262-501002', FALSE, FALSE, 'EES N° 5 Necochea', CURRENT_DATE - INTERVAL '10 years 5 months', 'Femenino', 'Calle 513 Nº 237, Quequen', 'Barrio Villa Zabala', 'Quequén', TRUE, 'Familia a cargo de la madre.', '2024-03-08', 'Hijo/a', 'Servicio Local', 'Servicio Local de Necochea', 'Primario', '5°', TRUE, NULL, NULL, NULL),
('Mateo', 'Romero', '44345678', '2262-501003', TRUE, FALSE, 'EES N° 3 Necochea', CURRENT_DATE - INTERVAL '12 years 10 months', 'Masculino', 'Calle 526 Nº 374, Quequen', 'Barrio Docente', 'Quequén', TRUE, 'Vive con sus abuelos.', '2025-04-15', 'Nieto/a', 'Centro de salud', NULL, 'Primario', '7°', FALSE, NULL, NULL, NULL),
('Camila', 'Acosta', '45456789', NULL, FALSE, FALSE, 'EES N° 1 Quequen', CURRENT_DATE - INTERVAL '9 years 3 months', 'Femenino', 'Calle 539 Nº 511, Necochea', 'Barrio Las Margaritas', 'Necochea', TRUE, NULL, '2026-04-22', 'Hijo/a', 'Demanda espontánea', NULL, 'Primario', '4°', TRUE, NULL, NULL, NULL),
('Thiago', 'Benitez', '43567890', '2262-501005', FALSE, TRUE, 'Escuela Tecnica N° 1', CURRENT_DATE - INTERVAL '16 years 8 months', 'Masculino', 'Calle 552 Nº 648, Quequen', 'Quequen Centro', 'Quequén', TRUE, 'Vive con ambos padres.', '2023-05-01', 'Hermano/a', 'Otro', NULL, 'Secundario', '5°', TRUE, NULL, NULL, NULL),
('Agustina', 'Molina', '46678901', '2262-501006', TRUE, FALSE, NULL, CURRENT_DATE - INTERVAL '13 years 1 months', 'Femenino', 'Calle 565 Nº 785, Quequen', 'Barrio Villa Zabala', 'Quequén', FALSE, 'Familia a cargo de la madre.', '2024-05-08', 'Otro', 'Escuela', NULL, NULL, NULL, FALSE, 'Dejo la escuela por cuestiones familiares.', 'Primario', '6°'),
('Bruno', 'Herrera', '45789012', NULL, FALSE, FALSE, 'EES N° 5 Necochea', CURRENT_DATE - INTERVAL '8 years 6 months', 'Masculino', 'Calle 578 Nº 922, Quequen', 'Barrio Docente', 'Quequén', TRUE, 'Vive con sus abuelos.', '2025-08-15', 'Hijo/a', 'Servicio Local', 'Servicio Local de Necochea', 'Primario', '3°', TRUE, NULL, NULL, NULL),
('Milagros', 'Castro', '44890123', '2262-501008', FALSE, TRUE, 'EES N° 3 Necochea', CURRENT_DATE - INTERVAL '18 years 11 months', 'Femenino', 'Calle 501 Nº 1059, Necochea', 'Barrio Las Margaritas', 'Necochea', TRUE, NULL, '2026-08-22', 'Hijo/a', 'Centro de salud', NULL, 'Secundario', '6°', FALSE, NULL, 'Secundario', '5°'),
('Santiago', 'Gomez', '48100001', NULL, TRUE, FALSE, 'EES N° 1 Quequen', CURRENT_DATE - INTERVAL '6 years 4 months', 'Masculino', 'Calle 514 Nº 1196, Quequen', 'Quequen Centro', 'Quequén', TRUE, 'Vive con ambos padres.', NULL, 'Nieto/a', 'Demanda espontánea', NULL, 'Primario', '1°', FALSE, NULL, NULL, NULL),
('Sofia', 'Diaz', '48100002', '2262-502002', FALSE, FALSE, 'EES N° 3 Necochea', CURRENT_DATE - INTERVAL '7 years 9 months', 'Femenino', 'Calle 527 Nº 1333, Quequen', 'Barrio Villa Zabala', 'Quequén', TRUE, 'Familia a cargo de la madre.', '2024-03-08', 'Hijo/a', 'Otro', NULL, 'Primario', '2°', TRUE, NULL, NULL, NULL),
('Joaquin', 'Lopez', '48100003', '2262-502003', FALSE, FALSE, 'EES N° 5 Necochea', CURRENT_DATE - INTERVAL '8 years 2 months', 'Masculino', 'Calle 540 Nº 1470, Quequen', 'Barrio Docente', 'Quequén', TRUE, 'Vive con sus abuelos.', '2025-04-15', 'Hermano/a', NULL, NULL, 'Primario', '3°', TRUE, NULL, NULL, NULL),
('Martina', 'Fernandez', '48100004', '2262-502004', TRUE, FALSE, 'Escuela Primaria N° 7', CURRENT_DATE - INTERVAL '9 years 7 months', 'Femenino', 'Calle 553 Nº 207, Necochea', 'Barrio Las Margaritas', 'Necochea', TRUE, NULL, '2026-04-22', 'Otro', 'Servicio Local', 'Servicio Local de Necochea', 'Primario', '4°', FALSE, NULL, NULL, NULL),
('Benjamin', 'Sanchez', '48100005', NULL, FALSE, FALSE, 'Escuela Primaria N° 12', CURRENT_DATE - INTERVAL '10 years 0 months', 'Masculino', 'Calle 566 Nº 344, Quequen', 'Quequen Centro', 'Quequén', TRUE, 'Vive con ambos padres.', '2023-05-01', 'Hijo/a', 'Centro de salud', NULL, 'Primario', '5°', TRUE, NULL, NULL, NULL),
('Emma', 'Ruiz', '48100006', '2262-502006', FALSE, FALSE, 'EES N° 1 Quequen', CURRENT_DATE - INTERVAL '10 years 5 months', 'Femenino', 'Calle 579 Nº 481, Quequen', 'Barrio Villa Zabala', 'Quequén', FALSE, 'Familia a cargo de la madre.', '2024-05-08', 'Hijo/a', 'Demanda espontánea', NULL, NULL, NULL, TRUE, 'Dejo la escuela por cuestiones familiares.', 'Primario', '6°'),
('Lautaro', 'Torres', '48100007', '2262-502007', TRUE, FALSE, NULL, CURRENT_DATE - INTERVAL '11 years 10 months', 'Masculino', 'Calle 502 Nº 618, Quequen', 'Barrio Docente', 'Quequén', TRUE, 'Vive con sus abuelos.', '2025-08-15', 'Nieto/a', 'Otro', NULL, 'Primario', '6°', FALSE, NULL, NULL, NULL),
('Olivia', 'Ramirez', '48100008', '2262-502008', FALSE, FALSE, 'EES N° 5 Necochea', CURRENT_DATE - INTERVAL '11 years 3 months', 'Femenino', 'Calle 515 Nº 755, Necochea', 'Barrio Las Margaritas', 'Necochea', TRUE, NULL, '2026-08-22', 'Hijo/a', 'Escuela', NULL, 'Primario', '6°', TRUE, NULL, NULL, NULL),
('Facundo', 'Flores', '48100009', NULL, FALSE, FALSE, 'Escuela Primaria N° 7', CURRENT_DATE - INTERVAL '12 years 8 months', 'Masculino', 'Calle 528 Nº 892, Quequen', 'Quequen Centro', 'Quequén', TRUE, 'Vive con ambos padres.', '2023-03-01', 'Hermano/a', 'Servicio Local', 'Servicio Local de Necochea', 'Primario', '7°', TRUE, NULL, NULL, NULL),
('Julieta', 'Vega', '48100010', '2262-502010', TRUE, FALSE, 'Escuela Primaria N° 12', CURRENT_DATE - INTERVAL '12 years 1 months', 'Femenino', 'Calle 541 Nº 1029, Quequen', 'Barrio Villa Zabala', 'Quequén', TRUE, 'Familia a cargo de la madre.', NULL, 'Otro', 'Centro de salud', NULL, 'Primario', '7°', FALSE, NULL, NULL, NULL),
('Tomas', 'Silva', '48100011', '2262-502011', FALSE, FALSE, 'EES N° 1 Quequen', CURRENT_DATE - INTERVAL '13 years 6 months', 'Masculino', 'Calle 554 Nº 1166, Quequen', 'Barrio Docente', 'Quequén', TRUE, 'Vive con sus abuelos.', '2025-04-15', 'Hijo/a', 'Demanda espontánea', NULL, 'Secundario', '2°', TRUE, NULL, NULL, NULL),
('Renata', 'Navarro', '48100012', '2262-502012', FALSE, FALSE, 'EES N° 3 Necochea', CURRENT_DATE - INTERVAL '14 years 11 months', 'Femenino', 'Calle 567 Nº 1303, Necochea', 'Barrio Las Margaritas', 'Necochea', TRUE, NULL, '2026-04-22', 'Hijo/a', 'Otro', NULL, 'Secundario', '3°', TRUE, NULL, NULL, NULL),
('Ian', 'Medina', '48100013', NULL, TRUE, FALSE, 'EES N° 5 Necochea', CURRENT_DATE - INTERVAL '15 years 4 months', 'Otro', 'Calle 580 Nº 1440, Quequen', 'Quequen Centro', 'Quequén', FALSE, 'Vive con ambos padres.', '2023-05-01', 'Nieto/a', 'Escuela', NULL, NULL, NULL, FALSE, 'Dejo la escuela por cuestiones familiares.', 'Primario', '6°'),
('Abril', 'Rojas', '48100014', '2262-502014', FALSE, FALSE, NULL, CURRENT_DATE - INTERVAL '16 years 9 months', 'Femenino', 'Calle 503 Nº 177, Quequen', 'Barrio Villa Zabala', 'Quequén', TRUE, 'Familia a cargo de la madre.', '2024-05-08', 'Hijo/a', NULL, NULL, 'Secundario', '5°', TRUE, NULL, NULL, NULL),
('Nicolas', 'Ortiz', '48100015', '2262-502015', FALSE, TRUE, 'Escuela Primaria N° 12', CURRENT_DATE - INTERVAL '17 years 2 months', 'Masculino', 'Calle 516 Nº 314, Quequen', 'Barrio Docente', 'Quequén', TRUE, 'Vive con sus abuelos.', '2025-08-15', 'Hermano/a', 'Centro de salud', NULL, 'Secundario', '6°', TRUE, NULL, NULL, NULL),
('Zoe', 'Gimenez', '48100016', '2262-502016', TRUE, TRUE, 'EES N° 1 Quequen', CURRENT_DATE - INTERVAL '19 years 7 months', 'Femenino', 'Calle 529 Nº 451, Necochea', 'Barrio Las Margaritas', 'Necochea', TRUE, NULL, '2026-08-22', 'Otro', 'Demanda espontánea', NULL, 'Secundario', '6°', FALSE, NULL, 'Secundario', '5°');

INSERT INTO responsable_adulto (id_alumno, nombre_apellido, telefono, domicilio, dni, parentesco, fecha_nacimiento) VALUES
((SELECT id_alumno FROM alumno WHERE dni = '45123456'), 'Laura Martinez',  '2262-601001', 'Calle 520 Nº 1100, Quequen', '20111001', 'Madre',  '1985-03-12'),
((SELECT id_alumno FROM alumno WHERE dni = '46234567'), 'Jorge Suarez',    '2262-601002', 'Calle 530 Nº 850, Quequen',  '20111002', 'Padre',  '1982-07-25'),
((SELECT id_alumno FROM alumno WHERE dni = '44345678'), 'Marta Romero',    '2262-601003', 'Calle 548 Nº 300, Quequen',  '20111003', 'Abuela', '1960-11-02'),
((SELECT id_alumno FROM alumno WHERE dni = '45456789'), 'Silvia Acosta',   '2262-601004', 'Calle 560 Nº 210, Quequen',  '20111004', 'Madre',  '1988-01-30'),
((SELECT id_alumno FROM alumno WHERE dni = '43567890'), 'Ricardo Benitez', '2262-601005', 'Calle 574 Nº 640, Quequen',  '20111005', 'Padre',  '1979-09-18'),
((SELECT id_alumno FROM alumno WHERE dni = '46678901'), 'Patricia Molina', '2262-601006', 'Calle 510 Nº 95, Quequen',   '20111006', 'Tia',    '1984-05-06'),
((SELECT id_alumno FROM alumno WHERE dni = '45789012'), 'Andrea Herrera',  '2262-601007', 'Calle 502 Nº 1500, Quequen', '20111007', 'Madre',  '1987-12-21'),
((SELECT id_alumno FROM alumno WHERE dni = '44890123'), 'Hugo Castro',     '2262-601008', 'Calle 515 Nº 770, Quequen',  '20111008', 'Padre',  '1981-04-14');

-- ==========================================
-- PERSONAL  (vinculado a usuarios; se requiere crear primero el usuario
-- ==========================================
INSERT INTO responsable_adulto (id_alumno, nombre_apellido, telefono, domicilio, dni, parentesco, fecha_nacimiento) VALUES
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), 'Gabriela Gomez', '2262-602001', 'Calle 514 Nº 1196, Quequen', '20220001', 'Madre', '1970-01-01'),
((SELECT id_alumno FROM alumno WHERE dni = '48100002'), 'Carlos Diaz', '2262-602002', 'Calle 527 Nº 1333, Quequen', '20220002', 'Padre', '1973-02-03'),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), 'Rosa Lopez', '2262-602003', 'Calle 540 Nº 1470, Quequen', '20220003', 'Abuela', '1976-03-05'),
((SELECT id_alumno FROM alumno WHERE dni = '48100004'), 'Monica Fernandez', '2262-602004', 'Calle 553 Nº 207, Necochea', '20220004', 'Madre', '1979-04-07'),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), 'Daniel Sanchez', '2262-602005', 'Calle 566 Nº 344, Quequen', '20220005', 'Tio', '1982-05-09'),
((SELECT id_alumno FROM alumno WHERE dni = '48100006'), 'Claudia Ruiz', '2262-602006', 'Calle 579 Nº 481, Quequen', '20220006', 'Madre', '1985-06-11'),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), 'Oscar Torres', '2262-602007', 'Calle 502 Nº 618, Quequen', '20220007', 'Padre', '1988-07-13'),
((SELECT id_alumno FROM alumno WHERE dni = '48100008'), 'Liliana Ramirez', '2262-602008', 'Calle 515 Nº 755, Necochea', '20220008', 'Abuelo', '1991-08-15'),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), 'Pablo Flores', '2262-602009', 'Calle 528 Nº 892, Quequen', '20220009', 'Madre', '1972-09-17'),
((SELECT id_alumno FROM alumno WHERE dni = '48100010'), 'Marcela Vega', '2262-602010', 'Calle 541 Nº 1029, Quequen', '20220010', 'Padre', '1975-10-19'),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), 'Diego Silva', '2262-602011', 'Calle 554 Nº 1166, Quequen', '20220011', 'Abuela', '1978-11-21'),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), 'Natalia Navarro', '2262-602012', 'Calle 567 Nº 1303, Necochea', '20220012', 'Madre', '1981-12-23'),
((SELECT id_alumno FROM alumno WHERE dni = '48100013'), 'Raul Medina', '2262-602013', 'Calle 580 Nº 1440, Quequen', '20220013', 'Tio', '1984-01-25'),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), 'Veronica Rojas', '2262-602014', 'Calle 503 Nº 177, Quequen', '20220014', 'Madre', '1987-02-27'),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), 'Sergio Ortiz', '2262-602015', 'Calle 516 Nº 314, Quequen', '20220015', 'Padre', '1990-03-02'),
((SELECT id_alumno FROM alumno WHERE dni = '48100016'), 'Alejandra Gimenez', '2262-602016', 'Calle 529 Nº 451, Necochea', '20220016', 'Abuelo', '1971-04-04');

INSERT INTO personal (id_usuario, nombre, apellido, dni, telefono, funcion) VALUES
((SELECT id_usuario FROM usuario WHERE username = 'mperez'),     'Martin',  'Perez',     '30111222', '2262-401002', 'Profesor de deportes'),
((SELECT id_usuario FROM usuario WHERE username = 'sfernandez'), 'Sofia',   'Fernandez', '31222333', '2262-401003', 'Profesora de arte y musica'),
((SELECT id_usuario FROM usuario WHERE username = 'jrodriguez'), 'Julian',  'Rodriguez', '29333444', NULL,           'Psicologo / acompanamiento');

-- ==========================================
-- SUGERENCIA  (solo usuarios registrados)
-- ==========================================
INSERT INTO sugerencia (id_usuario, mensaje, fecha, estado) VALUES
((SELECT id_usuario FROM usuario WHERE username = 'cdiaz'),  'Seria bueno sumar un taller de cocina para adolescentes.', '2026-09-05 16:20', 'pendiente'),
((SELECT id_usuario FROM usuario WHERE username = 'cdiaz'),  'Podrian publicar los horarios en las redes sociales.',      '2026-09-18 11:05', 'revisada'),
((SELECT id_usuario FROM usuario WHERE username = 'tlopez'), 'Falta iluminacion en la entrada de la sede de Quequen.',   '2026-10-02 19:40', 'pendiente');

-- ==========================================
-- TALLER  (estado solo admite 'activo' / 'inactivo')
-- ==========================================
INSERT INTO taller (nombre, descripcion, dia, hora_inicio, hora_fin, edad_minima, edad_maxima, id_barrio, equipo_disponible, estado) VALUES
('Futbol Recreativo', 'Entrenamiento y juegos de equipo.', 'Lunes', '16:00', '18:00', 8, 14,
    (SELECT id_barrio FROM barrio WHERE nombre = 'Quequen Centro'), 'Pelotas, conos, pecheras', 'activo'),
('Taller de Musica', 'Iniciacion a la guitarra y percusion.', 'Martes', '15:00', '17:00', 10, 17,
    (SELECT id_barrio FROM barrio WHERE nombre = 'Barrio Villa Zabala'), 'Guitarras, cajones, parlantes', 'activo'),
('Taller de Arte y Murales', 'Dibujo, pintura y diseno de murales barriales.', 'Miercoles', '14:30', '17:00', 9, 16,
    (SELECT id_barrio FROM barrio WHERE nombre = 'Barrio Docente'), 'Pinturas, pinceles, caballetes', 'activo'),
('Apoyo Escolar', 'Acompanamiento en tareas de matematica y lengua.', 'Jueves', '14:00', '16:00', 8, 18,
    (SELECT id_barrio FROM barrio WHERE nombre = 'Barrio Las Margaritas'), 'Pizarra, libros, netbooks', 'activo'),
('Taller de Fotografia', 'Nociones basicas de fotografia con celular.', 'Viernes', '16:00', '18:00', 12, 18,
    (SELECT id_barrio FROM barrio WHERE nombre = 'Quequen Centro'), NULL, 'inactivo');

-- ==========================================
-- ACTIVIDAD
-- ==========================================
INSERT INTO actividad (id_taller, id_barrio, nombre, descripcion, fecha, estado) VALUES
((SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'),
 (SELECT id_barrio FROM barrio WHERE nombre = 'Quequen Centro'),
 'Torneo relampago', 'Torneo de un dia entre equipos del taller.', '2026-11-07', 'programada'),
((SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'),
 (SELECT id_barrio FROM barrio WHERE nombre = 'Barrio Villa Zabala'),
 'Muestra musical', 'Presentacion abierta a familias.', '2026-11-20', 'programada'),
((SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'),
 (SELECT id_barrio FROM barrio WHERE nombre = 'Barrio Docente'),
 'Mural comunitario', 'Pintada colectiva en la pared de la plaza.', '2026-10-10', 'realizada'),
((SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'),
 (SELECT id_barrio FROM barrio WHERE nombre = 'Barrio Las Margaritas'),
 'Jornada de repaso', 'Repaso previo a examenes de diciembre.', '2026-11-27', 'programada');

-- ==========================================
-- INSCRIPCION  (registradas por administradores)
-- ==========================================
INSERT INTO inscripcion (id_alumno, id_taller, fecha_solicitud, estado, comentario, fecha_respuesta) VALUES
((SELECT id_alumno FROM alumno WHERE dni = '45123456'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'),        '2026-03-05 10:00', 'aceptada',  NULL, '2026-03-05 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '45123456'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'),            '2026-03-06 11:30', 'aceptada',  'Necesita refuerzo en matematica.', '2026-03-06 11:30'),
((SELECT id_alumno FROM alumno WHERE dni = '46234567'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'),         '2026-03-07 09:15', 'aceptada',  NULL, '2026-03-07 09:15'),
((SELECT id_alumno FROM alumno WHERE dni = '44345678'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'),        '2026-03-08 15:00', 'aceptada',  NULL, '2026-03-08 15:00'),
((SELECT id_alumno FROM alumno WHERE dni = '45456789'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-03-09 16:45', 'aceptada',  NULL, '2026-03-09 16:45'),
((SELECT id_alumno FROM alumno WHERE dni = '43567890'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Fotografia'),     '2026-03-10 12:00', 'rechazada', 'El taller esta inactivo.', '2026-03-11 09:00'),
((SELECT id_alumno FROM alumno WHERE dni = '46678901'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'),         '2026-04-01 10:20', 'pendiente', 'A la espera de documentacion.', NULL),
((SELECT id_alumno FROM alumno WHERE dni = '45789012'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'),            '2026-04-02 14:10', 'aceptada',  NULL, '2026-04-02 14:10');

-- ==========================================
-- ASISTENCIA  (solo alumnos con inscripcion aceptada)
-- ==========================================
INSERT INTO inscripcion (id_alumno, id_taller, fecha_solicitud, estado, comentario, fecha_respuesta) VALUES
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-03-05 10:00', 'aceptada', NULL, '2026-03-05 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-03-06 10:00', 'aceptada', NULL, '2026-03-06 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100002'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-04-06 10:00', 'aceptada', NULL, '2026-04-06 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-05-07 10:00', 'aceptada', NULL, '2026-05-07 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-05-08 10:00', 'aceptada', NULL, '2026-05-08 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100004'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-06-08 10:00', 'pendiente', 'A la espera de documentacion.', NULL),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-03-09 10:00', 'aceptada', NULL, '2026-03-09 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-03-10 10:00', 'aceptada', NULL, '2026-03-10 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100006'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-04-10 10:00', 'aceptada', NULL, '2026-04-10 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-05-11 10:00', 'aceptada', NULL, '2026-05-11 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-05-12 10:00', 'aceptada', NULL, '2026-05-12 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100008'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-06-12 10:00', 'aceptada', NULL, '2026-06-12 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-03-13 10:00', 'aceptada', NULL, '2026-03-13 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-03-14 10:00', 'aceptada', NULL, '2026-03-14 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100010'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-04-14 10:00', 'pendiente', 'A la espera de documentacion.', NULL),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-05-15 10:00', 'aceptada', NULL, '2026-05-15 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-05-16 10:00', 'aceptada', NULL, '2026-05-16 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-06-16 10:00', 'aceptada', NULL, '2026-06-16 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-06-17 10:00', 'aceptada', NULL, '2026-06-17 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100013'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-03-17 10:00', 'pendiente', 'A la espera de documentacion.', NULL),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-04-18 10:00', 'aceptada', NULL, '2026-04-18 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-04-19 10:00', 'aceptada', NULL, '2026-04-19 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-05-19 10:00', 'aceptada', NULL, '2026-05-19 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-05-20 10:00', 'aceptada', NULL, '2026-05-20 10:00'),
((SELECT id_alumno FROM alumno WHERE dni = '48100016'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-06-20 10:00', 'aceptada', NULL, '2026-06-20 10:00');

INSERT INTO asistencia (id_alumno, id_taller, fecha, presente) VALUES
((SELECT id_alumno FROM alumno WHERE dni = '45123456'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'),        '2026-10-05', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '45123456'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'),        '2026-10-12', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '45123456'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'),        '2026-10-19', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '44345678'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'),        '2026-10-05', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '44345678'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'),        '2026-10-12', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '44345678'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'),        '2026-10-19', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '46234567'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'),         '2026-10-06', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '46234567'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'),         '2026-10-13', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '45456789'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-10-07', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '45456789'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-10-14', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '45123456'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'),            '2026-10-08', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '45789012'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'),            '2026-10-08', TRUE);

-- ==========================================
-- SEGUIMIENTO  (el personal se identifica por su dni)
-- ==========================================
INSERT INTO asistencia (id_alumno, id_taller, fecha, presente) VALUES
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-02', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-09', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-16', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-23', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-05', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-12', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-19', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100001'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-26', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100002'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-03', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100002'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-10', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100002'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-17', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100002'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-24', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-04', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-11', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-18', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-25', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-05', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-12', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-19', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100003'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-26', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-03', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-10', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-17', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-24', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-04', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-11', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-18', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100005'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-25', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100006'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-05', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100006'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-12', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100006'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-19', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100006'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-26', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-02', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-09', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-16', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-23', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-03', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-10', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-17', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100007'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-24', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100008'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-04', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100008'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-11', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100008'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-18', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100008'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-25', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-02', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-09', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-16', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-23', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-05', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-12', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-19', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100009'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-26', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-04', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-11', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-18', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-25', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-02', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-09', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-16', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100011'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-23', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-05', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-12', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-19', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-26', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-03', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-10', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-17', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100012'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-24', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-04', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-11', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-18', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Arte y Murales'), '2026-11-25', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-05', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-12', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-19', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100014'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-26', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-03', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-10', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-17', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), (SELECT id_taller FROM taller WHERE nombre = 'Taller de Musica'), '2026-11-24', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-02', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-09', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-16', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100015'), (SELECT id_taller FROM taller WHERE nombre = 'Futbol Recreativo'), '2026-11-23', FALSE),
((SELECT id_alumno FROM alumno WHERE dni = '48100016'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-05', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100016'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-12', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100016'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-19', TRUE),
((SELECT id_alumno FROM alumno WHERE dni = '48100016'), (SELECT id_taller FROM taller WHERE nombre = 'Apoyo Escolar'), '2026-11-26', FALSE);

INSERT INTO seguimiento (id_usuario, id_alumno, fecha, observacion) VALUES
((SELECT id_usuario FROM personal WHERE dni = '29333444'),
 (SELECT id_alumno FROM alumno WHERE dni = '45123456'), '2026-09-10', 'Mejora la participacion en grupo; se reforzara el apoyo escolar.'),
((SELECT id_usuario FROM personal WHERE dni = '30111222'),
 (SELECT id_alumno FROM alumno WHERE dni = '44345678'), '2026-09-24', 'Faltas reiteradas en las ultimas semanas; se contacta a la familia.'),
((SELECT id_usuario FROM personal WHERE dni = '31222333'),
 (SELECT id_alumno FROM alumno WHERE dni = '46234567'), '2026-10-01', 'Muy buen desempeno en musica; se propone para la muestra de cierre.'),
((SELECT id_usuario FROM personal WHERE dni = '29333444'),
 (SELECT id_alumno FROM alumno WHERE dni = '45456789'), '2026-10-15', 'Entrevista inicial realizada. Sin observaciones relevantes.');

-- ==========================================
-- RED SOCIAL
-- ==========================================
INSERT INTO seguimiento (id_usuario, id_alumno, fecha, observacion) VALUES
((SELECT id_usuario FROM personal WHERE dni = '29333444'),
 (SELECT id_alumno FROM alumno WHERE dni = '48100001'), '2026-06-12', 'Buena adaptacion al grupo.'),
((SELECT id_usuario FROM personal WHERE dni = '30111222'),
 (SELECT id_alumno FROM alumno WHERE dni = '48100003'), '2026-07-08', 'Se conversa con la familia por las inasistencias.'),
((SELECT id_usuario FROM personal WHERE dni = '31222333'),
 (SELECT id_alumno FROM alumno WHERE dni = '48100005'), '2026-08-20', 'Avanza en lectura y escritura.'),
((SELECT id_usuario FROM personal WHERE dni = '29333444'),
 (SELECT id_alumno FROM alumno WHERE dni = '48100007'), '2026-09-15', 'Participa con entusiasmo en las actividades.'),
((SELECT id_usuario FROM personal WHERE dni = '30111222'),
 (SELECT id_alumno FROM alumno WHERE dni = '48100009'), '2026-10-06', 'Se coordina entrevista con la escuela.'),
((SELECT id_usuario FROM personal WHERE dni = '31222333'),
 (SELECT id_alumno FROM alumno WHERE dni = '48100011'), '2026-10-28', 'Necesita apoyo para organizar sus tareas.'),
((SELECT id_usuario FROM personal WHERE dni = '29333444'),
 (SELECT id_alumno FROM alumno WHERE dni = '48100013'), '2026-11-10', 'Muy buena relacion con sus compañeros.'),
((SELECT id_usuario FROM personal WHERE dni = '30111222'),
 (SELECT id_alumno FROM alumno WHERE dni = '48100015'), '2026-11-20', 'Se realiza seguimiento de la asistencia.');

INSERT INTO red_social (id_sede, tipo, url, estado) VALUES
((SELECT id_sede FROM sede WHERE nombre = 'Sede Quequen'),        'Instagram', 'https://instagram.com/envion.quequen.test', 'activa'),
((SELECT id_sede FROM sede WHERE nombre = 'Sede Quequen'),        'Facebook',  'https://facebook.com/envion.quequen.test',  'activa'),
((SELECT id_sede FROM sede WHERE nombre = 'Sede Barrio Cultura'), 'Instagram', 'https://instagram.com/barriocultura.test',  'activa'),
((SELECT id_sede FROM sede WHERE nombre = 'Sede Barrio Cultura'), 'YouTube',   'https://youtube.com/@barriocultura-test',   'inactiva');

COMMIT;