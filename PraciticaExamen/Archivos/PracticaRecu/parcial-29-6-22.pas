program examen;
type
	infoArch = record
		nombre: string[20];
		descripcion: string[50];
		cantHabitantes : integer;
		extension: integer;
		anio: integer;
	end;
	
	
	tArchivo = file of infoArch;

procedure leerMunicipio(var m: infoArch);
begin
	writeln('Ingrese nombre del municipio: ');
	readln(m.nombre);
	writeln('Ingrese descripcion: ');
	readln(m.descripcion);
	writeln('Ingrese cantidad de habitantes: ');
	readln(m.cantHabitantes);
	writeln('Ingrese extension en metros cuadrados: ');
	readln(m.extension);
	writeln('Ingrese anio de creacion: ');
	readln(m.anio);
end;

procedure existeMunicipio(var a: tArchivo; nombre: string);
var
	ok: boolean;
	info: infoArch;
begin
	reset(a);
	ok:= false;
	while(not eof(a)) and (not ok) do
	begin
		read(a,info);
		if(info.nombre = nombre) then
			ok:= true;
	end;
	close(a);
	existeMunicipio:= ok;
end;

procedure altaMunicipio(var a:tArchivo);
var
	info,cabecera: infoArch;
begin
	leerMunicipio(info);
	if(not existeMunicipio(a,info.nombre)then
	begin
		reset(a);
		read(a,cabecera);
		read(a,info);
		if(cabecera.cantHabitantes = 0) then
		begin
			seek(a,filesize(a));
			write(a,info);
		end
		else
		begin
			seek(a, cabecera.cantHabitantes * -1);
			read(a,cabecera);
			seek(a,filepos(a)-1);
			write(a,info);
			seek(a,0);
			write(a,cabecera);
		end;
		close(a);
	end
	else
		writeln('El municipio que quieres agregar ya existe');
end;

procedure bajaMunicipio( var a: tArchivo );
var
	nombre: string;
	info,cabecera: infoArch;
begin
	writeln('Ingrese nombre del municipio a borrar: ');
	readln(nombre);
	if(existeMunicipio(a,nombre) then
	begin
		reset(a);
		read(a,cabecera);
		read(a,info);
		while(info.nombre <> nombre) do
			read(a,info);
		seek(a, filepos(a)-1);
		write(a,cabecera);
		cabecera.cantHabitantes:= (filePos(a)-1)* -1;
		seek(a,0);
		write(a,cabecera);
		close(a);
	end
	else
		writeln('El municipio no existe');
end;







