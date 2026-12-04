program parcial1;
const
	valoralto = 9999;
type
	producto = record
		cod: integer;
		nombre: string[20];
		descripcion: string[50];
		codBarras: integer;
		categoria: integer;
		stockAct: integer;
		stockMin: integer;
	end;
	
	pedido = record
		cant: integer;
		descripcion: string[50];
	end;
	
	maestro = file of producto;
	detalle = file of pedido;
	
	procedure leer(var arch: detalle; var data: pedido);
	begin
		if(not eof(arch)) then
			read(arch,data)
		else
			data.cod := valoralto;
	end;

	procedure minimo(var det1,det2,det3: detalle; var regd1,regd2,regd3,min: pedido);
	begin
		if(regd1.cod <= regd2.cod) && (regd1.cod <= regd3.cod) then begin
			min:= regd1;
			leer(det1,regd1);
		end
		if(regd2.cod <= regd3.cod) then begin
			min:= regd2;
			leer(det2.regd2);
		end
		else begin
			min:= regd3;
			leer(det3,regd3);
		end;
	end;
	
	procedure actualizarMaestro(var mae: maestro; var det1,det2,det3: detalle);
	var
		r1,r2,r3,min: pedido;
		regM: producto; 
	begin
		reset(mae);
		reset(det1);
		reset(det2);
		reset(det3);
		leer(det1,r1);
		leer(det2,r2);
		leer(det3,r3);
		leer(mae,regM);
		minimo(det1,det2,det3,r1,r2,r3,min);
		while(min.cod <> valoralto) do
		begin
			while(regM.cod <> min.cod) do 
				read(mae,regM);
			while(regM.cod = min.cod) do
			begin
				if(regM.stockAct > min.cant) then
				begin
					regM.stockAct:= regM.stockAct - min.cant;
				end
				else 
				begin
					writeln('No pudo satisfacerse el pedido en su totalidad por falta de ',min.cant - regM.stockAct, ' productos' );
					regM.stockAct:= 0;
				end;
				minimo(det1,det2,det3,r1,r2,r3,min);
			end;
			if(regM.stockAct < regM.stockMin) then
				writeln('El stock del producto ', regM.cod, ' quedo por debajo del minimo, pertenece a la categoria ', regM.categoria);
			seek(mae, filepos(mae - 1);
			write(mae, regM);
		end;
		close(mae);
		close(det1);
		close(det2);
		close(det3);
	end;
