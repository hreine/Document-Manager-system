unit uGenerarPlano;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uExploracion, StdCtrls, Buttons, ExtCtrls, DBCtrls, DB,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,
  IdExplicitTLSClientServerBase, IdFTP, ComCtrls;

type
  TfGenerarPlano = class(TfExploracion)
    Panel1: TPanel;
    bitnGenerarPlano: TBitBtn;
    Panel2: TPanel;
    pnlFiltros: TPanel;
    rgTipoPlano: TRadioGroup;
    rgFiltro: TRadioGroup;
    OpenDialog1: TOpenDialog;
    pnFecha: TPanel;
    gbFechaHoraFin: TGroupBox;
    Label1: TLabel;
    Label4: TLabel;
    dtFechaFin: TDateTimePicker;
    dtHoraFin: TDateTimePicker;
    pnSolicitud: TPanel;
    edtNumOrd: TEdit;
    gbFechaHoraIni: TPanel;
    lblFechaIni: TLabel;
    lblHoraIni: TLabel;
    dtFechaIni: TDateTimePicker;
    dtHoraIni: TDateTimePicker;
    lblNumSolicitud: TLabel;
    Panel3: TPanel;
    MemoRespuesta: TMemo;
    function  DescargarArchivo(p_Archivo: String; out p_RutaArchivo : string): Integer;
    procedure bitnGenerarPlanoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnPlanoGestionClick(Sender: TObject);
    procedure edtNumOrdExit(Sender: TObject);
    procedure rgFiltroClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fGenerarPlano: TfGenerarPlano;
  TxtError, HostFtp : String;

implementation

{$R *.dfm}

uses udmReportes, uVarSesion, UFunciones;


function TfGenerarPlano.DescargarArchivo(p_Archivo: String; out p_RutaArchivo : string): Integer;
var
  NvoArchivo, Ruta : String;
begin
  Result := 0;
  NvoArchivo := p_Archivo;
  if not DialogoGuardarPlano(p_Archivo,'Archivo de longitud fija', 'txt', TxtError, NvoArchivo) then Abort;
  ExportDataSetToTXT(False,DtmReportes.FDQryExecReporte,NvoArchivo);
  p_RutaArchivo:=NvoArchivo;
end;

procedure TfGenerarPlano.bitnGenerarPlanoClick(Sender: TObject);
var
  lArchivo, archivo : String;
  RutaArchivo : string;
  a,m,d : Word;
  FechaHoraIni: TDateTime;
  FechaHoraFin: TDateTime;
  NumeroSolicitud : string;
