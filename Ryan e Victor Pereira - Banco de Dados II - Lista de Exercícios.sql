/* DUPLA */
# Ryan Sergio da Costa
# Victor Pereira Xavier

# CRIAÇÃO DO BANCO
create database gymbro; #Criar a database gymbro
use gymbro; #Usar a database gymbro

# CRIAÇÃO DAS TABELAS

-- Tabela Endereço
CREATE TABLE endereco (
	ID INT(10) NOT NULL,
    CEP CHAR(7) NOT NULL primary key,
    LOGRADOURO CHAR(90) NOT NULL,
    BAIRRO VARCHAR(50) NOT NULL,
    CIDADE VARCHAR(50) NOT NULL,
    ESTADO CHAR(2) NOT NULL
);

-- Tabela Instrutor
create table instrutor(
	id int primary key auto_increment,
    rg varchar(20) not  null unique,
    nome varchar(50) not null,
    data_nasc date not null,
    titulacao varchar(20) not null,
    telefone varchar(14) not null
);

-- Tabela aluno
create table aluno(
	id int primary key auto_increment,
	cod_matricula int(6) not null unique,
    data_matricula date not null,
    nome varchar(50) not null,
    cep char(7) not null, 
    telefone varchar(14) not null,
    data_nasc date not null,
    altura decimal(3, 2) not null,
    peso decimal(5, 2) not null,

    foreign key (cep) references endereco(cep)
);

-- Tabela Ausência do aluno
create table ausencia(
	id int primary key auto_increment,
    aluno_id int not null,
    data_ausencia date not null,
    motivo varchar(50) default "Nao Justificado",
    
   foreign key (aluno_id) references aluno(id)
);

-- Tabela Turma
create table turma(
	id int primary key auto_increment,
	num_alunos int not null,
    instrutor_id int not null,
    monitor_id int not null,
    hor_aula time not null,
    duracao_aula varchar(10) default "45 Minutos",
    data_inicial date not null,
    data_final date not null,
    atividade varchar(20) not null,

    foreign key (instrutor_id) references instrutor(id),
    foreign key (monitor_id) references aluno(id)
);

-- Tabela Matricula do aluno
create table matricula(
	id_matricula int primary key auto_increment,
    data_matri date not null,
    aluno_id int not null,
    turma_id int not null,

    foreign key (aluno_id) references aluno(id),
    foreign key (turma_id) references turma(id)
);

# SELECT NAS TABELAS

select * from endereco;
select * from aluno;
select * from ausencia;
select * from instrutor;
select * from matricula;
select * from turma;

# INSERT NAS TABELAS

-- Insert em Endereço
insert into endereco (id, cep, logradouro, bairro, cidade, estado) VALUES
(605531, 6780230, 'Rua Abel da Silva Pina', 'Núcleo Residencial Isabela', 'Taboão da Serra', 'SP'),
(605532, 6780235, 'Rua Abel da Silva Pina', 'Arraial Paulista', 'Taboão da Serra', 'SP'),
(605533, 6790020, 'Rua AbÍlio José Espinola', 'Jardim Três Marias', 'Taboão da Serra', 'SP'),
(605534, 6753420, 'Rua das Acácias', 'Parque Assunçãoo', 'Taboão da Serra', 'SP'),
(605535, 6790000, 'Rua Acácio Ferreira', 'Jardim Três Marias', 'Taboão da Serra', 'SP'),
(605536, 6757130, 'Rua Acre', 'Cidade Intercap', 'Taboão da Serra', 'SP'),
(605537, 6767300, 'Rua Acylino Ventino de Moraes', 'Jardim São Paulo', 'Taboão da Serra', 'SP'),
(605538, 6753250, 'Rua Adalberto Bueno', 'Jardim Santa Terezinha', 'Taboão da Serra', 'SP');

-- Insert em Aluno
insert into aluno (cod_matricula, data_matricula, nome, cep, telefone, data_nasc, altura, peso) VALUES 
(962734, '2024-01-10', 'Lucas Luz', '6780230', '11 98002-9982', '2005-03-10', 1.80, 63.50),
(962744, '2024-02-12', 'Beatriz Souza', '6780235', '11 98122-8682', '2004-04-12', 1.60, 55.23),
(962749, '2024-03-15', 'Gabriel Lima', '6790020', '11 87132-1632', '1980-05-20', 1.75, 80.00),
(962754, '2024-04-20', 'Mariana Silva', '6790000', '11 77122-8699', '1995-02-27', 1.67, 73.34),
(962756, '2024-05-11', 'João Costa', '6753420', '11 61132-6682', '2000-10-12', 1.85, 62.25),
(962759, '2024-06-22', 'Rafaela Souza', '6757130', '11 98345-3678', '1987-08-29', 1.90, 90.88),
(962762, '2024-07-17', 'Thiago Ramos', '6767300', '11 76522-1829', '2001-07-18', 2.00, 110.60),
(962771, '2024-08-09', 'Larissa Teixeira', '6753250', '11 54378-9123', '2006-09-02', 1.77, 90.23);


