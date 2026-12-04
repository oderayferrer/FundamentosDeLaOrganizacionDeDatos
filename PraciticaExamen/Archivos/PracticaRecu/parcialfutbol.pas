program futbol;
const
	valoralto=9999;
type
	infoMae = record
		codEquipo: integer;
		nombre:string[20];
		anio: integer;
		codTorneo: integer;
		codRival: integer;
		golesAFavor: integer;
		golesEnContra: integer;
		puntos: integer;
	end;
	
	archMae = file of infoMae;

procedure leer(var arch: archMae; var data: infoMae);
begin
	if(not eof(arch)then
		read(arch,data)
	else
		data.anio:= valoralto;
end;

procedure maximo(nomAct: string; cantAct: integer; var nomMax: string; var cantMax: integer);
begin
	if(cantAct > cantMax)then
	begin
		cantMax:= cantAct;
		nomMax:= nomAct;
	end;
end;

procedure corteDeControl(var mae: archMae);
var
	anioActual,torneoActual,maximo,equipoActual,cantFavor,cantContra,ganados,perdidos,empatados: integer;
	nombreActual,nombreMaximo:string;
	regM: infoMae;
begin
	reset(mae);
	leer(mae,regM);
	while(regM.anio <> valoralto) do
	begin
		anioActual:= regM.anio;
		writeln('Anio ', anioActual);
		while(regM.anio = anioActual) do
		begin
			torneoActual:= regM.codTorneo;
			writeln('Torneo ', torneoActual);
			maximo:= -1;
			nombreMaximo:='';
			while(regM.anio = anioActual) and (regM.codTorneo = torneoActual) do
			begin
				nombreActual:= regM.nombre;
				equipoActual:= regM.codEquipo;
				writeln('Equipo ', equipoActual, ' nombre: ',nombreActual);
				while(regM.anio = anioActual) and (regM.codTorneo = torneoActual) and (regM.codEquipo = equipoActual)do
				begin
					cantFavor:= cantFavor + regM.golesAFavor;
					cantContra := cantContra + regM.golesEnContra;
					case regM.puntos of
						0: perdidos := perdidos + 1;
						1:	empatados:= empatados + 1;
						3:	ganados:= ganados + 1;
					end;
					leer(mae,regM);
				end;
				writeln('Cantidad total de goles a favor del equipo ', equipoActual, ' es: ', cantFavor);
				writeln('Cantidad total de goles en contra del equipo ', equipoActual, ' es: ', cantContra);
				writeln('Diferencia de goles : ', cantFavor-cantContra);
				writeln('Cantidad de partidos ganados del equipo: ', equipoActual, ' es ', ganados);
				writeln('Cantidad de partidos perdidos del equipo: ', equipoActual, ' es ', perdidos);
				writeln('Cantidad de partidos empatados del equipo: ', equipoActual, ' es ', perdidos);
				writeln('Cantidad total de puntos en el torneo :',empatados + (ganados * 3));
				writeln('---------------------------------------------');
				maximo(nombreActual,empatados + (ganados*3),nombreMaximo,maximo);
			end;
			writeln('El equipo ', nombreMaximo, ' fue campeon del torneo ', torneoActual, 'del anio ', anioActual);
			writeln('---------------------------------------');
		end;
		writeln('---------------------------------------');
	end;
	close(mae);
end;
