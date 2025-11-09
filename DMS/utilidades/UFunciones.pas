unit UFunciones;

interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, DBActns, StdActns, DBClientActns,
  ExtCtrls, StdCtrls, Buttons, DBCtrls, Mask, Clipbrd,
  Grids, DBGrids, DB, StrUtils, dbClient, Registry, winsock, DateUtils,
  TypInfo, ScktComp, IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient, IdExplicitTLSClientServerBase, IdMessageClient,
  IdSMTPBase, IdSMTP, IdMessage, IdAttachmentFile, ShellAPI, PsApi, Hashes,
  ShlObj, SConnect, ObjBrkr, inifiles,IdFTP ,cHash, CodeSiteLogging,IdIPWatch;

const

  DLL = 'docuprintlib.dll';

  InputBoxMessage = WM_USER + 200;

type
  PTokenUser = ^TTokenUser;
  _TOKEN_USER = record
    User: TSIDAndAttributes;
  end;
  TTokenUser = _TOKEN_USER;
  TFMensaje = procedure(value : string) of Object;

procedure ExportDataSetToTXT(ShowHeader:Boolean;DataSet: TDataSet; const FileName: string);
procedure ExportDataSetToCVS(ShowHeader:Boolean;DataSet: TDataSet; const FileName: string);
function MostrarVentana(pForma: TForm): Boolean;
procedure BorrarFila(pStrinGrid: TStringGrid; ARow: Integer);
function LeerRegedit(RootKey: HKEY; Key, Value: string; Registro : Boolean = False): variant;
function LeerRegistro(RootKey: HKEY; Key, Value: string): variant;
function LeerIniFile(Value: string): variant;
procedure AjustarPantalla(p_Forma: TForm);
//function Encriptar(p_cadena: string): string;
function LocalIp: string;
function BuscarIP(): string;
procedure LimpiarVarSesion();
function BuscarEnStringGrid(p_grilla: TStringGrid; p_columna: integer; p_cadena: string): Boolean;
function CadenaCeros(p_cadena: string; p_longitud: integer): string;
function BuscarTercero(p_Cds: TClientDataSet; p_tipoId: Double; p_descID: string; p_numero: string; out p_TxtError: string): Boolean;
function BuscarEnClientDataSet(p_CD: TClientDataSet; p_Campo: string; p_busqueda: Variant): boolean;
function BuscarEnCombo(p_combo: TComboBox; p_cadena: string): integer;
procedure PermitirSoloNumeros(key: Char);


function SortCustomClientDataSet(DataSet: TClientDataSet; const FieldName: string): Boolean;
function DecodificarFecha(p_fecha: TDateTime): string;
function EmailValido(p_Email: string; out p_TxtError: string): Boolean;
//function EnviarEmail(p_de, p_para, p_copia, p_copiaOculta, p_asunto, p_adjunto: string; p_mensaje: TMemo; p_confirmacion: Boolean; out p_TxtError: string): Boolean;
procedure Resume(p_sckclt: TClientSocket; p_id: integer);
procedure Stop(p_sckclt: TClientSocket; p_id: integer);
procedure Resync(p_sckclt: TClientSocket; p_id: integer);
function DetectHostIP: string;
procedure SetGridColumnWidths(Grid: TDBGrid);
procedure BuscaFicheros(path, mask: AnsiString; var Value: TStringList; brec: Boolean; titulo: string);
function ObtenerDirectorioActual: string;
function TraerVersion(const FileName: TFileName; var Major, Minor, Release, Build: word): boolean;
function ObtenerFechaArchivo(p_archivo: string): TDateTime;
//function ValidarVersion(p_nombre, p_version: string; p_fecha: TDateTime; out p_TxtError: string): boolean;

procedure CopiarRAV(p_Usuario, p_Reporte: string);
//procedure CargarReportesImpresion(out reporteGP, reporteGPPadre, p_TxtError: string; p_Cliente, p_Proceso, p_TipoGP: string);
function DelTree(DirName: string): boolean;
//function VentanaRecaudos(p_ciu_ncodigo, p_man_ncodigo: Double; out p_TxtError: string): Boolean;
//function ValidarPermiso(p_usuario, p_clave, p_modulo, p_texto, p_nom_ciu, p_observacion: string; p_ciudad: Double; out p_TxtError: string): boolean;
//function LeerGP(p_gp: string; out cli_ncodigo: Double; out pro_ccodigo: string; out prc_ncodigo: Double; out p_TxTError: string): Boolean;
//function VentanaConsignacionesRnec(p_ciu_ncodigo: Double; p_fecha: TDate; out p_TxtError: string): Boolean;
//function GenerarZip(p_adicion: string; p_generado: string; out p_TxTError: string): Boolean;
//function ConfirmarMotivoLegalizacion(p_gp: string; p_cod_mot: Double; p_nom_mot: string; p_fecha_entrega : TDateTime;
//                                     p_hora_entrega : TDateTime; out p_TxtError: string): Boolean;
//function VentanaMotivosErrorBiografico(out p_TxtError: string): Boolean;
function AjustarCadena(p_cadena: string; out p_TxtError: string): string;
//function NombreCiudad(p_codigo: double; out p_TxtError: string): string;
//function NumeroGestion(p_cli_ncodigo: Double; p_pro_ccodigo: string; out p_TxtError: string): Double;
procedure CreateFormFromName(const FormName: string);
function CuantosSomos: Integer;
function FSize(Path: string): Int64;
//function ParametrosRFID(out IP_Entrada: string; out AntenaEntrada: string; out IP_Salida: string; out AntenaSalida: string;
//                        out IP_Despacho: string; out AntenaDespacho: string; out IP_PreLegalizacion : string; out AntenaPreLegalizacion: string; out p_TxtError: string): boolean;
//function ValidaAntena(antena, listado: string; out p_TxtError: string): boolean;
//function VerificarDocumento(p_pdo_ncodigo, p_cli_ncodigo:Double; out p_TxtError:String):Boolean;
function DialogoGuardarArchivo(p_descripcionArchivo, p_tipoArchivo : string; out p_TxtError, p_rutaArchivo : string) : Boolean;
function DialogoGuardarPlano(p_nombreArchivo,p_descripcionArchivo, p_tipoArchivo : string; out p_TxtError, p_rutaArchivo : string) : Boolean;
procedure InicializarServidor(SocketServer : TSocketConnection; Broker : TSimpleObjectBroker);
function DatosLogin(out Usuario : string; out Dominio : string) : Boolean;
//function ValidarUsuarioDominio(Usuario, Dominio : string; out Mensaje: string) : Boolean;
//procedure CargarCantidadReportes(out p_TxtError: string; p_TipoGP: string);
procedure BuscarNombreReporte(out p_TxtError, reporteGP : string; NombreReporte : string);
//function Imprimir(TipoGP, p_gp: string; out p_reporteGP: string): Boolean;
function SegundosInactividad: Integer;
//function RptCitas(Tipo: string): string;
function BusquedaParamIn(Busqueda: string; TipoDato: Integer): string;
//function  ResiduoSHA512(pCadena: string): string;
//procedure ImprimirManifiesto(pUsuario, pManifiesto, pTipoManifiesto: string);
procedure CopiarArchivoServidorFTP(Archivo, Ruta: string);
//procedure CambiarTrackingStoredProcedure(pe_Usuario, pe_Guia: String;
//                                         pe_Tracking, pe_ParLegalizacion: Integer;
//                                         pe_Observacion, pe_ProdHijos,pe_ForzarCambio: String);
//procedure AjustarColumnasGrilla(grid: TDBGrid; ancho: Integer);
procedure OrdenarCampo(Column: TColumn);
function GuardarLogErrores(p_error, p_errorc, p_forma: string; p_show: Boolean): Boolean;