-- Insert em Instrutor
insert into instrutor (rg, nome, data_nasc, titulacao, telefone) values 
(123456789, 'Pietro Miranda', '1980-05-10', 'Educação Física', '11 98765-4321'),
(236201742, 'Ryan Sergio', '1985-08-20', 'Fisioterapia', '11 99456-1234'),
(457402736, 'Victor Fernandez', '1979-03-12', 'Zumba', '11 99123-7890'),
(678906640, 'Victor Pereira', '1990-09-15', 'Muay Thai', '11 99988-7766'),
(892505027, 'Vinicius Xavier', '1982-12-01', 'Yoga', '11 99345-6789'),
(266908104, 'Marcos Costa', '1975-04-22', 'Esportes', '11 99555-4433'),
(465609223, 'Marcos Nogueira', '1987-11-03', 'Pilates', '11 99888-1234'),
(817100555, 'Emerson Silva', '1983-07-07', 'Musculação', '11 99678-5643');

-- Insert em Ausência
insert into ausencia (aluno_id, data_ausencia, motivo) values 
(1, '2024-05-20', default),
(3, '2024-07-18', 'Febre Alta'),
(4, '2024-08-29', 'Aniversario'),
(5, '2024-10-11', 'Carro Quebrado'),
(8, '2024-11-15', 'Consulta Médica'),
(8, '2024-03-15', 'Familia'),
(6, '2024-05-21', 'Compromiso'),
(2, '2024-06-30', default);

-- Insert em Turma
insert into turma (num_alunos, Instrutor_id, monitor_id, hor_aula, duracao_aula, data_inicial, data_final, atividade) values 
(2, 1, 1, '12:00', default, '2024-01-10', '2024-12-01', 'Muay Thai'),
(3, 6, 2, '13:00', '50 minutos', '2024-01-11', '2024-12-05', 'Fisisoterapia'),
(5, 3, 3, '14:00', '40 minutos', '2024-01-15', '2024-12-02', 'Musculação'),
(2, 4, 4, '15:00', '30 minutos', '2024-01-17', '2024-12-10', 'Pilates'),
(3, 5, 5, '16:00', '30 minutos', '2024-01-14', '2024-12-15', 'Dança'),
(3, 6, 6, '17:00', default, '2024-01-21', '2024-12-20', 'Esportes'),
(4, 7, 7, '18:00', '50 minutos', '2024-01-25', '2024-12-07', 'Ecucação Física'),
(2, 5, 8, '19:00', '40 minutos', '2024-01-29', '2024-12-13', 'Yoga');

-- Insert em Matricula
insert into matricula (data_matri, aluno_id, turma_id) values 
('2024-02-15', 7, 1), 
('2024-03-02', 5, 1),
('2024-01-11', 3, 2),
('2024-04-01', 6, 2),
('2024-04-05', 4, 2),
('2024-01-22', 1, 3),
('2024-01-30', 2, 3),
('2024-03-18', 7, 3),
('2024-04-02', 5, 3),
('2024-05-13', 8, 3),
('2024-01-27', 2, 4),
('2024-01-29', 3, 4),
('2024-03-11', 8, 5),
('2024-01-15', 6, 5),
('2024-08-18', 1, 5),
('2024-04-23', 5, 6),
('2024-04-19', 3, 6),
('2024-09-03', 4, 6),
('2024-03-15', 3, 7),
('2024-03-24', 6, 7),
('2024-07-16', 8, 7),
('2024-08-29', 2, 7),
('2024-07-06', 5, 8),
('2024-10-08', 1, 8);

# EXERCÍCIOS

-- Update em duas linhas de registro

/* UPDATE 1 */
update instrutor 
set nome = "Luis Felipe"
where id = 1;

/* UPDATE 2 */
update instrutor 
set nome = "Francisco Saiz"
where id = 2;

-- Delete de quatro linhas

/* DELETE 1 */
delete from ausencia where id = 1;

/* DELETE 2 */
delete from ausencia where id = 2;

/* DELETE 3 */
delete from ausencia where id = 3;

/* DELETE 4 */
delete from ausencia where id = 4;

-- Adicionar coluna com alter table (campo de condições especiais)
alter table aluno add column condicao_ex varchar(10) not null;
/* Para verificar a mudança*/
select * from aluno;

-- Deletar dados sem DELETE
truncate table ausencia;

-- Remoção física
drop table ausencia;

-- Select geral sem o *
select id_matricula, data_matri, aluno_id, turma_id from matricula;

-- Ordenadas de forma decrescente
select turma_id from matricula
group by turma_id
order by turma_id desc;

-- Limit 1 sem limit
select * from instrutor
where id = 1;

-- Apenas as seis primeiras linhas
select * from instrutor
limit 6;