{6.​ Agregar al menú del programa del ejercicio 5, opciones para:
a.​ Añadir uno o más celulares al final del archivo con sus datos ingresados por teclado.
b.​ Modificar el stock de un celular dado.
c.​ Exportar el contenido del archivo binario a un archivo de texto denominado: ”SinStock.txt”,
con aquellos celulares que tengan stock 0.
NOTA: Las búsquedas deben realizarse por nombre de celular.}


program ejercicio6;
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
 
 
procedure exportarSinStock(var arch:archivo_celulares);
var
	c:celular;
	txt: text;
begin
	reset(arch);
	assign(txt,'SinStock.txt');
	rewrite(txt);
	leer(arch,c);
	while(c.codigo<>valoralto) do
	begin
		if(c.stockdisp =0)then
		begin
            writeln(txt, c.codigo, ' ', c.precio:0:2, ' ', c.marca);
            writeln(txt, c.stockDisp, ' ', c.stockMin, ' ', c.descripcion);
            writeln(txt, c.nombre);
        end;
	close(arch); 
    close(txt); 
    writeln('Archivo SinStock.txt generado correctamente.');
	end;
end;

procedure agregarCelulares(var arch:archivo_celulares);
var
	c:celular;

begin
	reset(arch);
	seek(arch,filesize(arch));
	
	writeln('Ingrese los datos del nuevo celular (codigo 0 para finalizar):');
    write('Codigo: '); readln(c.codigo);
    while (c.codigo <> 0) do begin
        write('Nombre: '); readln(c.nombre);
        write('Descripcion: '); readln(c.descripcion);
        write('Marca: '); readln(c.marca);
        write('Precio: '); readln(c.precio);
        write('Stock Minimo: '); readln(c.stockmin);
        write('Stock Disponible: '); readln(c.stockdisp);
        
        write(arch, c); 
        
        write('Codigo: '); readln(c.codigo);
    end;
    close(arch);
end;

procedure modificarStock(var arch:archivo_celulares);
var
	c:celular;
	nombre: string;
	nuevo_stock:integer;
	encontrado: boolean;
begin
	reset(arch);
	writeln('Ingrese el NOMBRE del celular a modificar: ');
	readln(nombre);
	encontrado:= false;
	read(arch,c);
	while(c.codigo<>valoralto) and (not encontrado)do
	begin
		if(c.nombre = nombre) then
		begin
			writeln('Ingrese nuevo stock disponible para el celular ',c.nombre);
			readln(nuevo_stock);
			c.stockdisp := nuevo_stock;
			encontrado:=true;
			seek(arch, filePos(arch)-1);
			write(arch,c);
		end;
	end;
	if(encontrado) then writeln('Stock actualizado')
	else writeln('Celular no encontrado');
	close(arch);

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

