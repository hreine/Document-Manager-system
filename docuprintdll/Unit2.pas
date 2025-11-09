unit Unit2;

interface

uses
  SysUtils, Classes, RpDefine, RpCon, RpConDS, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, ZAbstractConnection, ZConnection, RpBase,
  RpSystem, RpRender, RpRenderPDF,RpRave,RvLDCompiler,INIFiles, IdBaseComponent,
  IdCoder, IdCoder3to4, IdCoderMIME;

type
  TdmEOffice = class(TDataModule)
    ZConnSimes: TZConnection;
    ZQueryTest: TZQuery;
    RvReportesWebTest: TRvDataSetConnection;
    RvSystem: TRvSystem;
    ZqryFormatoSolicitud: TZQuery;
    rvpReportes: TRvProject;
    RvReportesWeb: TRvDataSetConnection;
    ZqryReporte: TZQuery;
    IdDecoderMIME1: TIdDecoderMIME;
    DsRemisionD: TRvDataSetConnection;
    DsRemisionM: TRvDataSetConnection;
    ZQryRemisionM: TZQuery;
    ZQryRemisionD: TZQuery;
    RvpRemision: TRvProject;

    procedure RvSystemPreviewShow(Sender: TObject);
    procedure RvSystemPrint(Sender: TObject);


  private
      soloturf:Boolean;
      carncodigo:Double;
      TxtError: string;
    procedure AdicionaReporte(baseReport: TBaseReport);
    { Private declarations }
  public
    Ravefiles:String;
    antrpt: string;
    procedure Imprimir(reporte: string);
    procedure GenerarPDF(reporte, dirdestino: string);
    procedure imprimirDocumentos(carncodigo:Double;soloturf:Boolean);
    procedure ImprimirRemision(NombreUsuario:string;remncodigo: Double);
    procedure CargaParamConexion(ApplicationPath: AnsiString);
    { Public declarations }
  end;

var
  dmEOffice: TdmEOffice;
  gbimprimir: Integer;

implementation

{$R *.dfm}


procedure TdmEOffice.CargaParamConexion(ApplicationPath: AnsiString);
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(String(ApplicationPath) + 'dms.ini');
  ZConnSimes.Disconnect;
  Ravefiles := Ini.ReadString('GENERAL', 'RaveFiles', 'C:\Reportes')
    + PathDelim;
  ZConnSimes.LibraryLocation := string(ApplicationPath) + 'libpq.dll';
  ZConnSimes.HostName := Ini.ReadString
    ('ZDB', 'HostName', '10.10.20.21');
  ZConnSimes.Database := Ini.ReadString('ZDB', 'Database', 'simes');
  ZConnSimes.User := IdDecoderMIME1.DecodeString
    (Ini.ReadString('ZDB', 'User', 'postgres'));
  ZConnSimes.Password := IdDecoderMIME1.DecodeString
    (Ini.ReadString('ZDB', 'Password', 'root'));
end;


procedure TdmEOffice.ImprimirRemision(NombreUsuario:string;remncodigo: Double);
begin

  ZQryRemisionM.Close;
  ZQryRemisionM.ParamByName('P_REM_NCODIGO').AsFloat := remncodigo;
  ZQryRemisionM.Open;
  ZQryRemisionD.Close;
  ZQryRemisionD.ParamByName('P_REM_NCODIGO').AsFloat := remncodigo;
  ZQryRemisionD.Open;

  with RvpRemision do
    begin
      ProjectFile := dmEOffice.Ravefiles + 'FormatoRemision.rav';
      Open;
      SetParam('CANTIDAD', FloatToStr(ZQryRemisionD.RecordCount));
      SetParam('USUARIO', NombreUsuario);
      Execute;
      Close;
    end;

  RvpRemision.ProjectFile := dmEOffice.Ravefiles + 'FormatoRemision.rav';
  RvpRemision.Execute;
end;

procedure TdmEOffice.RvSystemPreviewShow(Sender: TObject);
begin
  gbimprimir := 1;
end;

procedure TdmEOffice.imprimirDocumentos(carncodigo:Double;soloturf:Boolean);
begin
   Self.soloturf := soloturf;
   Self.carncodigo:=carncodigo;
   RvSystem.DefaultDest := rdPrinter;
   RvSystem.DoNativeOutput := false;
   RvSystem.TitlePreview:='SOL['+FloattoStr(carncodigo)+']';
   RvSystem.TitleStatus:= RvSystem.TitlePreview;
   RvSystem.TitleSetup:= RvSystem.TitlePreview;
   RvSystem.SystemPrinter.Title := RvSystem.TitlePreview;
   RvSystem.SystemSetups := RvSystem.SystemSetups - [ssAllowSetup];
   RvSystem.Execute;
end;


