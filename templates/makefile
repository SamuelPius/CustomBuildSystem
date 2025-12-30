flags=-O3 -Wall -std=c2x -I.
ldflags=-fPIC -shared -ldl -D_GNU_SOURCE
libdir=/lib/x86_64-linux-gnu/
incdir=/usr/include

all: clean samutils.so

install: samutils.so
	cp samutils.so $(libdir)/libbu.so
	cp samutils.h  $(incdir)
	ldconfig

samutils.so: samutils.o
	cc ${flags} $^ -o $@ ${ldflags}

samutils.o: samutils.c
	cc ${flags} -c $^ $(ldflags)

clean:
	rm -f samutils.o samutils.so