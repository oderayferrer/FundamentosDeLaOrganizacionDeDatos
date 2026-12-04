program practicaexamen2;
const
	valoralto = 9999;
type
	tProducto = record
		codigo: integer;
		nombre: string[50];
		presentacion: string[100];
	end;
	
	tArchProductos = file of tProducto;

procedure agregar(var a: tArchProductos; producto: tProducto);
var
	cabecera: tProducto;
begin
	reset(a);
	read(a,cabecera);
	if(cabecera.codigo = 0) then
	begin
		seek(a,filesize(a));
		write(a,producto);
	end
	else
	begin
		seek(a,cabecera.codigo * -1);
		read(a,cabecera);
		seek(a,filepos(a)-1);
		write(a,producto);
		seek(a,0);
		write(a,cabecera);
	end;
	close(a);
end;

function existeProducto(var a: tArchProductos; codigo: integer): boolean;
var
	encontre: boolean;
	p: tProducto;
begin
	encontre := false;
	reset(a);
	seek(a,1);
	while(not eof(a)) and (not encontre) do
	begin
		read(a,p);
		if(p.codigo = codigo) and (p.codigo>0) then
			encontre:= true
	end;
	close(a);
	existeProducto:= encontre;
end;

procedure eliminar(var a: tArchProductos; producto: tProducto);
var
	cabecera,p: tProducto;
begin
	if(existeProducto(a,producto.codigo)) then
	begin
		reset(a);
		read(a,cabecera);
		read(a,p);
		
		while(p.codigo <> producto.codigo) do
			read(a,p);
		seek(a, filepos(a)-1);// si lo encontramos ya leimos ese registro hay que volver uno para atras para posicionarnos arriba del reg que deseamos borrar
		write(a,cabecera);// sobreescribimos el reg con la cabecera, para que persista quien es el anterior borrado
		p.codigo:= (filepos(a)-1)*-1;// calculamos la posicion del registro que acabamos de borrar
		seek(a,0);// volvemos al inicio osea la cabecera
		write(a,p);// escribimos la cabecera actualizada
		close(a);
	end;
end;
procedure importarTXT(var a: tArchProductos);
var
    carga: text;
    p, cabecera: tProducto;
begin
    assign(carga, 'productos.txt');
    reset(carga); { Abre el txt de lectura }
    
    rewrite(a); { Crea el archivo binario vacío }
    
    { inicializamos la cabecera }
    cabecera.codigo := 0; 
    cabecera.nombre := 'Cabecera';
    cabecera.presentacion := 'Registro control de bajas';
    write(a, cabecera); { Se guarda en la posición 0 }
    
    { Ahora leemos el txt y llenamos el binario }
    while (not eof(carga)) do begin
        readln(carga, p.codigo);
        readln(carga, p.nombre);
        readln(carga, p.presentacion);
        write(a, p); { Se guardan a partir de la posición 1 }
    end;
    
    writeln('Archivo binario creado exitosamente.');
    close(a);
    close(carga);
end;
procedure imprimir(var a: tArchProductos);
var
    p: tProducto;
begin
    reset(a); 
    
    // mo queremos imprimir la cabecera (posición 0) para saltarla, simplemente avanzamos el puntero a la posición 1.
    if (not eof(a)) then 
        seek(a, 1); 
        
    while (not eof(a)) do 
    begin
        read(a, p); 
        
        // solo imprimimos si el código es mayor a 0. los menores a 0 son registros borrados (huecos).
        if (p.codigo > 0) then 
        begin
            writeln('Codigo: ', p.codigo);
            writeln('Nombre: ', p.nombre);
            writeln('Presentacion: ', p.presentacion);
            writeln('-----------------------------------');
        end;
    end;
    
    close(a); //  cerramos el archivo al terminar
end;
var
    arch: tArchProductos;
    prodPrueba: tProducto;
begin
    assign(arch, 'productos.dat'); // Nombre del archivo binario físico
    
    // creamos el archivo
    importarTXT(arch);
    
    writeln('--- ARCHIVO ORIGINAL ---');
    imprimir(arch); // Llama a  función imprimir
    
    //intentamos eliminar el producto con código 20
    prodPrueba.codigo := 20; 
    eliminar(arch, prodPrueba);
    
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
