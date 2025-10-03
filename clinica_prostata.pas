program SistemaClinicaProstata;

uses crt;

const
  MAX_PACIENTES = 100;
  PAGO_INGRESO = 250;
  PAGO_DIA = 350;
  PAGO_OP_A = 150;
  PAGO_OP_B = 200;
  PAGO_OP_C = 300;
  PAGO_OP_D = 800;

type
  TPaciente = record
    apellidoNombre: string[30];
    cedula: string[9];
    edad: integer;
    sexo: char;
    direccion: string[30];
    telefono: string[12];
    diasHospitalizacion: integer;
    tipoOperacion: char;
    activo: boolean;
  end;

var
  pacientes: array[1..MAX_PACIENTES] of TPaciente;
  numPacientes: integer;

{Procedimiento para inicializar el sistema}
procedure Inicializar;
var
  i: integer;
begin
  numPacientes := 0;
  for i := 1 to MAX_PACIENTES do
    pacientes[i].activo := false;
end;

{Función para validar cédula (solo números)}
function ValidarCedula(ced: string): boolean;
var
  i: integer;
  valida: boolean;
begin
  valida := true;
  if length(ced) <> 8 then
    valida := false
  else
    for i := 1 to length(ced) do
      if not (ced[i] in ['0'..'8']) then
        valida := false;
  ValidarCedula := valida;
end;

{Función para validar edad}
function ValidarEdad(edad: integer): boolean;
begin
  ValidarEdad := (edad > 0) and (edad <= 120);
end;

{Función para validar sexo}
function ValidarSexo(sexo: char): boolean;
begin
  ValidarSexo := (upcase(sexo) = 'M') or (upcase(sexo) = 'F');
end;

{Función para validar teléfono}
function ValidarTelefono(tel: string): boolean;
var
  i: integer;
  valido: boolean;
begin
  valido := true;
  if (length(tel) < 7) or (length(tel) > 12) then
    valido := false
  else
    for i := 1 to length(tel) do
      if not (tel[i] in ['0'..'9', '-', '+', ' ']) then
        valido := false;
  ValidarTelefono := valido;
end;

{Función para validar días de hospitalización}
function ValidarDias(dias: integer): boolean;
begin
  ValidarDias := (dias >= 0) and (dias <= 365);
end;

{Función para validar tipo de operación}
function ValidarOperacion(op: char): boolean;
begin
  ValidarOperacion := upcase(op) in ['A', 'B', 'C', 'D'];
end;

{Función para buscar paciente por cédula}
function BuscarPaciente(cedula: string): integer;
var
  i: integer;
begin
  BuscarPaciente := -1;
  for i := 1 to numPacientes do
    if (pacientes[i].cedula = cedula) and (pacientes[i].activo) then
    begin
      BuscarPaciente := i;
      break;
    end;
end;

{Función para calcular el costo total de un paciente}
function CalcularCosto(diasHosp: integer; tipoOp: char): real;
var
  costoTotal, costoOperacion: real;
begin
  costoTotal := PAGO_INGRESO + (diasHosp * PAGO_DIA);
  
  case upcase(tipoOp) of
    'A': costoOperacion := PAGO_OP_A;
    'B': costoOperacion := PAGO_OP_B;
    'C': costoOperacion := PAGO_OP_C;
    'D': costoOperacion := PAGO_OP_D;
  else
    costoOperacion := 0;
  end;
  
  costoTotal := costoTotal + costoOperacion;
  CalcularCosto := costoTotal;
end;

{Procedimiento para ordenar pacientes por cédula (Bubble Sort)}
procedure OrdenarPorCedula;
var
  i, j: integer;
  temp: TPaciente;
begin
  for i := 1 to numPacientes - 1 do
    for j := 1 to numPacientes - i do
      if pacientes[j].cedula > pacientes[j + 1].cedula then
      begin
        temp := pacientes[j];
        pacientes[j] := pacientes[j + 1];
        pacientes[j + 1] := temp;
      end;
end;

{Procedimiento para incluir un nuevo paciente}
procedure IncluirPaciente;
var
  ced: string;
  ed: integer;
  sx: char;
  tel: string;
  dias: integer;
  op: char;
