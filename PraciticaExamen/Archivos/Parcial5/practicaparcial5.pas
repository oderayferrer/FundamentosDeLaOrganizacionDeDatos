program practicaparcial5;
const
	valoralto= 9999;
type
	prenda = record
		codP: integer;
		descripcion: string[50];
		colores: string[20];
		tipoPrenda: string[50];
		stock: integer;
		precioUnitario: real;
	end;
	
	maestro = file of prenda;
	detalle= file of integer;

procedure leer(var mae: maestro; var data: prenda);
begin
	if(not eof(mae))then
		read(mae,data)
	else
		data.codP:= valoralto;
end;

procedure bajasLogicas(var mae: maestro; var det: detalle);
var
	regM: prenda;
	codigo: integer;
begin
	reset(mae);
	reset(det);
	while(not eof(det)) do
	begin
		read(det,codigo);
		seek(mae,0);
		leer(mae,regM);
		while(regM.codP <> codigo) and (regM.codP<>valoralto) do
		begin
			if(regM.codP = codigo) then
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

procedure compactacion(var mae: maestro; var maeNuevo: maestro);
var
	regM: prenda;
begin
	assign(maeNuevo,'maestrolimpio.dat');
	rewrite(maeNuevo);
	reset(mae);
	leer(mae,regM);
	while(regM.codP<> valoralto) do
	begin
		if(regM.stock <> -1)then
			write(maeNuevo, regM);
		leer(mae,regM);
	end;
	close(mae);
	close(maeNuevo);
end;
