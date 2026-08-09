all: lib.a

clean:
	rm -f lib.a *.o syscalls.s crt.s

dl.o: dl.c
	gcc -c -isystem ../freebsd-headers -nostdinc -fno-stack-protector dl.c -o dl.o -fPIE -ffreestanding

crt.o: crt.s
	gcc -c crt.s -o crt.o

syscalls.o: syscalls.s
	gcc -c syscalls.s -o syscalls.o

lib.a: crt.o dl.o syscalls.o
	ld -r crt.o dl.o syscalls.o -o lib.a
