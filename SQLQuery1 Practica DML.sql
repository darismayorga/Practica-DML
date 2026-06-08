create database empresasql;
use master;
go

if exists(select * from sys.databases where name='empresasql')
begin

create table tdepartamento(
    ndepartamentoid int identity(1,1) primary key,
    cnombredepartamento varchar(100) not null unique
);

create table tcargo(
    ncargoid int identity(1,1) primary key,
    cnombrecargo varchar(100) not null unique
);

create table templeado(
    nempleadoid int identity(1,1) primary key,
    cnombreempleado varchar(100) not null,
    ndepartamentoid int,
    ncargoid int,
    foreign key (ndepartamentoid) references tdepartamento(ndepartamentoid),
    foreign key (ncargoid) references tcargo(ncargoid)
);

create table templeado(
    nempleadoid int identity(1,1) primary key,
    cnombreempleado varchar(100) not null,
    ndepartamentoid int,
    ncargoid int,
    foreign key (ndepartamentoid) references tdepartamento(ndepartamentoid),
    foreign key (ncargoid) references tcargo(ncargoid)
);

create table tproyecto (
    nproyectoid int identity(1,1) primary key,
    cnombreproyecto varchar(150) not null,
    dfechainicio date not null,
    dfechafinalizacion date
);

create table templeadoproyecto (
    nempleadoid int,
    nproyectoid int,
    constraint pk_empleadoproyecto
    primary key (nempleadoid, nproyectoid),
    constraint fk_empleadoproyecto_empleado
    foreign key (nempleadoid)
    references templeado(nempleadoid),

    constraint fk_empleadoproyecto_proyecto
    foreign key (nproyectoid)
    references tproyecto(nproyectoid)
);

alter table tEmpleado
add cEmail varchar(100);
alter table tEmpleado
add cTelefono varchar(15);
alter table tEmpleado
alter column cNombre varchar(100);
alter table tEmpleado
alter column cApellido varchar(100);
alter table tEmpleado
add cDireccion varchar(200);
alter table tEmpleado
add nEdad int;
alter table tEmpleado
add constraint chk_Empleado_Edad
check (nEdad between 18 and 65);
alter table tEmpleado
add constraint uq_Empleado_Email
unique (cEmail);
alter table tEmpleado
add bActivo bit
constraint df_Empleado_Activo default 1;
alter table tEmpleado
drop column cDireccion;
alter table tEmpleado
alter column cTelefono varchar(20);
alter table tEmpleado
add cGenero char(1);
alter table tEmpleado
add constraint chk_Empleado_Genero
check (cGenero in ('M','F'));
alter table tEmpleado
add dFechaNacimiento date;

create table tSucursal(
    nSucursalID int identity(1,1) primary key,
    cNombreSucursal varchar(100) not null,
    cDireccion varchar(200),
    cTelefono varchar(20),
    cCiudad varchar(100),
    bActiva bit default 1
);
end 