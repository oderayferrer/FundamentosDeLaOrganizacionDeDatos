program tema2;
type
	empleado = record
		dni: integer;
		nombre: string[20];
		apellido:string[20];
		edad: integer;
		domicilio: string[20];
		fechaDeNacimiento: string[30];
	end;
	
	archivo = file of empleado;
	
procedure leerEmpleado(var e: empleado);
begin
	writeln('Ingrese el dni del empleado');
    readln(e.dni);
    writeln('Ingrese el nombre del empleado');
    readln(e.nombre);
    writeln('Ingrese el apellido del empleado');
    readln(e.apellido);
    writeln('Ingrese la edad del empleado');
    readln(e.edad);
    writeln('Ingrese el domicilio del empleado');
    readln(e.domicilio);
    writeln('Ingrese la fecha de nacimiento del empleado');
    readln(e.fechaDeNacimiento);
end;

function existeEmpleado(var a: archivo; cod: integer): boolean;
var
	ok: boolean;
	e: empleado;
begin
	reset(a);
	ok:= false;
	while(not eof(a)) and (not ok) do
	begin
		read(a,e);
		if(e.dni = cod) then
			ok:= true;
	end;
	close(a);
	existeEmpleado:= ok;
end;

procedure agregarEmpleado(var a: archivo);
var
	e,cabecera: empleado;
begin	
	leerEmpleado(e);
	if(not existeEmpleado(a,e)) then
	begin
		reset(a);
		read(a,cabecera);
		if(cabecera.dni = 0) then
		begin
			seek(a,filesize(a));
			write(a,e);
		end
		else
		begin
			seek(a,cabecera.dni * -1);//si no es cero significa que ya borramos por lo que buscamos la posicion de nuestra cabecera actual
			read(a,cabecera); //leemos lo que contiene
			filepos(a,filepos(a)-1);// volvemos porque al leer avanzamos
			write(a,e);//escribimos el empleado que se agrego
			seek(a,0)// volvemos a la cabecera
			write(a,cabecera) //actualizamos la cabecera
		end;
		close(a);
	end
	else
		writeln('El empleado ingresado ya existe');
end;

procedure quitarEmpleado(var a: archivo);
var
	e,cabecera: empleado;
	dni: integer;
begin
	writeln('Ingrese el dni del empleado a eliminar');
	readln(dni);
	if(existeEmpleado(a,dni) then
	begin
		reset(a);
		read(a,cabecera);
		read(a,e);
		while(e.dni <> dni) do
			read(a,e);
		seek(a,filepos(a)-1);// si salimos del while es xq ya leimos el dni a eliminar asi que volvemos
		write(a,cabecera); //sobreescribimos con nuestra cabecera anterior lo que sera nuestra nueva cabecera
		cabecera.dni:= (filepos(a)-1) * -1; // el nuevo codigo de posicion de la nueva cabecera sera nuestra posicion anterior * -1
		seek(a,0);
		write(a,cabecera);
		close(a);
	end
	else
		writeln('El empleado con el dni ingresado no existe');
	
end;
