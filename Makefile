CC ?= gcc
CFLAGS ?= -std=c99 -pedantic -Wall -g
LDFLAGS ?=

OBJS = main.o functions.o queries.o airportADT.o airlineADT.o destinationADT.o
OUTPUTS = movs_aeropuerto.csv movs_internacional.csv semanal.csv aerop_detalle.csv \
          movs_internacion5.csv aerolinea.csv movimiento.csv

main: $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $@ $(LDFLAGS)

%.o: %.c *.h
	$(CC) $(CFLAGS) -c $< -o $@

# Corre el programa sobre los datos de ejemplo de tests/ y compara la salida.
test: main
	cd tests && ../main 2018
	for f in movs_aeropuerto.csv semanal.csv aerop_detalle.csv aerolinea.csv movimiento.csv; do \
		diff -u tests/expected/$$f tests/$$f || exit 1; \
	done
	@echo "OK"

clean:
	rm -f main $(OBJS) $(OUTPUTS) $(addprefix tests/,$(OUTPUTS))

.PHONY: test clean
