program parcial6;
const
	valoralto= 9999;
	DF = 4;
type
	subrango = 1..DF;
	infoDetalle= record
		codF: integer;
		nombre: string[20];
		fecha: string[20];
		cantV: integer;
		formaPago: string[20];
	end;

	archDetalle= file of infoDetalle;
	vecDetalle = array[subrango] of archDetalle;
	vecRegistro = array[subrango] of infoDetalle;
	
procedure leer(var arch: archDetalle; var data: infoDetalle);
begin
	if(not eof(arch)) then
		read(arch,data)
	else
		data.codF:= valoralto;
end;

procedure minimo(var vecDet: vecDetalle; var vecReg: vecRegistro; var min: infoDetalle);
var
	i,pos: subrango;
begin
	min.codF := valoralto;
    min.fecha := 'ZZZ'; // Inicializamos con el valor alto de fecha

    for i := 1 to DF do
    begin
        // Primero comparamos el código
        if (vecReg[i].codF < min.codF) then
        begin
            min := vecReg[i];
            pos := i;
        end
        // Si el código es igual, comparamos la fecha (clave secundaria)
        else if (vecReg[i].codF = min.codF) and (vecReg[i].fecha < min.fecha) then
        begin
            min := vecReg[i];
            pos := i;
        end;
    end;

    // Si encontramos un mínimo válido, avanzamos ese archivo
    if (min.codF <> valoralto) then
        leer(vecDet[pos], vecReg[pos]);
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

procedure puntoAByC(var vecDet: vecDetalle);
var
	vecReg: vecRegistro;
	i: subrango;
	min:infoDetalle;
	nombreActual,fechaActual,fechaMax: string;
	codActual, cantCod, cantFecha,cantContado,max1,max2,codMax: integer;
	txt: text;
begin
	assign(txt,'informe.txt');
	rewrite(txt);
	max1:= -1;
	max2:= -1;
	for i:= 1 to DF do
	begin
		reset(vecDet[i]);
		leer(vecDet[i],vecReg[i]);
	end;
	
	minimo(vecDet,vecReg,min);
	
	while(min.codF <> valoralto) do
	begin
		nombreActual:= min.nombre;
		
		codActual:= min.codF;
		
		cantCod:=0;
		
		while(min.codF = codActual) do
		begin
			fechaActual:= min.fecha;
			cantFecha:= 0;
			cantContado:= 0;
			
			while(min.codF = codActual) and (min.fecha = fechaActual)do
			begin
				cantFecha:= cantFecha + min.cantV;
				if(min.formaPago = 'Contado') then
					cantContado:= cantContado + min.cantV;
				minimo(vecDet,vecReg,min);
			end;
			
			writeln(txt,'Fecha: ' , fechaActual, ' Cantidad ', cantFecha);
			maximo1(fechaActual,cantContado,fechaMax,max2);
			cantCod:= cantCod + cantFecha;
		end;
		writeln(txt, 'Farmaco: ', nombreActual, ' Codigo: ', codActual);
		maximo2(codActual,cantCod,codMax,max1);
	end;
	for i:= 1 to DF do
		close(vecDet[i]);
	writeln('El farmaco con mayor cantidad vendida eso: ', codMax);
	writeln('La fecha en la que se produjeron mas ventas al contado es: ', fechaMax, ' con ', max2, ' pedidos al contado');
	close(txt);
end;


procedure crearUnSoloDetalle(var det: archDetalle);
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
                    readln(carga, codF);
                    readln(carga, nombre);
                    readln(carga,fecha);
                    readln(carga,cantV);
                    readln(carga,formaPago);
                    write(det, infoDet);
                end;
        end;
    writeln('Archivo binario detalle creado');
    close(det);
    close(carga);
end;
procedure crearDetalles(var vecDet: vecDetalle);
var
	i: subrango;
begin
	for i:= 1 to DF do
	begin
		crearUnSoloDetalle(vecDet[i]);
	end;
end;

var
	vecDet: vecDetalle;
begin
	// 1. Creamos los archivos binarios a partir de los .txt
	crearDetalles(vecDet);
	
	// 2. Ejecutamos el procesamiento completo (Merge + Corte de Control)
	puntoAByC(vecDet);
	
	writeln('Proceso finalizado. Revisa el archivo "informe.txt"');
	readln; // Pausa para ver el resultado en consola
end.
