-- Crear el ENUM para los roles
CREATE TYPE rol_usuario AS ENUM ('USER', 'ADMIN');


CREATE TABLE pelicula (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    sinopsis TEXT,
director VARCHAR(255),
    genero VARCHAR(50),
    duracion INT,
    clasificacion VARCHAR(10),
    imagen VARCHAR(255),
    estreno DATE,
    
);


CREATE TABLE combo (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    imagen VARCHAR(255)
);


CREATE TABLE noticia (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    contenido TEXT NOT NULL,
    fecha_publicacion TIMESTAMP DEFAULT NOW(),
    imagen VARCHAR(255)
);


CREATE TABLE sala (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50),
    capacidad INT
);


CREATE TABLE funcion (
    id SERIAL PRIMARY KEY,
    id_pelicula INT REFERENCES pelicula(id) ON DELETE CASCADE,
    id_sala INT REFERENCES sala(id),
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    idioma VARCHAR(20),
    formato VARCHAR(20)
);


CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    rol rol_usuario DEFAULT 'USER',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE asiento (
    id SERIAL PRIMARY KEY,
    id_sala INT REFERENCES sala(id) ON DELETE CASCADE,
    codigo VARCHAR(10) NOT NULL
);


CREATE TABLE metodo_pago (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);


CREATE TABLE ticket (
    id SERIAL PRIMARY KEY,
    id_funcion INT NOT NULL REFERENCES funcion(id) ON DELETE CASCADE,
    id_asiento INT NOT NULL REFERENCES asiento(id) ON DELETE CASCADE,
    id_usuario INT NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    id_metodo_pago INT REFERENCES metodo_pago(id),
    precio NUMERIC(10,2) NOT NULL,
    UNIQUE (id_funcion, id_asiento)
);


CREATE TABLE reserva (
    id SERIAL PRIMARY KEY,
    id_usuario INT REFERENCES usuarios(id) ON DELETE CASCADE,
    id_funcion INT REFERENCES funcion(id) ON DELETE CASCADE,
    id_asiento INT REFERENCES asiento(id) ON DELETE CASCADE,
    fecha_reserva TIMESTAMP DEFAULT NOW(),
    estado VARCHAR(20) DEFAULT 'PENDIENTE'
);


GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO cinema_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO cinema_user;
