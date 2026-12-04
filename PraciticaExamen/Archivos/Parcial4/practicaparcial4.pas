program practicaparcial4;
const
	valoralto = 9999;
type
	
	
	venta = record
		codSuc: integer;
		idAutor: integer;
		isbn: integer;
		idEj: integer;
	end;
	
	maestro = file of venta;
	
	
procedure leer (var arch: maestro; var data: venta);
begin
	if(not eof(arch)) then
		read(arch, data)
	else
		data.codSuc := valoralto;
end;

procedure crearArchivo(var mae: maestro);
var
	txt: text;
	data: venta;
begin
	assign(txt,'archivo.txt');
	reset(txt);
	assign(mae,'ArchivoMaestro.dat');
	rewrite(mae);
	while(not eof(txt)) do
	begin
		with data do
			begin
				readln(txt, codSuc,idAutor,isbn,idEj);
				write(mae,data);
			end;
	end;
	close(txt);
	close(mae);
end;

procedure totalizar(var mae: maestro; nombre: string; var txt: text);
var
	cantAutor,autorActual,cantSuc, sucActual, cantTotal,isbnActual,cantISBN: integer;
	regM: venta;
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
		cantSuc:=0;
		while(regM.codSuc = sucActual) do
		begin
			autorActual:= regM.idAutor;
			writeln(txt,'Identificacion de autor: ', regM.idAutor);
			cantAutor:=0;
			while(regM.codSuc = sucActual) and (regM.idAutor = autorActual) do
			begin
				isbnActual:= regM.isbn;
				cantISBN:=0;
				while(regM.codSuc = sucActual) and (regM.idAutor = autorActual) and(regM.isbn = isbnActual) do
				begin
					cantISBN := cantISBN + 1;
					leer(mae,regM);
				end;
				writeln(txt,'ISBN: ', isbnActual, '. Total de ejemplares vendidos del libro: ', cantISBN);
				cantAutor:= cantAutor+cantISBN;
			end;
			writeln(txt,'Total de ejemplares vendidos del autor: ', cantAutor);
			cantSuc:= cantSuc + cantAutor;
		end;
		writeln(txt,'Total de ejemplares vendidos de la sucursal: ', cantSuc);
		cantTotal:= cantTotal + cantSuc;
	end;
	writeln(txt,'TOTAL GENERAL DE EJEMPLARES VENDIDOS EN LA CADENA: ',cantTotal);
	close(mae);
	close(txt);
end;


var
	mae: maestro;
	txt: text;
	nombre: string;
begin
	crearArchivo(mae);
	writeln('Ingrese un nombre de texto');
	readln(nombre);
	totalizar(mae,nombre,txt);
end.
