program examen;
const
	df = 30;
	valoralto = 9999;
	fechaAlta = 'ZZZZ';
type
	infoArch = record
		cod_farmaco : integer;
		nombre: string[20];
		fecha: string[20];
		cantVendida: integer;
		formaPago: string[20];
	end;
	subrango = 1..df;
	tArchivo = file of infoArch;
	vecDetalle = array[subrango] of tArchivo;
	vecRegistro = array[subrango] of infoArch;

procedure leer(var arch: tArchivo, var data: infoArch);
begin
	if(not eof(arch)) do
		read(arch,data)
	else
		data.cod_farmaco := valoralto;
end;

procedure minimo(var vecDet: vecDetalle; var vecReg: vecRegistro; var min: infoArch);
var
	i,pos: subrango;
begin
	min.cod_farmaco := valoralto;
	min.fecha := fechaAlta;
	for i:= 1 to df do
	begin
		if(vecReg[i].cod_farmaco < min.cod_farmaco) or (vecReg[i].cod_farmaco = min.cod_farmaco) and (vecReg[i].fecha < min.fecha) then
			min:= vecReg[i];
			pos:= i
	end;
	if(min.cod_farmaco <> valoralto) then
		read(vecDet[pos],vecReg[pos]);
end;

procedure maximo1(fecha:string; cant: integer; var fechaMax: string; var max: integer);
begin
	if(cant> max) then
	begin
		max:= cant;
		fechaMax:= fecha;
	end;
end;

procedure maximo2(codigo,cant: integer; var codMax,max: integer);
begin
	if(cant>max) then
	begin
		codMax:= codigo;
		max:= cant;
	end;
end;

procedure procesarDetalles(var vecDet: vecDetalle; var txt:text);
var
	vecReg: vecRegistro;
	min: infoArch;
	fechaMax, nombreActual,fechaActual : string;
	cantContado,codActual, cantCodigo, cantFecha, codMax, maximoCantVendida, maximoFechaContado: integer;
	i: subrango;
begin
	assign(txt,'informe.txt');
	rewrite(txt);
	for i:= 1 to df do
	begin
		reset(vecDet[i]);
		leer(vecDet[i],vecReg[i]);
	end;
	
	minimo(vecDet,vecReg,min);
	maximoCantVendida:= -1;
	maximoFechaContado:= -1;
	while(min.cod_farmaco <> valoralto) do
	begin
		nombreActual:= min.nombre;
		codActual:= min.cod_farmaco;
		cantCodigo:= 0;
		while(min.cod_farmaco = codActual) do
		begin
			fechaActual:= min.fecha;
			cantFecha:= 0;
			cantContados:= 0;
			while(min.cod_farmaco = codActual) and (min.fecha = fechaActual) do
			begin
				cantFecha:= cantFecha + min.cantVendida;
				if(min.formaPago = 'Contado') then
					cantContados:= cantContados + min.cantVendida;
				minimo(vecDet,vecReg,min);
			end;
			writeln(txt,codActual, cantFecha,fechaActual);
			maximo1(fechaActual,cantFecha,fechaMax,maxFechaContado);
			cantCodigo:= cantCodigo + cantFecha;
		end;
		writeln(txt, 'Farmaco: ', nombreActual, ' Codigo: ', codActual);
		maximo2(codActual,cantCodigo,codMax,maximoCantVendida);
	end;
	for i:= 1 to DF do
		close(vecDet[i]);
	writeln('El farmaco con mayor cantidad vendida eso: ', codMax);
	writeln('La fecha en la que se produjeron mas ventas al contado es: ', fechaMax, ' con ', maxFechaContado, ' pedidos al contado');
	close(txt);
end;
