unit UdmAsociacion;

interface

uses
  System.SysUtils, System.Classes, Data.DB,
   frxBarcode, frxClass, frxDBSet,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TDtmAsociacion = class(TDataModule)
    frxReportBarras: TfrxReport;
    frxDBDatasetBarras: TfrxDBDataset;
    FDQryOrdenesbyCodigo: TFDQuery;
    FDQryCarguebyord: TFDQuery;
    FDQryMediosByCargue: TFDQuery;
    FDQryDocsByCargue: TFDQuery;
    FDQryInventarioByItem: TFDQuery;
    FDUpdZMedios: TFDUpdateSQL;
    FDStoredProcAsociacion: TFDStoredProc;
    FDQryAsociados: TFDQuery;
    FDQryAsociadosBarras: TFDQuery;
    FDQryZMedios: TFDQuery;
    FDQryCarguebyordaud_cusuario: TWideStringField;
    FDQryCarguebyordaud_cestado: TWideStringField;
    FDQryCarguebyordaud_ffecha: TSQLTimeStampField;
    FDQryCarguebyordord_ncodigo: TFMTBCDField;
    FDQryCarguebyordcar_ncodigo: TFMTBCDField;
    FDQryCarguebyordcar_nconsecutivo: TFMTBCDField;
    FDQryCarguebyordcar_fenvio: TDateField;
    FDQryCarguebyordcar_cidentificacion: TWideStringField;
    FDQryCarguebyordpar_ntipoid: TFMTBCDField;
    FDQryCarguebyordcar_cnombre1: TWideStringField;
    FDQryCarguebyordcar_cnombre2: TWideStringField;
    FDQryCarguebyordcar_capellido1: TWideStringField;
    FDQryCarguebyordcar_capellido2: TWideStringField;
    FDQryCarguebyordcar_cnombre: TWideStringField;
    FDQryCarguebyordcar_ctelefono1: TWideStringField;
    FDQryCarguebyordcar_ctelefono2: TWideStringField;
    FDQryCarguebyordcar_ctelefono3: TWideStringField;
    FDQryCarguebyordcar_ctelefono4: TWideStringField;
    FDQryCarguebyordcar_ctelefono5: TWideStringField;
    FDQryCarguebyordcar_ctelefono6: TWideStringField;
    FDQryCarguebyordcar_ctelefono7: TWideStringField;
    FDQryCarguebyordcar_ctelefono8: TWideStringField;
    FDQryCarguebyordcar_ctelefono9: TWideStringField;
    FDQryCarguebyordcar_ctelefono10: TWideStringField;
    FDQryCarguebyordcar_cdireccion1: TWideStringField;
    FDQryCarguebyordcar_cdireccion2: TWideStringField;
    FDQryCarguebyordcar_cdireccion3: TWideStringField;
    FDQryCarguebyordcar_cdireccion4: TWideStringField;
    FDQryCarguebyordcar_cdireccion5: TWideStringField;
    FDQryCarguebyordcar_cdireccion6: TWideStringField;
    FDQryCarguebyordcar_cdireccion7: TWideStringField;
    FDQryCarguebyordcar_cdireccion8: TWideStringField;
    FDQryCarguebyordcar_cdireccion9: TWideStringField;
    FDQryCarguebyordcar_cdireccion10: TWideStringField;
    FDQryCarguebyordcar_cciudad1: TFMTBCDField;
    FDQryCarguebyordcar_cciudad2: TFMTBCDField;
    FDQryCarguebyordcar_cciudad3: TFMTBCDField;
    FDQryCarguebyordcar_cciudad4: TFMTBCDField;
    FDQryCarguebyordcar_cciudad5: TFMTBCDField;
    FDQryCarguebyordcar_cciudad6: TFMTBCDField;
    FDQryCarguebyordcar_cciudad7: TFMTBCDField;
    FDQryCarguebyordcar_cciudad8: TFMTBCDField;
    FDQryCarguebyordcar_cciudad9: TFMTBCDField;
    FDQryCarguebyordcar_cciudad10: TFMTBCDField;
    FDQryCarguebyordcar_cnom_ciudad1: TWideStringField;
    FDQryCarguebyordcar_cnom_ciudad2: TWideStringField;
    FDQryCarguebyordcar_cnom_ciudad3: TWideStringField;
    FDQryCarguebyordcar_cnom_ciudad4: TWideStringField;
    FDQryCarguebyordcar_cnom_ciudad5: TWideStringField;
    FDQryCarguebyordcar_cnom_ciudad6: TWideStringField;
    FDQryCarguebyordcar_cnom_ciudad7: TWideStringField;
    FDQryCarguebyordcar_cnom_ciudad8: TWideStringField;
    FDQryCarguebyordcar_cnom_ciudad9: TWideStringField;
    FDQryCarguebyordcar_cnom_ciudad10: TWideStringField;
    FDQryCarguebyordcar_ccod_sucursal: TWideStringField;
    FDQryCarguebyordcar_cnom_sucursal: TWideStringField;
    FDQryCarguebyordcar_cestado: TWideStringField;
    FDQryCarguebyordusu_casociacion: TWideStringField;
    FDQryCarguebyordcar_fasociacion: TDateField;
    FDQryCarguebyordcar_casociacion: TWideStringField;
    FDQryCarguebyordciu_ncodigo: TFMTBCDField;
    FDQryCarguebyordcar_ctelext1: TWideStringField;
    FDQryCarguebyordcar_ctelext2: TWideStringField;
    FDQryCarguebyordcar_ctelext3: TWideStringField;
    FDQryCarguebyordcar_ctelext4: TWideStringField;
    FDQryCarguebyordcar_ctelext5: TWideStringField;
    FDQryCarguebyordcar_ctelext6: TWideStringField;
    FDQryCarguebyordcar_ctelext7: TWideStringField;
    FDQryCarguebyordcar_ctelext8: TWideStringField;
    FDQryCarguebyordcar_ctelext9: TWideStringField;
    FDQryCarguebyordcar_ctelext10: TWideStringField;
    FDQryCarguebyordcar_cperfil_doc: TWideStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DtmAsociacion: TDtmAsociacion;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UdmMain;

{$R *.dfm}

end.
