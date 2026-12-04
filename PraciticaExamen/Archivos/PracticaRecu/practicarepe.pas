program practica;

type
	infoArch = record
		cod: integer;
		nombre: string[20];
		descripcion: string[50];
		precioCompra: real;
		precioVenta: real;
		ubicacion: string[20];
	end;
	
	archivo = file of infoArch;
	
	
procedure leerProducto(var p: producto);
begin
	writeln('Ingrese codigo de producto');
	readln(p.cod);
	writeln('Ingrese nombre del producto');
	readln(p.nombre);
	writeln('Ingrese descripcion de producto');
	readln(p.descripcion);
	writeln('Ingrese precio de compra');
	readln(p.precioCompra);
	writeln('Ingrese precio venta');
	readln(p.precioVenta);
	writeln('Ingrese ubicacion');
	readln(p.ubicacion);
end;


procedure existeProducto(var arch: archivo; cod: integer);
var
	p: infoArch;
	ok: boolean;
begin
	ok:= false;
	reset(arch);
	while(not eof(arch)) and (not ok) do
	begin
		read(arch,p);
		if(p.cod = cod) then
			ok:= true;
	end;
	close(arch);
	existeProducto:= ok;
end;

procedure agregarProducto(var arch: archivo);
var
	p,cabecera: infoArch;
	
begin
	leerProducto(p);
	if(not existeProducto(arch,p))then
	begin
		reset(arch);
		read(arch,cabecera);
		read(arch,p);
		if(cabecera.cod = 0) then
		begin
			seek(arch,filesize(arch));
			write(arch, p);
			
		end
		else
		begin
			seek(arch, cabecera.cod * -1);
			read(arch,cabecera);
			seek(arch,filepos(arch) -1);
			write(arch, p);
			seek(arch,0);
			write(arch,cabecera);
		end;
		close(arch);
	end
	else
		writeln('El producto ya existe');
end;

procedure quitarProducto(var arch: archivo);
var
	p,cabecera: infoArch;
	cod: integer;
begin
	writeln('Ingrese el codigo de producto a borrar');
	readln(cod);
	if(existeProducto(arch,cod)then
	begin
		reset(arch);
		read(arch,cabecera);
		read(arch,p);
		while(p.cod <> cod) do
			read(arch,p);
		seek(arch,filepos(arch)-1);
		write(arch,cabecera);
		cabecera.cod:= (filepos(arch) -1)* -1;
		seek(arch,0);
		write(arch,cabecera);
		close(arch);
	end
	else
		writeln('El producto que desea borrar no existe');
end;
