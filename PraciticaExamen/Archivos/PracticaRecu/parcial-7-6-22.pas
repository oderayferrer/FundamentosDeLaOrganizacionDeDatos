program examen;
const
	valoralto = 'ZZZZ';
type
	infoArch = record
		razon: string[20];
		genero: string[20];
		nombre: string[20];
		precio: real;
		cantV: integer;
	end;
	
	tArchivo = file of infoArch;
	
procedure leer(var arch: tArchivo; var data:infoArch);
begin
	if(not eof(arch)) then
		read(arch,data)
	else
		data.razon:= valoralto;
end;	

procedure corteDeControl(var arch:tArchivo);
var
	razonActual,generoActual,libroActual: string;
	cantActual: integer;
	montoRazon,montoGenero,montoTotal,precio: real; 
	data: infoArch;
begin
	reset(arch);
	read(arch,data);
	montoTotal:= 0;
	while(data.razon <> valoralto) do
	begin
		razonActual:=  data.razon;
		writeln('Libreria :', razonActual);
		montoRazon:=0;
		while(data.razon = razonActual) do
		begin
			montoGenero:= 0;
			generoActual:= data.genero;
			writeln('Genero: ', generoActual);
			while(data.razon = razonActual) and (data.genero = generoActual) do
			begin
				libroActual:= data.nombre;
				precio:= data.precio;
				cantActual:= 0;
				writeln('Nombre de libro: ', libroActual);
				while(data.razon = razonActual) and (data.genero = generoActual) and (data.nombre = libroActual) do
				begin
					cantActual:= cantActual + data.cantV;
					leer(arch,data);
				end;
				writeln('Total vendido libro ', libroActual, ' : ', cantActual);
			end;
			montoGenero:= precio * cantActual;
			writeln('Monto vendido genero ', generoActual, ' : ', montoGenero:0:2);
		end;
		montoRazon:= montoRazon + montoGenero;
		writeln('Monto vendido libreria ', razonActual, ' : ', montoRazon:0:2);
	end;
	montoTotal:= montoTotal + montoRazon;
	writeln('Monto total librerias :', montoTotal:0:2);
	close(arch);
end;
	
