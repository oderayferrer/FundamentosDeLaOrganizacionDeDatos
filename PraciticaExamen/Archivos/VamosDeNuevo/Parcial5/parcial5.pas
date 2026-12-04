program parcial5;
const
	valoralto= 9999;
type

	infoMae = record
		codPrenda: integer;
		descripcion: string[100];
		color: string[20];
		tipoPrenda: string[20];
		stock: integer;
		precio: real;
	end;
	
	archMaestro = file of infoMae;
	archDetalle = file of integer;
	
procedure leer(var arch: archMaestro; var data: infoMae);
begin
	if(not eof(arch)) then
		read(arch,data)
	else
		data.codPrenda:= valoralto;
end;

procedure bajaLogica(var mae: archMaestro; var det: archDetalle);
var
	regM: infoMae;
	codigo: integer;
begin
	reset(mae);
	reset(det);
	while(not eof(det)) do
	begin
		read(det,codigo);
		seek(mae,0);
		leer(mae, regM);
		while(regM.codPrenda <> valoralto) do
		begin
			if(regM.codPrenda = codigo) then
			begin
				seek(mae,filepos(mae)-1);
				regM.stock:= -1;
				write(mae,regM);
			end;
			leer(mae,regM);
		end;
	end;
	close(mae);
	close(det);
end;

procedure compactacion(var mae: archMaestro; var nuevoMae: archMaestro);
var
	regM: infoMae;
begin
	assign(nuevoMae, 'MaestroNuevo');
	rewrite(nuevoMae);
	reset(mae);
	leer(mae,regM);
	while(regM.codPrenda <> valoralto) do
	begin
		if(regM.stock<>-1)then
			write(nuevoMae,regM);
		leer(mae,regM);
	end;
	close(mae);
	close(nuevoMae);
end;

procedure imprimirMaestro(var mae: archMaestro);
var
	regM: infoMae;
begin
	reset(mae);
	leer(mae,regM);
	while(regM.codPrenda<> valoralto) do
	begin
		writeln('Codigo de la prenda: ', regM.codPrenda, ' descripcion: ', regM.descripcion,' color: ', regM.color,' tipo de prenda: ', regM.tipoPrenda,' stock: ',regM.stock,' precio: ', regM.precio:0:2);
		leer(mae,regM);
	end;
end;


procedure crearMaestro(var mae: archMaestro);
var
	regM: infoMae;
	txt: text;
begin
	assign(txt,'archivo.txt');
	reset(txt);
	assign(mae,'maestro.dat');
	rewrite(mae);
	while(not eof(txt)) do
	begin
		with regM do
		begin
			readln(txt,codPrenda);
			readln(txt,descripcion);
			readln(txt,color);
			readln(txt,tipoPrenda);
			readln(txt, stock);
			readln(txt, precio);
			write(mae,regM);
		end;
	end;
	close(mae);
	close(txt);
end;


procedure crearDetalle(var det: archDetalle);
var
    txt: text;
    codigo: integer;
begin
    assign(txt, 'detalle.txt');
    reset(txt);
    assign(det, 'detalle.dat');
    rewrite(det);
    while(not eof(txt)) do
    begin
        readln(txt, codigo);
        write(det, codigo);
    end;
    close(det);
    close(txt);
end;

var
	mae,nuevoMae: archMaestro;
	det: archDetalle;
begin
	crearMaestro(mae);
	
	crearDetalle(det);
	
	writeln('Archivo maestro original :');
	imprimirMaestro(mae);
	
	bajaLogica(mae,det);
	writeln('Baja logica aplicada');
	
	compactacion(mae,nuevoMae);
	writeln('Compactacion realizada');
	
	writeln('Archivo maestro final');
	imprimirMaestro(nuevoMae);
	
	readln;
end.