begin

   FechaHoraIni := 0;
   FechaHoraFin := 0;

   if rgFiltro.ItemIndex = 0 then
   begin
     if Length(edtNumOrd.Text) = 0 then
       Raise Exception.Create('Debe Digitar un Número de Orden.')
     else
     begin
       try
         NumeroSolicitud := edtNumOrd.text;
       except on E: Exception do
         Raise Exception.Create('Número Invalido de Orden.');
       end;
     end;
   end;
   DecodeDate(dtFechaIni.DateTime,a,m,d);

   ReplaceDate(FechaHoraIni, dtFechaIni.Date);
   //FechaHoraIni:= FechaHoraIni +dtHoraIni.Time;
   ReplaceTime(FechaHoraIni, dtHoraIni.Time);

   ReplaceDate(FechaHoraFin, dtFechaFin.Date);
   //FechaHoraFin :=FechaHoraFin + dtHoraFin.Time;
   ReplaceTime(FechaHoraFin, dtHoraFin.Time);

   Cursor := crHourGlass;
   MemoRespuesta.Lines.Clear;
   DtmReportes.FDQryExecReporte.SQL.Clear;

   case rgTipoPlano.ItemIndex of
    //Asignacion
    0:Begin
      case rgFiltro.ItemIndex of
            0:Begin
              //Orden
              DtmReportes.FDQryExecReporte.SQL.Add('select linea from mes.avveoAsignacion');
              DtmReportes.FDQryExecReporte.SQL.Add('where ord_ncodigo ='+edtNumOrd.Text);
              lArchivo:='RDJ613D.ASIGNACION.'+FormatDateTime('YYYYMMDD',Now)+'.txt';
            End;
            1:Begin
              // Fecha
              DtmReportes.FDQryExecReporte.SQL.Add('select linea from mes.avveoAsignacion ');
              DtmReportes.FDQryExecReporte.SQL.Add('where aud_ffecha >=  to_timestamp('+QuotedStr(FormatDateTime('DD-MM-YYYY hh:nn:ss',FechaHoraIni))+', '+QuotedStr('DD-MM-YYYY HH24:MI:SS')+') and aud_ffecha < to_timestamp('+QuotedStr(FormatDateTime('DD-MM-YYYY hh:nn:ss',FechaHoraFin))+', '+QuotedStr('DD-MM-YYYY HH24:MI:SS')+') ');
              lArchivo:='RDJ613D.ASIGNACION.'+FormatDateTime('YYYYMMDD',Now)+'.txt';
            End;
      end;
    End;
        //Gestion
    1:Begin
      case rgFiltro.ItemIndex of
            0:Begin
              //Orden
              DtmReportes.FDQryExecReporte.SQL.Add('select linea from mes.avveoGestionVisita');
              DtmReportes.FDQryExecReporte.SQL.Add('where ord_ncodigo ='+edtNumOrd.Text);
              lArchivo:='RDJ615D.GESTION.'+FormatDateTime('YYYYMMDD',Now)+'.txt';
            End;
            1:Begin
              // Fecha
              DtmReportes.FDQryExecReporte.SQL.Add('select linea from mes.avveoGestionVisita');
              DtmReportes.FDQryExecReporte.SQL.Add('where aud_ffecha >=  to_timestamp('+QuotedStr(FormatDateTime('DD-MM-YYYY hh:nn:ss',FechaHoraIni))+', '+QuotedStr('DD-MM-YYYY HH24:MI:SS')+') and aud_ffecha < to_timestamp('+QuotedStr(FormatDateTime('DD-MM-YYYY hh:nn:ss',FechaHoraFin))+', '+QuotedStr('DD-MM-YYYY HH24:MI:SS')+') ');
              lArchivo:='RDJ615D.GESTION.'+FormatDateTime('YYYYMMDD',Now)+'.txt';
            End;
      end;
    End;
    //Documentos
    2:Begin
      case rgFiltro.ItemIndex of
            0:Begin
              //Orden
              DtmReportes.FDQryExecReporte.SQL.Add('select linea from mes.avveoDocRecol');
              DtmReportes.FDQryExecReporte.SQL.Add('where ord_ncodigo ='+edtNumOrd.Text);
              lArchivo:='RDJ616D.RECOL.'+FormatDateTime('YYYYMMDD',Now)+'.txt';
            End;
            1:Begin
              // Fecha
              DtmReportes.FDQryExecReporte.SQL.Add('select linea from mes.avveoDocRecol');
              DtmReportes.FDQryExecReporte.SQL.Add('where aud_ffecha >=  to_timestamp('+QuotedStr(FormatDateTime('DD-MM-YYYY hh:nn:ss',FechaHoraIni))+', '+QuotedStr('DD-MM-YYYY HH24:MI:SS')+') and aud_ffecha < to_timestamp('+QuotedStr(FormatDateTime('DD-MM-YYYY hh:nn:ss',FechaHoraFin))+', '+QuotedStr('DD-MM-YYYY HH24:MI:SS')+') ');
              lArchivo:='RDJ616D.RECOL.'+FormatDateTime('YYYYMMDD',Now)+'.txt';
            End;
      end;
    End;
   end;

  DtmReportes.FDQryExecReporte.Open();
  DescargarArchivo(lArchivo, RutaArchivo);
  MemoRespuesta.Lines.Add('El archivo fue generado en la ruta '+RutaArchivo);
  Cursor := crDefault;
  MessageDlg('Proceso terminado satisfactoriamente.',mtConfirmation,[mbOk],0);

end;

procedure TfGenerarPlano.btnPlanoGestionClick(Sender: TObject);
var
  orden : Double;
  lArchivo, archivo : String;
