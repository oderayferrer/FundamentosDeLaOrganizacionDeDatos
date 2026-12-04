program parcial4;
const
	valoralto= 9999;
type
	tVenta = record
		codSuc: integer;
		idAutor: integer;
		isbn: integer;
		idEj: integer;
	end;
	
	tArchVentas = file of tVenta;

procedure leer(var arch: tArchVentas; var v: tVenta);
begin
	if(not eof(arch)) then
		read(arch,v)
	else
	begin
		v.codSuc:= valoralto;
		v.idAutor:= valoralto;
		v.isbn:= valoralto;
	end;
end;

procedure crearArchivo(var arch: tArchVentas);
var
	reg: tVenta;
	txt: text;
begin
	assign(txt, 'archivo.txt');
	reset(txt);
	assign(arch,'Archivo');
	rewrite(arch);
	while(not eof(txt)) do
	begin
		with reg do
		begin
			readln(txt, codSuc,idAutor,isbn,idEj);
			write(arch,reg);
		end;
	end;
	close(txt);
	close(arch);
end;

procedure totalizar (var mae: tArchVentas; var txt: text; nombre: string);
var
	regM: tVenta;
	autorActual,isbnActual,sucActual,cantAutor,cantISBN, cantSuc,cantTotal: integer;
begin
	assign(txt,nombre);
	rewrite(txt);
	reset(mae);
	leer(mae,regM);
	cantTotal:= 0;
	while(regM.codSuc <> valoralto) do
	begin
		writeln(txt,'Codigo de sucursal: ', regM.codSuc);
		sucActual:= regM.codSuc;
		cantSuc:= 0;
		while(regM.codSuc = sucActual) do
		begin
			writeln(txt,'Identificacion de Autor: ', regM.idAutor);
			autorActual:= regM.idAutor;
			cantAutor:= 0;
			while(regM.idAutor = autorActual) do
			begin
				isbnActual:= regM.isbn;
				cantISBN:=0;
				while(regM.codSuc = sucActual) and ( regM.idAutor = autorActual) and (regM.isbn = isbnActual) do
				begin
					cantISBN := cantISBN + 1;
					leer(mae,regM);
				end;
				writeln(txt,' ISBN: ', isbnActual, ' Total de ejemplares vendidos del libro: ', cantISBN);
				
				cantAutor:= cantAutor + cantISBN;
			end;
			writeln(txt,'Total de ejemplares vendidos del autor ', cantAutor);
			
			cantSuc:= cantSuc + cantAutor;
		end;
		
		writeln(txt,'Total de ejemplares vendidos en la sucursal: ', cantSuc);
		cantTotal:= cantTotal + cantSuc;
	end;
	writeln(txt,'Total de ejemplares vendidos en la cadena: ', cantTotal);
	close(mae);
	close(txt);
end;


var
	mae: tArchVentas;
	txt: text;
	nombre: string;
begin
	crearArchivo(mae);
	writeln('Ingrese un nombre de texto');
	readln(nombre);
	totalizar(mae,txt,nombre);
	writeln('Oprima enter para salir');
	readln;
end.