begin
  clrscr;
  writeln('===============================================');
  writeln('           INCLUIR NUEVO PACIENTE');
  writeln('===============================================');
  writeln;
  
  if numPacientes >= MAX_PACIENTES then
  begin
    writeln('ERROR: Base de datos llena.');
    writeln('Presione cualquier tecla para continuar...');
    readkey;
    exit;
  end;
  
  {Validación de cédula}
  repeat
    write('Cedula de identidad (9 digitos): ');
    readln(ced);
    if not ValidarCedula(ced) then
      writeln('ERROR: Cedula invalida. Debe tener 9 digitos numericos.');
  until ValidarCedula(ced);
  
  if BuscarPaciente(ced) <> -1 then
  begin
    writeln('ERROR: Ya existe un paciente con esa cedula.');
    writeln('Presione cualquier tecla para continuar...');
    readkey;
    exit;
  end;
  
  inc(numPacientes);
  pacientes[numPacientes].cedula := ced;
  
  write('Apellido y Nombre: ');
  readln(pacientes[numPacientes].apellidoNombre);
  
  {Validación de edad}
  repeat
    write('Edad: ');
    readln(ed);
    if not ValidarEdad(ed) then
      writeln('ERROR: Edad invalida (debe ser entre 1 y 120).');
  until ValidarEdad(ed);
  pacientes[numPacientes].edad := ed;
  
  {Validación de sexo}
  repeat
    write('Sexo (M/F): ');
    readln(sx);
    if not ValidarSexo(sx) then
      writeln('ERROR: Sexo invalido. Ingrese M o F.');
  until ValidarSexo(sx);
  pacientes[numPacientes].sexo := upcase(sx);
  
  write('Direccion: ');
  readln(pacientes[numPacientes].direccion);
  
  {Validación de teléfono}
  repeat
    write('Telefono: ');
    readln(tel);
    if not ValidarTelefono(tel) then
      writeln('ERROR: Telefono invalido.');
  until ValidarTelefono(tel);
  pacientes[numPacientes].telefono := tel;
  
  {Validación de días}
  repeat
    write('Dias de hospitalizacion: ');
    readln(dias);
    if not ValidarDias(dias) then
      writeln('ERROR: Dias invalidos (0-365).');
  until ValidarDias(dias);
  pacientes[numPacientes].diasHospitalizacion := dias;
  
  {Validación de operación}
  writeln;
  writeln('Tipos de operacion:');
  writeln('  A - Prostatitis cronica');
  writeln('  B - Prostatitis bacteriana aguda');
  writeln('  C - Prostatitis bacteriana cronica');
  writeln('  D - Cancer de prostata');
  repeat
    write('Tipo de Operacion (A/B/C/D): ');
    readln(op);
    if not ValidarOperacion(op) then
      writeln('ERROR: Tipo de operacion invalido. Ingrese A, B, C o D.');
  until ValidarOperacion(op);
  pacientes[numPacientes].tipoOperacion := upcase(op);
  
  pacientes[numPacientes].activo := true;
  
  writeln;
  writeln('Paciente incluido exitosamente!');
  writeln('Costo total: $', CalcularCosto(dias, op):0:2);
  writeln('Presione cualquier tecla para continuar...');
  readkey;
end;

{Procedimiento para modificar un paciente}
procedure ModificarPaciente;
var
  ced: string;
  pos: integer;
  opcion: integer;
  ed, dias: integer;
  sx, op: char;
  tel: string;
