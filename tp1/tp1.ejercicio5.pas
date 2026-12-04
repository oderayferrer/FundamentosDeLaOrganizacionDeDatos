{5.​ Realizar un programa para una tienda de celulares, que presente un menú con opciones para:
a.​ Crear un archivo de registros no ordenados de celulares y cargarlo con datos ingresados
desde un archivo de texto denominado “celulares.txt”. Los registros correspondientes a
los celulares deben contener: código de celular, nombre, descripción, marca, precio,
stock mínimo y stock disponible. El formato del archivo de texto de carga se especifica en
la NOTA 2 ubicada al final del ejercicio.
b.​ Listar en pantalla los datos de aquellos celulares que tengan un stock menor al stock
mínimo.
c.​ Listar en pantalla los celulares del archivo cuya descripción contenga una cadena de
caracteres proporcionada por el usuario.
d.​ Exportar el archivo binario creado en el inciso a) a un archivo de texto denominado
“celulares.txt” con todos los celulares del mismo. El archivo de texto generado podría ser
utilizado en un futuro como archivo de carga (ver inciso a), por lo que debería respetar el
formato dado para este tipo de archivos en la NOTA 2.
NOTA 1: El nombre del archivo binario de celulares debe ser proporcionado por el usuario.
NOTA 2: El archivo de carga debe editarse de manera que cada celular se especifique en tres
líneas consecutivas. En la primera se especifica: código de celular, el precio y marca, en la
segunda el stock disponible, stock mínimo y la descripción y en la tercera nombre en ese orden.
Cada celular se carga leyendo tres líneas del archivo “celulares.txt”.
Ejemplo de Archivo
101 250000 Samsung
15 5 Galaxy A15 128GB
Galaxy A15
102 320000 Motorola
3 6 Moto G84 256GB color azul
Moto G84
104 950000 Apple
2 4 iPhone 15 256GB negro
iPhone 15}
program ejercicio5;
const valoralto = 9999;
type
	celular=record
		codigo:integer;
		nombre: string;
		descripcion: string;
		marca: string;
		precio: real;
		stockmin: integer;
		stockdisp: integer;
	end;
	 
	
	archivo_celulares = file of celular;


procedure leer(var arch: archivo_celulares; var c:celular);
begin
	if(not eof(arch)) then
		read(arch,c)
	else
		c.codigo:=valoralto;
end;
procedure leerDesdeTexto(var arch: Text; var c: celular);
begin
	if(not eof(arch)) then
	begin
		readln(arch, c.codigo, c.precio, c.marca);
        
        readln(arch, c.stockdisp, c.stockmin, c.descripcion);

        readln(arch, c.nombre);
	end
	else
		c.codigo:= valoralto;
end;

procedure crearDesdeTexto(var arch:archivo_celulares);
var
	c:celular;
	carga: Text;
	nom_bin: string;
begin
	writeln('Ingrese el nombre del archivo a crear');
	readln(nom_bin);
	assign(arch,nom_bin);
	assign(carga,'celulares.txt');
	
	rewrite(arch);
	reset(carga);
	
	leerDesdeTexto(carga,c);
	while(c.codigo <> valoralto) do
	begin
		write(arch,c);
		leerDesdeTexto(carga,c);
	end;
	close(arch);
	close(carga);
	writeln('Archivo binario creado exitosamente.');
end;

{Listar en pantalla los datos de aquellos celulares que tengan un stock menor al stock
mínimo.}

procedure listarBajoStock(var arch:archivo_celulares);
var
	c:celular;
begin
	reset(arch);
	
	writeln('--- Celulares con stock menor al minimo ---');
	leer(arch, c);
	while(c.codigo <> valoralto) do
	begin
		if(c.stockdisp < c.stockmin) then
		begin
			writeln('Codigo: ', c.codigo);
            writeln('Nombre: ', c.nombre);
            writeln('Marca: ', c.marca);
            writeln('Stock Actual: ', c.stockDisp, ' (Minimo: ', c.stockMin, ')');
            writeln('---------------------------');
       end;
		read(arch,c);
	end;
	close(arch);
end;

function contieneCadena(descripcion,buscar: string):boolean;
var
	i,j:integer;
	encontre:boolean;
begin
	encontre:= false;
	i:=1;
	while((i<=length(descripcion) - length(buscar) +1)) and (not encontre) do
	begin
		j:= 1;
		while((j<= length(buscar)) and (descripcion[i+j -1] = buscar[j])) do
		begin
			j:= j+1;
		end;
		if(j>length(buscar)) then encontre:= true;
	end;	
	contieneCadena:= encontre;
end;	

procedure buscarDescripcion(var arch:archivo_celulares);
var
	c: celular;
	frase: string;
begin
	writeln('Ingrese la descripcion que busca');
	readln(frase);
	
	reset(arch);
	leer(arch,c);
	while(c.codigo<>valoralto)do
	begin
		if(contieneCadena(c.descripcion,frase))then
		begin
			writeln('Codigo: ', c.codigo, ' | Nombre: ', c.nombre);
            writeln('Marca: ', c.marca,  ' | Descripcion: ', c.descripcion);
            writeln('------------------------------------------');
		end;
		leer(arch,c);
	end;
end;

procedure exportarATexto(var arch: archivo_celulares);
 var
	c: celular;
	txt: Text;
 begin
	assign(txt,'celulares.txt');
	rewrite(txt);
	reset(arch);
	
	leer(arch,c);
	while(c.codigo<> valoralto) do
	begin
		writeln(txt, c.codigo, ' ', c.precio:0:2, ' ', c.marca);
		writeln(txt, c.stockDisp, ' ', c.stockMin, ' ', c.descripcion);
		writeln(txt, c.nombre);
		leer(arch,c);
	end;
	close(txt);
	close(arch);
	writeln('Archivo de texto exportado con exito');
 end;
 
 var
    opc: integer;
    archivo_logico: archivo_celulares;
begin
    repeat
        writeln('--- TIENDA DE CELULARES ---');
        writeln('1. Crear binario desde celulares.txt');
        writeln('2. Listar bajo stock');
        writeln('3. Buscar por descripcion');
        writeln('4. Exportar binario a texto');
        writeln('0. Salir');
        write('Opcion: '); readln(opc);
        
        case opc of
            1: crearDesdeTexto(archivo_logico);
            2: listarBajoStock(archivo_logico);
            3: buscarDescripcion(archivo_logico);
            4: exportarATexto(archivo_logico);
        end;
    until opc = 0;
end.

