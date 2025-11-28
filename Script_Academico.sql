use railway;

/*Tabla de usuarios*/
create table usuario(
id smallint unsigned auto_increment primary key,
numero_documento bigint unsigned unique not null,
nombre varchar(250) not null,
telefono int unsigned not null,
correo varchar(250) not null unique, 
clave varchar(250) not null,
perfil_usuario enum("Administrador","Coordinador","Profesor") not null,
seccion varchar(250) null,
tipo_coordinador varchar(250) null,
titulo varchar(250) null,
asignatura varchar(250) null,
estado enum("A","I") default "A"
);

/*Primer usuario registrado desde el motor, tipo administrador*/
insert into usuario(numero_documento,nombre,telefono,correo,clave,perfil_usuario) 
			values (123456789,'Vicente Fernandez',3171234567,'vicentef1@gmail.com','12345','Administrador');

/*Registro de prueba tipo coordinador*/
insert into usuario(numero_documento,nombre,telefono,correo,clave,perfil_usuario) 
			values (234567890,'Benito Mussolini',3201234567,'benitom2@gmail.com','67890','Coordinador');

/*Registro de prueba tipo profesor*/
insert into usuario(numero_documento,nombre,telefono,correo,clave,perfil_usuario) 
			values (345678901,'Helenita Vargas',3231234567,'helenitav3@gmail.com','34567','Profesor');

/*Tabla de cursos*/
create table curso(
id smallint unsigned auto_increment primary key,
nombre varchar(255) not null, 
an_vigencia year not null,
observaciones varchar(255) null,
estado enum("A","I") default "A"
);

insert into curso (nombre, an_vigencia) values ('1101','2025');
insert into curso (nombre, an_vigencia) values ('1102','2025');
insert into curso (nombre, an_vigencia) values ('1103','2025');
insert into curso (nombre, an_vigencia) values ('1001','2025');
insert into curso (nombre, an_vigencia) values ('1002','2025');
insert into curso (nombre, an_vigencia) values ('1003','2025');
insert into curso (nombre, an_vigencia) values ('901','2025');
insert into curso (nombre, an_vigencia) values ('902','2025');
insert into curso (nombre, an_vigencia) values ('903','2025');
insert into curso (nombre, an_vigencia) values ('801','2025');
insert into curso (nombre, an_vigencia) values ('802','2025');
insert into curso (nombre, an_vigencia) values ('803','2025');

/*Tabla de asignaturas*/
create table asignatura(
id tinyint unsigned auto_increment primary key,
nombre varchar(250) not null unique,
intensidad_horaria tinyint not null,
area enum("Matematicas", "Lenguaje", "Ciencias naturales", "Ciencias sociales", "Filosofia", "Tecnologia", "Artes", "Educacion fisica", "Etica") not null,
estado enum("A","I") default "A"
);

insert into asignatura (nombre, intensidad_horaria, area) values ('Matematicas',4,'Matematicas');
insert into asignatura (nombre, intensidad_horaria, area) values ('Pensamiento logico',1,'Matematicas');
insert into asignatura (nombre, intensidad_horaria, area) values ('Lenguaje',5,'Lenguaje');
insert into asignatura (nombre, intensidad_horaria, area) values ('Ingles',4,'Lenguaje');
insert into asignatura (nombre, intensidad_horaria, area) values ('Biologia',4,'Ciencias naturales');
insert into asignatura (nombre, intensidad_horaria, area) values ('Fisica',3,'Ciencias naturales');
insert into asignatura (nombre, intensidad_horaria, area) values ('Quimica',3,'Ciencias naturales');
insert into asignatura (nombre, intensidad_horaria, area) values ('Sociales',3,'Ciencias sociales');
insert into asignatura (nombre, intensidad_horaria, area) values ('Economia',3,'Ciencias sociales');
insert into asignatura (nombre, intensidad_horaria, area) values ('Filosofia',2,'Filosofia');
insert into asignatura (nombre, intensidad_horaria, area) values ('Informatica',2,'Tecnologia');
insert into asignatura (nombre, intensidad_horaria, area) values ('Danzas',2,'Artes');
insert into asignatura (nombre, intensidad_horaria, area) values ('Dibujo',2,'Artes');
insert into asignatura (nombre, intensidad_horaria, area) values ('Educacion fisica',2,'Educacion fisica');
insert into asignatura (nombre, intensidad_horaria, area) values ('Etica',2,'Etica');

/*Tabla de detalles de cursos y asignaturas*/
create table detalles_asignatura_curso(
id smallint unsigned auto_increment primary key,
curso smallint unsigned not null,
asignatura tinyint unsigned not null,
estado enum("A","I") default "A",
foreign key (curso) references curso (id),
foreign key (asignatura) references asignatura(id)
);

