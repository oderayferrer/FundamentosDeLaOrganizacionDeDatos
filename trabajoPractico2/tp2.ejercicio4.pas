{Se cuenta con un archivo maestro de productos de una cadena de venta de alimentos congelados. De
cada producto se almacena la siguiente información: código de producto, nombre, descripción, stock
disponible, stock mínimo y precio.
Diariamente se recibe un archivo detalle por cada una de las 30 sucursales de la cadena. Cada archivo
detalle contiene: código de producto y cantidad vendida.
Se solicita desarrollar un procedimiento que reciba los 30 archivos detalle y actualice el stock del archivo
maestro.
Además, deberá generarse un archivo de texto que informe, para aquellos productos cuyo stock
disponible se encuentre por debajo del stock mínimo, los siguientes datos: nombre del producto,
descripción, stock disponible y precio.
Analizar alternativas para la generación de dicho informe: realizarlo en el mismo procedimiento de
actualización o en un procedimiento separado, indicando las ventajas y desventajas de cada opción.
Nota: Todos los archivos se encuentran ordenados por código de producto. En cada archivo detalle
puede haber cero, uno o más registros para un mismo producto.}
program ejercicio4;
const 
	valoralto ='9999';
	DF =30;
type
	subrango= 1..DF;
	producto = record
		cod: string[4];
		nombre: string[20];
		descripcion: string[20];
		stockdisp: integer;
		stockmin: integer;
		precio: real;
	end;
	
	archdet = record
		cod: string[4];
		cantv: integer;
	end;
	
	maestro = file of producto;
	detalle = file of archdet;
	
	vectordetalle = array [1..30] of detalle;
	vectorarch = array[1..30] of archdet;

procedure leer(var arch: maestro; var regm:producto);
begin
	if(not eof(arch)) then
	begin
		read(arch,regm);
	end
	else
		regm.cod:= valoralto;
end;

procedure leerdet(var arch: detalle; var regd: producto);
begin
	if(not eof(arch)) then
		read(arch,regd)
	else
		regd.cod:= valoralto;
end;

procedure minimo(var v: vectordetalle; var vecR:vectorarch; var min: archdet);
var
	i,pos: subrango;
begin
	min.cod:= valoralto;
	for i:= 1 to DF do
	begin
		if(v[i].cod < min.cod) then
		begin
			min:= vecReg[i];
			pos:=i;
		end;
	if(min.cod<>valoralto)then
		leer(v[pos], vecR[pos]);
	end;
end;

procedure reporte(var mae:maestro);
var
	p:producto;
	txt: text;
begin
	assign(txt,'reporte.txt');
	reset(mae);
	rewrite(txt);
	leer(mae,p);
	while(mae.cod<>valoralto) do
	begin
		if(p.stockdisp<p.stockmin) then
			writeln(txt, p.nombre, ' ', p.descripcion,' ',p.stockdisp,' ',p.precio:0:2);
	end;
	close(txt);
end;

procedure actualizarMaestro(var mae: maestro; var vec: vectordetalle);
var
	min: archdet;
	infoMae: producto;
	vecReg: vectorarch;
	i:subrango;
	aux,cant: integer;
begin
	reset(mae);
	for i:= 1 to DF do
	begin
		reset(vec[i]);
		leer(vec[i],vecReg[i]);
	end;
	minimo(vec,vecReg,min);
	while(min.cod<>valoralto)do
	begin
		aux:= min.cod;
		cant:=0;
		while(min.cod<>valoralto) and (min.cod=aux) do
		begin
			cant:= cant + min.cant;
			minimo(vec,vecReg,min);
		end;
		read(mae,infoMae);
		while(infoMae.cod<>aux) do
			read(mae,infoMae);
		seek(mae,filepos(mae)-1);
		infoMae.stockdisp:= infoMae.stockdisp - cant;
		write(mae,infoMae);
		reporte(mae);
	end;
	close(mae);
	for i:= 1 to DF do
		close(vec[i]);
end;

procedure crearMaestro(var mae:maestro);
var
	txt: text;
	p:producto;
	nombre: string;
begin
	assign(txt, 'productos.txt');
	reset(txt);
	writeln('Ingrese un nombre para el archivo maestro');
	readln(nombre);
	assign(mae,nombre);
	rewrite(mae);
	while(not eof(txt)) do
	begin
		readln(txt, p.codigo, p.stockDisp, p.stockMin, p.precio, p.nombre);
		readln(txt, p.descripcion);
		write(mae, p);
	end;
	writeln('Archivo binario maestro creado con exito');
	close(txt);
	close(mae);
end;

procedure crearUnSoloDetalle(var det: detalle);
var
    carga: text;
    nombre: string;
    p: infoDetalle;
begin
    writeln('Ingrese la ruta del detalle');
    readln(nombre);
    assign(carga, nombre);
    reset(carga);
    writeln('Ingrese un nombre para el archivo detalle');
    readln(nombre);
    assign(det, nombre);
    rewrite(det);
    while(not eof(carga)) do
        begin
            readln(p.carga, p.codigo, p.cant);
			write(det, p);
        end;
    writeln('Archivo binario detalle creado');
    close(det);
    close(carga);
end;

procedure crearDetalles(var vec: vecDetalles);
var
    i: subrango;
begin
    for i:= 1 to DF do
        crearUnSoloDetalle(vec[i]);
end;

var
	vec: vecdetalle;
	mae: maestro;
begin
	crearMaestro(mae);
    crearDetalles(vec);
    actualizarMaestro(mae, vec);
end;
