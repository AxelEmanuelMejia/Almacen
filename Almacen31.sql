drop database almacen;
create database almacen;
use almacen;
create table Empleados(
    id int primary key,nombre varchar(55),
    correo varchar(55),Horario varchar(20),Salario decimal(10,2),
    NTelefonico bigint,CodigoPostal varchar(15),
    DiasTrabajados varchar(25),Puesto varchar(30),
    edad int
);
insert into Empleados values
(5,'Juan_Carlos_Bodoque','Juan31@gmail.com','8:00Am-6:00Pm',40000.55,5517131416,'A1415B16','730_Dias','Guardia_de_Seguridad',30),
(10,'Tulio_Trevino_Guadalupo','Tulio31@gmail.com','8:00Am-5:00Pm',50000.20,5516018197,'A113B12','912_Dias','Jefe_De_Seguridad',30),
(1,'Juanin_Juarez_Pancho','Juanin31@gmail.com','7:00Am-9:00Pm',30000.30,5531173113,'B156C12','193_Dias','Conserje',25),
(15,'Guadalupe_Rigilio_Apolo','Guaripolo31@gmail.com','9:00Am-7:50Pm',10000.60,5531181231,'B313V55','121_Dias','Jefe_De_Conserjes',23),
(30,'Patricia_Ana_Guadalupo_Perez','Patana31@gmail.com','10:00Am-2:00Pm',0,5517131519,'C315A12','73_Dias','Pasante',23);
insert into Empleados values (8,'Pepe_Oscar_Luis_Insuegentes_Carpo','Policarpo31@gmail.com','5:00Am-12:00Pm',15000.50,5531520141,'D318L12','1825_Dias','Transportar_Mercancia',38);
insert into Empleados values (80,'Bob_Antonio_Lopez_Nañes_Bombola','BalonBombola31@gmail.com','4:00Am-12:00Pm',35000.75,5565310181,'V831F24','7300_Dias','Transportar_Mercancia',58);
describe Empleados;
select * from Empleados;
select * from Empleados where edad = 23;
select nombre,correo from Empleados order by correo asc;
select * from Empleados order by Salario desc;
select max(Salario) from Empleados;
select min(Salario) from Empleados;
select avg(Salario) from Empleados;
delete from Empleados where edad = 58;
select count(edad) from Empleados;
select count(edad) from Empleados;

CREATE TABLE Cliente (
    id int primary key,
    nombre varchar(55),correo varchar(55),
    NTelefonico bigint,TipoDeCliente varchar(35),
    CanSucursales int,Estado char(10)
);
insert into Cliente values
(1,'Liverpool','Liverpool@gmail.com',5517131265,'Tienda_Departamental',155,'Abierto'),
(2,'Costco','Costco@gmail.com',5514131718,'Tienda_Mayoreo',150,'Cerrado'),
(3,'Oxxo','OXXO@gmail.com',5514171912,'Tienda_24hrs',250,'Abierto'),
(5,'Soriana','Soriana@gmail.com',5517181920,'Supermercado',180,'Abierto'),
(7,'Bodega_Aurrera','BodegaAurrera@gmail.com',5520212223,'Supermercado',210,'Abierto');
insert into Cliente values (6,'Chedraui','Chedraui@gmail.com',5519192021,'Supermercado',120,'Cerrado');
insert into Cliente values (4,'Walmart','Walmart@gmail.com',5516161718,'Supermercado',300,'Abierto');
describe Cliente;
select * from Cliente;
select * from Cliente where CanSucursales >= 155;
select nombre,correo from Cliente order by correo asc;
select * from Cliente order by id desc;
select max(CanSucursales) from Cliente;
select min(CanSucursales) from Cliente;
select avg(CanSucursales) from Cliente;
delete from Cliente where CanSucursales <= 150;
select count(correo) from Cliente;
select count(TipoDeCliente) from Cliente;

create table Productos( id int primary key, Nombre varchar(50), Categoria varchar(30), Precio decimal(15,2), 
						Stock int, Ubicacion  varchar(20), FechaIngreso varchar(25));
insert into Productos values
(1,'Caja_de_Herramientas','Ferretería',650.00,45,'Pasillo_A1','2025-01-10'),
(7,'Tornillos_Pack_100','Ferretería',120.00,300,'Pasillo_A2','2025-02-05'),
(3,'Cemento_50kg','Construcción',230.00,80,'Pasillo_B1','2025-03-01'),
(6,'Pintura_BlanCa_4L','Pinturas',310.00,60,'Pasillo_B2','2025-03-10');
insert into Productos values (5,'Taladro_Bosch','Herramientas',1800.00,25,'Pasillo_C1','2025-04-15');
insert into Productos values (2,'Guantes_de_Seguridad','Protección',90.00,150,'Pasillo_C2','2025-05-01');
insert into Productos values (4,'Casco_Industrial','Protección',250.00,70,'Pasillo_D1','2025-06-20');
describe Productos;
select * from Productos;
select * from Productos where Stock >= 50;
select nombre,Categoria from Productos order by Categoria asc;
select * from Productos order by id desc;
select max(Stock) from Productos;
select min(Stock) from Productos;
select avg(Stock) from Productos;
delete from Productos where Stock <= 70;
select count(Precio) from Productos;
select count(FechaIngreso) from Productos;

create table Provedores(id int primary key, Nombre varchar(55),contacto varchar(55),Telefono bigint, 
						ciudad varchar(30), ProductoSurtido varchar(50), FrecuenciaEntregas varchar(25));
insert into Provedores values 
(10,'Herramientas_MX','contacto@herrmx.com',5512345678,'CDMX','Herramientas','Semanal'),
(70,'ConstruMarket','ventas@constru.com',5523456789,'Guadalajara','Cemento','Mensual'),
(50,'Pinturas_LaTinta','ltinta@pinturas.com',5534567890,'Monterrey','Pintura','Semanal'),
(20,'Seguridad_Total','seguridad@total.com',5545678901,'Querétaro','Equipo_de_Seguridad','Mensual');
insert into Provedores values (60,'FerrePlus','info@ferreplus.com',5556789012,'Toluca','Ferretería','Quincenal');
insert into Provedores values (40,'Proveedora_Industrial','pi@industrial.com',5578901234,'Puebla','Artículos_Industriales','Mensual');
describe Provedores;
select * from Provedores;
select * from Provedores where id >= 20;
select nombre,contacto from Provedores order by contacto asc;
select * from Provedores order by id desc;
select max(Telefono) from Provedores;
select min(Telefono) from Provedores;
select avg(Telefono) from Provedores;
delete from Provedores where id <= 50;
select count(ProductoSurtido) from Provedores;
select count(Telefono) from Provedores;