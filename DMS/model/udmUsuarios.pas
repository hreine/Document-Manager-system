unit udmUsuarios;

interface

uses
  SysUtils, Classes, DB, DBClient, MConnect, SConnect, dialogs,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmUsuarios = class(TDataModule)
    FDQryUsuarioByCodigo: TFDQuery;
    FDQryMenubyUsuario: TFDQuery;
    FDQryUsuarioByCodigoaud_cusuario: TWideStringField;
    FDQryUsuarioByCodigoaud_cestado: TWideStringField;
    FDQryUsuarioByCodigoaud_ffecha: TSQLTimeStampField;
    FDQryUsuarioByCodigousu_ccodigo: TWideStringField;
    FDQryUsuarioByCodigosed_ncodigo: TFMTBCDField;
    FDQryUsuarioByCodigousu_ccedula: TWideStringField;
    FDQryUsuarioByCodigousu_cnombre: TWideStringField;
    FDQryUsuarioByCodigousu_capellido: TWideStringField;
    FDQryUsuarioByCodigousu_cemail: TWideStringField;
    FDQryUsuarioByCodigousu_cclave: TWideStringField;
    FDQryUsuarioByCodigousu_cobliga: TWideStringField;
    FDQryUsuarioByCodigousu_csadmin: TWideStringField;
    FDQryUsuarioByCodigousu_ntimeout: TFMTBCDField;
    FDQryUsuarioByCodigousu_creexpedicion: TWideStringField;
    FDQryUsuarioByCodigodclave: TWideStringField;
    FDQryMenubyUsuariomen_ncodigo: TFMTBCDField;
    FDQryMenubyUsuariomen_cnombre: TWideStringField;
    FDQryMenubyUsuariomen_cdescripcion: TWideStringField;
    FDQryMenubyUsuariomen_ctxtayuda: TWideStringField;
    FDQryMenubyUsuariomen_ccategoria: TWideStringField;
    FDQryMenubyUsuariousu_ccodigo: TWideStringField;
  private
    { Private declarations }
  public
    { Public declarations }
        function PermisoValido(menu: string): boolean;
        procedure CargaPermisos(usuario: string);
        procedure DescargaPermisos(usuario: string);
  end;

var
  dmUsuarios: TdmUsuarios;

implementation

uses uVarSesion, UFunciones, UdmMain;

{$R *.dfm}


procedure TdmUsuarios.CargaPermisos(usuario:string);
begin
  FDQryMenubyUsuario.Close;
  FDQryMenubyUsuario.Params.ParamByName('pusu_ccodigo').AsString:=usuario;
  FDQryMenubyUsuario.Open;
end;

procedure TdmUsuarios.DescargaPermisos(usuario:string);
begin
  FDQryMenubyUsuario.Close;
end;


Function TdmUsuarios.PermisoValido(menu:string):boolean;
begin
  FDQryMenubyUsuario.First;
  result:=FDQryMenubyUsuario.Locate('men_cnombre',menu,[loCaseInsensitive]);
end;





end.
