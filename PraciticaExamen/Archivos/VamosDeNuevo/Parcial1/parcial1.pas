program examen1;

const
	valoralto = 9999;

type
	producto = record
		codProd: integer;
		nombre: string[50];
		descripcion: string[100];
		codigoBarras: integer;
		categoria: string[20];
		stockActual:integer;
		stockMinimo:integer;
	end;
	
	pedido = record
		codProd: integer;
		cantPedida:integer;
		descripcion:string[100];
	end;
			
	archMaestro = file of producto;
	archDetalle = file of pedido;
	
procedure leer(var arch: archDetalle; var data: pedido);
begin
	if(not eof(arch))then
		read(arch,data)
	else
		data.codProd:= valoralto;
end;

procedure minimo(var det1,det2,det3: archDetalle; var r1,r2,r3,min: pedido);
begin
	if(r1.codProd <= r2.codProd) and (r1.codProd<=r3.codProd) then
	begin
		min:=r1;
		leer(det1,r1);
	end
	else 
	begin
		if(r2.codProd<=r3.codProd) then
		begin
			min:= r2;
			leer(det2,r2);
		end
		else
		begin
			min:= r3;
			leer(det3,r3);
		end;
	end;
end;

procedure actualizarMaestro(var mae:archMaestro; var det1,det2,det3: archDetalle);
var
	regM: producto;
	r1,r2,r3,min: pedido;
begin
{reinicio los archivos para iniciar la actualizacion}
	reset(mae);
	reset(det1);
	reset(det2);
	reset(det3);
{leo los det para mandarlos al minimo}	
	leer(det1,r1);
	leer(det2,r2);
	leer(det3,r3);
{uso el minimo para ir leyendo los archivos en orden}
	minimo(det1,det2,det3,r1,r2,r3,min);
	{mientras no se terminen todos los archivos}
	while(min.codProd<>valoralto)do
	begin
		read(mae,regM);
		while(regM.codProd <> min.codProd)do
			read(mae,regM);
		while(regM.codProd = min.codProd)do
		begin
			if(min.cantPedida > regM.stockActual)then
			begin
				writeln('El pedido no pudo satisfacerse totalmente por falta de ', min.cantPedida - regM.stockActual, ' productos de ', regM.nombre);
				regM.stockActual:= 0;
			end
			else
				regM.stockActual:= regM.stockActual - min.cantPedida;
			minimo(det1,det2,det3,r1,r2,r3,min);
		end;
		if(regM.stockActual < regM.stockMinimo) then
			writeln('El producto ',regM.nombre, ' con codigo ', regM.codProd, ' esta por abajo del stock minimo, con ', regM.stockActual, ' unidades restantes, pertenece a la categoria ', regM.categoria);
		seek(mae,filepos(mae)-1);
		write(mae,regM);
	end;
	close(mae);
	close(det1);
	close(det2);
	close(det3);
end;

procedure crearMaestro(var arch:archMaestro; var carga: text; nombre: string);
var
	p: producto;
begin
	reset(carga);
	assign(arch,nombre);
	rewrite(arch);
	while(not eof(carga)) do
	begin
		with p do
		begin
			readln(carga,codProd);
			readln(carga,nombre);
			readln(carga,descripcion);
			readln(carga,codigoBarras);
			readln(carga,categoria);
			readln(carga,stockActual);
			readln(carga,stockMinimo);
			write(arch,p);
		end;
	end;
	close(arch);
	close(carga);
end;

procedure crearUnDetalle(var arch:archDetalle; var carga: text;  nombre: string);
var
	p: pedido;
begin
	reset(carga);
	assign(arch,nombre);
	rewrite(arch);
	while(not eof(carga)) do
	begin
		with p do
		begin
			readln(carga,codProd);
			readln(carga,cantPedida);
			readln(carga,descripcion);
			write(arch,p);
		end;
	end;
	close(arch);
	close(carga);
end;

procedure imprimirMaestro(var mae: archMaestro);
var
	p: producto;
begin
	reset(mae);
	writeln;
    writeln('--- REPORTE DE STOCK ACTUALIZADO ---');
    while not eof(mae) do begin
        read(mae, p);
        writeln('Codigo: ', p.codProd, ' | Nombre: ', p.nombre, ' | Stock Final: ', p.stockActual);
    end;
    close(mae);
    writeln('------------------------------------');
end;

var
	mae: archMaestro;
	det1,det2,det3: archDetalle;
	txtmae,txt1,txt2,txt3: text;
begin
	assign(txtmae, 'maestro.txt');
	assign(txt1,'detalle1.txt');
	assign(txt2,'detalle2.txt');
	assign(txt3,'detalle3.txt');
	
	writeln('Creando los archivos binarios a partir de los .txt');
	
	crearMaestro(mae,txtmae,'maestro.dat');
	
	crearUnDetalle(det1,txt1,'detalle1.dat');
	crearUnDetalle(det2,txt2,'detalle2.dat');
	crearUnDetalle(det3,txt3,'detalle3.dat');
	
	writeln('Archivos creados correctamente.');
    writeln('Iniciando actualizacion...');

    actualizarMaestro(mae, det1, det2, det3);
	
	writeln('Actualizacion finalizada.');

	imprimirMaestro(mae);
	
	writeln('Presione ENTER para salir...');
    readln;
end.
