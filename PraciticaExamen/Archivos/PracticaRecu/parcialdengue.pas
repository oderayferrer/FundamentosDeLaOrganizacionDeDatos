program examen;
const
	df = 30;
	valoralto = 9999;
type
	subrango = 1..30;
	
	infoMae = record
		cod: integer;
		nombre: string[20];
		cant: integer;
	end;
	
	infoDet = record
		cod:integer;
		cant: integer;
	end;
	
	maestro = file of infoMae;
	detalle = file of infoDet;
	vecDetalles = array[subrango] of detalle;
	vecRegistros= array[subrango] of infoDet;
	
procedure leerDetalle(var arch: detalle; var data:infoDet);
begin
	if(not eof(arch)) then
		read(arch,data)
	else
		data.cod:= valoralto;
end;

procedure leerMaestro(var arch:maestro; var data:infoMae);
begin
	if(not eof(arch)) then	
		read(arch,data)
	else
		data.cod:= valoralto;
end;

procedure minimo(var vecDet: vecDetalles; var vecReg: vecRegistros; var min: infoDet);
var 
	i,pos: subrango;
begin
	min.cod := valoralto;
	for i:= 1 to df do
	begin
		if(vecReg[i].cod < min.cod) then
			min:= vecReg[i];
			pos:= i;
	end;
	if(min.cod<>valoralto)then
		leer(vecDet[pos],vecReg[pos]);
end;

procedure actualizarMaestro(var mae:maestro; var vecDet: vecDetalles);
var
	nom: string;
	regM: infoMae;
	vecReg,min: infoDet;
	i: subrango;
	modificado: boolean;
begin
	writeln('Ingrese el nombre del archivo maestro');
	readln(nom);
	assign(mae,nom);
	reset(mae);
	for i:= 1 to df do
	begin
		writeln('Ingrese el nombre del archivo');
		readln(nom);
		assign(vecDet[i],nom);
		reset(vecDet[i]);
		leer(vecDet[i],vecReg[i]); 
	end;
	leerMaestro(mae,regM);
	minimo(vecDet,vecReg,min);
	while(regM.cod <> valoralto) do
	begin
		while(min.cod< regM.cod) and (min.cod <> valoralto) do
			minimo(vecDet,vecReg,min);
		
		modificado:= false;
		
		while(min.cod = regM.cod) do
		begin
			regM.cant:= regM.cant + min.cant;
			modificado:= true;
			minimo(vecDet,vecReg,min);
		end;
		
		if(modificado) then
		begin
			seek(mae, filepos(mae)-1);
			write(mae,regM);
		end;
		if(regM.cant > 15) then
			writeln('Cod: ', regM.cod, ' - Nombre: ', regM.nombre, ' - Casos Totales: ', regM.cant);
		leerMaestro(mae,regM);
	end; 
	close(mae);
	for i:= 1 to df do
		close(vecDet[i]);
end;
