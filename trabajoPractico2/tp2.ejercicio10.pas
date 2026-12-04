{10.​ Se necesita contabilizar los votos de las diferentes mesas electorales registradas por provincia y
localidad. Para ello, se posee un archivo con la siguiente información: código de provincia, código de
localidad, número de mesa y cantidad de votos en dicha mesa. Presentar en pantalla un listado como se
muestra a continuación:
Código de Provincia
Código de Localidad
 Total de Votos
................................
 ......................
................................
 ......................

Total de Votos Provincia: ____
Código de Provincia
Código de Localidad
 Total de Votos
................................
 ......................
Total de Votos Provincia: ___
…………………………………………………………..
Total General de Votos: ___
NOTA: La información está ordenada por código de provincia y código de localidad.}
program ejercicio10;
const
	valoralto = 9999;
type
	infoArchivo = record
		codProv: integer;
		codLoc: integer;
		numMesa: integer;
		cantVot: integer;
	end;
	
archivoVotos = file of infoArchivo;

procedure leerArchivo(var arch: archivoVotos; var dato: infoArchivo);
begin
	if(not eof(arch))do
		read(arch,dato)
	else dato.codProv:= valoralto;
end;

procedure procesarElecciones(var arch: archivoVotos);
var
	reg: infoArchivo;
	totalGeneral,totalProvincia,totalLocalidad: integer;
	provActual,locActual: integer;
begin
	reset(arch);
	leerArchivo(arch,reg);
	
	totalGeneral:= 0;
	while(reg.codProv <> valoralto)do
	begin
		writeln('Codigo de provincia: ', reg.codProv);
		provActual:= reg.codProv;
		totalProvincia:= 0;
		
		while(reg.codProv = provActual) do
		begin
			writeln('Codigo de localidad: ', reg.codLoc);
			locActual:= reg.codLocalidad;
			totalLocalidad:= 0;
			
			while(reg.codProv = provActual) and(reg.codLoc = locActual)do
			begin
				totalLocalidad:= totalLocalidad + reg.cantVotos;
				leerArchivo(arch,reg);
			end;
			writeln(' Total de votos: ', totalLocalidad);
			writeln('...........................');
		
			totalProvincia:= totalProvincia + totalLocalidad;
		end;
		writeln('Total de votos Provincia ', totalProvincia);
		writeln('............................');
		totalGeneral:= totalGeneral+ totalProvincia;
	end;
	writeln('.......................');
	writeln('Total general de votos: ', totalGeneral);
	
	close(arch);

var
	archVotos: archivoVotos;
	nombreFisico: string;
begin
	writeln('Ingrese el nombre del archivo de votos');
	readln(nombreFisico);
	
	assign(archVotos,nombreFisico);
	
	
end.

end;
