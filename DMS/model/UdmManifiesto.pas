unit UdmManifiesto;

interface

uses
  System.SysUtils, System.Classes, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TDtmManifiesto = class(TDataModule)
    FDqryRemisionM: TFDQuery;
    FDQrySedeOrigen: TFDQuery;
    FDQrySedeDestino: TFDQuery;
    FDqryRemisionD: TFDQuery;
    FDStrPrCrearRemision: TFDStoredProc;
    FDStrPrCerrarRemision: TFDStoredProc;
    FDQrySedeOrigensed_ncodigo: TFMTBCDField;
    FDQrySedeOrigensed_cnombre: TWideStringField;
    FDQrySedeOrigenciu_cnombre: TWideStringField;
    FDQrySedeDestinosed_ncodigo: TFMTBCDField;
    FDQrySedeDestinosed_cnombre: TWideStringField;
    FDQrySedeDestinociu_cnombre: TWideStringField;
    FDqryRemisionDestado: TWideStringField;
    FDqryRemisionDcli_crazon_social: TWideStringField;
    FDqryRemisionDpro_cguia: TWideStringField;
    FDqryRemisionDaud_cusuario: TWideStringField;
    FDqryRemisionDaud_cestado: TWideStringField;
    FDqryRemisionDaud_ffecha: TSQLTimeStampField;
    FDqryRemisionDrem_ncodigo: TFMTBCDField;
    FDqryRemisionDcar_ncodigo: TFMTBCDField;
    FDqryRemisionDusu_corigen: TWideStringField;
    FDqryRemisionDusu_cdestino: TWideStringField;
    FDqryRemisionDdrm_cestado: TWideStringField;
    FDqryRemisionMorigen: TWideStringField;
    FDqryRemisionMdestino: TWideStringField;
    FDqryRemisionMaud_cusuario: TWideStringField;
    FDqryRemisionMaud_cestado: TWideStringField;
    FDqryRemisionMaud_ffecha: TSQLTimeStampField;
    FDqryRemisionMrem_ncodigo: TFMTBCDField;
    FDqryRemisionMrem_cnumero: TWideStringField;
    FDqryRemisionMusu_corigen: TWideStringField;
    FDqryRemisionMrem_forigen: TSQLTimeStampField;
    FDqryRemisionMsed_norigen: TFMTBCDField;
    FDqryRemisionMrem_cobservacion_origen: TWideStringField;
    FDqryRemisionMusu_cdestino: TWideStringField;
    FDqryRemisionMrem_fdestino: TSQLTimeStampField;
    FDqryRemisionMsed_ndestino: TFMTBCDField;
    FDqryRemisionMrem_cobservacion_destino: TWideStringField;
    FDqryRemisionMrem_cestado: TWideStringField;
    FDStrPrIngresoItemRemision: TFDStoredProc;
    FDStrPrEliminarItemRemision: TFDStoredProc;
    FDqryRemisionMestado: TWideStringField;
    FDqryRemisionDimagen: TWideStringField;
    FDStrPrRecibirItemRemision: TFDStoredProc;
    FDqryRemisionDS: TFDQuery;
    WideStringField1: TWideStringField;
    WideStringField2: TWideStringField;
    WideStringField3: TWideStringField;
    WideStringField4: TWideStringField;
    WideStringField5: TWideStringField;
    SQLTimeStampField1: TSQLTimeStampField;
    FMTBCDField1: TFMTBCDField;
    FMTBCDField2: TFMTBCDField;
    WideStringField6: TWideStringField;
    WideStringField7: TWideStringField;
    WideStringField8: TWideStringField;
    WideStringField9: TWideStringField;
    FDStrPrRecibirRemision: TFDStoredProc;
    FDQryMensajero: TFDQuery;
    FDQryMensajeromns_ccodigo: TWideStringField;
    FDQryMensajeromns_cnombre: TWideStringField;
    FDQryMensajeromns_capellido: TWideStringField;
    FDQryMensajeromns_cnombrecmp: TWideStringField;
    FDQryManifiestoM: TFDQuery;
    FDQryManifiestoMaud_cusuario: TWideStringField;
    FDQryManifiestoMaud_cestado: TWideStringField;
    FDQryManifiestoMaud_ffecha: TSQLTimeStampField;
    FDQryManifiestoMman_ncodigo: TFMTBCDField;
    FDQryManifiestoMman_cnumero: TWideStringField;
    FDQryManifiestoMman_ffecha: TSQLTimeStampField;
    FDQryManifiestoMmns_ccodigo: TWideStringField;
    FDQryManifiestoMtci_ncodigo: TFMTBCDField;
    FDQryManifiestoMema_ncodigo: TFMTBCDField;
    FDQryManifiestoMsed_ncodigo: TFMTBCDField;
    FDQryManifiestoMman_cobservacion: TWideStringField;
    FDQryManifiestoMman_cusucrea: TWideStringField;
    FDQryManifiestoMman_feccrea: TSQLTimeStampField;
    FDQryManifiestoMman_cusuleg: TWideStringField;
    FDQryManifiestoMusu_ffecleg: TSQLTimeStampField;
    FDQryManifiestoMman_nmaster: TWideStringField;
    FDQryManifiestoMman_fecsalida: TSQLTimeStampField;
    FDQryManifiestoMman_fecllegada: TSQLTimeStampField;
    FDQryManifiestoMman_creexpedicion: TWideStringField;
    FDQryTipoManifiesto: TFDQuery;
    FDQryTipoManifiestotci_ncodigo: TFMTBCDField;
    FDQryTipoManifiestotci_cnombre: TWideStringField;
    FDQrySucursal: TFDQuery;
    FDQrySucursalaud_cusuario: TWideStringField;
    FDQrySucursalaud_ffecha: TSQLTimeStampField;
    FDQrySucursalaud_cestado: TWideStringField;
    FDQrySucursalsed_ncodigo: TFMTBCDField;
    FDQrySucursalsed_cnombre: TWideStringField;
    FDQrySucursalsed_cdireccion: TWideStringField;
    FDQrySucursalcli_ncodigo: TFMTBCDField;
    FDQrySucursalciu_ncodigo: TFMTBCDField;
    FDQrySucursalsed_ctelefono: TWideStringField;
    FDQrySucursalofi_ccod_oficina: TWideStringField;
    FDQrySucursalsed_cprincipal: TWideStringField;
    FDQrySucursalcre_cusuario: TWideStringField;
    FDQrySucursalcre_ffecha: TSQLTimeStampField;
    FDQrySucursalcre_nconsecutivo: TFMTBCDField;
    FDQrySucursalsed_cpiso: TWideStringField;
    FDQrySucursalsed_coficina: TWideStringField;
    FDQrySucursalsed_ncodpadre: TFMTBCDField;
    FDQrySucursalsed_ncapacidad: TFMTBCDField;
    FDQryMensajerosed_ncodigo: TFMTBCDField;
    FDQryTipoManifiestotci_ctipo: TWideStringField;
  private

    { Private declarations }
  public
    procedure RefrescarMaestroRemision(p_ccodremision: string);
    procedure RefrescarDetalleRemision(p_ncodremision: Double);

    procedure CrearRemisionM(p_usuario: string; p_norigen, p_ndestino: Double;
      p_cobservacion_origen: string);
    procedure CerrarRemisionM(p_usuario: string;p_ccodremision: string;p_cobservacion_origen:String);

    function IngresoItemRemision(p_usuario, p_ccodproducto: String;
      p_ncodremision: Double):Double;

    procedure EliminarItemRemision(p_usuario, p_ccodproducto: String;
      p_ncodremision: Double);

    procedure RecibirRemisionM(p_usuario, p_ccodremision,
      p_cobservacion_destino: String);

    function RecibirItemRemision(p_usuario, p_ccodproducto: String;
      p_ncodremision: Double): Double;

  end;

