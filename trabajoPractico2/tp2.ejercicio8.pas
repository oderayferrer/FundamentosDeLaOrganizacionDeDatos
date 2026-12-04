{8.​Se desea gestionar la información correspondiente al consumo de yerba mate en las distintas provincias
de la Argentina.

Para ello, se dispone de un archivo maestro que contiene la siguiente información: código de provincia,
nombre de la provincia, cantidad de habitantes y cantidad total histórica de kilos de yerba consumidos.
Mensualmente, se reciben 16 archivos detalle con información relevada sobre el consumo de yerba mate
en distintos puntos del país. Cada archivo detalle contiene: código de provincia y cantidad de kilos de yerba
consumidos en ese relevamiento.
Un archivo detalle puede contener información correspondiente a una o varias provincias, y una misma
provincia puede aparecer cero, uno o más veces en los distintos archivos detalle.
Tanto el archivo maestro como los archivos detalle están ordenados por código de provincia.
Se solicita desarrollar un programa que actualice el archivo maestro a partir de la nueva información de
consumo.
Además, se debe informar por pantalla aquellas provincias (código y nombre) cuya cantidad total histórica
de yerba consumida supere los 10.000 kilos, indicando también el promedio de consumo por habitante.
Para este informe deben considerarse tanto las provincias actualizadas como aquellas que no hayan
recibido modificaciones.
Nota: Cada archivo debe recorrerse una única vez.}

program ejercicio8;

const
	valorAlto = 999;
	df= 3; {16}
type
	subrango = 1..df;
	infoMaestro = record
		codProv: integer;
		cantHabitantes: longint;
		cantHistorica: real;
		nombreProv: string[30];
	end;
	
	infoDetalle = record
		codProv: integer;
		cantKilos: real;
	end;
	
	maestro = file of infoMaestro;
	detalle = file of infoDetalle;
	vecDetalles =  array[subrango] of detalle;
	vecRegistros = array[subrango] of infoDetalle;
	
procedure crearUnSoloDetalle(var det: detalle);
var
	nombre: string;
	carga: text;
	regD: infoDetalle;
begin
	writeln('Ingrese la ruta del detalle');
	readln(nombre);
	assign(carga, nombre);
	reset(carga);
	
	writeln('Ingrese el nombre del archivo detalle');
	readln(nombre);
	assign(det, nombre);
	rewrite(det);
	while(not eof(carga)) do
	begin
		with regD do
		begin
			readln(carga, codProv,cantKilos);
		end;
		write(det,regD);
	end;
	
	writeln('Archivo binario creado con exito');
	close(det);
	close(carga);
end;

procedure crearDetalles(var vec: vecDetalles);
var
	i: subrango;
begin
	for i:= 1 to df do
		crearUnSoloDetalle(vec[i]);
end;

procedure leerDetalle(var arch: detalle; var regD: infoDetalle);
begin
	if(not eof(arch)) then
		read(arch,regD)
	else regD.codProv := valoralto;
end;
	
procedure minimo(var vec: vecDetalles; var vecReg: vecRegistros; var min: infoDetalle);
var
	i, pos: subrango;
begin
	min.codProv := valoralto;
	for i:= 1 to df do
	begin
		if(vecReg[i].codProv < min.codProv) then
		begin
			min:= vecReg[i];
			pos:= i;
		end;
	end;
	if(min.codProv<> valoralto) then
		leerDetalle(vec[pos], vecReg[pos]);
end;
	
procedure leerMaestro(var arch: maestro; var dato: infoMaestro);
begin
	if(not eof(arch)) then
		read(arch,dato)
	else	dato.codProv:= valoralto;
end;

procedure actualizarMaestro(var mae: maestro; var vec: vecDetalles);
var
	i: subrango;
	vecReg: vecRegistros;
	min: infoDetalle;
	cantKilos: real;
	promedio: real;
	regM: infoMaestro;
begin
	reset(mae);
	for i:= 1 to df do
	begin
		reset(vec[i]);
		leerDetalle(vec[i], vecReg[i]);
	end;
	
	leerMaestro(mae,regM);
	minimo(vec,vecReg,min);
	
	while(min.codProv<>valoralto) do
	begin
	
		while(regM.codProv <> min.codProv)do
		begin
			if(regM.cantHistorica> 10000)then
			begin
				promedio:= regM.cantHistorica / regM.cantHabitantes;
				writeln('Provincia: ', regM.codProv,' promedio: ', promedio:0:2);
			end;
			leerMaestro(mae,regM);
		end;
		cantKilos:=0;
		while(regM.codProv = min.codProv)do
		begin
			cantKilos:= cantKilos + min.cantKilos;
			minimo(vec,vecReg,min);
		end;
		regM.cantHistorica:= regM.cantHistorica + cantKilos;
		
		if(regM.cantHistorica > 10000) then
		begin
			promedio:= regM.cantHistorica / regM.cantHabitantes;
			writeln('Provincia: ', regM.codProv,' promedio: ', promedio:0:2);
		end;
		seek(mae,filePos(mae)-1);
		write(mae,regM);
		leerMaestro(mae,regM);
	end;
	while(regM.codProv<>valoralto)do
	begin
		if (regM.cantHistorica > 10000) then
		begin
			promedio := regM.cantHistorica / regM.cantHabitantes;
			writeln('Provincia: ', regM.codProv, ' Promedio: ', promedio:0:2);
		end;
		leerMaestro(mae, regM);
	end;
	close(mae);
	for i:= 1 to df do close(vec[i]);
end;
{programa principal}

procedure crearMaestro(var mae:maestro);
var
	txt: text;
	regM: infoMaestro;
	nombre: string;
begin
	assign(txt,'info.txt');
	reset(txt);
	writeln('Ingrese un nombre para el archivo maestro');
	readln(nombre);
	assign(mae,nombre);
	rewrite(mae);
	while(not eof(txt)) do
	begin
		with regM do
		begin
			readln(txt,codProv,cantHabitantes, cantHistorica);
			readln(txt, nombreProv);
		end;
			write(mae,regM);
	end;
    writeln('Archivo binario maestro creado');
    close(txt);
    close(mae);
end;
procedure imprimirMaestro(var mae:maestro);
var
	regM: infoMaestro;
begin
	reset(mae);
	leerMaestro(mae,regM);
	while (regM.codProv<>valoralto)do
	begin
		writeln('Codigo de provincia: ', regM.codProv, ' Cantidad de habitantes: ', regM.cantHabitantes, ' Cantidad historico de kilos de yerba consumidos:  ', regM.cantHistorica:0:2, ' Nombre de la provincia: ',regM.nombreProv);
		leerMaestro(mae,regM);
	end;
	close(mae);
end;
var
	mae: maestro;
	vecDet: vecDetalles;
begin
	crearDetalles(vecDet);
	crearMaestro(mae);
	actualizarMaestro(mae,vecDet);
	imprimirMaestro(mae);
end.