begin
{
   Cursor := crHourGlass;
   if Length(edtNumSol.Text) = 0 then
   begin
      Cursor := crDefault;
      Raise Exception.Create('Debe Digitar un Número de Solicitud.')
   end
   else
     try
       orden := StrToInt(edtNumSol.text);
     except on E: Exception do
     begin
       Cursor := crDefault;
       Raise Exception.Create('Número Invalido de Solicitud.');
     end;
   end;

   try
     //Llamada Procedimiento
     if dmReportes.sckReportes.AppServer.ArchivoGestion(dmReportes.cdsClienteCLI_NCODIGO.AsFloat,
                                                        dmReportes.cdsCiudadCIU_NCODIGO.AsFloat,
                                                        Orden,lArchivo) then
     begin
       Cursor := crDefault;
       Raise Exception.Create(dmReportes.sckReportes.AppServer.TxtError)
     end
     else
     begin
       HostFtp := dmReportes.sckReportes.AppServer.HostFtp;
       if DescargarArchivo(lArchivo,archivo) <> 0 then
       begin
         Cursor := crDefault;
         Raise Exception.Create(TxtError)
       end
       else
       begin
         Cursor := crDefault;
         MessageDlg('Proceso terminado satisfactoriamente.',
                     mtConfirmation,
                     [mbOk],0);
       end;
     end;
   except on E: Exception do
     begin
      Cursor := crDefault;
      if TxtError = '' then
        TxtError := E.Message+'. [DescargarArchivo]';
     end;
  end;
  }
end;
 {
function TfGenerarPlano.DescargarArchivo(p_Archivo: String; out NvoArchivo : string): Integer;
var
  FTP: TIdFTP;
  HostFtp, Archivo, Ruta : String;
begin

  Result := 0;
//  buscar

  Archivo := p_Archivo;
  NvoArchivo := 'C:\Orion 2008\Generados\'+Archivo;

  if rgFiltro.ItemIndex = 0 then
  begin
    if not DialogoGuardarArchivo('Archivo de Excel', 'txt', TxtError, NvoArchivo) then
      Abort;
  end;

  Ruta := 'CARGUE/PLANOS';
  try
    HostFtp := '';
    FTP.Host     := HostFtp;
    try
      FTP.Disconnect;
      FTP.Connect;
    except
      begin
        Result := 2;
        TxtError := 'No se ha podido conectar con el servidor ' + FTP.Host;
      end;
    end;
    FTP.ChangeDir(Ruta);
    if FileExists(p_Archivo) then
      DeleteFile( p_Archivo );
    FTP.Get(Archivo, NvoArchivo, False, True);
    FTP.Disconnect;
    FTP.Free;
  except on E: Exception do
    begin
      Result := 2;
      if TxtError = '' then
        TxtError := E.Message+'. [DescargarArchivo]';
    end;
  end;

end;
}

procedure TfGenerarPlano.edtNumOrdExit(Sender: TObject);
var
  Tamaño   : integer;
  ZerosIzq : Integer;
  Formato  : string;
begin
  if edtNumOrd.Text = EmptyStr then
    Exit;
  Formato := '0';
  Tamaño := Length(edtNumOrd.Text);
  ZerosIzq := Tamaño + (15 - Tamaño);
  edtNumOrd.Text := Formato + Format(Format('%%.%dd', [ZerosIzq]),[StrToInt(edtNumOrd.Text)]);
end;

procedure TfGenerarPlano.FormCreate(Sender: TObject);
begin
  inherited;

  dtHoraIni.DateTime := EncodeTime(18,0,0,0);
  dtHoraFin.DateTime := EncodeTime(18,0,0,0);

  try
    rgFiltroClick(Sender);

  if DtmReportes = nil then
     Application.CreateForm(TDtmReportes, DtmReportes);

    dtFechaIni.DateTime := Now;
    dtFechaFin.DateTime := Now;

  except on E: Exception do
      GuardarLogErrores( E.Message, 'Error al Abrir la Forma', Self.Caption,True);
  end;
end;

procedure TfGenerarPlano.rgFiltroClick(Sender: TObject);
begin
  if rgFiltro.ItemIndex = 0 then
  begin
    pnFecha.Enabled := False;
    pnSolicitud.Enabled := True;
  end else
  begin
    pnFecha.Enabled := True;
    pnSolicitud.Enabled := False;
  end;
end;

end.