var
  DtmManifiesto: TDtmManifiesto;

implementation

{ %CLASSGROUP 'Vcl.Controls.TControl' }

uses UdmMain, uVarSesion;

{$R *.dfm}

procedure TDtmManifiesto.CrearRemisionM(p_usuario: string;
  p_norigen, p_ndestino: Double; p_cobservacion_origen: string);
begin
  // Verificar que no exista una remisión vigente para el mismo dia y la misma ciudad
  {
    if fDmRemision.SckRemision.AppServer.ValidarCreacion(VarSesion.Usuario,
    DtpFecha.Date, CbCiudadOrigen.KeyValue, CbCiudadDestino.KeyValue,
    fDmRemision.CdRemisionM.FieldByName('rem_cguia').AsString) <> 0 then
    begin
    p_TxtError := fDmRemision.SckRemision.AppServer.TxtError;
    Abort;
    end;
  }
  // Asiganar Valores
  DtmManifiesto.FDStrPrCrearRemision.Close;
  DtmManifiesto.FDStrPrCrearRemision.ParamByName('p_cusuario').AsString :=
    p_usuario;
  DtmManifiesto.FDStrPrCrearRemision.ParamByName('p_norigen').AsFMTBCD :=
    p_norigen;
  DtmManifiesto.FDStrPrCrearRemision.ParamByName('p_ndestino').AsFMTBCD :=
    p_ndestino;
  DtmManifiesto.FDStrPrCrearRemision.ParamByName('p_cobservacion_origen')
    .AsString := p_cobservacion_origen;
  DtmManifiesto.FDStrPrCrearRemision.ExecProc;
