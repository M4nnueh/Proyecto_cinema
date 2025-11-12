ALTER TABLE pelicula (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    sinopsis TEXT,
    genero VARCHAR(50),
    duracion INT,              -- minutos
    clasificacion VARCHAR(10), -- PG13, etc
    imagen VARCHAR(255),       -- url relativa al storage/images
    estreno DATE,
    mostrar_inicio BOOLEAN DEFAULT FALSE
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
    idioma VARCHAR(20),        -- Español, Ingles, sub
    formato VARCHAR(20)        -- 2D, 3D, IMAX
);


CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    rol ENUM('USER','ADMIN') DEFAULT 'USER',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
