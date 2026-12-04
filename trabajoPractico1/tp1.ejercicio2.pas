{ Realizar un algoritmo, que utilizando el archivo de números enteros no ordenados creado en el
ejercicio 1, informe por pantalla cantidad de números menores a 15000 y el promedio de los
números ingresados. El nombre del archivo a procesar debe ser proporcionado por el usuario
una única vez. Además, el algoritmo deberá listar el contenido del archivo en pantalla. Resolver
el ejercicio realizando un único recorrido del archivo.}
program ejercicio2;
const valoralto =9999;
type
	archivo_enteros = file of integer;
	
procedure leer(var arch:archivo_enteros; var n:integer);
begin
	if(not eof(arch)) then
		read(arch);
end;
var
	archivo_logico: archivo_enteros;
	nombre_fisico: string;
	numero, cantMenores,sumaTotal, cantTotal: integer;
	promedio: real;
	
begin
	writeln('Ingrese el nombre del archivo a procesar');
	readln(nombre_fisico);
	
	assign(archivo_logico, nombre_fisico);
	reset(archivo_logico);
	
	cantMenores:=0;
	sumaTotal:= 0;
	cantTotal:=0;
	
	writeln('----Contenido del archivo----');
	leer(archivo_logico,numero);
	while numero<>valoralto do
	begin
		write(numero, ' ');
		
		cantTotal:= cantTotal + 1;
		sumaTotal:= sumaTotal+ numero;
		
		if(numero<15000) then
			cantMenores:= cantMenores +1;
		leer(archivo_logico,numero);
	end;
	
	close(archivo_logico);
	
	writeln;
	writeln('----------------------------');
	writeln('Cantidad de numeros menores a 15000 ', cantMenores);
	
	if(cantTotal>0) then
	begin
		promedio:= sumaTotal/cantTotal;
		writeln('El promedio de los numeros ingresados ', promedio:0:2);
	end
	else
		writeln('El archivo esta vacio, no se puede calcular el promedio');
	
	writeln('Presione Enter para salir...');
    readln;
end.
