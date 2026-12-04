{7.​ Se dispone de un archivo maestro con información de los alumnos de la Facultad de Informática. Cada
registro del archivo maestro contiene: código de alumno, apellido, nombre, cantidad de cursadas
aprobadas y cantidad de materias con final aprobado. El archivo maestro está ordenado por código de
alumno.
Además, se dispone de dos archivos detalle con información sobre el desempeño académico de los
alumnos: un archivo de cursadas y un archivo de exámenes finales.
El archivo de cursadas contiene información sobre las materias cursadas por los alumnos. Cada registro
incluye: código de alumno, código de materia, año de cursada y resultado (solo interesa determinar si la
cursada fue aprobada o desaprobada).
Por su parte, el archivo de exámenes finales contiene información sobre los exámenes rendidos. Cada
registro incluye: código de alumno, código de materia, fecha del examen y nota obtenida.
Ambos archivos detalle están ordenados por código de alumno y código de materia, y pueden contener
cero, uno o más registros por alumno.
Un alumno puede cursar una misma materia varias veces, así como también rendir el examen final en
múltiples ocasiones.
Se solicita desarrollar un programa que actualice el archivo maestro, modificando la cantidad de cursadas
aprobadas y la cantidad de materias con final aprobado, a partir de la información contenida en los archivos
detalle.
Las reglas de actualización son las siguientes:
●​●​Si un alumno aprueba una cursada, se incrementa en uno la cantidad de cursadas aprobadas.
Si un alumno aprueba un examen final (nota mayor o igual a 4), se incrementa en uno la cantidad de
materias con final aprobado.
Notas:
●​●​Los archivos deben procesarse en un único recorrido.
No es necesario verificar inconsistencias en la información de los archivos detalle. En particular, se
garantiza que un alumno no puede aprobar más de una vez la cursada de una misma materia. De
manera análoga, tampoco puede aprobar más de una vez el examen final de una misma materia.}
program ejercicio7;

const
	valoralto = 999;
type
	infoMaestro = record
		codigoAlumno: integer;
		cantCurApr: integer;
		cantMatFinApr: integer;
		apellido: string[30];
		nombre: string[30];
	end;
	
	infoDetalleCursada = record
		codigoAlumno: integer;
		codigoMateria: integer;
		anioCursada: integer;
		resultado: boolean;
	end;
	
	infoDetalleFinales= record
		codigoAlumno: integer;
		codigoMateria: integer;
		nota: real;
		fechaExamen: string;
	end;
	
	maestro = file of infoMaestro;
	detalleCursada = file of infoDetalleCursada;
	detalleFinales = file of infoDetalleFinales;
	
procedure leerCursada(var arch: detalleCursada ; var dato:infoDetalleCursada);
begin
	if(not eof(arch))then
		read(arch,dato)
	else dato.codigoAlumno:= valoralto;
end;

procedure leerFinal(var arch: detalleFinales; var dato:infoDetalleFinales);
begin
	if(not eof(arch))then
		read(arch,dato)
	else dato.codigoAlumno:= valoralto;
end;

procedure leerMaestro(var arch: maestro; var dato: infoMaestro);
begin
	if(not eof(arch)) then
		read(arch, dato)
	else	dato.codigoAlumno:= valoralto;
end;

function minimo(c1,c2: integer): integer;
begin
	if(c1<c2) then minimo:= c1
	else minimo:=c2;
end;

procedure actualizarMaestro(var mae: maestro; var detC: detalleCursada; var detF: detalleFinales);
var
	regM: infoMaestro;
	regC: infoDetalleCursada;
	regF: infoDetalleFinales;
	auxCod: integer;
begin
	reset(mae); reset(detC); reset(detF);
	
	leerCursada(detC,regC);
	leerFinal(detF,regF);
	leerMaestro(mae,regM);
	while(regC.codigoAlumno <> valoralto) or (regF.codigoAlumno <> valoralto) do
	begin
		auxCod:= minimo(regC.codigoAlumno, regF.codigoAlumno);
		
		while(regM.codigoAlumno <> auxCod) and(regM.codigoAlumno <> valorAlto)do
		begin
			leerMaestro(mae,regM);
		end;	
		while(regC.codigoAlumno = auxCod) do
		begin
			if(regC.resultado) then regM.cantCurApr:= regM.cantCurApr + 1;
			leerCursada(detC, regC);
		end;
		
		while(regF.codigoAlumno = auxCod) do
		begin
			if(regF.nota >= 4) then
				regM.cantMatFinApr:= regM.cantMatFinApr +1;
			leerFinal(detF,regF);
		end;
		
		seek(mae,filepos(mae)-1);
		write(mae,regM);
	end;
	close(mae); close(detC);
	close(detF);
end;

procedure importarMaestro(var mae:maestro);
var
	txt: text;
	p: infoMaestro;
begin
	assign(txt, 'maestro.txt');
	reset(txt);
	rewrite(mae);
	
	while(not eof(txt)) do
	begin
		readln(txt, p.codigoAlumno, p.cantCurApr, p.cantMatFinApr, p.apellido);
		readln(txt, p.nombre);
		write(mae, p); 
	end;
	close(mae); close(txt);
end;

procedure importarCursadas(var detC: detalleCursada);
var
    txt: Text;
    rc: infoDetalleCursada;
    resAux: integer; { Para leer el 1 o 0 del texto }
begin
    assign(txt, 'cursadas.txt');
    reset(txt);
    rewrite(detC);
    while (not eof(txt)) do begin
        readln(txt, rc.codigoAlumno, rc.codigoMateria, rc.anioCursada, resAux);
        
        { Convertimos el entero a boolean para el registro binario }
        if (resAux = 1) then rc.resultado := True
        else rc.resultado := False;
        
        write(detC, rc);
    end;
    close(detC); close(txt);
end;

procedure importarFinales(var detF: detalleFinales);
var
    txt: Text;
    rf: infoDetalleFinales;
begin
    assign(txt, 'finales.txt');
    reset(txt);
    rewrite(detF);
    while (not eof(txt)) do begin
        readln(txt, rf.codigoAlumno, rf.codigoMateria, rf.nota, rf.fechaExamen);
        write(detF, rf);
    end;
    close(detF); close(txt);
end;

procedure imprimirMaestro(var mae: maestro);
var
	regM: infoMaestro;
begin
	reset(mae);
	writeln('--- LISTADO DE ALUMNOS ACTUALIZADO ---');
    writeln('CODIGO | APELLIDO Y NOMBRE | CURSADAS | FINALES');
    writeln('------------------------------------------------');
	
	while(not eof(mae)) do
	begin
		read(mae,regM);
		
		with regM do 
		begin
			writeln(codigoAlumno, ' | ', apellido, ' ', nombre, 
                    ' | ', cantCurApr, ' | ', cantMatFinApr);
		end;
	end;
	close(mae);
end;

var 
	mae: maestro;
	detC: detalleCursada;
	detF: detalleFinales;
begin 
	assign(mae, 'maestro_alumnos.dat');
	assign(detC, 'detalle_cursadas.dat');
	assign(detF, 'detalle_finales.dat');
	
	importarMaestro(mae);
	importarCursadas(detC);
	importarFinales(detF);
	
	actualizarMaestro(mae, detC, detF);
	
	imprimirMaestro(mae);
	
	
end.
