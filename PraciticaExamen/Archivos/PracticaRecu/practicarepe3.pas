program parcial;
const
	valoralto = 9999;
	
type
	infoArch = record
		codEquipo: integer;
		nombre: string[20];
		anio: integer;
		codTorneo: integer;
		codRival: integer;
		golFavor: integer;
		golContra: integer;
		puntos: integer;
	end;
	archivo = file of infoArch;
	
procedure leer(var arch: archivo; var data: infoArch);
begin
	if(not eof(arch)) then
		read(arch,data)
	else
		data.anio:= 9999;
end;

procedure maximo( nomAct: string; cantAct:integer;var nombreMax: string; var maximo: integer);
begin
	if(cantAct > maximo) then
	begin
		maximo:= cantAct;
		nombreMax:= nomAct;
	end;
end;

procedure informeEnPantalla(var arch: archivo);
var
	reg: infoArch;
	anioActual, torneoActual, maximo, equipoActual, golFavor, golContra, ganados, perdidos, empatados: integer;
	nombreActual, nombreMax: string;
begin
	
	reset(arch);
	read(arch,reg);
	while(reg.anio<>valoralto) do
	begin
		anioActual:= reg.anio;
		writeln('Anio: ', anioActual);
		while(reg.anio = anioActual) do
		begin
			torneoActual:= reg.codTorneo;
			maximo:= -1;
			writeln('Torneo: ', torneoActual);
			while(reg.anio = anioActual) and (reg.codTorneo = torneoActual)do
			begin
				nombreActual:= reg.nombre;
				equipoActual:= reg.codEquipo;
				writeln(equipoActual, ' nombre: ', nombreActual);
				golFavor:= 0;
				golContra:= 0;
				ganados:=0;
				perdidos:=0;
				empatados:=0;
				while(reg.anio = anioActual) and (reg.codTorneo = torneoActual) and (reg.codEquipo = equipoActual) do
				begin
					golFavor := golFavor + reg.golFavor;
					golContra:= golContra + reg.golContra;
					case reg.puntos of
					begin
						0: perdidps:= perdidos + 1;
						1:  empatados:= empatados + 1;
						3: ganados:= ganados + 1;
					end;
					leer(arch,reg);
				end;
				writeln('Cantidad total de goles a favor ', golFavor);
				writeln('Cantidad total de goles en contra ', golContra);
				writeln('Diferencia de goles ', golesFavor - golesContra);
				writeln('Cantidad de partidos ganados ', ganados);
				writeln('Cantidad de partidos perdidos ',perdidos);
				writeln('Cantidad de partidos empatados ', empatados);
				writeln('Cantidad total de puntos del torneo del equipo ', empatados + (ganados*3));
				writeln('-------------------------------------------------');
				maximo(nombreActual, (empatados + (ganados*3),nombreMax,maximo);
			end;
			writeln('El equipo ', nombreMax, ' fue campeon del torneo ', torneoActual, ' del anio ', anioActual);
			writeln('---------------------------------------');
		end;
		writeln('---------------------------------------');
	end;
	close(arch);
end;
