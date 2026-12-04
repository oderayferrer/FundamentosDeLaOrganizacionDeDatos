program parcial;
const
	df = 20;
	valoralto = 9999;
type
	subrango = 1..df;
	
	infoMae = record
		cod: integer;
		nombre: string[20];
		precio: real;
		stockAct: integer;
		stockMin: integer;
	end;
	
	infoDet = record
		cod: integer;
		cantV: integer;
	end;
	
	maestro = file of infoMae;
	detalle = file of infoDet;
	vecDetalles = array[subrango] of detalle;
	vecRegistros = array[subrango] of infoDet;
	
procedure leer( var arch: detalle; var data: infoDet);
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
	min.cod:= valoralto;
	for i:= 1 to df do
	begin
		if(vecReg[i].cod < min.cod) then
			min:= vecReg[i];
			pos:= i;
	end;
	if(min.cod <> valoralto) then
		read(vecDet[pos], vecReg[pos]);
end;

procedure actualizarMaestro(var mae: maestro; var vecDet: vecDetalles; var txt: text);
var
	monto: real;
	cantAct: integer;
	vecReg: vecRegistros;
	regM: infoMae;
	min: infoDet;
	i: subrango;
begin
	
	for i := 1 to df do
	begin
		reset(vecDet[i]);
		read(vecDet[i],vecReg[i]);
	end;
	
	reset(mae);
	rewrite(txt);
	minimo(vecDet,vecReg,min);
	while(min.cod <> valoralto) do
	begin
		read(mae,regM);
		monto:= 0;
		cant:= 0;
		while(regM.cod <> min.cod) do
			read(mae,regM);
			
		while(regM.cod = min.cod) do
		begin
			if(regM.stockAct > min.cantV) then
			begin
				regM.stockAct := regM.stockAct - min.cantV;
				cant:= cant + min.cantV;
			end
			else
			begin
				cant:= cant + regM.stockAct;
				regM.stockAct:= 0;
			end;
			minimo(vecDet,vecReg,min);
		end;
		monto:= regM.precio * cant;
		if(monto > 10000) then
			writeln(txt, regM.cod,regM.stockAct,regM.stockMin,regM.precio,regM.nombre);
		seek(mae,filepos(mae)-1);
		write(mae,regM);
		
	end;
	close(mae);
	close(txt);
	for i:= 1 to df do
		close(vecDet[i]);
end;