end;


procedure TDtmManifiesto.CerrarRemisionM(p_usuario: string;p_ccodremision: string;p_cobservacion_origen:String);
begin
    DtmManifiesto.FDStrPrCerrarRemision.Close;
    DtmManifiesto.FDStrPrCerrarRemision.ParamByName('p_cusuario').AsString:=p_usuario;
    DtmManifiesto.FDStrPrCerrarRemision.ParamByName('p_cnumero').AsString:=p_ccodremision;
    DtmManifiesto.FDStrPrCerrarRemision.ParamByName('p_cobservacion_origen').AsString:=p_cobservacion_origen;
    DtmManifiesto.FDStrPrCerrarRemision.ExecProc;
end;


function TDtmManifiesto.IngresoItemRemision(p_usuario: String;
  p_ccodproducto: String; p_ncodremision: Double):Double;
begin
  FDStrPrIngresoItemRemision.Close;
  FDStrPrIngresoItemRemision.ParamByName('p_cusuario').AsString :=
    p_usuario;
  FDStrPrIngresoItemRemision.ParamByName('p_ccodproducto')
    .AsString := p_ccodproducto;
  FDStrPrIngresoItemRemision.ParamByName('p_ncodremision')
    .AsFMTBCD := p_ncodremision;
  FDStrPrIngresoItemRemision.ExecProc;
  Result:=FDStrPrIngresoItemRemision.ParamByName('result').AsFloat;
end;




procedure TDtmManifiesto.EliminarItemRemision(p_usuario: String;
  p_ccodproducto: String; p_ncodremision: Double);
begin
  FDStrPrEliminarItemRemision.Close;
  FDStrPrEliminarItemRemision.ParamByName('p_cusuario').AsString :=
    p_usuario;
  FDStrPrEliminarItemRemision.ParamByName('p_ccodproducto')
    .AsString := p_ccodproducto;
  FDStrPrEliminarItemRemision.ParamByName('p_ncodremision')
    .AsFMTBCD := p_ncodremision;
  FDStrPrEliminarItemRemision.ExecProc;
end;


function TDtmManifiesto.RecibirItemRemision(p_usuario: String;
  p_ccodproducto: String; p_ncodremision: Double):Double;
begin
  FDStrPrRecibirItemRemision.Close;
  FDStrPrRecibirItemRemision.ParamByName('p_cusuario').AsString :=
    p_usuario;
  FDStrPrRecibirItemRemision.ParamByName('p_ccodproducto')
    .AsString := p_ccodproducto;
  FDStrPrRecibirItemRemision.ParamByName('p_ncodremision')
    .AsFMTBCD := p_ncodremision;
  FDStrPrRecibirItemRemision.ExecProc;
  Result:=FDStrPrRecibirItemRemision.ParamByName('result').AsFloat;
end;



procedure TDtmManifiesto.RefrescarDetalleRemision(p_ncodremision: Double);
begin
  FDqryRemisionD.Close;
  FDqryRemisionD.Params.ParamByName('P_REM_NCODIGO').AsFloat :=
    p_ncodremision;
  FDqryRemisionD.Open;

  FDqryRemisionDS.Close;
  FDqryRemisionDS.Params.ParamByName('P_REM_NCODIGO').AsFloat :=
    p_ncodremision;
  FDqryRemisionDS.Open;

end;

procedure TDtmManifiesto.RefrescarMaestroRemision(p_ccodremision:string);
begin
    FDqryRemisionM.Close;
    FDqryRemisionM.Params.ParamByName('P_REM_CNUMERO').AsString :=p_ccodremision;
    FDqryRemisionM.Open;

    if not FDqryRemisionM.IsEmpty then
        RefrescarDetalleRemision(FDqryRemisionMrem_ncodigo.AsFloat);
end;

procedure TDtmManifiesto.RecibirRemisionM(p_usuario: string;p_ccodremision: string;p_cobservacion_destino:String);
begin
    DtmManifiesto.FDStrPrRecibirRemision.Close;
    DtmManifiesto.FDStrPrRecibirRemision.ParamByName('p_cusuario').AsString:=p_usuario;
    DtmManifiesto.FDStrPrRecibirRemision.ParamByName('p_cnumero').AsString:=p_ccodremision;
    DtmManifiesto.FDStrPrRecibirRemision.ParamByName('p_cobservacion_destino').AsString:=p_cobservacion_destino;
    DtmManifiesto.FDStrPrRecibirRemision.ExecProc;
end;


end.
