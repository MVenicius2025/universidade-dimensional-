use universidadedimensional;

-- inserir professores
insert into dimprofessor values
(1, 'Ana Silva', 'Doutora', 'Matemática', 10),
(2, 'Carlos Souza', 'Mestre', 'História', 5),
(3, 'Mariana Costa', 'Especialista', 'Computação', 3);

-- inserir cursos
insert into dimcurso values
(1, 'Engenharia de Software', 'Graduação', 'Presencial'),
(2, 'História Antiga', 'Graduação', 'EAD'),
(3, 'Matemática Aplicada', 'Pós', 'Presencial');

-- inserir departamentos
insert into dimdepartamento values
(1, 'Departamento de Computação', 'Tecnologia', 'Bloco A'),
(2, 'Departamento de História', 'Humanas', 'Bloco B'),
(3, 'Departamento de Matemática', 'Exatas', 'Bloco C');

-- inserir datas
insert into dimdata values
(1, 10, 3, 2026, 1),
(2, 15, 8, 2026, 2),
(3, 20, 11, 2026, 2);

-- inserir disciplinas
insert into dimdisciplina values
(1, 'Algoritmos', 60, 'Básico', 1),
(2, 'História do Egito', 40, 'Intermediário', 2),
(3, 'Cálculo Diferencial', 80, 'Avançado', 3);

-- inserir fatos
insert into fatoprofessor values
(1, 3, 1, 1, 1, 1, 2, 120, 2), -- Mariana ministra Algoritmos
(2, 2, 2, 2, 2, 2, 1, 40, 1),  -- Carlos ministra História do Egito
(3, 1, 3, 3, 3, 3, 1, 80, 1);  -- Ana ministra Cálculo Diferencial

-- consultas de verificação
select * from dimprofessor;
select * from dimcurso;
select * from dimdepartamento;
select * from dimdata;
select * from dimdisciplina;
select * from fatoprofessor;