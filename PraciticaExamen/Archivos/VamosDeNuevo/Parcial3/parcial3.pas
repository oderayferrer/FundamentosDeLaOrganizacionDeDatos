program parcial3;
const
	valoralto = 9999;
	DF = 4;
type
	subrango = 1..DF;
	
	venta = record
		numeroTicket:integer;
		codProd: integer;
		cantVendidas: integer;
	end;
	
	producto = record
		codProd: integer;
		descripcion: string[100];
		stockActual: integer;
		stockMinimo: integer;
		precio: real;
	end;
	
	archMaestro = file of producto;
	archDetalle = file of venta;
	vecDetalles =  array [subrango] of archDetalle;
	vecRegistros = array [subrango] of venta;
	
procedure leerMae(var arch: archMaestro; var data: producto);
begin
	if(not eof(arch)) then
		read(arch,data)
	else
		data.codProd:= valoralto;
end;
procedure leer(var arch: archDetalle; var data: venta);
begin
	if(not eof(arch)) then
		read(arch,data)
	else
		data.codProd := valoralto;
end;
	
procedure minimo(var vecDet: vecDetalles; var vecReg: vecRegistros; var min: venta);
var
	i,pos: subrango;
begin
	min.codProd:= valoralto;
	for i:= 1 to DF do
	begin
		if(vecReg[i].codProd <= min.codProd) then
		begin
			min:=vecReg[i];
			pos:= i;
		end;
	end;
	if(min.codProd <> valoralto) then
	begin
		leer(vecDet[pos],vecReg[pos]);
	end;
end;

procedure actualizarMaestro(var mae: archMaestro; var vecDet: vecDetalles);
var
	vecReg: vecRegistros;
	min: venta;
	i: subrango;
	regM: producto;
	monto,montoTotal: real;
	cantVendidos: integer;
	fueVendido: boolean;
begin
	montoTotal:= 0;
	
	for i:= 1 to DF do
	begin
		reset(vecDet[i]);
		leer(vecDet[i],vecReg[i]);
	end;
	
	reset(mae);
	leerMae(mae,regM);
	
	minimo(vecDet,vecReg,min);
	
	while(regM.codProd <> valoralto) do
	begin
		fueVendido:= false;
		monto:= 0;
		cantVendidos:= 0;
		while(regM.codProd = min.codProd) do
		begin
			fueVendido:= true;
			if(min.cantVendidas > regM.stockActual) then
			begin
				cantVendidos := cantVendidos + regM.stockActual;
				regM.stockActual:= 0;
			end
			else begin
				cantVendidos:= cantVendidos + min.cantVendidas;
				regM.stockActual := regM.stockActual - min.cantVendidas;
			end;
			
			minimo(vecDet,vecReg,min);
		end;
		
		monto:= cantVendidos * regM.precio;//seguimos con el mismo regM
		
		if(not fueVendido) then
			writeln(' El producto: ', regM.codProd, ' no tuvo ventas hoy y dispone la siguiente cantidad de unidades en existencia sin vender: ', regM.stockActual)
		else
		begin
			montoTotal:= montoTotal + monto;
			writeln('Codigo de producto: ', regM.codProd, ' Monto vendido del producto: ', monto:0:2);
			
			if(regM.stockActual < regM.stockMinimo) then
			begin
				writeln(' El producto :', regM.codProd, ' quedo por debajo del stock minimo con ', regM.stockActual, ' unidades restantes');
			end;
			if(filepos(mae) > 0) then
			begin
				seek(mae,filepos(mae)-1);// solo guardo si se vendio algo 
				write(mae,regM);
			end;
		end;
		leerMae(mae,regM);
	end;
	close(mae);
	for i:= 1 to DF do
		close(vecDet[i]);
	writeln('Monto total vendido de la fecha: ', montoTotal:0:2);
end;

procedure crearMaestro(var mae: archMaestro);
var
	txt: text;
	regM: producto;
begin
	writeln('en crear maestro');
	assign(txt,'maestro.txt');
	reset(txt);
	assign(mae,'archivoMaestro');
	rewrite(mae);
	while(not eof(txt)) do
	begin
		with regM do
		begin
			readln(txt,codProd);
			readln(txt,descripcion);
			readln(txt,stockActual);
			readln(txt,stockMinimo);
			readln(txt,precio);
			write(mae,regM);
		end;
	end;
	close(txt);
	close(mae);
end;

procedure crearUnSoloDetalle(var det: archDetalle);
var
    carga: text;
    nombre: string;
    infoDet: venta;
begin
    writeln('Ingrese la ruta del detalle');
    readln(nombre);
    assign(carga, nombre);
    reset(carga);
    writeln('Ingrese un nombre para el archivo detalle');
    readln(nombre);
    assign(det, nombre);
    rewrite(det);
    while(not eof(carga)) do
        begin
            with infoDet do
                begin
                    readln(carga, numeroTicket);
                    readln(carga, codProd);
                    readln(carga,cantVendidas);
                    write(det, infoDet);
                end;
        end;
    writeln('Archivo binario detalle creado');
    close(det);
    close(carga);
end;
procedure crearDetalles(var vecDet: vecDetalles);
var
	i: subrango;
begin
	for i:= 1 to DF do
	begin
		crearUnSoloDetalle(vecDet[i]);
	end;
end;

procedure imprimirMaestro(var mae: archMaestro);
var
	p: producto;
begin
	reset(mae);
	leerMae(mae,p);
	while(p.codProd<>valoralto)do
	begin
		writeln('Codigo del producto: ',p.codProd,' cantidad actual: ', p.stockActual);
		leerMae(mae,p); 
	end;
	close(mae);
end;

var
	mae: archMaestro;
	vecDet: vecDetalles;
begin
	crearMaestro(mae);
	crearDetalles(vecDet);
	actualizarMaestro(mae,vecDet);
	imprimirMaestro(mae);
end.

