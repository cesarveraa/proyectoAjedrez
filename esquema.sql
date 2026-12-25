-- Tablas para guardar partidas. Se crean una sola vez, en una base llamada "ajedrez".
create table usuario (
    cu     integer primary key,
    nombre text not null
);

create table partidas (
    cp         integer primary key,
    hora       time not null,
    date       date not null,
    usuario_cu integer not null references usuario,
    bot        boolean not null,
    colorf     boolean not null,  -- true: el jugador principal lleva blancas
    auto       boolean not null,  -- autoaprendizaje
    tiempob    integer not null,  -- segundos que le quedan a cada uno; 0 es sin límite
    tiempon    integer not null,
    nombre     text not null
);

create table fichas (
    cf       integer primary key,
    ficha    text not null,       -- pieza, fila, columna y color
    estado   boolean not null,
    especial boolean not null
);

create table movidas (
    cm      integer primary key,
    movidab text not null
);

create table partidafichas (
    cpf         integer primary key,
    fichas_cf   integer not null references fichas,
    partidas_cp integer not null references partidas
);

create table partidamovidas (
    cpm         integer primary key,
    partidas_cp integer not null references partidas,
    movidas_cm  integer not null references movidas
);

-- La aplicación usa siempre el usuario 1.
insert into usuario values (1, 'Jugador');