insert into detalles_asignatura_curso(curso,asignatura) values(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15);
insert into detalles_asignatura_curso(curso,asignatura) values(2,1),(2,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15);
insert into detalles_asignatura_curso(curso,asignatura) values(3,1),(3,2),(3,3),(3,4),(3,5),(3,6),(3,7),(3,8),(3,9),(3,10),(3,11),(3,12),(3,13),(3,14),(3,15);
insert into detalles_asignatura_curso(curso,asignatura) values(4,1),(4,2),(4,3),(4,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12),(4,13),(4,14),(4,15);
insert into detalles_asignatura_curso(curso,asignatura) values(5,1),(5,2),(5,3),(5,4),(5,5),(5,6),(5,7),(5,8),(5,9),(5,10),(5,11),(5,12),(5,13),(5,14),(5,15);
insert into detalles_asignatura_curso(curso,asignatura) values(6,1),(6,2),(6,3),(6,4),(6,5),(6,6),(6,7),(6,8),(6,9),(6,10),(6,11),(6,12),(6,13),(6,14),(6,15);
insert into detalles_asignatura_curso(curso,asignatura) values(7,1),(7,3),(7,4),(7,5),(7,6),(7,7),(7,8),(7,10),(7,11),(7,12),(7,14),(7,15);
insert into detalles_asignatura_curso(curso,asignatura) values(8,1),(8,3),(8,4),(8,5),(8,6),(8,7),(8,8),(8,10),(8,11),(8,12),(8,14),(8,15);
insert into detalles_asignatura_curso(curso,asignatura) values(9,1),(9,3),(9,4),(9,5),(9,6),(9,7),(9,8),(9,10),(9,11),(9,12),(9,14),(9,15);


/*Tabla de actividades por asignatura*/
create table actividad(
id smallint unsigned auto_increment primary key,
nombre varchar(250) not null,
descripcion varchar(1000) null,
fecha_creacion date not null,
pertenece_asignatura_curso smallint unsigned,
estado enum("A","I") default "A",
foreign key(pertenece_asignatura_curso) references detalles_asignatura_curso(id)
);

/*Tabla de estudiantes*/
create table estudiante(
id smallint unsigned auto_increment primary key,
numero_documento bigint unsigned unique not null,
nombre varchar(250) not null,
direccion varchar(250) not null,
telefono int unsigned null,
correo varchar(250) null,
nombre_acudiente varchar(250) not null,
telefono_acudiente int unsigned not null,
usuario_registra smallint unsigned not null,
estado enum("A","I") default "A",
foreign key(usuario_registra) references usuario(id)
);

insert into estudiante(numero_documento,nombre,direccion,telefono,correo,nombre_acudiente,telefono_acudiente,usuario_registra) values (1212123434,'Esteban Rodriguez','Carrera 95 # 77-02',3145676767,'estrodriguez@gmail.com','Maria Suarez',3214565656,1);
insert into estudiante(numero_documento,nombre,direccion,telefono,correo,nombre_acudiente,telefono_acudiente,usuario_registra) values (3345454567,'Maria Fernandez','Carrera 25 # 177-22',3123454545,'maria@gmail.com','Angelica Camargo',3213451212,1);
insert into estudiante(numero_documento,nombre,direccion,telefono,correo,nombre_acudiente,telefono_acudiente,usuario_registra) values (6767131313,'Paola Serrano','Carrera 70 # 89-22',3156787878,'pserrano@gmail.com','Sofia Roncancio',3214567878,1);

/*Tabla de detalles de estudiantes por curso*/
create table detalles_estudiante_curso(
id smallint unsigned auto_increment primary key,
curso smallint unsigned not null,
estudiante smallint unsigned not null,
estado enum("A","I") default "A",
foreign key (curso) references curso(id),
foreign key (estudiante) references estudiante(id)
);

insert into detalles_estudiante_curso (curso,estudiante) values (2,1);
insert into detalles_estudiante_curso (curso,estudiante) values (2,2);
insert into detalles_estudiante_curso (curso,estudiante) values (2,3);

/*Tabla de notas por estudiante y docente que registra*/
create table nota(
id smallint unsigned auto_increment primary key,
fecha_registro date not null,
valor_nota tinyint unsigned not null,
observaciones varchar(1000) null,
actividad_evaluada smallint unsigned not null,
estudiante_evaluado smallint unsigned not null,
docente_evalua smallint unsigned not null,
foreign key(actividad_evaluada) references actividad(id),
foreign key(estudiante_evaluado) references estudiante(id),
foreign key(docente_evalua) references usuario(id)
);