unit UdmOrdenes;

interface

uses
  System.SysUtils, System.Classes, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMOrdenes = class(TDataModule)
    FDQryOrdenes: TFDQuery;
    FDQryOrdenesbyCodigo: TFDQuery;
    FDQryNegocio: TFDQuery;
    FDQryParCarga: TFDQuery;
    FDQryCargue_fisico: TFDQuery;
    FDQrytparb_detalle: TFDQuery;
    FDStoredProcCargue: TFDStoredProc;
    FDQryNegocioneg_ncodigo: TFMTBCDField;
    FDQryNegocioneg_cnombre: TWideStringField;
    FDQryParCargapbd_ncodigo: TFMTBCDField;
    FDQryParCargapbd_ctipo: TWideStringField;
    FDQryParCargapbd_cdescripcion: TWideStringField;
    FDQryParCargapbd_mascara: TWideStringField;
    FDSProcSeqOrden: TFDStoredProc;
    FDQryOrdenesaud_cusuario: TWideStringField;
    FDQryOrdenesaud_cestado: TWideStringField;
    FDQryOrdenesaud_ffecha: TSQLTimeStampField;
    FDQryOrdenesord_ncodigo: TFMTBCDField;
    FDQryOrdenesneg_ncodigo: TFMTBCDField;
    FDQryOrdenessed_ncodigo: TFMTBCDField;
    FDQryOrdenesbyCodigoaud_cusuario: TWideStringField;
    FDQryOrdenesbyCodigoaud_cestado: TWideStringField;
    FDQryOrdenesbyCodigoaud_ffecha: TSQLTimeStampField;
    FDQryOrdenesbyCodigoord_ncodigo: TFMTBCDField;
    FDQryOrdenesbyCodigoneg_ncodigo: TFMTBCDField;
    FDQryOrdenesbyCodigosed_ncodigo: TFMTBCDField;
    FDQrytparb_detalleaud_cusuario: TWideStringField;
    FDQrytparb_detalleaud_cestado: TWideStringField;
    FDQrytparb_detalleaud_ffecha: TSQLTimeStampField;
    FDQrytparb_detallepbd_ncodigo: TFMTBCDField;
    FDQrytparb_detallepdd_ncodigo: TFMTBCDField;
    FDQrytparb_detallepdd_nlongitud: TFMTBCDField;
  private

    { Private declarations }
  public
    function ImportarArchivo(p_cod_orden:TFMTBCDField;p_car_ntipo:Integer;p_codCargue: Double;
      p_Archivo: string): Integer;
    { Public declarations }
  end;

var
  DMOrdenes: TDMOrdenes;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UdmMain, uVarSesion;

{$R *.dfm}


function TDMOrdenes.ImportarArchivo(p_cod_orden:TFMTBCDField;p_car_ntipo:Integer;p_codCargue:Double;p_Archivo:string): Integer;
var

  lArchivoInicial: TextFile;
  lCadena: WideString;
  lNomArchivo : String;
  F : Integer;
  //SLmaestro :TStrings;
  stritem: WideString;

  longacum:Integer;
  idx: Integer;
begin

  F := 0;
  lNomArchivo := ExtractFileName(p_Archivo);
  AssignFile(lArchivoInicial, p_Archivo);
  Reset(lArchivoInicial);

  Result := 1;

  FDQryCargue_fisico.Close;
  FDQryCargue_fisico.ParamByName('ord_ncodigo').AsFMTBCD:= p_cod_orden.Value;
  FDQryCargue_fisico.Open;

  FDQrytparb_detalle.Close;
  FDQrytparb_detalle.Params.ParamByName('ppbd_ncodigo').Value := p_codCargue;
  FDQrytparb_detalle.Open;

  while not Eof(lArchivoInicial) do
  begin
    ReadLn(lArchivoInicial, stritem);

    FDQryCargue_fisico.Insert;
    FDQryCargue_fisico.FieldByName('aud_cusuario').AsString := VarSesion.Usuario;
    FDQryCargue_fisico.FieldByName('aud_cestado').AsString := 'A';
    FDQryCargue_fisico.FieldByName('aud_ffecha').AsDateTime := Now;
    FDQryCargue_fisico.FieldByName('car_ntipo').AsBCD := p_car_ntipo;
    FDQryCargue_fisico.FieldByName('ord_ncodigo').AsBCD := FDQryCargue_fisico.ParamByName('ord_ncodigo').AsFMTBCD;

    longacum := 1;
    FDQrytparb_detalle.First;
    while not FDQrytparb_detalle.Eof do
    begin
      FDQryCargue_fisico.FieldByName('CAR_CCAMPO' +
        FDQrytparb_detallepdd_ncodigo.AsString).AsWideString :=
        copy(stritem, longacum, FDQrytparb_detallepdd_nlongitud.AsInteger);
      longacum := longacum + FDQrytparb_detallepdd_nlongitud.AsInteger;
      FDQrytparb_detalle.Next;
    end;
    FDQryCargue_fisico.Post;
  end;

end;



end.
