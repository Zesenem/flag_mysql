USE hospital;
SELECT * FROM medicos;

SELECT especialidade_id, COUNT(*) AS total_medicos FROM medicos GROUP BY especialidade_id ORDER BY total_medicos DESC LIMIT 1;

SELECT especialidade_id, FLOOR(AVG(TIMESTAMPDIFF(YEAR, data_nascimento, CURDATE()))) AS media_idade FROM medicos GROUP BY especialidade_id HAVING media_idade > 45;

SELECT id, nome, data_nascimento FROM medicos ORDER BY data_nascimento DESC LIMIT 3;

SELECT COUNT(*) AS total_medicos FROM medicos WHERE TIMESTAMPDIFF(YEAR, data_nascimento, (SELECT MAX(data_nascimento) FROM medicos)) > 10;

SELECT COUNT(*) AS total_medicos FROM medicos WHERE nome LIKE 'Dr.%' OR nome LIKE 'Dra.%';

SELECT COUNT(*) AS total_medicos FROM medicos WHERE nome REGEXP '^(Dr\\.|Dra\\.)';

SELECT *
FROM utentes, medicos
WHERE utentes.id_medico = medicos.id;

SELECT *
FROM utentes u
RIGHT JOIN medicos m ON u.id_medico=m.id
UNION
SELECT *
FROM utentes u
LEFT JOIN medicos m ON u.id_medico=m.id;

SELECT *
FROM utentes u
INNER JOIN medicos m ON u.id_medico = m.id
WHERE 
	u.peso > 60 AND
    m.nome LIKE '%andre%';


SELECT *
FROM medicos m
JOIN especialidades_dos_medicos edm ON m.id = edm.id_medico
JOIN especialidades e ON e.id = edm.id_especialidade
WHERE e.designacao LIKE '%pediatria%';


SELECT *
FROM utentes u
INNER JOIN medicos m ON u.id_medico = m.id
JOIN especialidades_dos_medicos edm ON m.id = edm.id_medico
JOIN especialidades e ON e.id = edm.id_especialidade
WHERE e.designacao LIKE '%pediatria%';


