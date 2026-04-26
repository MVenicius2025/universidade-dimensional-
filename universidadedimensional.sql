-- criar o banco de dados
-- apagar o banco de dados
-- drop database universidadedimensional;

create database universidadedimensional;

-- selecionar o banco para uso
use universidadedimensional;

-- dimensão professor
create table dimprofessor (
    professorid int primary key,
    nome varchar(100),
    titulacao varchar(50),
    areaespecializacao varchar(100),
    tempocasa int
);

-- dimensão curso
create table dimcurso (
    cursoid int primary key,
    nomecurso varchar(100),
    nivel varchar(50), -- graduação, pós
    modalidade varchar(50) -- presencial, ead
);

-- dimensão departamento
create table dimdepartamento (
    departamentoid int primary key,
    nomedepartamento varchar(100),
    areaconhecimento varchar(100),
    localizacao varchar(100)
);

-- dimensão data
create table dimdata (
    dataid int primary key,
    dia int,
    mes int,
    ano int,
    semestre int
);

-- dimensão disciplina
create table dimdisciplina (
    disciplinaid int primary key,
    nomedisciplina varchar(100),
    cargaHoraria int,
    nivel varchar(50), -- básico, intermediário, avançado
    cursoid int,
    foreign key (cursoid) references dimcurso(cursoid)
);

-- tabela fato professor
create table fatoprofessor (
    fatoid int primary key,
    professorid int,
    cursoid int,
    departamentoid int,
    dataid int,
    disciplinaid int,
    qtdecursos int,
    cargahoraria int,
    qtdedisciplinas int,
    foreign key (professorid) references dimprofessor(professorid),
    foreign key (cursoid) references dimcurso(cursoid),
    foreign key (departamentoid) references dimdepartamento(departamentoid),
    foreign key (dataid) references dimdata(dataid),
    foreign key (disciplinaid) references dimdisciplina(disciplinaid)
);
