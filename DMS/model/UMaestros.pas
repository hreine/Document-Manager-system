unit UMaestros;

interface

uses
  System.SysUtils, System.Classes, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDtmMaestros = class(TDataModule)
    FDQryCiudades: TFDQuery;
    FDQryUsuarios: TFDQuery;
    FDQryOficinas: TFDQuery;
    FDQryClientes: TFDQuery;
    FDQryNegocios: TFDQuery;
    FDUpdateSQL: TFDUpdateSQL;
    FDUpdSQLOficinas: TFDUpdateSQL;
    FDQryOficinasaud_cusuario: TWideStringField;
    FDQryOficinasaud_ffecha: TSQLTimeStampField;
    FDQryOficinasaud_cestado: TWideStringField;
    FDQryOficinassed_ncodigo: TFMTBCDField;
    FDQryOficinassed_cnombre: TWideStringField;
    FDQryOficinassed_cdireccion: TWideStringField;
    FDQryOficinascli_ncodigo: TFMTBCDField;
    FDQryOficinasciu_ncodigo: TFMTBCDField;
    FDQryOficinassed_ctelefono: TWideStringField;
    FDQryOficinasofi_ccod_oficina: TWideStringField;
    FDQryOficinassed_cprincipal: TWideStringField;
    FDQryOficinascre_cusuario: TWideStringField;
    FDQryOficinascre_ffecha: TSQLTimeStampField;
    FDQryOficinascre_nconsecutivo: TFMTBCDField;
    FDQryOficinassed_cpiso: TWideStringField;
    FDQryOficinassed_coficina: TWideStringField;
    FDQryOficinassed_ncodpadre: TFMTBCDField;
    FDQryOficinascli_crazon_social: TWideStringField;
    FDQryOficinasciu_cnombre: TWideStringField;
    FDQryOficinasciudaddepto: TWideMemoField;
    FDQryCiudadesciu_ncodigo: TFMTBCDField;
    FDQryCiudadesciu_cnombre: TWideStringField;
    FDQryCiudadesciu_csigla: TWideStringField;
    FDQryCiudadesdep_cnombre: TWideStringField;
    FDQryCiudadesnombrecompleto: TWideMemoField;
    FDQryUsuariosaud_cusuario: TWideStringField;
    FDQryUsuariosaud_cestado: TWideStringField;
    FDQryUsuariosaud_ffecha: TSQLTimeStampField;
    FDQryUsuariosusu_ccodigo: TWideStringField;
    FDQryUsuariossed_ncodigo: TFMTBCDField;
    FDQryUsuariosusu_ccedula: TWideStringField;
    FDQryUsuariosusu_cnombre: TWideStringField;
    FDQryUsuariosusu_capellido: TWideStringField;
    FDQryUsuariosusu_cemail: TWideStringField;
    FDQryUsuariosusu_cclave: TWideStringField;
    FDQryUsuariosusu_cobliga: TWideStringField;
    FDQryUsuariosusu_csadmin: TWideStringField;
    FDQryUsuariosusu_ntimeout: TFMTBCDField;
    FDQryUsuariosusu_creexpedicion: TWideStringField;
    FDQryUsuariossed_cnombre: TWideStringField;
    FDQryClientesaud_cusuario: TWideStringField;
    FDQryClientesaud_cestado: TWideStringField;
    FDQryClientesaud_ffecha: TSQLTimeStampField;
    FDQryClientescli_ncodigo: TFMTBCDField;
    FDQryClientescli_crazon_social: TWideStringField;
    FDQryClientescli_cidentificacion: TBCDField;
    FDQryClientescli_ndigito_verificacion: TFMTBCDField;
    FDQryClientescli_csigla: TWideStringField;
    FDQryClientescli_cdireccion: TWideStringField;
    FDQryClientescli_ctelefono: TFMTBCDField;
    FDQryClientesciu_ncodigo: TFMTBCDField;
    FDQryClientescli_csecuencia: TWideStringField;
    FDQryRed_mensajeria: TFDQuery;
    FDQryRed_mens_detalle: TFDQuery;
    FDQryCiudades_red: TFDQuery;
    FDQryRed_mensajeriardm_ncodigo: TFMTBCDField;
    FDQryRed_mensajeriardm_cnombre: TWideStringField;
    FDQryRed_mensajeriardm_sigla: TWideStringField;
    FDQryCiudades_redciu_ncodigo: TFMTBCDField;
    FDQryCiudades_redciu_cnombre: TWideStringField;
    FDQryCiudades_redciu_csigla: TWideStringField;
    FDQryCiudades_reddep_cnombre: TWideStringField;
    FDQryCiudades_rednombrecompleto: TWideMemoField;
    FDUpdRed_mens_detalle: TFDUpdateSQL;
    FDQryRed_mens_detalleaud_ffecha: TSQLTimeStampField;
    FDQryRed_mens_detalleaud_cusuario: TWideStringField;
    FDQryRed_mens_detalleaud_cestado: TWideStringField;
    FDQryRed_mens_detalleciu_ncodigo: TFMTBCDField;
    FDQryRed_mens_detallesed_ncodigo: TFMTBCDField;
    FDQryRed_mens_detallerdm_ncodigo: TFMTBCDField;
    FDQryRed_mens_detallercc_clun: TWideStringField;
    FDQryRed_mens_detallercc_cmar: TWideStringField;
    FDQryRed_mens_detallercc_cmie: TWideStringField;
    FDQryRed_mens_detallercc_cjue: TWideStringField;
    FDQryRed_mens_detallercc_cvie: TWideStringField;
    FDQryRed_mens_detallercc_csab: TWideStringField;
    FDQryRed_mens_detallercc_cdom: TWideStringField;
    FDQryRed_mens_detallercc_ncap: TFMTBCDField;
    FDQryRed_mens_detalleciudad: TWideMemoField;
    FDQryOficinassed_ncapacidad: TFMTBCDField;
    FDQryPrivilegios: TFDQuery;
    FDQryPrivilegioscli_ncodigo: TFMTBCDField;
    FDQryPrivilegiosgru_ncodigo: TFMTBCDField;
    FDQryPrivilegiosgru_cnombre: TWideStringField;
    FDQryPrivilegiosaud_cestado: TWideStringField;
    FDQryPrivilegiosaud_cusuario: TWideStringField;
    FDQryPrivilegiosaud_ffecha: TSQLTimeStampField;
    FDQryPrivilegioscli_crazon_social: TWideStringField;
    FDQryMenuPermitido: TFDQuery;
    FDQryMenuPermitidogru_ncodigo: TFMTBCDField;
    FDQryMenuPermitidomen_ncodigo: TFMTBCDField;
    FDQryMenuPermitidomen_cnombre: TWideStringField;
    FDQryMenuPermitidomen_cdescripcion: TWideStringField;
    FDQryMenuPermitidomen_ccategoria: TWideStringField;
    FDQryMenuPermitidomen_ctxtayuda: TWideStringField;
    FDQryMenuDisponible: TFDQuery;
    FDQryMenuDisponiblemen_ncodigo: TFMTBCDField;
    FDQryMenuDisponiblemen_cnombre: TWideStringField;
    FDQryMenuDisponiblemen_cdescripcion: TWideStringField;
    FDQryMenuDisponiblemen_ccategoria: TWideStringField;
    FDQryMenuDisponiblemen_ctxtayuda: TWideStringField;
    FDUpdSQLMenuPermitido: TFDUpdateSQL;
    FDUpdSQLPrivilegios: TFDUpdateSQL;
    FDQryGrupoPermitido: TFDQuery;
    FDQryGrupoDisponible: TFDQuery;
    FDUpdSQLGrupoPermitido: TFDUpdateSQL;
    FDQryGrupoPermitidousu_ccodigo: TWideStringField;
    FDQryGrupoPermitidoaud_cestado: TWideStringField;
    FDQryGrupoPermitidogru_ncodigo: TFMTBCDField;
    FDQryGrupoPermitidogru_cnombre: TWideStringField;
    FDQryGrupoPermitidoaud_cusuario: TWideStringField;
    FDQryGrupoPermitidoaud_ffecha: TSQLTimeStampField;
    FDQryGrupoDisponiblegru_ncodigo: TFMTBCDField;
    FDQryGrupoDisponiblegru_cnombre: TWideStringField;
    procedure ZQryUsuariosBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DtmMaestros: TDtmMaestros;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UdmMain ,uVarSesion;

{$R *.dfm}

procedure TDtmMaestros.ZQryUsuariosBeforePost(DataSet: TDataSet);
begin
   FDQryUsuarios.FieldByName('aud_cusuario').AsString:=VarSesion.Usuario;
end;

end.
