program parcialdesaprobado;
const
	df= 20;
	valoralto = 9999;
type
	subrango = 1.. df;
	infoMae = record
		cod: integer;
		nombre: string[20];
		precio: real;
		stockAct: integer;
		stockMin: integer;
	end;
	
	infoDet = record
		cod: integer;
		cant: integer;
	end;
	
	maestro = file of infoMae;
	detalle = file of infoDet;
	vecDetalle = array[subrango] of detalle;
	vecRegistro = array[subrango] of infoDet;
	
procedure leer(var arch: detalle; var data: infoDet);
begin
	if(not eof(arch) then
		read(arch,data)
	else
		data.cod := valoralto;
end;

procedure minimo(var vecDet: vecDetalle; var vecReg: vecRegistro; var min: infoDet);
var
	i,pos: subrango;
begin
	min.cod:= valoralto;
	for i:= 1 to df do
	begin
		if(vecReg[i].cod < min.cod) then
		begin
			min:= vecReg[i];
			pos:= i;
		end;
	end;
	if(min.cod <> valoralto) then
		read(vecDet[pos],vecReg[pos]);
end;

procedure actualizarMaestro(var mae: maestro;var vecDet: vecDetalle; var txt: text);
var
	regM: infoMae;
	vecReg: vecRegistro;
	min: infoDet;
	monto: real;
	cant: integer;
	i: subrango;
begin
	for i:= 1 to df do
	begin
		reset(vecDet[i]);
		leer(vecDet[i],vecReg[i]);
	end;
	reset(mae);
	rewrite(txt);
	
	minimo(vecDet,vecReg,min);
	while(min.cod<> valoralto) do
	begin
		read(mae,regM);
		monto:= 0;
		cant:=0;
		while(regM.cod <> min.cod) do
			read(mae,regM); //salgo porque lo encontre
		
		while(regM.cod = min.cod) do
		begin
			if(regM.stockAct > min.cant) then
			begin
				regM.stockAct := regM.stockAct - min.cant;
				cant:= cant + min.cant;
			end
			else
			begin
				cant:= cant + regM.stockAct;
				regM.stockAct:= 0;
			end;
			minimo(vecDet,vecReg,min);
		end;
		monto:= cant * regM.precio;
		if(monto > 10000) then
			writeln(txt,'codigo ', regM.cod,' precio ', regM.precio:0:2 , ' stock actual ',regM.stockAct, ' stock minimo ',regM.stockMin, ' nombre ',regM.nombre);
		seek(mae,filepos(mae)-1);
		write(mae,regM);
	end;
	for i:= 1 to df do
		close(vecDet[i]);
	close(mae);
	close(txt);
end;

