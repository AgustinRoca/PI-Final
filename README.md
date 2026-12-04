# PI-Final

Trabajo práctico final de Programación Imperativa (ITBA, primer cuatrimestre de 2018), escrito en C.

El programa procesa los movimientos aéreos publicados por la EANA (enero de 2014 a febrero de 2018) junto con el listado
de aeropuertos de Argentina y, para el año pedido, genera siete archivos CSV con estadísticas:

| Archivo                  | Contenido                                                                 |
|--------------------------|---------------------------------------------------------------------------|
| `movs_aeropuerto.csv`    | Movimientos totales por aeropuerto (OACI, código local, nombre, total)    |
| `movs_internacional.csv` | Despegues, aterrizajes y total por aeropuerto (OACI, IATA)                |
| `semanal.csv`            | Movimientos por día de la semana                                          |
| `aerop_detalle.csv`      | Aterrizajes y despegues de cada aeropuerto con cada origen/destino        |
| `movs_internacion5.csv`  | Movimientos por aeropuerto (IATA) y porcentaje sobre el total             |
| `aerolinea.csv`          | Movimientos por aerolínea, de mayor a menor                               |
| `movimiento.csv`         | Movimientos por tipo (aterrizaje/despegue) y clasificación (cabotaje/internacional) |

Autores: Agustín Roca ([@AgustinRoca](https://github.com/AgustinRoca)), [@Tanis016](https://github.com/Tanis016) y
[@Ger-Martinez](https://github.com/Ger-Martinez).

## Compilar y ejecutar

Hace falta un compilador C99 (gcc) y `make`.

```bash
make
./main 2018
```

El único parámetro es el año a procesar, entre 2014 y 2018. El programa lee del directorio actual dos archivos separados
por `;` que no están incluidos en el repositorio:

- `eana1401-1802.csv`: movimientos (fecha `DD/MM/AAAA`, hora, clase, clasificación, tipo de movimiento, OACI de origen,
  OACI de destino, aerolínea, aeronave).
- `aeropuertos_detalle.csv`: aeropuertos (código local, OACI, IATA, tipo, denominación, ..., condición, ..., tráfico).

En `tests/` hay un ejemplo reducido de ambos archivos con el formato esperado. `make test` corre el programa sobre ese
ejemplo y compara la salida con `tests/expected/`. `make clean` borra los objetos, el ejecutable y los CSV generados.

## Estructura

- `main.c`: lectura de parámetros y archivos, y generación de las consultas.
- `functions.c`: lectura de campos y líneas de los CSV, manejo de fechas.
- `airportADT.c`, `airlineADT.c`, `destinationADT.c`: TADs de aeropuertos, aerolíneas y destinos.
- `queries.c`: escritura de cada archivo de salida.
- `tests/`: datos de ejemplo y salida esperada.

## Estado

Trabajo práctico terminado, sin mantenimiento.

## Licencia

[MIT](LICENSE)
