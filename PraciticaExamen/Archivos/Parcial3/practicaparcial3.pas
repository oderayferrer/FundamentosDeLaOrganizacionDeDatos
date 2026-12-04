program practicaparcial3;
const
	valoralto = 9999;
	DF = 25;
type
	subrango = 1..DF;
	venta = record
		numeroTicket : integer;
		codProd: integer;
		cantVendidas: integer;
	end;
	
	producto = record
		codProd: integer;
		stockActual: integer;
		stockMinimo:integer;
		precio: real;
		descripcion: string[100];
	end;
	
	archMaestro = file of producto;
	archDetalle =  file of venta;
	vecDetalles = array[subrango] of archDetalle;
	vecRegistros = array[subrango] of venta;
	
procedure leer(var det: archDetalle; var reg: venta);
begin
	if(not eof(det)) then
		read(det,reg)
	else
		reg.codProd:= valoralto;
end;	
	
procedure minimo( var vecDet: vecDetalles; var vecReg: vecRegistros; var min: venta);
var
	i,pos: integer;
begin
	min.codProd := valoralto;
	for i:= 1 to DF do
	begin
		if(vecReg[i].codProd <= min.codProd) then
		begin
			min:= vecReg[i];
			pos:= i;
		end;
	end;
	if(min.codProd<> valoralto)then
	begin
		leer(vecDet[pos],vecReg[pos]);
	end;
end;

procedure actualizarMaestro(var mae: archMaestro; var vecDet: vecDetalles);
var
	monto,montoTotal: real;
	vecReg: vecRegistros;
	comprados: integer;
	regM: producto;
	min: venta;
	i: subrango;
begin

	montoTotal:= 0;
	
	for i:= 1 to DF do
	begin
		reset(vecDet[i]);
		leer(vecDet[i],vecReg[i]);
	end;

	reset(mae);
	read(mae,regM);
	
	minimo(vecDet,vecReg,min);
	while(not eof(mae)) and (min.codProd<> valoralto) do
	begin
		
		while(regM.codProd<>min.codProd) do
		begin
			read(mae,regM);
		end;
		
		monto:= 0;
		comprados:= 0;
		while(regM.codProd = min.codProd) do
		begin
			if(min.cantVendidas > regM.stockActual)then
			begin
				comprados:= comprados+regM.stockActual;
				regM.stockActual:=0;
			end
			else
			begin
				comprados:= comprados + min.cantVendidas;
				regM.stockActual := regM.stockActual - min.cantVendidas;
			end;
			minimo(vecDet,vecReg,min);
		end;
		monto := comprados * regM.precio;
		if(regM.stockActual < regM.stockMinimo) then
			writeln('El producto con codigo: ', regM.codProd, ' tiene la siguiente cantidad de unidades: ', regM.stockActual);
		seek(mae,filepos(mae)-1);
		write(mae,regM);
		montoTotal:= montoTotal + monto;
		writeln('Codigo de producto: ', regM.codProd,' Descripcion: ',regM.descripcion,' monto: ', monto);
	end;
	close(mae);
	for i := 1 to DF do
		close(vecDet[i]);
	
    writeln('El monto total recaudado es: ', montoTotal:0:2);
end;
