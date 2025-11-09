unit UdmImpresion;

interface

uses
  SysUtils, Classes,  DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDtmImpresion = class(TDataModule)
    FDQrySolicitudes: TFDQuery;
    FDqryFormatoSolicitud: TFDQuery;
    FDqryReporte: TFDQuery;
    FDQrySolicitudesord_ncodigo: TFMTBCDField;
    FDQrySolicitudescar_ncodigo: TFMTBCDField;
    FDQrySolicitudescar_cidentificacion: TWideStringField;
    FDQrySolicitudescar_cnombre: TWideStringField;
    FDqryFormatoSolicitudcar_ncodigo: TFMTBCDField;
    FDqryFormatoSolicitudcrd_cvista: TWideStringField;
    FDqryFormatoSolicitudcrd_creporte: TWideStringField;
    FDqryFormatoSolicitudcrd_norden: TIntegerField;
    FDqryFormatoSolicitudppf_ntipo_caida: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
  private
      soloturf:Boolean;
      TxtError: string;
     {Private declarations}
  public
    RaveFiles:string;
    procedure Loaded; override;
    { Public declarations }
  end;

var
  DtmImpresion: TDtmImpresion;

implementation

{$R *.dfm}

uses UdmMain;

procedure TDtmImpresion.DataModuleCreate(Sender: TObject);
begin
  RaveFiles:=DtmMain.RaveFiles;
end;

procedure TDtmImpresion.Loaded;
begin
  inherited Loaded;
end;

end.
