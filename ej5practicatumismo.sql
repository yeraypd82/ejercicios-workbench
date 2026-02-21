create database academia;
use academia;
create table departamentos(
dnume numeric(3) not null,
dnombre varchar(15),
dedificio numeric(1),
ddire varchar(20),
constraint pk_departamentos primary key (dnume)
);
create table estudiantes(
esnume numeric(2) not null,
esnombre varchar(15),
espelli varchar(15),
esdomi varchar(10),
esedad numeric(2),
constraint pk_estuduantes primary key (esnume)
);
create table profesores(
pnume numeric(2) not null,
pnombre varchar(15),
pdomi varchar(10),
pedepar numeric(3),
constraint pk_profesores primary key (pnume),
constraint fk_profesores foreign key (pedepar) references departamentos(dnume)
);