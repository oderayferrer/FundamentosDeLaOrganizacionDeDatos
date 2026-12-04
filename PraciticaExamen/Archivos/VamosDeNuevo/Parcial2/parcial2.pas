program parcial2;

type
	tProducto = record
		codigo: integer;
		nombre: string[50];
		presentacion: string[100];
	end;
	tArchProductos = file of tProducto;
	
procedure agregar( var a: tArchProductos; producto: tProducto);
var
	cabecera: tProducto;
begin
	reset(a);
	read(a,cabecera);
	if(cabecera.codigo = 0)then
	begin
		seek(a,filesize(a));
		write(a,producto);
	end
	else
	begin
		seek(a,cabecera.codigo * -1);{busco la posicion guardada en la cabecera}
		read(a,cabecera);{leo lo que contiene esa posicion}
		seek(a,filepos(a)-1);{al leer avance asi que vuelvo}
		write(a,producto);{escribo en esa posicion el archivo agregado}
		seek(a,0);{voy a la cabecera}
		write(a,cabecera);{escribo en la cabecera la direccion que quedo guardada como la ultima borrada}
	end;
end;	

function existeProducto(var a: tArchProductos; cod: integer): boolean;
var
	encontre: boolean;
	p: tProducto;
begin
	encontre:= false;
	reset(a);
	while(not eof(a)) and (not encontre) do
	begin
		read(a,p);
		if(p.codigo = cod) then
			encontre:= true;
	end;
	close(a);
	existeProducto:= encontre;
end;

procedure eliminar( var a: tArchProductos; producto: tProducto);
var
	p,cabecera: tProducto;
begin
	if(existeProducto(a,producto.codigo))then
	begin
		reset(a);
		read(a,cabecera);
		read(a,p);
		while(p.codigo <> producto.codigo) do
			read(a,p);
		seek(a,filepos(a)-1);// si lo encontramos ya leimos el reg por lo que tenemos que volver uno para atras
		write(a,cabecera);//sobreescribimos el reg con la cabecera, es decir el anterior ultimo eliminado
		p.codigo := (filepos(a)-1) * -1;// la nueva posicion de la cabecera va a ser la pos en la que estamos por menos uno como marcador
		seek(a,0);
		write(a,p);
		close(a);
	end;
end;	

procedure importarTXT(var a: tArchProductos);
var
	carga: text;
	p,cabecera: tProducto;
begin
	assign(carga,'productos.txt');
	reset(carga);
	
	rewrite(a);
	
	cabecera.codigo:= 0;
	cabecera.nombre:= 'cabecera';
	cabecera.presentacion:= 'control de bajas';
	
	write(a,cabecera);
	
	while(not eof(carga)) do
	begin
		with p do
		begin
			readln(carga, codigo);
			readln(carga, nombre);
			readln(carga, presentacion);
			write(a,p);
		end;
	end;
	writeln('archivo binario creado a partir del .txt');
	close(carga);
	close(a);
end;

procedure imprimir(var a: tArchProductos);
var
	p: tProducto;
begin
	reset(a);
	
	if(not eof(a)) then
		read(a,p);
	while(not eof(a)) do
	begin
		read(a,p);
		if(p.codigo > 0) then
		begin
			writeln(' Codigo: ', p.codigo);
			writeln(' Nombre: ', p.nombre);
			writeln(' Presentacion: ', p.presentacion);
			writeln('-----------------------------------');
		end;
	end;
	close(a);
end;

var
	arch: tArchProductos;
	prodPrueba: tProducto;
begin
	assign(arch,'archivoProductos.dat');//nombre del archivo binario fisico
	
	importarTXT(arch);//cargamos el archivo a partir de un txt
	
	writeln('--- ARCHIVO ORIGINAL ---');
    imprimir(arch); // Llama a  función imprimir
	
	prodPrueba.codigo:= 20;
	eliminar(arch,prodPrueba);
	
	writeln('--- ARCHIVO DESPUES DE ELIMINAR EL 20 ---');
	imprimir(arch); //  ya no debería salir el Azúcar
	
	// probamos agregar un producto nuevo
    prodPrueba.codigo := 99;
    prodPrueba.nombre := 'Galletitas';
    prodPrueba.presentacion := 'Paquete 250 gr';
    agregar(arch, prodPrueba);
    
    writeln('--- ARCHIVO DESPUES DE AGREGAR GALLETITAS ---');
    imprimir(arch); // galletitas debería haber ocupado el lugar del Azúcar
    
end.
