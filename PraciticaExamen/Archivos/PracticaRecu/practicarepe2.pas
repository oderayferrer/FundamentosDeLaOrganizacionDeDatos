program parcial;

type
	profesional = record
		dni: integer;
		nombre: String;
		apellido: String;
		sueldo: real;
	end;
	tArchivo = file of profesional;

procedure crear(var arch: tArchivo; var info: TEXT);
var
	regM: profesional;	
begin
	reset(info);
	rewrite(arch);
	regM.dni:= 0;
	regM.nombre:= 'registro cabecera';
	regM.apellido:=' ';
	regM.sueldo:= 0;
	write(arch,regM);
	while(not eof(info))do
	begin
		readln(info, regM.dni, regM.nombre);
		readln(info, regM.sueldo, regM.apellido);
		writeln(arch, regM);
	end;
	close(info);
	close(arch);
end;

function existeProfesional(var arch: tArchivo; dni: integer): boolean;
var
	ok: boolean;
	regM: profesional;
begin
	ok:= false;
	reset(arch);
	while(not eof(arch)) and (not ok) do
	begin
		read(arch,regM);
		if(regM.dni = dni) then
			ok:= true;
	end;
	close(arch);
	existeProfesional:= ok;
end;
procedure agregar(var arch: tArchivo; p:profesional);
var
	cabecera: profesional;
begin
	if(not existeProfesional(arch,p.dni))then
	begin
		reset(arch);
		read(arch,cabecera);
		if(cabecera.dni = 0) then
		begin
			seek(arch,filesize(arch));
			write(arch,p);
		end
		else
		begin
			seek(arch, cabecera.dni * -1);
			read(arch,cabecera);
			seek(arch,filepos(arch)-1);
			write(arch,p);
			seek(arch,0);
			write(arch,cabecera);
		end;
		close(arch);
	end
	else
		writeln('El profesional que desea agregar ya existe');
end;

procedure eliminar(var arch:tArchivo; dni:integer; var bajas: text);
var
	p,cabecera: profesional;
begin
	if(existeProfesional(arch,dni)then
	begin
		reset(arch);
		reset(bajas);//asumo que el rewrite esta en el programa principal
		read(arch,cabecera);
		read(arch,p);
		while(p.dni <> dni) do
			read(arch,p);
		seek(arch,filepos(arch)-1);
		write(arch,cabecera);
		cabecera.dni:= (filepos(arch)-1) * -1;
		seek(arch,0);
		write(arch,cabecera);
		seek(bajas,filesize(bajas));
		write(txt,p.dni,p.sueldo,p.nombre);
		write(txt,p.apellido);
		close(arch);
		close(bajas);
	end
	else
		writeln('El profesional que desea eliminar no existe');
end;
