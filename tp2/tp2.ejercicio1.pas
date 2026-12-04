{Una empresa posee un archivo que contiene información sobre los ingresos percibidos por diferentes
empleados en concepto de comisión. De cada empleado se conoce: código de empleado, nombre y
monto de la comisión.
La información del archivo se encuentra ordenada por código de empleado, y cada empleado puede
aparecer más de una vez en el archivo de comisiones.
Se solicita realizar un procedimiento que reciba el archivo anteriormente descrito y lo compacte. Como
resultado, deberá generar un nuevo archivo en el cual cada empleado aparezca una única vez, con el
valor total acumulado de sus comisiones.
Nota: No se conoce a priori la cantidad de empleados. Además, el archivo debe ser recorrido una única
vez.}
program tp2ej1;
const valoralto=  9999;
type
	empleado = record
		codigo: integer;
		nombre: string;
		monto: real;
	end;
	
	
	
	archivo_empleados = file of empleado;

procedure leer(var arch: archivo_empleados; var e:empleado);
begin
	if(not eof(arch))then
		read(arch,e)
	else
		e.codigo:= valoralto;
end;
procedure leerEmpleado(var e: empleado);
begin
    write('Ingrese nombre (o "fin" para terminar): ');
    readln(e.nombre);
    if (e.nombre <> 'fin') then
    begin
        write('Ingrese codigo de empleado: '); readln(e.codigo);
        write('Ingrese Monto '); readln(e.monto);
    end;
end;
procedure crearArchivoOriginal(var arch: archivo_empleados);
var
    e: empleado;
begin
    rewrite(arch); 
    leerEmpleado(e);
    while (e.nombre <> 'fin') do 
    begin
        write(arch, e); 
        writeln('--- Proximo empleado ---');
        leerEmpleado(e);
    end;
    
    close(arch); 
    writeln('Archivo creado con exito.');
end;


procedure crearArchivo(var arch:archivo_empleados; var carga: archivo_empleados);
var
	e:empleado;
	actual:empleado;
begin
	rewrite(arch);
	reset(carga);
	leer(carga,e);
	while(e.codigo<>valoralto)do
	begin
		actual.monto:=0;
		actual.codigo:= e.codigo;
		actual.nombre:= e.nombre;
		while(e.codigo = actual.codigo) do
		begin
			actual.monto:= actual.monto + e.monto;
			leer(carga,e);
		end;
		write(arch,actual);
	end;
	close(arch);
	close(carga);
end;
procedure listarTodo(var arch: archivo_empleados);
var
	e:empleado;
begin
	reset(arch);
	leer(arch,e);
	while(e.codigo<>valoralto)do
	begin
		writeln('Codigo: ',e.codigo);
		
		writeln('Nombre: ', e.nombre);
		
		writeln('Monto: ',e.monto:0:2);
		
		writeln('--------------');
		leer(arch,e);
	end;
	close(arch);
end;

var
	archivo_logico,carga: archivo_empleados;
	nom_bin: string;
	opc: integer;
begin
	opc := -1;
    
    while (opc <> 0) do
    begin
        writeln;
        writeln('--- MENU DE Empleados ---');
        writeln('1. Crear binario original');
        writeln('2. Crear archivo compacto');
        writeln('3. Listar todos los empleados');
        writeln('0. Salir');
        write('Opcion: '); 
        readln(opc);
        
        case opc of
			1: begin
				writeln('Ingrese el nombre para el archivo binario');
				readln(nom_bin);
				assign(carga,nom_bin);
				crearArchivoOriginal(carga);
			end;
			2: begin
				writeln('Ingrese el nombre para el archivo binario');
				readln(nom_bin);
				assign(archivo_logico,nom_bin);
				crearArchivo(archivo_logico,carga);
			end;
			3: begin
				listarTodo(archivo_logico);
			end;
			0: writeln('Saliendo del programa...');
            
        else
            writeln('Opcion no valida, intente de nuevo.');
        end; 
	end;
end.

{opc crear primer arch 
nombre_fisico: string;
write('Ingrese el nombre del archivo a crear: ');
    readln(nombre_fisico);
    assign(arch, nombre_fisico);}