function Impf(ApplicationPath:AnsiString;carncodigo:Double;printerindex:Integer): Integer; overload; stdcall
external DLL name 'Impf';

function ImpRemision(NombreUsuario,ApplicationPath: AnsiString; remncodigo: Double): Integer; overload; stdcall
external DLL name 'ImpRemision';

implementation

uses MD5, uVarSesion;



procedure ExportDataSetToTXT(ShowHeader:Boolean;DataSet: TDataSet; const FileName: string);
var
  fld: TField;
  lst: TStringList;
  wasActive: Boolean;
  writer: TTextWriter;
begin
  writer := TStreamWriter.Create(FileName);
  try
    lst := TStringList.Create;
    try
      wasActive := DataSet.Active;
      try
        lst.StrictDelimiter:= True;
        lst.QuoteChar := ' ';
        lst.Delimiter := ';';
        DataSet.Active := true;
        DataSet.GetFieldNames(lst);
        if ShowHeader = True then writer.WriteLine(lst.DelimitedText);
        DataSet.First;
        while not DataSet.Eof do begin
          lst.Clear;
          for fld in DataSet.Fields do
            lst.Add(fld.Text);
          writer.WriteLine(ReplaceStr(lst.DelimitedText,'"',''));
          DataSet.Next;
        end;
      finally
        DataSet.Active := wasActive;
      end;
    finally
      lst.Free;
    end;
  finally
    writer.Free;
  end;
end;


procedure ExportDataSetToCVS(ShowHeader:Boolean;DataSet: TDataSet; const FileName: string);
var
  fld: TField;
  lst: TStringList;
  wasActive: Boolean;
  writer: TTextWriter;
begin
  writer := TStreamWriter.Create(FileName);
  try
    lst := TStringList.Create;
    try
      lst.QuoteChar := '"';
      lst.Delimiter := ';';
      wasActive := DataSet.Active;
      try
        DataSet.Active := true;
        DataSet.GetFieldNames(lst);
        if ShowHeader = True then writer.WriteLine(lst.DelimitedText);
        DataSet.First;
        while not DataSet.Eof do begin
          lst.Clear;
          for fld in DataSet.Fields do
            lst.Add(fld.Text);
          writer.WriteLine(lst.DelimitedText);
          DataSet.Next;
        end;
      finally
        DataSet.Active := wasActive;
      end;
    finally
      lst.Free;
    end;
  finally
    writer.Free;
  end;
end;


function MostrarVentana(pForma: TForm): Boolean;
var
  ListaVentanas: Pointer;
begin
  //Result := False;
  {Deshabilita todas las ventanas excepto la forma parametro}
  ListaVentanas := DisableTaskWindows(pForma.Handle);
  try
    pForma.Show;
    pForma.Refresh;
    Result := True;
  finally
    {Se habilita todas las ventanas nuevamente}
    EnableTaskWindows(ListaVentanas);
    //pForma.Close;
  end;
end;



function TraerVersion(const FileName: TFileName; var Major, Minor, Release, Build: word): boolean;
var
  size, len: DWORD;
  handle: DWORD;
  buffer: pchar;
  pinfo: ^VS_FIXEDFILEINFO;
