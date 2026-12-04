{ Realizar un algoritmo que cree un archivo binario de números enteros no ordenados y permita
incorporar datos al archivo. Los números son ingresados desde el teclado. La carga finaliza
cuando se ingresa el número 30000, que no debe incorporarse al archivo. El nombre del archivo
debe ser proporcionado por el usuario desde el teclado.
}
program ejercicio1;

type
	archivo_enteros = file of integer;

procedure LeerArchivo(var arch: archivo_enteros);
var
	n:integer;
begin
	reset(arch);
	writeln('----Contenido del archivo----');
	while not eof(arch) do 
	begin
		read(arch,n);
		writeln(n,' ');
	end;
	
	writeln;
	close(arch);
end;
var
	archivo_logico: archivo_enteros;
	nombre_fisico: string;
	numero: integer;

begin
	writeln('Ingrese el nombre del archivo a crear (ej: numeros.dat)');
	readln(nombre_fisico);
	
	assign(archivo_logico, nombre_fisico);
	
	rewrite(archivo_logico);
	
	writeln('Ingrese un numero entero, o 30000 para finalizar');
	readln(numero);
	
	while(numero<>30000) do
	begin
		write(archivo_logico, numero);
		
		writeln('Ingrese otro numero o 30000 para terminar');
		readln(numero);
	end;
	
	close(archivo_logico);
	
	writeln('Archivo guardado exitosamente');
	
	LeerArchivo(archivo_logico);
	writeln('Presione Enter para salir...');
    readln;
end.
