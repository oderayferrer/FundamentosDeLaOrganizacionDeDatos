{Se cuenta con un archivo que posee información de las ventas que realiza una empresa a los diferentes
clientes. Se necesita obtener un reporte con las ventas organizadas por cliente. Para ello, se deberá
informar por pantalla: los datos personales del cliente, el total mensual (mes por mes cuánto compró) y
finalmente el monto total comprado en el año por el cliente. Además, al finalizar el reporte, se debe
informar el monto total de ventas obtenido por la empresa.
El formato del archivo maestro está dado por: cliente (cod cliente, nombre y apellido), año, mes, día y
monto de la venta. El orden del archivo está dado por: cod cliente, año y mes.
Nota: tenga en cuenta que puede haber meses en los que los clientes no realizaron compras. No es
necesario que informe tales meses en el reporte.}
program ejercicio9;
const
	valoralto= 999;
type
	cliente = record
		codCli: integer;
		nombre: string[30];
		apellido: string[30];
	end;
	infoMaestro = record
		cli: cliente;
		anio: integer;
		dia:integer;
		mes: integer;
		monto: real;
	end;
	
	maestro = file of infoMaestro;
	
procedure leerMaestro(var mae: maestro; var regM: infoMaestro);
begin
	if(not eof(mae))then
		read(mae,regM)
	else
		regM.cli.codCli:= valoralto;
end;

procedure generarReporte(var mae:maestro);
var
	regM: infoMaestro;
	totalEmpresa, totalAnio,totalMes: real;
	cliActual, anioActual,mesActual: integer;
begin
	reset(mae);
	leerMaestro(mae,regM);
	totalEmpresa:=0;
	
	while(regM.cli.codCli <> valoralto)do
	begin
		writeln('---------------');
		writeln('Cliente: ', regM.cli.nombre,' ', regM.cli.apellido, ' (Cod: ', regM.cli.codCli, ')');
		cliActual:= regM.cli.codCli;
		
		while(regM.cli.codCli = cliActual) do
		begin
			anioActual:= regM.anio;
			totalAnio:= 0;
			writeln(' Anio: ', anioActual);
			
			while(regM.cli.codCli = cliActual) and (regM.anio = anioActual)do
			begin
				mesActual:= regM.mes;
				totalMes:= 0;
				
				while(regM.cli.codCli = cliActual) and (regM.anio = anioActual) and(regM.mes = mesActual) do
				begin
					totalMes:= totalMes + regM.monto;
					leerMaestro(mae,regM);
				end;
				
				writeln('    -Mes ', mesActual, ': $', totalMes:0:2);
				totalAnio:= totalAnio + totalMes;
			end;
			
			writeln('   Total comprado en el anio ', anioActual,': $', totalAnio:0:2);
			totalEmpresa:= totalEmpresa + totalAnio;
		end;
	end;
	writeln('-----------------');
	
	writeln('Monto total de ventas de la empresa : $', totalEmpresa:0:2);
	close(mae);
end;

procedure crearMaestroPrueba(var mae: maestro);
var
    txt: text;
    regM: infoMaestro;
begin
    assign(txt, 'ventas.txt');
    reset(txt);
    rewrite(mae);
    
    while (not eof(txt)) do
    begin
        readln(txt, regM.cli.codCli, regM.anio, regM.mes, regM.dia, regM.monto);
        readln(txt, regM.cli.nombre);
        readln(txt, regM.cli.apellido);
        write(mae, regM);
    end;
    
    close(txt);
    close(mae);
    writeln('Archivo de prueba creado. Generando reporte...');
    writeln('');
end;
var
	mae: maestro;
begin
	assign(mae,'ventas.dat');
	crearMaestroPrueba(mae);
	generarReporte(mae);
end.
	