begin

  Result := False;
  size := GetFileVersionInfoSize( PChar(FileName), handle);
  if size > 0 then
  begin
    GetMem(buffer, size);
    if GetFileVersionInfo(Pointer(FileName), 0, size, buffer) then
      if VerQueryValue(buffer, '\', pointer(pinfo), len) then
      begin
        Major := HiWord(pinfo.dwFileVersionMS);
        Minor := LoWord(pinfo.dwFileVersionMS);
        Release := HiWord(pinfo.dwFileVersionLS);
        Build := LoWord(pinfo.dwFileVersionLS);
        Result := True;
      end;
    FreeMem(buffer);
  end;
end;


function ObtenerFechaArchivo(p_archivo: string): TDateTime;
var
  fileDate: TDateTime;
begin
  FileAge(p_archivo, fileDate);
  if fileDate > -1 then
  begin
    //ShowMessage(p_archivo+' last modified date = '+
    //            DateTimeToStr(FileDateToDateTime(fileDate)));
    Result := fileDate;
  end
  else
    Result := StrToDate('01/01/1900');
end;

procedure BorrarFila(pStrinGrid: TStringGrid; ARow: Integer);
var
  i, j: Integer;
begin
  with pStrinGrid do
  begin
    for i := ARow to RowCount - 2 do
      for j := 0 to ColCount - 1 do
        Cells[j, i] := Cells[j, i + 1];
    RowCount := RowCount - 1
  end;
end;

function LeerRegedit(RootKey: HKEY; Key, Value: string; Registro : Boolean = False): variant;
begin
  if Registro then
    Result := LeerRegistro(RootKey,Key,Value)
  else
    Result := LeerIniFile(Value);
end;

function LeerRegistro(RootKey: HKEY; Key, Value: string): variant;
var
  Reg: TRegistry;
  RegDataType: TRegDataType;
  DataSize, Len: integer;
  s: string;
label
  cantread;
begin
  Reg := nil;
  try
    Reg := TRegistry.Create(KEY_QUERY_VALUE);
    Reg.RootKey := RootKey;
    if Reg.OpenKeyReadOnly(Key) then
    begin
      try
        RegDataType := Reg.GetDataType(Value);
        if (RegDataType = rdString) or
          (RegDataType = rdExpandString) then
          Result := Reg.ReadString(Value)
        else if RegDataType = rdInteger then
          Result := Reg.ReadInteger(Value)
        else if RegDataType = rdBinary then
        begin
          DataSize := Reg.GetDataSize(Value);
          if DataSize = -1 then
            goto cantread;
          SetLength(s, DataSize);
          Len := Reg.ReadBinaryData(Value, PChar(s)^, DataSize);
          if Len <> DataSize then
            goto cantread;
          Result := s;
        end
        else
          cantread:
          raise Exception.Create(SysErrorMessage(ERROR_CANTREAD));
      except
        s := ''; // Deallocates memory if allocated
        Reg.CloseKey;
        raise;
      end;
      Reg.CloseKey;
    end
    else
      raise Exception.Create(SysErrorMessage(GetLastError));
  except
    Reg.Free;
    raise;
  end;
  Reg.Free;
end;

function LeerIniFile(Value: string): variant;
var
  inifile : TIniFile;
begin
  inifile := TIniFile.Create(ChangeFileExt(Application.ExeName,'.ini'));
  try
    Result := inifile.ReadString('Configuracion',Value,'');

    if Result = '' then
      raise Exception.Create('Error al Leer el Parámetro de Configuración de Archivo de Inicio [' + Value + ']');    
  except
    inifile.Free;
    raise;
  end;
end;

procedure AjustarPantalla(p_Forma: TForm);
const
  Ancho = 1024; // Ancho del diseño
  Alto = 768; // Alto del diseño
begin
  p_Forma.Scaled := True;
  p_Forma.AutoScroll := False;
  p_Forma.Position := poScreenCenter;
  p_Forma.Font.Name := 'Arial';
  if (Screen.Width <> Ancho) then
  begin
    p_Forma.Height := LongInt(p_Forma.Height) * LongInt(Screen.Height) div Alto;
    p_Forma.Width := LongInt(p_Forma.Width) * LongInt(Screen.Width) div Ancho;
    p_Forma.ScaleBy(Screen.Width, Ancho);
  end;
end;


       {
function Encriptar(p_cadena: string): string;
begin
  try
    Result := ResiduoSHA512(p_cadena);
  except on E: Exception do
      //raise Exception.Create('Se generó el Error [' + E.Message + '] al encriptar');
     // GuardarLogErrores(E.Message, 'Se generó Error al Encriptar', 'uFunciones Encriptar', True);
  end;
end;
      }



function LocalIp: string;
var IPW: TIdIPWatch;
begin
  Result := '127.0.0.1';
  IpW := TIdIPWatch.Create(nil);
  try
    if IpW.LocalIP <> '' then
      Result := IpW.LocalIP;
  finally
    IpW.Free;
  end;
end;

function BuscarIP(): string;
var
  WSAData: TWSAData;
  HostName: PAnsiChar;
  HostInfo: PHostEnt;
  InAddr: ^PInAddr;
  ip: string;
begin
  if WSAStartup($0101, WSAData) = 0 then
  try
    if gethostname(HostName, SizeOf(HostName)) = 0 then
    begin
      HostInfo := gethostbyname(HostName);
      if HostInfo <> nil then
      begin
        InAddr := Pointer(HostInfo^.h_addr_list);
        if (InAddr <> nil) then
          while InAddr^ <> nil do
          begin
            if ip <> '' then
              ip := ip + ';' + inet_ntoa(InAddr^^)
            else
              ip := inet_ntoa(InAddr^^);
            Inc(InAddr);
          end;
      end;
    end;
  finally
    begin
      WSACleanup;
      Result := ip;
    end;
  end;
end;

procedure LimpiarVarSesion();
begin
  VarSesion.Orden := '';
  VarSesion.Cliente := '';
  VarSesion.Proceso := '';
  VarSesion.NombreCliente := '';
  VarSesion.NombreProceso := '';
  VarSesion.Guia := '';
  VarSesion.Sello := '';
  VarSesion.NroProducto := '';
  VarSesion.CodigoRFID := '';
  VarSesion.CodigoBolsa := '';
  VarSesion.ComprobanteRecibo := '';
  VarSesion.GuiaProducto := '';
  VarSesion.ScrachOff := '';
  VarSesion.VentaContado := '';
  VarSesion.CantSobrantes := 0;
  VarSesion.CantVerificados := 0;
  VarSesion.Dedos_Enrolados := '';
  VarSesion.Nro_Produccion := '';
  VarSesion.Contenedor := '';
end;

function BuscarEnStringGrid(p_grilla: TStringGrid; p_columna: integer; p_cadena: string): Boolean;
var
  i: integer;
begin
  try
    Result := False;
    with p_grilla do
    begin
      for i := 1 to p_grilla.RowCount - 1 do
      begin
        if Cells[p_columna, i] = p_cadena then
        begin
          Result := True;
        end;
      end;
    end;
  except on E: Exception do
    begin
      //Result := True;
      raise Exception.Create('Se generó el Error [' + E.Message + '] al buscar en la grilla: ' + p_grilla.Name);
    end;
  end;
end;

function CadenaCeros(p_cadena: string; p_longitud: integer): string;
begin
  Result := '';
  if Length(p_cadena) > p_longitud then
    raise Exception.Create('La longitud de la cadena [' + p_cadena + '] es mayor a la deseada [' + IntToStr(p_longitud) + '], verifique')
  else if Length(p_cadena) = p_longitud then
    Result := p_cadena
  else
  begin
    while Length(p_cadena) < p_longitud do
    begin
      p_cadena := '0' + p_cadena;
    end;
    Result := p_cadena;
  end;
end;

function BuscarTercero(p_Cds: TClientDataSet; p_tipoId: Double; p_descID: string; p_numero: string; out p_TxtError: string): Boolean;
begin
  Result := False;
  try
    p_numero := Trim(p_numero);
    if p_numero = '' then
    begin
      p_TxtError := 'Digite el numero de identificación';
      Abort;
    end;
    with p_Cds do
    begin
      p_Cds.Close;
      p_Cds.Params.ParamByName('P_TIPO').AsFloat := p_tipoId;
      p_Cds.Params.ParamByName('P_CEDULA').AsString := p_numero;
      p_Cds.Open;
      if not IsEmpty then
        Result := True
      else
        p_TxtError := 'No se encontró persona identificada con ' + p_descID + ' número [' + p_numero + ']';
    end;
  except on E: Exception do
    begin
      if p_TxtError = '' then
      begin
        p_TxtError := E.Message;
        p_TxtError := 'Se generó Error al Buscar el Tercero: ' + p_numero;
      end;
      //GuardarLogErrores(E.Message, p_TxtError, 'uFunciones BuscarTercero', False);
    end;
  end;
end;



function BuscarEnClientDataSet(p_CD: TClientDataSet; p_Campo: string; p_busqueda: Variant): boolean;
begin
  Result := False;
  p_CD.DisableControls;
  try
    p_CD.First;
    while not p_CD.Eof do
    begin
      if p_CD.FieldByName(p_Campo).Value = p_busqueda then
      begin
        Result := True;
        Break;
      end;
      p_CD.Next;
    end;
  finally
    p_CD.EnableControls;
  end;
end;


procedure PermitirSoloNumeros(key: Char);
begin
  if (StrToIntDef(Key, -99) = -99) and (key <> #8) and (key <> #13) then
    Abort;
end;





function BuscarEnCombo(p_combo: TComboBox; p_cadena: string): integer;
var
  i: integer;
begin
  Result := -1;
  for i := 0 to p_combo.Items.Count - 1 do
  begin
    if p_combo.Items[i] = p_cadena then
    begin
      Result := i;
      Break;
    end;
  end;
end;

{
function ExtraerCodigo(p_cadena: string): integer;
var
  i, j, a: integer;
  finanalisis: boolean;
begin
  try
    Result := -1;
    i := 1;
    //finanalisis := False;
    if IsNumerico(p_cadena) then
    begin
      Result := StrToInt(p_cadena);
    end
    else
    begin
      for j := Length(p_cadena) downto i do
      begin
        if StrScan('0123456789', p_cadena[j]) <> nil then
        begin
          if StrToInt(p_cadena[j]) <> 0 then
          begin
            if StrScan('0123456789', p_cadena[j - 1]) = nil then
            begin
              finanalisis := True;
              for a := j - 1 downto i do
              begin
                if StrScan('0123456789', p_cadena[a]) <> nil then
                begin
                  if StrToInt(p_cadena[a]) <> 0 then
                  begin
                    finanalisis := False;
                    Break;
                  end;
                end;
              end;
              if finanalisis then
              begin
                Result := StrToInt(Copy(p_cadena, j, Length(p_cadena)));
                Break;
              end;
            end
            else
            begin
              if StrToInt(p_cadena[j - 1]) = 0 then
              begin
                finanalisis := True;
                for a := j - 1 downto i do
                begin
                  if StrScan('0123456789', p_cadena[a]) <> nil then
                  begin
                    if StrToInt(p_cadena[a]) <> 0 then
                    begin
                      finanalisis := False;
                      Break;
                    end;
                  end;
                end;
                if finanalisis then
                begin
                  Result := StrToInt(Copy(p_cadena, j - 1, Length(p_cadena)));
                  Break;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  except on E: Exception do
      raise Exception.Create('La parametrización del rango no es válida');
  end;
end;
}

function IncrementarCodigo(p_cadena: string; p_consec: integer): string;
var
  longitud: integer;
  consec: string;
begin
  Result := '';
  longitud := Length(p_cadena);
  consec := IntToStr(p_consec);
  Result := Copy(p_cadena, 1, (longitud - Length(consec))) + consec;
end;

function ExtraerClienteGP(p_cadena: string): integer;
var
  aux: string;
begin
  //Result := -1;
  try
    aux := Copy(p_cadena, 3, 4);
    Result := StrToInt(aux);
  except on E: Exception do
    begin
      Result := -1;
      //GuardarLogErrores(E.Message, 'Se generó Error al extraer Cliente GP.', 'uFunciones ExtraerClienteGP', True);
    end;
  end;
end;

function ExtraerGP(p_cadena: string): string;
var
  aux: string;
begin
  try
    Result := '';
    aux := Copy(p_cadena, 1, 2) + Copy(p_cadena, 7, Length(p_cadena));
    Result := aux;
  except on E: Exception do
    begin
      Result := '';
    end;
  end;
end;







{
function GuardarLogErrores(p_error, p_errorc, p_forma: string; p_show: Boolean): Boolean;
var
  f: TextFile;
  a, m, d: Word;
  aaaa, mm, dd: string;
begin
  Result := False;
  try
    // Guardar el error en el log de la base de datos
    try
      if dmConexion = nil then
        Application.CreateForm(TdmConexion,dmConexion);

      dmConexion.sckPrincipal.AppServer.RegistrarLogError(VarSesion.Usuario,
        VarSesion.IDSesion, p_forma, p_error, p_errorc);
    finally

    end;
    aaaa := '';
    mm := '';
    dd := '';
    DecodeDate(Date, a, m, d);
    aaaa := IntToStr(a);
    if m <= 9 then
      mm := '0' + IntToStr(m)
    else
      mm := IntToStr(m);
    if d <= 9 then
      dd := '0' + IntToStr(d)
    else
      dd := IntToStr(d);

    if not DirectoryExists('C:\Orion 2008\LogOrion') then
      if not CreateDir('C:\Orion 2008\LogOrion') then
        raise Exception.Create('Imposible crear C:\Orion 2008\LogOrion');
    if not FileExists('C:\Orion 2008\LogOrion\LogOrion' + aaaa + mm + dd + '.txt') then
    begin
      AssignFile(f, 'C:\Orion 2008\LogOrion\LogOrion' + aaaa + mm + dd + '.txt');
      Rewrite(f);
    end
    else
    begin
      AssignFile(f, 'C:\Orion 2008\LogOrion\LogOrion' + aaaa + mm + dd + '.txt');
      Append(f);
    end;
    try
      p_forma := StringReplace(p_forma, 'Thomas Express - ', '', [rfReplaceAll, rfIgnoreCase]);
      Writeln(f, 'Usuario: ' + VarSesion.Usuario + ' -  Fecha: ' + DateTimeToStr(Now()) + ' - Error Interno: ' + p_error + ' - Error Cliente: ' + p_errorc + ' - Forma: ' + p_forma);
    finally
      begin
        CloseFile(f);
        if p_show then
          raise Exception.Create(p_errorc);
      end;
    end;
  except on E: Exception do
    begin
      // CloseFile(f);
      if p_show then
        raise Exception.Create(E.Message);
    end;
  end;
end;
 }

function SortCustomClientDataSet(DataSet: TClientDataSet; const FieldName: string): Boolean;
var
  i: Integer;
  IndexDefs: TIndexDefs;
  IndexName: string;
  IndexOptions: TIndexOptions;
begin
  Result := False;
  if IsPublishedProp(DataSet, 'IndexDefs') then
    IndexDefs := GetObjectProp(DataSet, 'IndexDefs') as TIndexDefs
  else
    Exit;
  if IsPublishedProp(DataSet, 'IndexName') then
    IndexName := GetStrProp(DataSet, 'IndexName')
  else
    Exit;
  IndexDefs.Update;
  if DataSet.Fields.FindField(FieldName) = nil then
    Exit;
  if IndexName = FieldName + '__IdxA' then
  begin
    IndexName := FieldName + '__IdxD';
    IndexOptions := [ixDescending];
  end
  else
  begin
    IndexName := FieldName + '__IdxA';
    IndexOptions := [];
  end;
  for i := 0 to Pred(IndexDefs.Count) do
  begin
    if IndexDefs[i].Name = IndexName then
    begin
      Result := True;
      Break
    end; //if
  end; // for
  if not Result then
  begin
    DataSet.AddIndex(IndexName, FieldName, IndexOptions);
    Result := True;
  end; // if not
  SetStrProp(DataSet, 'IndexName', IndexName);
end;

function DecodificarFecha(p_fecha: TDateTime): string;
var
  a, m, d, h, mn, s, mms: word;
  y, ms, ds, hs, mns, ss: string;
begin
  try
    Result := '';
    DecodeDateTime(p_fecha, a, m, d, h, mn, s, mms);
    y := IntToStr(a);
    if m <= 9 then
      ms := '0' + IntToStr(m)
    else
      ms := IntToStr(m);
    if d <= 9 then
      ds := '0' + IntToStr(d)
    else
      ds := IntToStr(d);
    if h <= 9 then
      hs := '0' + IntToStr(h)
    else
      hs := IntToStr(h);
    if mn <= 9 then
      mns := '0' + IntToStr(mn)
    else
      mns := IntToStr(mn);
    if s <= 9 then
      ss := '0' + IntToStr(s)
    else
      ss := IntToStr(s);
    Result := y + ms + ds + hs + mns + ss;
  except on E: Exception do
      raise Exception.Create('Se generó el error [' + E.Message + '] al decodificar la fecha');
  end;
end;

function EmailValido(p_Email: string; out p_TxtError: string): Boolean;
begin
  Result := False;
  p_TxtError := '';
  try
    if (not AnsiContainsStr(p_Email, '@')) or
      (not AnsiContainsStr(p_Email, '.')) or
      (p_Email[1] = '@') or
      (p_Email[1] = '.') or
      (p_Email[Length(p_Email)] = '@') or
    (p_Email[Length(p_Email)] = '.') then
    begin
      p_TxtError := 'El correo [' + p_Email + '] no tiene una estructura valida.';
      Abort;
    end;
    Result := True;
  except on E: Exception do
    begin
      if p_TxtError = '' then
        p_TxtError := 'Se Generó Error al Verificar si el Correo es Valido.';
    end;
  end;
end;

{
function EnviarEmail(p_de, p_para, p_copia, p_copiaOculta, p_asunto, p_adjunto: string; p_mensaje: TMemo; p_confirmacion: Boolean; out p_TxtError: string): Boolean;
var
  IdSMTP: TIdSMTP;
  IdMessage: TIdMessage;
begin
  Result := False;
  try
    IdSMTP := TIdSMTP.Create(nil);
    IdMessage := TIdMessage.Create(nil);
    //IdSMTP.Host := 'mail.tgexpress.com.co';
    IdSMTP.Host := 'COBOG10-01-013.thomasgreg.com';
    IdSMTP.Port := 25;
    IdSMTP.Username := 'Webserver.tgexpress@thomasgreg.com';
    IdSMTP.Password := 'n6gThn9O3z';
    if not IdSMTP.Connected then
      IdSMTP.Connect;
    IdMessage.From.Address := 'no.reply@thomasgreg.com';
    IdMessage.From.Name := 'Administrador TGTrazer';
    IdMessage.Body := p_mensaje.Lines;
    IdMessage.Subject := p_asunto;
    IdMessage.Date := Fecha;
    IdMessage.Priority := mpHighest;
    IdMessage.Recipients.EMailAddresses := p_para;
    if p_copia <> '' then
      IdMessage.ccList.EMailAddresses := p_copia;
    if p_copiaOculta <> '' then
      IdMessage.BccList.EMailAddresses := p_copiaOculta;
    // Pedir Confirmacion de entrega mensaje
    if p_confirmacion then
      IdMessage.ReceiptRecipient.Address := p_de;
    //adjuntos
    if p_adjunto <> '' then
      TIdAttachmentFile.Create(IdMessage.MessageParts, p_adjunto);
    IdSMTP.Send(IdMessage);
    IdSMTP.Disconnect;
    IdSMTP.Destroy;
    IdMessage.Destroy;
    Result := True;
  except on E: Exception do
    begin
      if p_TxtError = '' then
        p_TxtError := 'Se genero Error al Enviar E-Mail.';
      GuardarLogErrores(E.Message, p_TxtError, 'Ufunciones EnviarEmail', False)
    end;
  end;
end;
}

procedure Resume(p_sckclt: TClientSocket; p_id: integer);
begin
  p_sckclt.Socket.SendText(
    '<command><id>' + IntToStr(p_id) + '</id>' +
    '<vendorExtension>' +
    '<vendor>Tyco</vendor>' +
    '<readerDevice>' +
    '<resume/>' +
    '</readerDevice>' +
    '</vendorExtension>' +
    '</command>');
  //Inc(p_id);
end;

procedure Stop(p_sckclt: TClientSocket; p_id: integer);
begin
  p_sckclt.Socket.SendText(
    '<command>' +
    '<id>' + IntToStr(p_id) + ' </id>' +
    '<vendorExtension>' +
    '<vendor>Tyco</vendor>' +
    '<readerDevice>' +
    '<stop/>' +
    '</readerDevice>' +
    '</vendorExtension>' +
    '</command>');
  //Inc(p_id);
end;

procedure Resync(p_sckclt: TClientSocket; p_id: integer);
begin
  p_sckclt.Socket.SendText(
    '<command>' +
    '<id>' + IntToStr(p_id) + ' </id>' +
    '<vendorExtension>' +
    '<vendor>Tyco</vendor>' +
    '<readerDevice>' +
    '<requestStateResync>' +
    '<resetBuffer>true</resetBuffer>' +
    '</requestStateResync>' +
    '</readerDevice>' +
    '</vendorExtension>' +
    '</command>');
  //Inc(p_id);
end;


function DetectHostIP: string;
var
  wsdata: TWSAData;
  hostName: PAnsiChar;
  hostEnt: PHostEnt;
  addr: PAnsiChar;
  HostIP: string;
begin
  WSAStartup($0101, wsdata);
  try
    Result := '';
    gethostname(hostName, sizeof(hostName));
    hostEnt := gethostbyname(hostName);
    if Assigned(hostEnt) then
      if Assigned(hostEnt^.h_addr_list) then
      begin
        addr := hostEnt^.h_addr_list^;
        if Assigned(addr) then
        begin
          HostIP := Format('%d.%d.%d.%d', [byte(addr[0]),
            byte(addr[1]), byte(addr[2]), byte(addr[3])]);
          Result := HostIP;
        end
        else
          Result := '';
      end
      else
        Result := ''
    else
    begin
      MessageDlg(Format('Winsock error %d', [WSAGetLastError]), mtError, [mbOk], 0);
      Result := '';
    end;
  finally
    WSACleanup;
  end
end;

procedure SetGridColumnWidths(Grid: TDBGrid);
const
  DEFBORDER = 10;
var
  temp, n: Integer;
  lmax: array[0..50] of Integer;
begin
  with Grid do
  begin
    Canvas.Font := Font;
    for n := 0 to Columns.Count - 1 do
      //if columns[n].visible then
      lmax[n] := Canvas.TextWidth(Fields[n].FieldName) + DEFBORDER;
    DataSource.DataSet.First;
    while not DataSource.DataSet.EOF do
    begin
      for n := 0 to Columns.Count - 1 do
      begin
        //if columns[n].visible then begin
        temp := Canvas.TextWidth(trim(Columns[n].Field.DisplayText)) + DEFBORDER;
        if temp > lmax[n] then
          lmax[n] := temp;
        //end; { if }
      end; {for}
      DataSource.DataSet.Next;
    end; { while }
    DataSource.DataSet.First;
    for n := 0 to Columns.Count - 1 do
      if lmax[n] > 0 then
        Columns[n].Width := lmax[n];
  end; { With }
  Application.ProcessMessages;
end; {SetGridColumnWidths  }




procedure BuscaFicheros(path, mask: AnsiString; var Value: TStringList; brec: Boolean; titulo: string);
var
  srRes: TSearchRec;
  iFound: Integer;
  i: Integer;
begin
  if (brec) then
  begin
    if path[Length(path)] <> '\' then
      path := path + '\';
    iFound := FindFirst(path + '*.*', faAnyfile, srRes);
    while iFound = 0 do
    begin
      if (srRes.Name <> '.') and (srRes.Name <> '..') then
        if srRes.Attr and faDirectory > 0 then
          BuscaFicheros(path + srRes.Name, mask, Value, brec, titulo);
      iFound := FindNext(srRes);
    end;
    FindClose(srRes);
  end;
  if path[Length(path)] <> '\' then
    path := path + '\';
  iFound := FindFirst(path + mask, faAnyFile - faDirectory, srRes);
  i := 1;
  if titulo <> '' then
    Value.Add(titulo);
  Value.Add('--------------------------------------------------------------------------------------------------------------------------------');
  while iFound = 0 do
  begin
    if (srRes.Name <> '.') and (srRes.Name <> '..') and (srRes.Name <> '') then
      Value.Add(IntToStr(i) + '- ' + path + srRes.Name);
    iFound := FindNext(srRes);
    i := i + 1;
  end;
  FindClose(srRes);
end;







function ObtenerDirectorioActual: string;
var
  nBufferLength: DWORD;
  lpBuffer: PChar;
begin
  nBufferLength := MAX_PATH + 1;
  GetMem(lpBuffer, nBufferLength);
  try
    if Windows.GetCurrentDirectory(nBufferLength, lpBuffer) > 0 then
      Result := lpBuffer;
  finally
    FreeMem(lpBuffer);
  end;
end;




procedure CopiarRAV(p_Usuario, p_Reporte: string);
begin
  // Crear Directorio Temporal por Usuario
  //-------------------------------------------------------------------------------------------
  if not DirectoryExists('\\' + VarSesion.Host + '\reportes\' + p_Usuario) then
  begin
    CreateDir('\\' + VarSesion.Host + '\reportes\' + p_Usuario);
  end;
  //------------------------------------------------------------------------------------------
  //Copie el reporte a la carpeta creada
  //------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  CopyFile(PChar('\\' + VarSesion.Host + '\reportes\' + p_Reporte), PChar('\\' + VarSesion.Host + '\reportes\' + VarSesion.Usuario + '\' + p_Reporte), False);
  //------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
end;


procedure BuscarNombreReporte(out p_TxtError, reporteGP : string; NombreReporte : string);
begin
    NombreReporte := NombreReporte + '.rav';
    // Crear directorio SI NO EXISTE
    if not DirectoryExists('C:\Reportes') then
    begin
      CreateDir('C:\Reportes');
    end;
    // Copiar el reporte
    if not FileExists('\\' + VarSesion.Host + '\reportes\' + NombreReporte) then
    begin
      p_TxtError := 'El Reporte no se encuentra en la ruta especificada.';
      Abort;
    end;
    CopyFile(PChar('\\' + VarSesion.Host + '\reportes\' + NombreReporte), PChar('C:\Reportes\' + NombreReporte), True);
    reporteGP := 'C:\Reportes\' + NombreReporte;
end;


procedure InputBoxSetPasswordChar(var Msg: TMessage);
var
  hInputForm, hEdit{, hButton}: HWND;
begin
  hInputForm := Screen.Forms[0].Handle;
  if (hInputForm <> 0) then
  begin
    hEdit := FindWindowEx(hInputForm, 0, 'TEdit', nil);
    {
      // Change button text:
      hButton := FindWindowEx(hInputForm, 0, 'TButton', nil);
      SendMessage(hButton, WM_SETTEXT, 0, Integer(PChar('Cancel')));
    }
    SendMessage(hEdit, EM_SETPASSWORDCHAR, Ord('*'), 0);
  end;
end;

function DelTree(DirName: string): boolean;
var
  SHFileOpStruct: TSHFileOpStruct;
  DirBuf: array[0..255] of char;
begin
  try
    Fillchar(SHFileOpStruct, Sizeof(SHFileOpStruct), 0);
    FillChar(DirBuf, Sizeof(DirBuf), 0);
    StrPCopy(DirBuf, DirName);
    with SHFileOpStruct do begin
      Wnd := 0;
      pFrom := @DirBuf;
      wFunc := FO_DELETE;
      fFlags := FOF_ALLOWUNDO;
      fFlags := fFlags or FOF_NOCONFIRMATION;
      fFlags := fFlags or FOF_SILENT;
    end;
    Result := (SHFileOperation(SHFileOpStruct) = 0);
  except
    Result := False;
  end;
end;




function AjustarCadena(p_cadena: string; out p_TxtError: string): string;
var
  b: integer;
begin
  Result := '';
  p_TxtError := '';
  //b := 0;
  try
    p_cadena := StringReplace(p_cadena, '_', ' ', [rfReplaceAll, rfIgnoreCase]);
    p_cadena := UpperCase(Copy(p_cadena, 1, 1)) + LowerCase(Copy(p_cadena, 2, Length(p_cadena)));
    b := Pos(' ', p_cadena);
    p_cadena := Copy(p_cadena, 1, b) + UpperCase(Copy(p_cadena, b + 1, 1)) + LowerCase(Copy(p_cadena, b + 2, Length(p_cadena)));
    Result := p_cadena;
  except on E: Exception do
    begin
      if p_TxtError = '' then
      begin
        p_TxtError := E.Message;
      end;
      //GuardarLogErrores(E.Message, p_TxtError, 'AjustarCadena', False);
    end;
  end;
end;


function FSize(Path: string): Int64;
var
  SearchRec: TSearchRec;
begin
  if FindFirst(Path, faAnyFile, SearchRec) = 0 then
    Result := SearchRec.Size
  else
    Result := -1;
  FindClose(SearchRec);
end;

function CuantosSomos: Integer;
var
  Procesos: array[1..1024] of DWORD;
  Needed, i: DWORD;
  Process: THandle;
  ModName: array[0..MAX_PATH] of Char;
  Size: int64;
  Hash: string;
begin
  Result := 0;
  Size := FSize(ParamStr(0));
  Hash := CheckSum(ParamStr(0));
  if EnumProcesses(@Procesos, SizeOf(Procesos), Needed) then
  begin
    for i := 1 to (Needed div Sizeof(DWORD)) do
    begin
      Process := OpenProcess(PROCESS_QUERY_INFORMATION or PROCESS_VM_READ,
        FALSE, Procesos[i]);
      if Process <> 0 then
      begin
        if GetModuleFileNameEx(Process, 0, ModName, SizeOf(ModName) - 1) > 0 then
        begin
          if Size = FSize(string(ModName)) then
            if CheckSum(string(ModName)) = Hash then
              inc(Result);
        end;
        CloseHandle(Process);
      end;
    end;
  end;
end;

procedure CreateFormFromName(const FormName: string);
var
  fc: TFormClass;
  f: TForm;
begin
  try
    Screen.Cursor := crHourGlass;
    fc := TFormClass(FindClass(FormName));
    f := Application.FindComponent(AnsiRightStr(FormName, Length(FormName) - 1)) as TForm;
    if Assigned(f) then
    begin
      if f.WindowState = wsMinimized then
        f.WindowState := wsMaximized
      else
        f.WindowState := wsNormal;
      f.BringToFront;
      Screen.Cursor := crDefault;
    end
    else
    begin
      LockWindowUpdate(Application.MainForm.Handle);
      f := fc.Create(Application);
      MostrarVentana(f);
      //f.Show;
    end;
  finally
    Screen.Cursor := crDefault;
    LockWindowUpdate(0);
  end;
end;

function ValidaAntena(antena, listado: string; out p_TxtError: string): boolean;
begin
  //Result := False;
  p_TxtError := '';
  try
    if Pos(antena, listado) <> 0 then
      Result := True
    else
      Result := False;
  except on E: Exception do
    begin
      Result := False;
      if p_TxtError = '' then
      begin
        p_TxtError := E.Message;
      end;
      //GuardarLogErrores(E.Message, p_TxtError, 'ValidaAntena', False);
    end;
  end;
end;


function DialogoGuardarPlano(p_nombreArchivo,p_descripcionArchivo, p_tipoArchivo : string; out p_TxtError, p_rutaArchivo : string) : Boolean;
var
  sdRuta : TSaveDialog;
  filtro : string;
  rutaDefecto : array[0..Max_Path] of Char;
begin
  p_TxtError := '';
  p_rutaArchivo := '';
  Result := False;
  try
    filtro := p_descripcionArchivo + ' (*.' + p_tipoArchivo + ')|*.' + p_tipoArchivo;

    sdRuta := TSaveDialog.Create(nil);
    sdRuta.Options := sdRuta.Options + [ofOverwritePrompt];
    try
      SHGetSpecialFolderPath(0, rutaDefecto, CSIDL_PERSONAL, False); // CSIDL_MYDOCUMENTS, CSIDL_PERSONAL
      sdRuta.InitialDir := Trim(rutaDefecto);
    except on E:Exception do
      sdRuta.InitialDir := '';
    end;
    sdRuta.FileName := p_nombreArchivo;
    sdRuta.Filter := filtro;
    sdRuta.DefaultExt := p_tipoArchivo;
    sdRuta.FilterIndex := 1;
    Result := sdRuta.Execute;
    if Result then
    begin
      if ofExtensionDifferent in sdRuta.Options then
      begin
        p_TxtError := 'El Archivo Seleccionado no es de extensión .' + p_tipoArchivo;
        Result := False;
      end
      else
        p_rutaArchivo := sdRuta.FileName
    end
    else
      p_TxtError := 'No se Seleccionó una Ruta para Guardar el Archivo';

    sdRuta.Free;
  except on E:Exception do
  begin
    if p_TxtError = '' then
      p_TxtError := 'Error al Seleccionar la Ruta de Almacenamiento de Archivo';

    //GuardarLogErrores(E.Message, p_TxtError, 'SeleccionarRutaArchivo', True);
  end;
  end;
end;

function DialogoGuardarArchivo(p_descripcionArchivo, p_tipoArchivo : string; out p_TxtError, p_rutaArchivo : string) : Boolean;
var
  sdRuta : TSaveDialog;
  filtro : string;
  rutaDefecto : array[0..Max_Path] of Char;
begin
  p_TxtError := '';
  p_rutaArchivo := '';
  Result := False;
  try
    filtro := p_descripcionArchivo + ' (*.' + p_tipoArchivo + ')|*.' + p_tipoArchivo;

    sdRuta := TSaveDialog.Create(nil);
    sdRuta.Options := sdRuta.Options + [ofOverwritePrompt];
    try
      SHGetSpecialFolderPath(0, rutaDefecto, CSIDL_PERSONAL, False); // CSIDL_MYDOCUMENTS, CSIDL_PERSONAL
      sdRuta.InitialDir := Trim(rutaDefecto);
    except on E:Exception do
      sdRuta.InitialDir := '';
    end;
    sdRuta.FileName := '';
    sdRuta.Filter := filtro;
    sdRuta.DefaultExt := p_tipoArchivo;
    sdRuta.FilterIndex := 1;
    Result := sdRuta.Execute;
    if Result then
    begin
      if ofExtensionDifferent in sdRuta.Options then
      begin
        p_TxtError := 'El Archivo Seleccionado no es de extensión .' + p_tipoArchivo;
        Result := False;
      end
      else
        p_rutaArchivo := sdRuta.FileName
    end
    else
      p_TxtError := 'No se Seleccionó una Ruta para Guardar el Archivo';

    sdRuta.Free;
  except on E:Exception do
  begin
    if p_TxtError = '' then
      p_TxtError := 'Error al Seleccionar la Ruta de Almacenamiento de Archivo';

    //GuardarLogErrores(E.Message, p_TxtError, 'SeleccionarRutaArchivo', True);
  end;
  end;
end;

procedure InicializarServidor(SocketServer : TSocketConnection; Broker : TSimpleObjectBroker);
var
  VL_listaservers: TStrings;
  VL_ServerItem:TServerItem;
  I : Integer;
begin
  SocketServer.Connected := False;
  Broker.Servers.Clear;
  VL_listaservers:= TStringList.Create;
  VL_listaservers.Delimiter := ',';
  VL_listaservers.DelimitedText := VarSesion.UbicacionPlataforma;

  for I := 0 to VL_listaservers.Count - 1 do
  begin
    if I = 0 then
    begin
      Broker.LoadBalanced := Trim(UpperCase(VL_listaservers[I])) = 'S';
    end else
    begin
      VL_ServerItem:=TServerItem(Broker.Servers.Add);
      VL_ServerItem.ComputerName:=VL_listaservers[I];
      VL_ServerItem.Port:=211;
      VL_ServerItem.Enabled:=True;
    end;
  end;

  //SckRemision.Host := VarSesion.Host;
  //SimpleObjectBroker1.Servers.Add := VarSesion.Host;
  SocketServer.Connected := true;
  VL_listaservers.Free;
end;

function DatosLogin(out Usuario : string; out Dominio : string) : Boolean;
var
  pcchUser: DWORD;
  pcchDomain: DWORD;
  hToken: THandle;
  ptiUser: PTokenUser;
  cbti: DWORD;
  snu: SID_NAME_USE;
begin
  Result := False;
  hToken := 0;
  ptiUser := nil;
  cbti := 0;

  try
    // Get the calling thread's access token.
    if not OpenThreadToken( GetCurrentThread, TOKEN_QUERY, True, hToken ) then
    begin
      if GetLastError <> ERROR_NO_TOKEN then
        Exit;
      // Retry against process token if no thread token exists.
      if not OpenProcessToken( GetCurrentProcess, TOKEN_QUERY, hToken ) then
        Exit;
    end;

    // Obtain the size of the user information in the token.
    if GetTokenInformation( hToken, TokenUser, nil, 0, &cbti ) then
      // Call should have failed due to zero-length buffer.
      Exit
    else
      // Call should have failed due to zero-length buffer.
      if GetLastError <> ERROR_INSUFFICIENT_BUFFER then
        Exit;

    // Allocate buffer for user information in the token.
    ptiUser := HeapAlloc( GetProcessHeap, 0, cbti );
    if ptiUser = nil then
      Exit;

    // Retrieve the user information from the token.
    if not GetTokenInformation( hToken, TokenUser, ptiUser, cbti, &cbti ) then
      Exit;

    {Allocate szUser and szDomain and their sizes}
    pcchUser := MAX_PROFILE_LEN;
    Usuario := StringOfChar( #0, pcchUser );
    pcchDomain := MAX_COMPUTERNAME_LENGTH;
    Dominio := StringOfChar( #0, pcchDomain );
    // Retrieve user name and domain name based on user's SID.
    if not LookupAccountSid( nil, ptiUser.User.Sid, PChar(Usuario), pcchUser, PChar(Dominio), pcchDomain, &snu ) then
      if GetLastError = ERROR_INSUFFICIENT_BUFFER then
      begin
        Usuario := StringOfChar( #0, pcchUser );
        Dominio := StringOfChar( #0, pcchDomain );
        if not LookupAccountSid( nil, ptiUser.User.Sid, PChar(Usuario), pcchUser, PChar(Dominio), pcchDomain, &snu ) then
          Exit;
      end
      else
        Exit;
    Result := True;
  finally
    // Free resources.
    if hToken <> 0 then
      CloseHandle( hToken );
    if ptiUser <> nil then
      HeapFree( GetProcessHeap, 0, ptiUser );
  end;
end;

{
function ValidarUsuarioDominio(Usuario, Dominio : string; out Mensaje: string) : Boolean;
var
  ADSI : TADSI;
  infoUsuario : TADSIUserInfo;
begin
  Result := False;
  try
    ADSI := TADSI.Create(nil);
    try
      if (ADSI.GetUser(Dominio,Usuario,infoUsuario)) then
      begin
        if infoUsuario.Disabled then
        begin
          Mensaje := 'EL Usuario [' + Usuario + '] está Deshabilitado en el Dominio [' + Dominio + ']';
          Exit;
        end;
        if infoUsuario.LockedOut then
        begin
          Mensaje := 'EL Usuario [' + Usuario + '] está Bloqueado en el Dominio [' + Dominio + ']';
          Exit;
        end;
        if infoUsuario.Password.Expired then
        begin
          Mensaje := 'EL Usuario [' + Usuario + '] Tiene la Contraseña Expirada en el Dominio [' + Dominio + ']';
          Exit;
        end;

        Result := True;
        Mensaje := 'Bienvenido(a), ' + infoUsuario.UserName + '';
      end
      else
        Mensaje := 'El Usuario [' + Usuario + '] no Pudo ser Validado en el Dominio [' + Dominio + ']';
    finally
      ADSI.Free;
    end;
  except
    on E:Exception do
    begin
      Result := False;
    end;
  end;
end;
}

function SegundosInactividad: Integer;
var
   InfoInactividad: TLastInputInfo;
begin
   InfoInactividad.cbSize := SizeOf(TLastInputInfo) ;
   GetLastInputInfo(InfoInactividad) ;
   Result := (GetTickCount - InfoInactividad.dwTime) DIV 1000;
end;



function BusquedaParamIn(Busqueda: string; TipoDato: Integer): string;
var
  Lista: TStringList;
  Parametros: string;
  strSeparador: string;
  i: Integer;
begin
  Result := '';

  // Definciion de separador
  if TipoDato = 0 then
    strSeparador := ''
  else
    strSeparador := #39;

  if Busqueda = '' then
    raise Exception.Create('Debe Especificar uno o mas Valores para la Búsqueda de Coincidencias');
  
  Lista := TStringList.Create;
  try
    Parametros := Busqueda;
    Lista.DelimitedText := Parametros;
    Lista.Delimiter := ',';
    for i := 0 to Pred(Lista.Count) do
      if Result = '' then
        Result := strSeparador + Trim(Lista[i]) + strSeparador
      else
        Result := Result + ',' + strSeparador + Trim(Lista[i]) + strSeparador;

    Result := ' (' + Result + ')';
  finally
    Lista.Free;
  end;
end;


function ResiduoSHA512(pCadena: string): string;
begin
  try
    Result := SHA512DigestToHexA(CalcSHA512(pCadena));
  except on E: Exception do
    GuardarLogErrores(E.Message, 'Se generó Error al Encriptar', 'uFunciones.SHA512Digest', True);
  end;
end;



//Función encargada de copiar el archivo al servidor FTP.
procedure CopiarArchivoServidorFTP(Archivo, Ruta: string);
var
  lF: file of byte;
  IdFTP: TIdFTP;
begin
  try
    if FileExists(Archivo) then
    begin
      Application.ProcessMessages;
      Screen.Cursor := crHourGlass;
      IdFTP := TIdFTP.Create(nil);
      IdFTP.Username := 'ftp';
      IdFTP.Password := '12345678';
      IdFTP.Host     := VarSesion.FTP;
      try
        IdFTP.Disconnect;
        IdFTP.Connect;
      except
      on E: Exception do
        begin
          Raise Exception.Create('Error al conectarse al Servidor Ftp');
        end;
      end;
      AssignFile(lF, Archivo);
      Reset(lF);
      CloseFile(lF);
      IdFTP.ChangeDir(Ruta);
      IdFTP.BeginWork(wmWrite);
      IdFTP.Put(Archivo, ExtractFileName(Archivo), False);
      IdFTP.EndWork(wmWrite);
      IdFTP.Disconnect;
    end
    else begin
      Raise Exception.Create('Error archivo No existe.');
    end;
  finally
    FreeAndNil(IdFTP);
    Screen.Cursor := crDefault;
  end;
end;


procedure AjustarColumnasGrilla(grid: TDBGrid; ancho: Integer);
var
  I: Integer;
begin
  for I := 0 to Pred(grid.Columns.Count) do
  begin
    grid.Columns[I].Width := ancho;
  end;
  grid.Repaint;    
end;

procedure OrdenarCampo(Column: TColumn);
var
  indice: string;
  existe: boolean;
  clientdataset_idx: tclientdataset;
begin
  try
    clientdataset_idx := TClientDataset(Column.Grid.DataSource.DataSet);
    if clientdataset_idx.IndexFieldNames = Column.FieldName then
    begin
      indice := AnsiUpperCase(Column.FieldName);
      try
        clientdataset_idx.IndexDefs.Find(indice);
        existe := true;
      except
        existe := false;
      end;

      if not existe then
        with clientdataset_idx.IndexDefs.AddIndexDef do begin
          Name := indice;
          Fields := Column.FieldName;
          Options := [ixDescending];
        end;
      clientdataset_idx.IndexName := indice;
    end
    else
      clientdataset_idx.IndexFieldNames := Column.FieldName;
  except

  end;
end;


function GuardarLogErrores(p_error, p_errorc, p_forma: string; p_show: Boolean): Boolean;
var
  f: TextFile;
  a, m, d: Word;
  aaaa, mm, dd: string;
begin
  Result := False;
  try
    // Guardar el error en el log de la base de datos
    {
    try
      if dmConexion = nil then
        Application.CreateForm(TdmConexion,dmConexion);
        dmConexion.sckPrincipal.AppServer.RegistrarLogError(VarSesion.Usuario,
        VarSesion.IDSesion, p_forma, p_error, p_errorc);
    finally

    end;
    }
    aaaa := '';
    mm := '';
    dd := '';
    DecodeDate(Date, a, m, d);
    aaaa := IntToStr(a);
    if m <= 9 then
      mm := '0' + IntToStr(m)
    else
      mm := IntToStr(m);
    if d <= 9 then
      dd := '0' + IntToStr(d)
    else
      dd := IntToStr(d);
    CodeSite.SendMsg(p_forma+' '+p_error+' '+p_errorc);
    if not DirectoryExists('C:\DMS\Logs') then
      if not CreateDir('C:\DMS\Logs') then
        raise Exception.Create('Imposible crear C:\DMS\Logs');
    if not FileExists('C:\DMS\Logs\Log' + aaaa + mm + dd + '.txt') then
    begin
      AssignFile(f, 'C:\DMS\Logs\Log' + aaaa + mm + dd + '.txt');
      Rewrite(f);
    end
    else
    begin
      AssignFile(f, 'C:\DMS\Logs\Log' + aaaa + mm + dd + '.txt');
      Append(f);
    end;
    try
      p_forma := StringReplace(p_forma, 'DMS - ', '', [rfReplaceAll, rfIgnoreCase]);
      Writeln(f, 'Usuario: ' + VarSesion.Usuario + ' -  Fecha: ' + DateTimeToStr(Now()) + ' - Error Interno: ' + p_error + ' - Error Cliente: ' + p_errorc + ' - Forma: ' + p_forma);
    finally
      begin
        CloseFile(f);
        if p_show then
          raise Exception.Create(p_errorc);
      end;
    end;
  except on E: Exception do
    begin
      // CloseFile(f);
      if p_show then
        raise Exception.Create(E.Message);
    end;
  end;
end;


end.

