USE trabalho
SELECT * FROM users
SELECT * FROM projects
SELECT * FROM users_has_projects

-- Quantos projetos não tem usuários associados a ele.
-- A coluna deve chamar qty_projects_no_users
SELECT COUNT (prj.id) AS qty_projects_no_users
FROM projects prj LEFT OUTER JOIN users_has_projects usr_prj
ON prj.id = usr_prj.projects_id
WHERE usr_prj.projects_id IS NULL

-- Id do projeto, nome do projeto, qty_users_project (quantidade de
-- usuários por projeto) em ordem alfabética crescente pelo nome do projeto
SELECT prj.id, prj.name_,
					COUNT (usr_prj.users_id) AS qty_users_project
FROM projects prj INNER JOIN users_has_projects usr_prj
ON prj.id = usr_prj.projects_id
GROUP BY prj.id, prj.name_
ORDER BY prj.name_