begin
  clrscr;
  writeln('===============================================');
  writeln('            MODIFICAR PACIENTE');
  writeln('===============================================');
  writeln;
  
  write('Cedula del paciente a modificar: ');
  readln(ced);
  
  pos := BuscarPaciente(ced);
  
  if pos = -1 then
  begin
    writeln('ERROR: Paciente no encontrado.');
    writeln('Presione cualquier tecla para continuar...');
    readkey;
    exit;
  end;
  
  writeln;
  writeln('Paciente encontrado: ', pacientes[pos].apellidoNombre);
  writeln;
  writeln('Que desea modificar?');
  writeln('1. Apellido y Nombre');
  writeln('2. Edad');
  writeln('3. Sexo');
  writeln('4. Direccion');
  writeln('5. Telefono');
  writeln('6. Dias de hospitalizacion');
  writeln('7. Tipo de operacion');
  writeln('0. Cancelar');
  write('Opcion: ');
  readln(opcion);
  
  case opcion of
    1: begin
         write('Nuevo Apellido y Nombre: ');
         readln(pacientes[pos].apellidoNombre);
       end;
    2: begin
         repeat
           write('Nueva Edad: ');
           readln(ed);
           if not ValidarEdad(ed) then
             writeln('ERROR: Edad invalida.');
         until ValidarEdad(ed);
         pacientes[pos].edad := ed;
       end;
    3: begin
         repeat
           write('Nuevo Sexo (M/F): ');
           readln(sx);
           if not ValidarSexo(sx) then
             writeln('ERROR: Sexo invalido.');
         until ValidarSexo(sx);
         pacientes[pos].sexo := upcase(sx);
       end;
    4: begin
         write('Nueva Direccion: ');
         readln(pacientes[pos].direccion);
       end;
    5: begin
         repeat
           write('Nuevo Telefono: ');
           readln(tel);
           if not ValidarTelefono(tel) then
             writeln('ERROR: Telefono invalido.');
         until ValidarTelefono(tel);
         pacientes[pos].telefono := tel;
       end;
    6: begin
         repeat
           write('Nuevos Dias de hospitalizacion: ');
           readln(dias);
           if not ValidarDias(dias) then
             writeln('ERROR: Dias invalidos.');
         until ValidarDias(dias);
         pacientes[pos].diasHospitalizacion := dias;
       end;
    7: begin
         writeln('Tipos de operacion:');
         writeln('  A - Prostatitis cronica');
         writeln('  B - Prostatitis bacteriana aguda');
         writeln('  C - Prostatitis bacteriana cronica');
         writeln('  D - Cancer de prostata');
         repeat
           write('Nuevo Tipo de Operacion (A/B/C/D): ');
           readln(op);
           if not ValidarOperacion(op) then
             writeln('ERROR: Tipo invalido.');
         until ValidarOperacion(op);
         pacientes[pos].tipoOperacion := upcase(op);
       end;
    0: begin
         writeln('Operacion cancelada.');
         writeln('Presione cualquier tecla para continuar...');
         readkey;
         exit;
       end;
  end;
  
  if opcion in [1..7] then
  begin
    writeln;
    writeln('Paciente modificado exitosamente!');
  end;
  
  writeln('Presione cualquier tecla para continuar...');
  readkey;
end;

{Procedimiento para consultar un paciente}
procedure ConsultarPaciente;
var
  ced: string;
  pos: integer;
  costo: real;
begin
  clrscr;
  writeln('===============================================');
  writeln('            CONSULTAR PACIENTE');
  writeln('===============================================');
  writeln;
  
  write('Cedula del paciente a consultar: ');
  readln(ced);
  
  pos := BuscarPaciente(ced);
  
  if pos = -1 then
  begin
    writeln('ERROR: Paciente no encontrado.');
    writeln('Presione cualquier tecla para continuar...');
    readkey;
    exit;
  end;
  
  writeln;
  writeln('DATOS DEL PACIENTE');
  writeln('-----------------------------------------------');
  writeln('Apellido y Nombre: ', pacientes[pos].apellidoNombre);
  writeln('Cedula: ', pacientes[pos].cedula);
  writeln('Edad: ', pacientes[pos].edad, ' años');
  writeln('Sexo: ', pacientes[pos].sexo);
  writeln('Direccion: ', pacientes[pos].direccion);
  writeln('Telefono: ', pacientes[pos].telefono);
  writeln('Dias hospitalizacion: ', pacientes[pos].diasHospitalizacion);
  write('Tipo de Operacion: ', pacientes[pos].tipoOperacion, ' - ');
  case pacientes[pos].tipoOperacion of
    'A': writeln('Prostatitis cronica');
    'B': writeln('Prostatitis bacteriana aguda');
    'C': writeln('Prostatitis bacteriana cronica');
    'D': writeln('Cancer de prostata');
  end;
  costo := CalcularCosto(pacientes[pos].diasHospitalizacion, 
                         pacientes[pos].tipoOperacion);
  writeln('Costo Total: $', costo:0:2);
  writeln('-----------------------------------------------');
  writeln;
  writeln('Presione cualquier tecla para continuar...');
  readkey;
end;

{Procedimiento para eliminar un paciente}
procedure EliminarPaciente;
var
  ced: string;
  pos: integer;
  confirma: char;
