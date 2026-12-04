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
type
	empleado= record
		codigo: integer;
		apellido: string;
		nombre: string;
		edad: integer;
		dni: integer;
	end;
	
	archivo_empleados = file of empleado;

procedure leer(var arch:archivo_empleados; var e:empleados);
begin
	if(not eof(arch)) then
		read(arch,e)
	else
		e.codigo:= valoralto;
end;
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
	nombre_fisico,buscar:string;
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
	read(arch,e);
	while (e.codigo<>valoralto) do
	begin
		case opcion of
		1: if(e.nombre = buscar) or (e.apellido = buscar) then
			writeln('Cod: ', e.codigo, ' | ', e.apellido, ', ', e.nombre, ' | Edad: ', e.edad);
		2: writeln('Cod: ', e.codigo, ' | ', e.apellido, ', ', e.nombre, ' | Edad: ', e.edad, ' | DNI: ', e.dni);
		3: if (e.edad >= 70) then
                   writeln(e.apellido, ' ', e.nombre, ' esta proximo a jubilarse (', e.edad, ' anios)');
		read(arch,e);
		end;
	end;
	close(arch);
end;
var
	opc:integer;
	archivo_logico: archivo_empleados;
begin
	repeat
		writeln('--- MENU PRINCIPAL ---');
        writeln('1. Crear archivo de empleados');
        writeln('2. Abrir archivo y realizar listados');
        writeln('0. Salir');
        write('Seleccione una opcion: ');
        readln(opc);

        case opc of
            1: crearArchivo(archivo_logico);
            2: abrirYListar(archivo_logico);
        end;
    until opc = 0;
end.
	
