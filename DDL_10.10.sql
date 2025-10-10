create database cadastro_cliente;
use cadastro_cliente;

create table cliente(
id_cliente int primary key auto_increment,
nome varchar(50) not null,
cpf varchar(50) not null,
rg varchar(50) not null,
telefone varchar(50) not null,
endereco varchar(50) not null
);

create table dependente(
id_dependente int primary key auto_increment,
id_cliente int,
nome varchar(50),
cpf varchar(50),
foreign key (id_cliente) references cliente(id_cliente)
);

insert into cliente (nome,cpf,rg,telefone,endereco) 
values ('RAFAELA','111.111.111-11','123456789','(15)1111-1111','RUA DOS BOBOS'),
('MARIA','222.222.222-22','123456789','(15)2222-2222','RUA DOS BOBOS'),
('JOAO','333.333.333-33','123456789','(15)3333-3333','RUA DOS BOBOS'),
('VITOR','444.444.444-44','123456789','(15)4444-4444','RUA DOS BOBOS'),
('JP','555.555.555-55','123456789','(15)5555-5555','RUA DOS BOBOS');

insert into dependente(nome,cpf,id_cliente)
values ('ALICE','111.111.111-11',5),
('DULCE','222.222.222-22',4),
('SU','333.333.333-33',3),
('ANNA','444.444.444-44',2),
('MAVY','555.555.555-55',1),
('IZA','666.666.666-66',1),
('BEA','777.777.777-77',2),
('LIVIA','888.888.888-88',3);


select * from cliente;
select * from dependente;

update cliente
set nome = 'fulano'
where id_cliente = 1;
update cliente
set nome = 'fulano'
where id_cliente = 2;
update cliente
set nome = 'fulano'
where id_cliente = 3;
update cliente
set endereco = 'vila?'
where id_cliente = 1;
update cliente
set endereco = 'vila?'
where id_cliente = 2;
update cliente
set endereco = 'vila?'
where id_cliente = 3;
select * from cliente;

delete from dependente
where id_dependente = 1;
delete from dependente
where id_dependente = 2;
delete from dependente
where id_dependente = 3;

select * from dependente;
