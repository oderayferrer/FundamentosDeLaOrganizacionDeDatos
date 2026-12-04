{5.​Suponga que trabaja en una oficina donde se encuentra instalada una red local (LAN). La misma está
conformada por 5 máquinas conectadas entre sí y a un servidor central.
Semanalmente, cada máquina genera un archivo detalle de logs que registra las sesiones abiertas por los
usuarios en cada terminal, junto con su duración. Cada archivo contiene los siguientes campos: código de
usuario, fecha y tiempo de sesión.
Se solicita desarrollar un procedimiento que reciba los archivos detalle y genere un archivo maestro con la
siguiente información: código de usuario, fecha y tiempo total de sesiones abiertas.
Notas:
●​​Cada archivo detalle está ordenado por código de usuario y fecha.
Un usuario puede iniciar más de una sesión el mismo día, ya sea en la misma máquina o en
diferentes máquinas.
El archivo maestro debe crearse en la siguiente ubicación física: /var/log.}

program ejercicio5;
const
	valoralto = '9999';
	DF= 5;
type
	subrango= 1.. DF;
	sesion = record
		cod: string[4];
		fecha:string;
		tiempo: real;
	end;
	
	maestro= file of sesion;
	detalle = file of sesion;
	
	vecDetalles = array[subrango] of detalle;
	vecRegistros = array[subrango] of sesion;

procedure leer(var det: detalle; var infoDet: sesion);
begin
    if(not eof(det)) then
        read(det, infoDet)
    else
        infoDet.codigo := valoralto;
end;
	
procedure crearUnSoloDetalle(var det: detalle);
var
	carga: txt;
	nombre: string;
	s: sesion;
begin
	writeln('Ingrese la ruta del detalle');
	readln(nombre);
	assign(carga,nombre);
	reset(carga);
	writeln('Ingrese un nombre para el archivo detalle');
	readln(nombre);
	assign(det,nombre);
	rewrite(det);
	while(not eof(carga)) do
	begin
		readln(carga, s.cod,s.fecha,s.tiempo);
		write(det,s);
	end;
	writeln('Archivo detalle creado con exito');
	close(det);
	close(carga);
end;
procedure crearDetalles(var vec: vecDetalles);
var
	i:subrango;
begin
	for i:= 1 to DF do
	begin
		crearUnSoloDetalle(vec[i]);
	end;
end;
procedure minimo(var vec:vecDetalles; var vecReg: vecRegistros; var min: sesion);
var
	i,pos:subrango;
begin
	min.cod:= valoralto;
	min.fecha:='ZZZ';
	for i:= 1 to DF do
	begin
		if(vecReg[i].cod < min.cod) or ((vecReg[i].cod = min.cod) and (vecReg[i].fecha<min.fecha)) then
		begin
			min:= vecReg[i];
			pos:=i;
		end;
	end;
	if(min.cod<>valoralto)then
		leer(vec[pos],vecReg[pos]);
end;

procedure crearMaestro(var mae: maestro; var vec: vecDetalles);
var
	min,aux:sesion;
	vecReg: vecRegistros;
	i: subrango;
begin
	assign(mae,'arcmaestro');
	rewrite(mae);
	for i:= 1 to DF do
	begin
		reset(vec[i]);
		leer(vec[i],vecReg[i]);
	end;
	minimo(vec,vecReg, min);
	while(min.cod <> valoralto) do
	begin
		aux.cod := min.cod;
		while(aux.cod = min.cod) do
		begin
			aux.fecha := min.fecha;
			aux.tiempo:= 0;
			while(aux.cod = min.cod) and (aux.fecha = min.fecha) do
			begin
				aux.tiempo:= aux.tiempo + min.tiempo;
				minimo(vec,vecReg,min);
			end;
			write(mae,aux);
		end;
	end;
	close(mae);
	for i:= 1 to DF do
		close(vec[i]);
end;
var
    vecDet: vecDetalles;
    mae: maestro;
begin
    crearDetalles(vecDet);
    crearMaestro(mae, vecDet);
    imprimirMaestro(mae);
end.
