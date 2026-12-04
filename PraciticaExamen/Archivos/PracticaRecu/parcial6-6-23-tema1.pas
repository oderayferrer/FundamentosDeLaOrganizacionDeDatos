parcial tema1;

type
	
	producto = record
		codProd: integer;
		nombre:string[20];
		descripcion:string[50];
		precioCompra: real;
		precioVenta: real;
		ubicacion: string[20];
	end;
	
	archivo= file of producto;
	
procedure leerProducto(var p:producto);
begin
	writeln('Ingrese el codigo del producto');
    readln(p.codProd);
    writeln('Ingrese el nombre del producto');
    readln(p.nombre);
    writeln('Ingrese la descripcion del producto');
    readln(p.descripcion);
    writeln('Ingrese el precio de compra del producto');
    readln(p.precioCompra);
    writeln('Ingrese el precio de venta del producto');
    readln(p.precioVenta);
    writeln('Ingrese la ubicacion del producto');
    readln(p.ubicacion);
end;

function existeCodigo(var a: archivo; cod: integer): boolean;
var
	ok: boolean;
	data: producto;
begin
	ok:= false;
	while(not eof(archivo)) and (not ok) do
	begin
		read(a,data);
		if(data.codProd = cod) then
			ok:= true;
	end;
	close(a);
	existeCodigo:= ok;
end;

procedure agregarProducto(var arch: archivo);
var
	p,cabecera: producto;
begin
	leerProducto(p);
	if(not existeCodigo(arch,p.codProd))then
		reset(a);
		read(a,cabecera); //leo la cabecera
		if(cabecera.codProd = 0) then // si aun no se ha borrado nada voy al final del archivo y agrego
		begin 
			seek(arch, filesize(arch));
			write(a,p);
		end
		else
		begin
			seek(arch,cabecera.codProd *-1);
			read(arch,cabecera); //leo y pongo en cabecera lo que estaba contenido en esa posicion
			filepos(arch,filepos(arch)-1);//vuelvo porque al leer avance uni
			write(arch,p);//escribo el nuevo producto
			seek(arch,0);//voy a la cabecera
			write(arch,cabecera);//escribo la nueva cabecera
		end;
		close(a);
	end
	else
		writeln('El producto ingresado ya existe');
end;

procedure quitarProducto(var arch: archivo);
var
	codigo: integer;
	p,cabecera: producto;
begin
	writeln('Ingrese el codigo a eliminar');
	readln(codigo);
	if(existeCodigo(arch,codigo)then
	begin
		reset(arch);
		read(arch,cabecera);
		read(arch,p);
		while(p.codProd <> codigo) do
			read(arch,p);
		seek(arch,filepos(arch)-1); // vuelvo porque ya lo lei y avance por eso sali del while
		write(arch,cabecera);// escribo mi antigua cabecera en esa posicion
		cabecera.codProd:= (filePos(arch)-1) *-1; // el nuevo codigo de mi cabecera va a ser la posicion anterior que es donde borramos por menos 1 que es el indicador de borrado
		seek(arch,0); // vamos a la cabecera
		write(arch,cabecera);
		close(arch);
	end
	else
		writeln('El producto ingresado no existe');
end;