procedure TdmEOffice.AdicionaReporte(baseReport: TBaseReport);
var
  Ravefile: string;
  rvpRpt: TRvProject;
  Rave : string;
begin
    rvpRpt := nil;
    Rave := ZqryFormatoSolicitud.FieldByName('crd_creporte').Text;
    Ravefile := Ravefiles + ZqryFormatoSolicitud.FieldByName('crd_creporte').Text;
  try
    try
      if FileExists(pchar(Ravefile)) then
      begin
        case ZqryFormatoSolicitud.FieldByName('PPF_NTIPO_CAIDA').AsInteger of
          1,4:begin
            {reportes con caida de datos}
            ZqryReporte.Close;
            ZqryReporte.Params.Clear;
            {genera consulta}
            ZqryReporte.SQL.Clear;
            ZqryReporte.SQL.Add('select * from mes.'+ZqryFormatoSolicitud.FieldByName('crd_cvista').AsString);
            ZqryReporte.SQL.Add(' where car_ncodigo = :pcar_ncodigo');
            ZqryReporte.Params.ParamByName('pcar_ncodigo').Value := carncodigo;
            {ejecuta consulta}
            RvReportesWeb.DataSet := nil;
            ZqryReporte.Open;
            RvReportesWeb.DataSet := ZqryReporte;
            if ((not ZqryReporte.IsEmpty) and (ZqryReporte.RecordCount > 0)) then
            begin
              if (ZqryFormatoSolicitud.RecNo > 1) and (ZqryFormatoSolicitud.RecNo <= ZqryFormatoSolicitud.RecordCount)
                  then baseReport.NewPage;
              rvpRpt:=TRvProject.Create(self);
              rvpRpt.Engine:=RvSystem;
              {ejecuta reporte}
              rvpRpt.ProjectFile := Ravefile;
              rvpRpt.Execute;
            end;
          end;
        end;
      end else begin
          //baseReport.SetFont('Arial', 7);
          //baseReport.GotoXY(1,1);
          //baseReport.Print('No existe el archivo: ' + Ravefile);
      end;
    except on E: Exception do
      begin
          TxtError := 'Error al Generar la caida datos en el rav: ' + Ravefile;
          //baseReport.SetFont('Arial', 15);
          //baseReport.GotoXY(1,1);
         // baseReport.Print(TxtError);
      end;
    end;
  finally
    FreeAndNil(rvpRpt);
  end;
end;

procedure TdmEOffice.RvSystemPrint(Sender: TObject);
begin
  ZqryFormatoSolicitud.Close;
  ZqryFormatoSolicitud.Params.ParamByName('Pcar_ncodigo').AsFloat  := carncodigo;
  ZqryFormatoSolicitud.Open;
  ZqryFormatoSolicitud.First;

  while not ZqryFormatoSolicitud.Eof do
  begin
    //try
      if (Self.soloturf = true) then
      begin
        if (ZqryFormatoSolicitud.FieldByName('PPF_NTIPO_CAIDA').AsInteger = 4 ) then AdicionaReporte(Sender as TBaseReport);
      end
        else
        begin
          if (ZqryFormatoSolicitud.FieldByName('PPF_NTIPO_CAIDA').AsInteger <> 4 ) then AdicionaReporte(Sender as TBaseReport);
        end;
      // except on E: Exception do
        // ShowMessage(E.Message);
    //end;
    ZqryFormatoSolicitud.Next;
  end;
end;



{
procedure TdmEOffice.generarSQLOrden(ord_ncodigo, ciu_ncodigo,
  car_nconsecutivo: Integer; ppf_cvista: WideString);
begin
  cdsReporte.CommandText:=Format('select * from %s where ord_ncodigo = %s and ciu_ncodigo = %s and car_nconsecutivo= %s',[ppf_cvista,inttostr(ord_ncodigo),inttostr(ciu_ncodigo),inttostr(car_nconsecutivo)]);
end;
}

procedure TdmEOffice.GenerarPDF(reporte,dirdestino:string);
begin
  {
  dmEOffice.rvpReportes.ProjectFile :=reporte;
  RvSystem.DefaultDest := rdFile;
  RvSystem.DoNativeOutput := false;
  RvSystem.RenderObject := dmEOffice.RvRenderPDF1;
  RvSystem.OutputFileName := dirdestino;
  RvSystem.SystemSetups := RvSystem.SystemSetups - [ssAllowSetup];
  RvSystem.Execute;
  }
end;

procedure TdmEOffice.Imprimir(reporte:string);
begin
  rvpReportes.ProjectFile := reporte; //'\\' + VarSesion.Host + '\reportes\' + dmEOffice.cdsformatoavv.FieldByName('PPF_CPLANTILLA').Text;
  rvpReportes.Open;
  rvpReportes.Execute;
  rvpReportes.Close;
end;




end.