begin
  clrscr;
  writeln('===============================================');
  writeln('            ELIMINAR PACIENTE');
  writeln('===============================================');
  writeln;
  
  write('Cedula del paciente a eliminar: ');
  readln(ced);
  
  pos := BuscarPaciente(ced);
  
  if pos = -1 then
  begin
    writeln('ERROR: Paciente no encontrado.');
    writeln('Presione cualquier tecla para continuar...');
    readkey;
    exit;
  end;
  
  writeln;
  writeln('Paciente: ', pacientes[pos].apellidoNombre);
  write('Esta seguro de eliminar este paciente? (S/N): ');
  readln(confirma);
  
  if upcase(confirma) = 'S' then
  begin
    pacientes[pos].activo := false;
    writeln('Paciente eliminado exitosamente!');
  end
  else
    writeln('Operacion cancelada.');
  
  writeln('Presione cualquier tecla para continuar...');
  readkey;
end;

{Procedimiento para generar reporte}
procedure GenerarReporte;
var
  i: integer;
  totalA, totalB, totalC, totalD: real;
  mayores65: integer;
  costo: real;
begin
  clrscr;
  writeln('===============================================');
  writeln('        REPORTE DE INGRESOS 2024');
  writeln('===============================================');
  writeln;
  
  totalA := 0;
  totalB := 0;
  totalC := 0;
  totalD := 0;
  mayores65 := 0;
  
  {Ordenar antes de generar el reporte}
  OrdenarPorCedula;
  
  for i := 1 to numPacientes do
  begin
    if pacientes[i].activo then
    begin
      costo := CalcularCosto(pacientes[i].diasHospitalizacion, 
                             pacientes[i].tipoOperacion);
      
      case pacientes[i].tipoOperacion of
        'A': totalA := totalA + costo;
        'B': totalB := totalB + costo;
        'C': totalC := totalC + costo;
        'D': totalD := totalD + costo;
      end;
      
      if pacientes[i].edad > 65 then
        inc(mayores65);
    end;
  end;
  
  writeln('RESUMEN FINANCIERO');
  writeln('-----------------------------------------------');
  writeln('Total percibido por operaciones tipo A:');
  writeln('  (Prostatitis cronica)............ $', totalA:0:2);
  writeln;
  writeln('Total percibido por operaciones tipo B:');
  writeln('  (Prostatitis bact. aguda)........ $', totalB:0:2);
  writeln;
  writeln('Total percibido por operaciones tipo C:');
  writeln('  (Prostatitis bact. cronica)...... $', totalC:0:2);
  writeln;
  writeln('Total percibido por operaciones tipo D:');
  writeln('  (Cancer de prostata)............. $', totalD:0:2);
  writeln;
  writeln('-----------------------------------------------');
  writeln('TOTAL GENERAL...................... $', (totalA + totalB + totalC + totalD):0:2);
  writeln('-----------------------------------------------');
  writeln;
  writeln('ESTADISTICAS');
  writeln('-----------------------------------------------');
  writeln('Pacientes mayores de 65 años: ', mayores65);
  writeln('Total de pacientes activos: ', numPacientes);
  writeln('-----------------------------------------------');
  writeln;
  writeln('Presione cualquier tecla para continuar...');
  readkey;
end;

{Procedimiento para mostrar el menú principal}
procedure MostrarMenu;
begin
  clrscr;
  writeln('===============================================');
  writeln('         CLINICA ESPECIALIZADA');
  writeln('      SISTEMA DE GESTION DE PACIENTES');
  writeln('===============================================');
  writeln;
  writeln('           MENU PRINCIPAL');
  writeln;
  writeln('  1. AGREGAR');
  writeln('  2. MODIFICAR');
  writeln('  3. CONSULTAR');
  writeln('  4. ELIMINAR');
  writeln('  5. REPORTE');
  writeln('  6. SALIDA');
  writeln;
  writeln('===============================================');
  write('Seleccione una opcion: ');
end;

{Programa Principal}
var
  opcion: integer;
begin
  Inicializar;
  
  repeat
    MostrarMenu;
    readln(opcion);
    
    case opcion of
      1: IncluirPaciente;
      2: ModificarPaciente;
      3: ConsultarPaciente;
      4: EliminarPaciente;
      5: GenerarReporte;
      6: begin
           clrscr;
           writeln('Gracias por usar el sistema.');
           writeln('Hasta pronto!');
         end;
    else
      begin
        writeln('Opcion invalida. Presione cualquier tecla...');
        readkey;
      end;
    end;
  until opcion = 6;
end.
