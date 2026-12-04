{7.​ Realizar un programa que permita:
a)​ Crear un archivo binario a partir de la información almacenada en un archivo de texto. El
nombre del archivo de texto es: “novelas.txt”. La información en el archivo de texto
consiste en: código de novela, nombre, género y precio de diferentes novelas argentinas.
Los datos de cada novela se almacenan en dos líneas en el archivo de texto. La primera
línea contendrá la siguiente información: código novela, precio y género, y la segunda
línea almacenará el nombre de la novela.
b)​ Abrir el archivo binario y permitir la actualización del mismo. Se debe poder agregar una
novela y modificar una existente. Las búsquedas se realizan por código de novela.
NOTA: El nombre del archivo binario es proporcionado por el usuario desde el teclado.
IMPORTANTE: Se recomienda implementar los ejercicios prácticos en Dev-Pascal. El ejecutable puede
descargarse desde la plataforma Moodle.}
program ejercicio7;
const valoralto = 9999;
type
	novela= record
		codigo:integer;
		nombre: string;
		genero:string;
		precio: real;
	end;
	archivo_novelas= file of novela;

procedure leerDesdeTexto(var arch:Text; var n:novela);
begin
	if(not eof(arch)) then
	begin
		readln(arch, n.codigo, n.precio, n.genero);
		readln(arch, n.nombre);
	end
	else
		n.codigo:= valoralto;
end;
procedure leer(var arch: archivo_novelas; var n: novela);
begin
	if(not eof(arch)) then
	begin
		read(arch, n);
	end
	else
		n.codigo:= valoralto;
end;
procedure listarTodo(var arch: archivo_novelas);
var
    n: novela;
begin
    reset(arch); 
    writeln('--- Listado de Novelas en el Binario ---');
    leer(arch, n);
    while (n.codigo<>valoralto) do
    begin
        writeln('Cod: ', n.codigo, ' | Nombre: ', n.nombre, ' | Precio: ', n.precio:0:2);
        leer(arch, n);
    end;
    close(arch); 
    writeln('Presione Enter para continuar...');
    readln;
end;
procedure crearDesdeTexto(var arch: archivo_novelas; var carga:text);
var
	n:novela;
begin
	rewrite(arch);
	reset(carga);
	
	leerDesdeTexto(carga,n);
	while(n.codigo<>valoralto) do
	begin
		write(arch,n);
		leerDesdeTexto(carga,n);
	end;
	close(arch);
	close(carga);
	writeln('Archivo binario creado con exito');
end;

procedure agregarNovela(var arch: archivo_novelas);
var
	n:novela;
begin
	reset(arch);
	seek(arch,fileSize(arch));
	writeln('--- Datos de la nueva novela ---');
    write('Codigo: '); readln(n.codigo);
    write('Nombre: '); readln(n.nombre);
    write('Genero: '); readln(n.genero);
    write('Precio: '); readln(n.precio);
    
    write(arch, n);
    close(arch);
	
end;
procedure modificarNovela(var arch:archivo_novelas);
var
	n:novela;
	cod_buscado:integer;
	encontre:boolean;
begin
	reset(arch);
	write('Ingrese el codigo de la novela a modificar: ');
    readln(cod_buscado);
    
    encontre:=false;
    read(arch,n);
    while (n.codigo<>valoralto) and (not encontre) do
    begin
		if(n.codigo = cod_buscado)then
		begin
			encontre:= true;
			writeln('Modificando: ',n.nombre);
			write('Nuevo Precio: '); readln(n.precio);
            write('Nuevo Genero: '); readln(n.genero);
            seek(arch,filePos(arch)-1);
            write(arch,n);
		end;
    end;
    if(not encontre) then writeln('Novela no encontrada');
    close(arch);
end;
var
    archivo_logico: archivo_novelas;
    opc: integer;
    nom_bin: string;
	carga: Text;
begin
    opc := -1;
    
    while (opc <> 0) do
    begin
        writeln;
        writeln('--- MENU DE NOVELAS ---');
        writeln('1. Crear binario desde texto');
        writeln('2. Agregar una novela');
        writeln('3. Modificar una novela');
        writeln('4. Listar todas las novelas');
        writeln('0. Salir');
        write('Opcion: '); 
        readln(opc);

        case opc of
            1: begin
            writeln('Ingrese el nombre para el archivo binario');
			readln(nom_bin);
			assign(carga,'novelas.txt');
			assign(archivo_logico,nom_bin);
	
            crearDesdeTexto(archivo_logico,carga);
            end;
            2: begin
                agregarNovela(archivo_logico);
            end;
            
            3: begin
                modificarNovela(archivo_logico);
            end;

            4: begin

                listarTodo(archivo_logico);
            end;

            0: writeln('Saliendo del programa...');
            
        else
            writeln('Opcion no valida, intente de nuevo.');
        end; 
        
    end; 
end.
