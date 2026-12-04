program practicaexamen1;
const
	valoralto= '9999';
type

	producto = record
		cod: string[4];
		nombre: string[20];
		descripcion: string[50];
		codigodebarras: string[15];
		categoria: string[10];
		stockActual: integer;
		stockMinimo: integer;
	end;
	
	archMaestro = file of producto;
	
	infoDetalle = record
		cod: string[4];
		cantPedida: integer;
		descripcion: string[50];
	end;
	
	archDetalle = file of infoDetalle;
	
	
procedure leer(var arch: archDetalle; var data: infoDetalle);
begin
	if(not eof(arch)) then
	begin
		read(arch,data);
	end
	else
		data.cod := valoralto;
end;

procedure minimo(var det1,det2,det3: archDetalle; var r1,r2,r3,min: infoDetalle);
begin
	if (r1.cod <= r2.cod) and (r1.cod <= r3.cod) then begin
        min:= r1;
        leer(det1, r1);
    end
    else if (r2.cod <= r3.cod) then begin
        min:= r2;
        leer(det2, r2);
    end
    else begin
        min:= r3;
        leer(det3, r3);
    end;
end;
procedure actualizarMaestro (var mae: archMaestro; var det1,det2,det3: archDetalle);
var 
	regM: producto;
	r1,r2,r3,min: infoDetalle;
begin
	reset(mae);
	reset(det1);
	reset(det2);
	reset(det3);
	
	leer(det1,r1);
	leer(det2,r2);
	leer(det3,r3);
	
	minimo(det1,det2,det3,r1,r2,r3,min);
	
	while(min.cod <> valoralto) do
	begin
		read(mae,regM);
		while(regM.cod <> min.cod) do
		begin
			read(mae,regM);
		end;
		while(regM.cod = min.cod) do
		begin
			if(min.cantPedida > regM.stockActual) then
			begin
				writeln('No hay suficiente stock para satisfacer el pedido, por falta de ', min.cantPedida - regM.stockActual, ' productos ', regM.nombre);
				regM.stockActual:= 0;
			end
			else
			begin
				regM.stockActual:= regM.stockActual - min.cantPedida;
			end;
			minimo(det1,det2,det3,r1,r2,r3,min);
		end;
		if(regM.stockActual< regM.stockMinimo) then
		begin
			writeln('El stock del producto ', regM.nombre,' es menor al sotck minimo, pertenece a la categoria ', regM.categoria);
		end;
		seek(mae, FilePos(mae) -1);
		write(mae,regM);
	end;
	close(mae);
	close(det1);
	close(det2);
	close(det3);
end;

procedure crearUnDetalle(var arch: archDetalle;var carga: text; nombre:string );
var
	p: infoDetalle;
begin
	reset(carga);
	assign(arch,nombre);
	rewrite(arch);
	while(not eof(carga))do 
	begin
		readln(carga, p.cod);
		readln(carga,p.cantPedida);
		readln(carga,p.descripcion);
		write(arch, p);
	end;
	close(carga);
	close(arch);
end;
procedure crearMaestro(var mae: archMaestro;var carga: text; nombre: string);
var
	p: producto;
begin
	reset(carga);
	assign(mae,nombre);
	rewrite(mae);
	while(not eof(carga)) do
	begin
		readln(carga, p.cod);
		readln(carga, p.nombre);
		readln(carga, p.descripcion);
		readln(carga, p.codigodebarras);
		readln(carga, p.categoria);
		readln(carga, p.stockActual, p.stockMinimo); 
		write(mae,p);
	end;
	close(carga);
	close(mae);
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
        writeln('Codigo: ', p.cod, ' | Nombre: ', p.nombre, ' | Stock Final: ', p.stockActual);
    end;
    close(mae);
    writeln('------------------------------------');
end;
	
var
	det1,det2,det3 : archDetalle;
	mae: archMaestro;
	txtMae,txtDet1,txtDet2,txtDet3: text;
begin
	assign(txtMae, 'maestro.txt');
	assign(txtDet1, 'detalle1.txt');
	assign(txtDet2, 'detalle2.txt');
	assign(txtDet3, 'detalle3.txt');
	
	writeln('Creando archivos binarios a partir de los .txt...');
    
	crearMaestro(mae, txtMae, 'maestro.dat');
    crearUnDetalle(det1, txtDet1, 'det1.dat');
    crearUnDetalle(det2, txtDet2, 'det2.dat');
    crearUnDetalle(det3, txtDet3, 'det3.dat');
     
    writeln('Archivos creados correctamente.');
    writeln('Iniciando actualizacion...');

    actualizarMaestro(mae, det1, det2, det3);
	
	writeln('Actualizacion finalizada.');

	imprimirMaestro(mae);
	
	writeln('Presione ENTER para salir...');
    readln;
end.
