{Se desea modelar la información necesaria para un sistema de recuento de casos de COVID del
Ministerio de Salud de la Provincia de Buenos Aires.
Diariamente se reciben 10 archivos detalle provenientes de distintos municipios. La información contenida
en cada uno de ellos es la siguiente: código de localidad, código de cepa, cantidad de casos activos,
cantidad de casos nuevos, cantidad de casos recuperados y cantidad de casos fallecidos.
El ministerio cuenta con un archivo maestro que almacena la siguiente información: código de localidad,
nombre de la localidad, código de cepa, nombre de la cepa, cantidad de casos activos, cantidad de casos
nuevos, cantidad de casos recuperados y cantidad de casos fallecidos.
Todos los archivos están ordenados por código de localidad y código de cepa.
Se solicita desarrollar el procedimiento que permita actualizar el archivo maestro a partir de los 10 archivos
detalle, teniendo en cuenta el siguiente criterio:

A la cantidad de casos fallecidos del maestro se le debe sumar el valor recibido en el detalle.
A la cantidad de casos recuperados del maestro se le debe sumar el valor recibido en el detalle.
La cantidad de casos activos del maestro debe actualizarse con el valor recibido en el detalle.
La cantidad de casos nuevos del maestro debe actualizarse con el valor recibido en el detalle.
Realizar las declaraciones necesarias, el programa principal y los procedimientos que se requieran para
efectuar la actualización solicitada.

Además, informar la cantidad de localidades que poseen más de 50 casos activos, independientemente de
que hayan sido actualizadas o no.}

program ejercicio6;
const
	valoralto = 999;
	df = 3;
type
	subrango=1..df;
	infoMaestro = record
		localidad:integer;
		cepa:integer;
		cantAct:integer;
		cantNue:integer;
		cantRecu:integer; 
		cantFalle: integer;
		nombrecepa:string;
		nombrelocalidad:string;
	end;
	
	infoDetalle = record
		localidad:integer;
		cepa:integer;
		cantAct:integer;
		cantNue: integer;
		cantRecu:integer;
		cantFalle:integer
	end;
	
	detalle = file of infoDetalle;
	maestro = file of infoMaestro;
	
	vecDetalles = array [subrango] of detalle;
	vecRegistros = array[subrango] of infoDetalle;
	
	proccedure crearUnSoloDetalle(var det: detalle);
	var
		carga : text;
		nombre: string;
		infoDet: infoDetalle;
	begin
		writeln('Ingrese la ruta del detalle');
		readln(nombre);
		assign(carga,nombre);
		reset(carga);
		writeln('Ingrese un nombre para el archivo detalle');
		readln(nombre);
		assign(det,nombre);
		rewrite(det);
		while(not eof(carga)) do
		begin
			readln(carga, infoDet.localidad, infoDet.cepa, infoDet.cantAct, infoDet.cantNue, infoDet.cantRecu,infoDet.cantFalle);
			write(det,infoDet);
		end;
		writeln('Archivo binario detalle creado');
		close(det);
		close(carga);
	end;
	
	procedure crearDetalles(var vec: vecDetalles);
	var
		i: subrango;
	begin
		for i:= 1 to DF do
			crearUnSoloDetalle(vec[i]);
	end;
	
	procedure leer(var det:detalle; var infoDet:infoDetalle);
	begin
		if(not eof(det)) then
			read(det,infoDet);
		else
			infoDet.localidad:= valoralto;
	end;
	
	procedure minimo(var vec: vecDetalles; var vecReg: vecRegistros; var min: infoDetalle);
	var
		i,pos:subrango;
	begin
		min.localidad:= valoralto;
		for i:= 1 to df do
		begin
			if(vecReg[i]< min.localidad) or ((vecReg[i].localidad = min.localidad) and (vecReg[i].cepa < min.cepa)) then
			begin
				min:= vecReg[i];
				pos:=i;
		end;
		if(min.localidad<>valoralto)then
			leer(vec[pos],vecReg[pos]);
	end;
	
	procedure actualizarMaestro(var mae:maestro; var vec: vecDetalles);
	var
		min: infoDetalle;
		infoMae: infoMaestro;
		vecReg:vecRegistros;
		i:subrango;
		cantCasosLocalidad, cantLocalidades: integer;
	begin
		reset(mae);
		for i:= 1 to df do
		begin
			reset(vec[i]);
			leer(vec[i],vecReg[i]);
		end;
		
		minimo(vcec,vecReg,min);
		cantLocalidades:=0;
		read(mae,infoMae);
		while(min.localidad<>valoralto)do
		begin
			cantCasosLocalidad:= 0;
			while(infoMae.localidad<> min.localidad)do
				read(mae,infoMae);
			while(infoMae.localidad = min.localidad)do
			begin
				while(infoMae.cepa<>min.cepa)do
					read(mae,infoMae);
				while(infoMae.localidad = min.localidad) and(infoMae.cepa = min.cepa)do
				begin
					infoMae.cantFalle:= infoMae.cantFalle + min.cantFalle;
					infoMae.cantRecu:= infoMae.cantRecu + min.cantRecu;
					cantCasosLocalidad:= cantCasosLocalidad + min.cantAct;
					infoMae.cantAct:= min.cantAct;
					infoMae.cantNue:= min.cantNue;
					minimo(vec,vecReg,min);
				end;
				seek(mae,filepos(mae)-1);
				write(mae,infoMae);
			end;
			writeln('Cantidad de casos en la localidad: ', cantCasosLocalidad);
			if(cantCasosLocalidad>50) then
				cantLocalidades:=cantLocalidades +1;
		end;
		close(mae);
		for i:= 1 to df do
			close(vec[i]);
		writeln('La cantidad de localidades con mas de 50 casos activos es: ', cantLocalidades);
	end;
	
	procedure imprimirMaestro(var mae: maestro);
var
    infoMae: infoMaestro;
begin
    reset(mae);
    while(not eof(mae)) do
        begin
            read(mae, infoMae);
            writeln('Localidad=', infoMae.localidad, ' Cepa=', infoMae.cepa, ' CA=', infoMae.cantAct, ' CN=', infoMae.cantNue, ' CR=', infoMae.cantRecu, ' CF=', infoMae.cantFalle, ' NombreCepa=', infoMae.nombrecepa, ' NombreLocalidad=', infoMae.nombrelocalidad);
        end;
    close(mae);
end;
	
	
	procedure crearMaestro(var mae: maestro);
var
    txt: text;
    infoMae: infoMaestro;
    nombre: string;
begin
    assign(txt, 'casos.txt');
    reset(txt);
    writeln('Ingrese un nombre para el archivo maestro');
    readln(nombre);
    assign(mae, nombre);
    rewrite(mae);
    while(not eof(txt)) do
        begin
            with infoMae do
                begin
                    readln(txt, localidad, cepa, cantAct, cantNue, cantRecu, cantFalle, nombrecepa);
                    readln(txt, nombrelocalidad);
                    write(mae, infoMae);
                end;
        end;
    writeln('Archivo binario maestro creado');
    close(txt);
    close(mae);
end;
var
    vecDet: vecDetalles;
    mae: maestro;
begin
    crearDetalles(vecDet);
    crearMaestro(mae);
    actualizarMaestro(mae, vecDet);
    imprimirMaestro(mae);
end.
