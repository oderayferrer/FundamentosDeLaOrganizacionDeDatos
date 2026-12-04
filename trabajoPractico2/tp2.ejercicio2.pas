{ El encargado de ventas de un negocio de productos de limpieza desea administrar el stock de los productos
que comercializa. Para ello, dispone de un archivo maestro en el que se registran todos los productos.
De cada producto se almacena la siguiente información: código de producto, nombre comercial, precio de venta,
stock actual y stock mínimo.
Diariamente se genera un archivo detalle donde se registran todas las ventas realizadas. De cada venta se
almacena: código de producto y cantidad de unidades vendidas.
Se solicita desarrollar un programa que permita:
a) Actualizar el archivo maestro a partir del archivo detalle, teniendo en cuenta que:
●​ Ambos archivos están ordenados por código de producto.
●​ Cada registro del archivo maestro puede ser actualizado por cero, uno o más registros del archivo
detalle.
●​ El archivo detalle sólo contiene registros cuyos códigos existen en el archivo maestro.}
program tp2ej2;
const 
	valoralto = '9999';
type
	producto= record
		codigo: string[4];
		nombre: string;
		precio: real;
		stockdisp: integer;
		stockmin: integer;
	end;
	
	venta = record
		codigo:string[4];
		cantv: integer;
	end;
	maestro = file of producto;
	detalle = file of venta;
	
procedure leer(var mae:maestro; var regm:producto);
begin
	if(not eof(mae))then
		read(mae,regm)
	else
		regm.codigo := valoralto;
end;

procedure leerdet(var det:detalle;var regd: venta);
begin
	if(noteof(det))then
		read(det,regd);
	else
		regd.codigo := valoralto;
end;

procedure actualizar(var mae: maestro; var det: detalle);
var
	stockvendido: integer;
	regm: producto;
	regd: venta;
	codAct: string[4];
begin
	reset(mae);
	reset(det);
	leerdet(det,regd);
	leer(mae,regm);
	
	while(regd.codigo<>valoralto)do
	begin
		while(regm.codigo<>regd.codigo)do
			leer(mae,regm);
		codAct:= regd.codigo;
		stockvendido:= 0;
		while(regd.codigo = codAct) do 
		begin
			stockvendido:= stockvendido+regd.cantv;
			leerdet(det,regd);
		end;
		regm.stockdisp:= regm.stockdisp - stockvendido;
		seek(mae, filepos(mae)-1);
		write(mae,regm);
	end;
	close(mae);
	close(det);
end;
	
{b) Generar un archivo de texto llamado “stock_minimo.txt” que contenga aquellos productos cuyo 
stock actual se encuentre por debajo del stock mínimo permitido.}
procedure crearStockMinimo(var mae:maestro; var stockm:text);
var
	p: producto;
begin
	rewrite(stockm);
	reset(mae);
	leer(mae,p);
	while(p.codigo<>valoralto)do
	begin
		if(p.stockdisp < p.stockmin) then
			write(stockm,p.codigo,' ',p.nombre,' ',p.stockdisp,' ',p.precio:0:2);
		leer(mae,p);
	end;
	close(mae);
	close(stockm);
end;
var
	mae: maestro;
	det: detalle;
	regm:producto;
	regd:venta;
	stockm:text;
begin
	assign(mae,'maestro');
	assign(det,'detalle');
	actualizar(mae,det);
	assign(stockm,'stock_minimo.txt');
	crearStockMinimo(mae,stockm);
end.
