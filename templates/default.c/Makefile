flags=-O2 -Wall -std=c2x
ldflags=-lbu

.PHONY: all clean

all: clean PROJECTNAME

PROJECTNAME: PROJECTNAME.o
	cc $(ldflags) $^ -o $@ $(ldflags)

PROJECTNAME.o: PROJECTNAME.c PROJECTNAME.h
	cc $(flags) -c $<

clean:
	rm -f *.o PROJECTNAME