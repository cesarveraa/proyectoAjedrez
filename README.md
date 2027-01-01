# PractiChess

Ajedrez de escritorio en Java, para jugar entre dos o contra un bot. Lo hice en 2023 para Programación Orientada a Objetos, en la universidad. Se presentó en FUNCTEC 2023.

![Partida contra el bot](docs/partida.png)

## Qué hace

- Muestra los movimientos posibles de cada pieza y valida las reglas, con jaque, jaque mate y tablas por ahogado.
- **Bot propio**, sin motor externo: puntúa cada jugada posible y también la respuesta que podría recibir.
- **Autoaprendizaje**: el bot da más puntaje a las jugadas que siguieron a la misma posición en partidas guardadas.
- Partidas con reloj, de 1 a 30 minutos, o sin límite.
- Lista de jugadas, y partidas que se guardan y se retoman desde PostgreSQL.

## Correrlo

Con Java 17 o más nuevo, desde la carpeta del repositorio:

```bash
javac -encoding UTF-8 -d out src/poo/*.java
java -cp out poo.Main
```

Así ya se puede jugar. Para **guardar partidas y usar el autoaprendizaje** hace falta PostgreSQL y su [controlador de Java](https://jdbc.postgresql.org/download/):

```bash
createdb ajedrez
psql -d ajedrez -f esquema.sql
export AJEDREZ_DB_USER=postgres
export AJEDREZ_DB_PASSWORD=tu-contraseña
java -cp out:postgresql.jar poo.Main      # en Windows, out;postgresql.jar
```

## Cómo está hecho

| Archivo | Qué contiene |
| --- | --- |
| `Pieza` y sus clases | Movimientos de peón, caballo, alfil, torre, dama y rey |
| `Bot` | La jugada del bot, en un hilo aparte |
| `Main` y `Extras` | Reglas de la partida y guardado |
| `Tablero`, `modoDeJuego`, `Buscar` | Ventanas, en Swing |

## Límites

- El bot mira pocas jugadas adelante, así que es un rival para practicar.
- Al retomar una partida, la lista de jugadas puede aparecer en otro orden. Las piezas quedan donde estaban.
- Se probó en Linux con Java 17 y PostgreSQL 16: inicio de una partida contra el bot, guardado y recuperación.

## Contacto

Cesar Vera: [LinkedIn](https://www.linkedin.com/in/cesar-mateo-vera) o [cesar.vera.andrade@gmail.com](mailto:cesar.vera.andrade@gmail.com).
