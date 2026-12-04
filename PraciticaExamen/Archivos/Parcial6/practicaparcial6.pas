program practicaparcial6;
const
	valoralto = 9999;
	DF = 30;
type
	subrango = 1..30;
	infoDetalle = record
		codFarmaco: integer;
		nombre: string[20];
		fecha: string[10];
		cant: integer;
		formaPago: string[20];
	end;
	
	archDetalle = file of infoDetalle;
	vecDetalle = array[subrango] of detalle;
	vecRegistros = array[subrango] of infoDetalle;
	
procedure leer(var arch: archDetalle; var data: infoDetalle);
begin
	if(not eof(arch))
		read(arch,data)
	else
		data.codFarmaco:= valoralto;
end;

procedure minimo(var vecDet: vecDetalle; var vecReg: vecRegistros; var min: infoDetalle);
var
	i,pos: integer;
begin
	min.codFarmaco:= valoralto;
	min.fecha:= 'ZZZ';
	for i:= 1 to DF do
	begin
		if(vecReg[i].codFarmaco < min.codFarmaco) or (vecReg[i].codFarmaco = min.codFarmaco) and (vecReg[i].fecha < min.fecha) then
		begin
			min:= vecReg[i];
			pos:= i;
		end;
	end;
	if(min.codFarmaco <> valoralto) then
		leer(vecDet[pos],vecReg[pos]);
end;

procedure maximo1(fecha: string; cant: integer; var fechaMax: integer; var max: integer);
begin
	if(cant> max)then
	begin
		max:= cant;
		fechaMax:= fecha;
	end;
end;

procedure maximo2(codigo,cant: integer; var codMax, max: integer);
begin
	if(cant>max) then
		codMax:= codigo;
		max:= cant;
end;

procedure procesarDetalles(var vecDet: vecDetalle; var txt: text);
var
	vecReg: vecRegistros;
	min: infoDetalle;
	i: subrango;
	codActual,cantCodigo,cantFecha,cantContados,max1,max2,codMax: integer;
	nombreActual,fechaActual,fechaMax: string;
begin
	for i:= 1 to DF do
	begin
		reset(vecDet[i]);
		leer(vecDet[i],vecReg[i]);
	end;
	rewrite(txt);
	minimo(vecDet,vecReg,min);
	max1:= -9999;
	max2:= -9999;
	while(min.codFarmaco <> valoralto) do
	begin
		nombreActual:= min.nombre;
		codActual:= min.codFarmaco;
		cantCodigo:= 0;
		while(codActual = min.codFarmaco) do
		begin
			fechaActual:= min.fecha;
			cantFecha:= 0;
			cantContados:= 0;
			while(codActual = min.codFarmaco) and(fechaActual = min.fecha) do
			begin
				cantFecha:= cantFecha + min.cant;
				if(min.formaPago = 'Contado') then
					cantContados:= cantContados + min.cant;
				minimo(vecDet,vecReg,min);
			end;
			writeln(txt,codActual,cantFecha,nombreActual);
			writeln(txt,fechaActual);
			maximo1(fechaActual,cantContados,fechaMax,max2);
			cantCodigo:= cantCodigo + cantFecha;
		end;
		maximo2(codigoActual,cantCodigo,codMax,max1);
	end;
	for i:= 1 to DF do
		close(vecDet[i]);
		
	writeln('El farmaco con mayor cantidad vendida es: ' codMax);
	writeln('La fecha en la que se produjeron mas ventas al contado fue: ',fechaMax,' con ', max2, ' ventas al contado');
	close(txt);
end;

procedure crearUnSoloDetalle(var det: detalle);
var
    carga: text;
    nombre: string;
    infoDet: infoDetalle;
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
                    readln(carga, codFarmaco, cant, nombre);
                    readln(carga, fecha);
                    readln(carga, formaPago);
                    write(det, infoDet);
                end;
        end;
    writeln('Archivo binario detalle creado');
    close(det);
    close(carga);
end;
procedure cargarDetalles(var vec: vecDetalles);
var
    i: subRango;
begin
    for i:= 1 to DF do
        crearUnSoloDetalle(vec[i]);
end;
var
    v: vecDetalles;
    txt: text;
begin
    cargarDetalles(v);
    procesarDetalles(v, txt);
end.
