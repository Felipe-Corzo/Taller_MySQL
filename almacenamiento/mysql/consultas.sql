/* 1. Listar todos los médicos junto con sus especialidades */
SELECT concat(m.nombre,' ', m.apellido) as Nombre, e.nombre_especialidad as Especialidad
FROM medico m
JOIN medico_especialidad me ON m.cedula_medico = me.cedula_medico
JOIN especialidad e ON me.id_especialidad = e.id_especialidad;

/* 2. Buscar médicos que cuenten con la especialidad de "Pediatría" */
SELECT concat(m.nombre,' ', m.apellido) as Nombre, e.nombre_especialidad as Especialidad
FROM medico m
JOIN medico_especialidad me ON m.cedula_medico = me.cedula_medico
JOIN especialidad e ON me.id_especialidad = e.id_especialidad
WHERE e.nombre_especialidad = 'Pediatría';

/* 3. Contar el total de médicos registrados */
SELECT COUNT(nombre) AS total_medicos FROM medico;

/* 4. Obtener los médicos que tienen más de 15 años de experiencia */
SELECT concat(nombre, ' ', apellido) as Nombre, exp_profesional as Experiencia
FROM medico 
WHERE exp_profesional > 15;

/* 5. Listar las especialidades únicas que ofrece el centro médico */
SELECT DISTINCT nombre_especialidad as Especialidades FROM especialidad;

/* 6. Mostrar todos los pacientes en orden alfabético por apellido */
SELECT * FROM paciente 
ORDER BY apellido ASC;

/* 7. Buscar la información de un paciente mediante su número de documento */
SELECT * FROM paciente 
WHERE cedula = '20001';

/* 8. Listar las consultas programadas para el día de hoy */
SELECT * FROM consulta 
WHERE fecha_consulta = CURDATE();

/* 9. Contar cuántas citas han sido marcadas como "Completadas" */
SELECT COUNT(estado) AS total_completadas 
FROM consulta 
WHERE estado = 'Completada';

/* 10. Obtener el historial completo de citas de un paciente específico */
SELECT c.id_consulta, c.fecha_consulta, concat(p.nombre,' ',p.apellido) as nombres, c.motivo_consulta, c.diagnostico, concat(m.nombre,' ', m.apellido) as doctor, c.estado
FROM paciente p join consulta c on p.cedula = c.cedula join medico m on m.cedula_medico = c.cedula_medico  
WHERE p.cedula = '20001' 
ORDER BY c.fecha_consulta DESC;

/* 11. Identificar a los médicos que han atendido a más de 10 pacientes distintos */
SELECT concat(m.nombre,' ',m.apellido) as Nombre, COUNT(DISTINCT c.cedula) AS total_pacientes
FROM consulta c join medico m on c.cedula_medico = m.cedula_medico
GROUP BY m.cedula_medico
HAVING total_pacientes > 10;

/* 12. Mostrar el último diagnóstico registrado para un paciente determinado */
SELECT c.fecha_consulta, concat(p.nombre, ' ',p.apellido) as Nombre , c.diagnostico 
FROM consulta c join paciente p on c.cedula = p.cedula
WHERE p.cedula = '20003' 
ORDER BY c.fecha_consulta DESC, c.id_consulta DESC 
LIMIT 1;

/* 13. Promedio de consultas por médico (Simplificado con AVG) */
SELECT 
    m.nombre, 
    m.apellido, 
    AVG(conteo_consultas.total) AS promedio_consultas
FROM medico m
JOIN (
    -- Esta subconsulta cuenta el total de cada médico una sola vez
    SELECT cedula_medico, COUNT(*) AS total 
    FROM consulta 
    GROUP BY cedula_medico
) AS conteo_consultas ON m.cedula_medico = conteo_consultas.cedula_medico
GROUP BY m.nombre, m.apellido;

/* 14. Listar las especialidades que actualmente no tienen ningún médico asignado */
SELECT e.nombre_especialidad
FROM especialidad e
LEFT JOIN medico_especialidad me ON e.id_especialidad = me.id_especialidad
WHERE me.cedula_medico IS NULL;

/* 15. Filtrar los pacientes que tienen citas en estado "Cancelada" */
SELECT DISTINCT p.* FROM paciente p
JOIN consulta c ON p.cedula = c.cedula
WHERE c.estado = 'Cancelada';

/* 16. Encontrar al médico con el mayor volumen de consultas realizadas */
SELECT concat(m.nombre,' ',m.apellido) as Nombre, COUNT(*) AS total_consultas
FROM consulta c join medico m on m.cedula_medico = c.cedula_medico
GROUP BY c.cedula_medico
ORDER BY total_consultas DESC
LIMIT 1;

/* 18. Contar la cantidad de consultas realizadas por cada especialidad */
SELECT e.nombre_especialidad, COUNT(c.id_consulta) AS total
FROM especialidad e
JOIN medico_especialidad me ON e.id_especialidad = me.id_especialidad
JOIN consulta c ON me.cedula_medico = c.cedula_medico
GROUP BY e.nombre_especialidad;

/* 19. Determinar el motivo de consulta más repetido en el último semestre */
SELECT motivo_consulta, COUNT(*) AS repeticiones
FROM consulta
WHERE fecha_consulta >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY motivo_consulta
ORDER BY repeticiones DESC
LIMIT 1;

/* 20. Mostrar cada médico junto con la fecha de su última actividad registrada */
SELECT concat(m.nombre, ' ', m.apellido) as Nombre, MAX(fecha_consulta) AS ultima_actividad
FROM consulta c join medico m on  m.cedula_medico = c.cedula_medico
GROUP BY c.cedula_medico;