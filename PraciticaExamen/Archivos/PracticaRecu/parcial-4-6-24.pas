program examen;
const
	valoralto= 9999;
type
	info = record
		cod: integer;
		dni: integer;
		num: integer;
		fecha: string[20];
		monto: real;
	end;
	
	archivo = file of info;
	
procedure leer(var arch: archivo;var data: info);
begin
	if(not eof(arch))then
		read(arch,data)
	else
		data.cod:= valoralto;
end;

procedure procesar(var arch: archivo; var txt: text);
var
	codActual, dniActual, cantEmp, cantTotal,cantSucu: integer;
	monto, montoEmpleado, montoSucursal,montoEmpresa: real;
	fechaActual: string;
	reg: info;
begin
	reset(arch);
	rewrite(txt);
	leer(arch,reg);
	cantTotal:=0;
	montoEmpresa:=0;
	writeln(txt, ' Informe de ventas de la empresa');
	while(reg.cod <> valoralto) do
	begin
		codActual:= reg.cod;
		montoSucursal:=0;
		cantSucu:=0;
		writeln(txt,'Sucursal actual :', codActual);
		while(reg.cod = codActual) do
		begin
			dniActual:= reg.dni;
			cantEmp:= 0;
			montoEmpleado:= 0;
			writeln(txt,' Empleado DNI : ', dniActual);
			while(reg.cod = codActual) and (reg.dni = dniActual) do
			begin
				fechaActual:= reg.fecha;
				writeln(txt,'Fecha : ',fechaActual);
				while(reg.cod = codActual) and (reg.dni =  dniActual) and ( reg.fecha = fechaActual) do
				begin
					cantEmp:= cantEmp + 1;
					montoEmpleado:= montoEmpleado + reg.monto;
					read(mae,reg);
				end;
			end;
			writeln(txt,'Cantidad de ventas del empleado ', cantEmp);
			writeln(txt,'Monto de ventas: ', montoEmpleado:0:2);
			cantSucu:= cantSucu + cantEmp;
			montoSucursal := montoSucursal + montoEmpleado;
		end;
		writeln(txt,'Cantidad de ventas de sucursal ', cantSucu);
		writeln(txt,'Monto total vendido por sucursal : ',montoSucursal);
		montoEmpresa:= montoEmpresa + montoSucursal;
		cantTotal:= cantTotal + cantSucu;
	end;
	writeln(txt,'Cantidad de ventas de la empresa ', cantTotal);
	writeln(txt,'Monto total vendido por la empresa ', montoEmpresa);
	close(arch);
	close(txt);
end;
