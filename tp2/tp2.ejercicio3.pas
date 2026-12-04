{ A partir de información sobre la alfabetización en la Argentina, se desea actualizar un archivo maestro
que contiene los siguientes datos: nombre de la provincia, cantidad de personas alfabetizadas y total de
encuestados.
Para ello, se dispone de dos archivos detalle, provenientes de distintas agencias de censo. Cada uno de
estos archivos contiene: nombre de la provincia, código de localidad, cantidad de personas alfabetizadas
y cantidad de encuestados.
Se solicita desarrollar los módulos necesarios para actualizar el archivo maestro a partir de la
información contenida en ambos archivos detalle.
Nota: Todos los archivos están ordenados por nombre de provincia. En los archivos detalle pueden
existir cero, uno o más registros por cada provincia.}
program tp2ej3;
const valoralto='zzzz';
type
	datoalfa = record
		nombrep: string[20];
		cantalf: integer;
		totenc: integer;
	end;
	
	datoagencia = record
		nombrep: string[20];
		codloc: integer;
		cantalf:integer;
		cantenc: integer;
	end;
	
	maestro = file of datoalfa;
	detalle = file of datoagencia;

procedure leer(var mae:maestro; var regm:datoalfa);
begin
	if(not eof(mae))then
		read(mae,regm)
	else
		regm.nombrep := valoralto;
end;

procedure leerdet(var det:detalle;var regd: datoagencia);
begin
	if(not eof(det))then
		read(det,regd)
	else
		regd.nombrep := valoralto;
end;

procedure minimo(var r1,r2,min: datoagencia; var det1,det2: detalle );
begin
	if(r1.nombrep <= r2.nombrep) then
	begin
		min:= r1;
		leerdet(det1,r1);
	end
	else
	begin
		min:= r2;
		leerdet(det2,r2);
	end;
end;

var
	mae: maestro;
	regm: datoalfa;
	det1: detalle;
	det2: detalle;
	regd1,regd2, min: datoagencia;
begin
	assign(mae,'maestro'); assign(det1,'detalle1'); assign(det2,'detalle2');
	reset(mae); reset(det1); reset(det2);
	leer(det1,regd1); leer(det2,regd2); 
	minimo(regd1,regd2,min,det1,det2);
	
	while(min.cod<> valoralto) do
	begin
		leer(mae,regm);
		while(regm.nombrep<>min.nombrep) do
			read(mae,regm);
		while(regm.nombrep = min.nombrep) do
		begin
			regm.totenc:= regm.totenc + min.cantenc;
			regm.cantalf := regm.cantalf + min.cantalf;
			minimo(regd1,regd2,min,det1,det2);
		end;
		seek(mae,filepos(mae)-1);
		write(mae,regm);
	end;
	close(mae); close(det1); close(det2);
end.
