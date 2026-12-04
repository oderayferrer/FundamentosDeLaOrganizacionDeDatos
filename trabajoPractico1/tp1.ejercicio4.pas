{4.​ Agregar al menú del programa del ejercicio 3, opciones para:
a.​ Añadir uno o más empleados al final del archivo con sus datos ingresados por teclado.
Tener en cuenta que no se debe agregar al archivo un empleado con un número de
empleado ya registrado (control de unicidad).
b.​ Modificar la edad de un empleado dado.
c.​ Exportar el contenido del archivo a un archivo de texto llamado “todos_empleados.txt”.
d.​ Exportar a un archivo de texto llamado “faltaDNIEmpleado.txt”, los empleados que no
tengan cargado el DNI (DNI en 0).
NOTA: Las búsquedas deben realizarse por número de empleado.}
{ Realizar un programa que presente un menú con opciones para:
a.​ Crear un archivo binario de registros no ordenados de empleados y completarlo con
datos ingresados desde teclado. De cada empleado se registra: número de empleado,
apellido, nombre, edad y DNI. Algunos empleados pueden ingresan el DNI con valor 0, lo
que significa que al momento de la carga puede no tenerlo. La carga finaliza cuando se
ingresa el String ‘fin’ como apellido.
b.​ Abrir el archivo anteriormente generado y
i.​
 Listar en pantalla los datos de empleados que tengan un nombre o apellido
determinado, el cual se proporciona desde el teclado.
ii.​
 Listar en pantalla los empleados de a uno por línea.
iii.​
 Listar en pantalla los empleados mayores de 70 años, próximos a jubilarse.
NOTA: El nombre del archivo a crear o utilizar debe ser proporcionado por el usuario.}

program ejercicio3;
const valoralto = 9999;
type
	empleado= record
		codigo: integer;
		apellido: string;
		nombre: string;
		edad: integer;
		dni: integer;
	end;
	
	archivo_empleados = file of empleado;

procedure leerEmpleado(var e: empleado);
begin
    write('Ingrese apellido (o "fin" para terminar): ');
    readln(e.apellido);
    if (e.apellido <> 'fin') then
    begin
        write('Ingrese nombre: '); readln(e.nombre);
        write('Ingrese codigo de empleado: '); readln(e.codigo);
        write('Ingrese edad: '); readln(e.edad);
        write('Ingrese DNI (0 si no tiene): '); readln(e.dni);
    end;
end;

procedure leer(var arch: archivo_empleados; var e:empleado);
begin
	if(not eof(arch)) then
	begin
		read(arch,e);
	end
	else
		e.codigo:=valoralto;

end;
procedure crearArchivo(var arch: archivo_empleados);
var
    e: empleado;
    nombre_fisico: string;
begin
    write('Ingrese el nombre del archivo a crear: ');
    readln(nombre_fisico);
    assign(arch, nombre_fisico);
    rewrite(arch); 
    
    leerEmpleado(e);
    while (e.apellido <> 'fin') do 
    begin
        write(arch, e); 
        writeln('--- Proximo empleado ---');
        leerEmpleado(e);
    end;
    
    close(arch); 
    writeln('Archivo creado con exito.');
end;

procedure abrirYListar(var arch: archivo_empleados);
var
	e:empleado;
	buscar:string;
	opcion:integer;
begin
	reset(arch);
	
	writeln('Menu del listado: ');
	writeln('1. Buscar por nombre o apellido ');
	writeln('2. Listar todos (uno por linea) ');
	writeln('3. Listar mayores de 70 anios ');
	readln(opcion);
	
	if(opcion=1) then 
	begin
		writeln('Ingrese nombre o apellido a buscar');
		readln(buscar);
	end;
	leer(arch,e);
	while (e.codigo<>valoralto) do
	begin
		
		case opcion of
		1: if(e.nombre = buscar) or (e.apellido = buscar) then
			writeln('Cod: ', e.codigo, ' | ', e.apellido, ', ', e.nombre, ' | Edad: ', e.edad);
		2: writeln('Cod: ', e.codigo, ' | ', e.apellido, ', ', e.nombre, ' | Edad: ', e.edad, ' | DNI: ', e.dni);
		3: if (e.edad >= 70) then
                   writeln(e.apellido, ' ', e.nombre, ' esta proximo a jubilarse (', e.edad, ' anios)');
		end;
		leer(arch,e);
	end;
	close(arch);
end;
procedure agregarAlFinal(var arch: archivo_empleados);
var
	e,aux:empleado;
	existe:boolean;
begin
	
    reset(arch);
    
    leerEmpleado(e);
    while(e.apellido <> 'fin')do
    begin
		existe:= false;
		seek(arch,0);
		read(arch,aux);
		while((aux.codigo<>valoralto) and (not existe)) do
		begin
			if(aux.codigo = e.codigo)then
				existe:= true;
		end;
		if(not existe) then
		begin
			seek(arch,fileSize(arch));
			write(arch,e);
			writeln('Empleado agregado con exito');
		end
		else
			writeln('El numero de empleado ya existe, no se agrego');
		leerEmpleado(e);
    end;
    close(arch);
end;
procedure modificarEdad(var arch: archivo_empleados);
var
	e:empleado;
	cod_buscado, nueva_edad: integer;
	encontrado: boolean;
begin
	
    reset(arch);
    
    writeln('Ingrese el numero de empleado a buscar');
    readln(cod_buscado);
    
    encontrado:= false;
    read(arch,e);
    while (e.codigo<>valoralto) and (not encontrado) do
    begin
		if(e.codigo = cod_buscado) then
		begin
			encontrado:= true;
			writeln('Ingrese la nueva edad');
			readln(nueva_edad);
			e.edad:= nueva_edad;
			
			seek(arch, filePos(arch)-1);
			write(arch,e);
			read(arch,e);
		end;
		if(not encontrado) then writeln('Empleado no encontrado');
		close(arch);
    end;
end;
procedure exportarATexto(var arch: archivo_empleados; tipo: integer);
var
	e:empleado;
	carga: Text;
begin
	
	reset(arch);
	
	if(tipo=1)then
		assign(carga,'todos_empleados.txt')
	else
		assign(carga,'faltaDNIEmpleado.txt');
	
	rewrite(carga);
	read(arch,e);
	while e.codigo<>valoralto do
	begin
		
		if(tipo=1) then
			writeln(carga, e.codigo, ' ', e.apellido, ' ', e.nombre, ' ', e.edad, ' ', e.dni)
		else if(e.dni =0) then
			writeln(carga, e.codigo, ' ', e.apellido, ' ', e.nombre, ' ', e.edad, ' ', e.dni);
		read(arch,e);
	end;
	close(arch);
	close(carga);
	writeln('Exportacion finalizada');
end;
var
	opc:integer;
	archivo_logico: archivo_empleados;
begin
    repeat
        writeln('1. Crear Archivo | 2. Añadir Empleados | 3. Modificar Edad');
        writeln('4. Exportar Todos | 5. Exportar sin DNI | 0. Salir');
        readln(opc);
        if (opc = 1) then crearArchivo(archivo_logico)
        else if (opc = 2) then agregarAlFinal(archivo_logico)
        else if (opc = 3) then modificarEdad(archivo_logico)
        else if (opc = 4) then exportarATexto(archivo_logico, 1)
        else if (opc = 5) then exportarATexto(archivo_logico, 0);
    until opc = 0;
end.
	

