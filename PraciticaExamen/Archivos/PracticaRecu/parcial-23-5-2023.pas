program examenclinica;

type
	profesional = record
		dni: integer;
		nombre: string;
		apellido:string;
		sueldo: real;
	end;
	tArchivo = file of profesional;

procedure crear(var arch: tArchivo; var info: text);
var
	data: profesional;
begin
	reset(arch);
	reset(info);
	//lo siguiente es para que nos quede la cabecera lista y luego no sobreescribamos un profesional al querer usar la cabecera
	data.dni:= 0;
	data.nombre:='cabecera';
	data.apellido:= ' ';
	data.sueldo:= 0;
	write(arch, data);
	while(not eof(info)) do
	begin
		readln(info, data.dni, data.sueldo, data.nombre);
		readln(info, data.apellido);
		writeln(arch,data);
	end;
	close(arch);
	close(info);
end;

function existeProfesional(var arch: tArchivo; dni: integer);
var
	ok: boolean;
	p: profesional;
begin
	ok:= false;
	reset(arch);
	while(not eof(arch)) and (not ok) do
	begin
		read(arch,p);
		if(p.dni = dni) then
			ok:= true;
	end;
	close(arch);
	existeProfesional:= ok;
end;

procedure agregar(var arch: tArchivo; p: profesional);
var
	cabecera: profesional;
begin
	if(not existeProfesional(arch,p.dni) then
		reset(arch);
		read(a,cabecera);
		if(cabecera.dni = 0) then
		begin
			seek(arch,filesize(arch));
			write(arch,p);
		end
		else
		begin
			seek(arch, cabecera.dni * -1); //voy al ultimo borrado
			read(arch,cabecera);//leo a donde apunta nuestro ultimo borrado para actualizar cabecera
			seek(arch,filepos(arch)-1);//vuelvo porque al leer avance
			write(arch,p); //escribo el nuevo profesional
			seek(arch,0);//me posiciono en la cabecera
			write(arch,cabecera);//escribo la nueva cabecera
		end;
		close(arch);
	end
	else
		writeln('El profesional ingresado ya existe ');
end;

procedure eliminar(var arch: tArchivo; dni: integer; var bajas: text);
var
	p,cabecera: profesional;
begin
	if(existeProfesional(arch,dni) then
	begin
		reset(arch);
		read(arch,cabecera);
		read(arch,p);
		while(p.dni <> dni) do
			read(arch,p);
		seek(arch,filepos(arch)-1);//cuando salgo del while es porque ya lo lei entonces debo volver uno hacia atras
		write(arch,cabecera);// apunto a mi anterior cabecera
		cabecera.dni:= (filepos(arch)-1)* -1); //la nueva cabecera va a tener la posicion anterior * -1 (que es nuestro indicador de borrado) ya que al leer para actualizar la cabecera avance
		seek(arch,0);//voy a la cabecera
		write(arch,cabecera);//escribo para actualizar cabecera
		write(bajas, p.dni, p.sueldo,p.nombre); //escribo en el archivo de bajas la baja
		write(bajas, p.apellido); // en dos por la restriccion del string
		close(arch);//cierro archivo
	end
	else
		writeln('El profesional que quieres eliminar no existe');
end;
