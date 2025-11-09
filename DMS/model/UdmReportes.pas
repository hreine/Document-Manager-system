unit UdmReportes;

interface

uses
  System.SysUtils, System.Classes, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TDtmReportes = class(TDataModule)
    FDQryProducto: TFDQuery;
    FDQryReporte: TFDQuery;
    FDQryCamposReporte: TFDQuery;
    FDQryExecReporte: TFDQuery;
    FDQryGestion: TFDQuery;
    FDQryMediosByCargue: TFDQuery;
    FDQryDocumentosbyCargue: TFDQuery;
    FDQryCamposReportecampo: TWideMemoField;
    FDQryCamposReportetipo: TWideMemoField;
    FDQryReporteaud_cusuario: TWideStringField;
    FDQryReporteaud_cestado: TWideStringField;
    FDQryReporteaud_cfecha: TSQLTimeStampField;
    FDQryReporterep_ncodigo: TFMTBCDField;
    FDQryReporterep_cnombre: TWideStringField;
    FDQryReporterep_cvista: TWideStringField;
    FDQryReporteusu_ccodigo: TWideStringField;
    FDQryReporterep_cdescripcion: TWideStringField;
    FDQryReporterep_cclasifica: TWideStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DtmReportes: TDtmReportes;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UdmMain;

{$R *.dfm}

end.
