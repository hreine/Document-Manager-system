unit uInicio;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, DBClient, Provider, ADODB, Grids, DBGrids,
  Buttons, Vcl.Imaging.pngimage, CodeSiteLogging, IdBaseComponent, IdComponent;

type
  Tlogintype = (lt_nada, lt_IngresoExitoso, lt_maxintentos, lt_vencioclave, lt_noingreso,
    lt_inhabilitado, lt_claveErrada, lt_avisoVence, lt_noexiste, lt_conectado);

const
  maxinentos: Integer = 3; // Máximo numero de intentos..
  maxtmpsinuso: Integer = 1; // Máximo tiempo sin ingresar al sitio..
  venceclave: Integer = 1; // Tiempo de vencimiento de contraseña..
  avisotmp: Integer = 24; // Tiempo en dias que debe haber transcurrido para genrar un aviso de cambio de clave..

resourcestring
  RSCodigoInhabilitado_intentos = 'Su Usuario se encuentra deshabilitado por intentos fallidos al Inicio de sesión';
  RSCodigoInhabilitado_nouso = 'Su Usuario se encuentra deshabilitado por no utilizarlo durante un Mes';
  RSCodigoInhabilitado_admin = 'Su Usuario se encuentra deshabilitado por el Administrador del Sitio';
  RSclaveNoValida = 'Usuario ó contraseña no válidos. Por favor verifique.';
  RScodigoNoValido = 'El Usuario no existe';

type
  TfInicio = class(TForm)
    btnAceptar: TButton;
    btnCancelar: TButton;
    edtUsuario: TEdit;
    edtPassword: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    LblVersion: TLabel;
    Image1: TImage;
    procedure btnAceptarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function ValidaUsuario(Ingreso: integer): boolean;

  public
  end;

var
  fInicio: TfInicio;

implementation

uses MD5, UFunciones, udmUsuarios,uVarSesion;

{$R *.dfm}




procedure TfInicio.btnAceptarClick(Sender: TObject);
begin
  ValidaUsuario(1);
end;

function TfInicio.ValidaUsuario(Ingreso: integer): Boolean;
var
  Msg: string;
  Password: string;
  NomUsuario, CodigoError, CiuOrigen, NomCiudad, Email: string;
begin

  VarSesion:= TVarSesion.Create;

  VarSesion.Usuario := UpperCase(trim(edtUsuario.Text));
  Password :=trim(edtPassword.Text); //Encriptar(UpperCase(trim(edtPassword.Text)));
  edtPassword.Text := '**********';

  if (VarSesion.Usuario = '') or (Password = '') then
  begin
    Msg := 'Usuario o contraseña no válidos. Por favor verifique.';
    Application.MessageBox(pchar(Msg), 'Usuario no válido', MB_OK + MB_ICONERROR);
    Exit;
  end;

  if (Length(VarSesion.Usuario) < 4) or (Length(Password) < 4) then
  begin
    Msg := 'Usuario o contraseña no válidos. Por favor verifique.';
    Application.MessageBox(pchar(Msg), 'Usuario no válido', MB_OK + MB_ICONERROR);
    Exit;
  end;

  VarSesion.IP := LocalIp();
  try

    dmUsuarios.FDQryUsuarioByCodigo.Close;
    dmUsuarios.FDQryUsuarioByCodigo.ParamByName('pusu_ccodigo').AsString :=VarSesion.Usuario;
    dmUsuarios.FDQryUsuarioByCodigo.ParamByName('pclave').AsString:=Password;
    dmUsuarios.FdQryUsuarioByCodigo.Open;

    if dmUsuarios.FDQryUsuarioByCodigo.IsEmpty then
    begin
        Application.MessageBox(pchar(RScodigoNoValido), 'Usuario errado', MB_OK + MB_ICONERROR);
        exit;
    end;

    if dmUsuarios.FDQryUsuarioByCodigousu_cclave.AsString = dmUsuarios.FDQryUsuarioByCodigodclave.AsString then
    begin
      VarSesion.NombreUsuario := dmUsuarios.FDQryUsuarioByCodigousu_cnombre.AsString +' '+ dmUsuarios.FDQryUsuarioByCodigousu_capellido.AsString;
      VarSesion.SedeOrigen:=dmUsuarios.FDQryUsuarioByCodigosed_ncodigo.AsFloat;
      //VarSesion.CiudadOrigen := CiuOrigen;
      //VarSesion.NombreCiudad := NomCiudad;
      VarSesion.Email := dmUsuarios.FDQryUsuarioByCodigousu_cemail.AsString;

      CodeSite.Send('Ingreso desde '+VarSesion.IP);
      ModalResult := mrOk;
    end
    else begin
        Application.MessageBox(pchar(RScodigoNoValido), 'Usuario errado', MB_OK + MB_ICONERROR);
        exit;
    end;

  except
    raise;
  end;

end;

procedure TfInicio.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  //VarSesion.Destroy;
end;

procedure TfInicio.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;


procedure TfInicio.FormCreate(Sender: TObject);
//var
  //Major, Minor, Release, Build: word;
  //FileSearch: TSearchRec;
  //  BD: string;
begin
  if dmUsuarios = nil then
     Application.CreateForm(TdmUsuarios, dmUsuarios);
{
  Intentos := 0;
  BD := '';
  BD := LeerRegedit(HKEY_CURRENT_USER,'\Software\Orion2008','BD');
  if TraerVersion(Application.ExeName, Major, Minor, Release, Build) then
    VarSesion.Version := IntToStr(Major) + '.' + IntToStr(Minor) + '.' + IntToStr(Release) + '.' + IntToStr(Build);
  LblVersion.Caption := 'Versión: ' + VarSesion.Version;
  TxtError := '';
  //if UpperCase(BD) = 'PRUEBAS' then
  if (UpperCase(BD) <> 'PREPRODUCCION') and (UpperCase(BD) <> 'PRUEBAS') then
  // and (UpperCase(BD) <> 'TGE2') then
  begin
    // Validar Version del Cliente
    //---------------------------------------------------------------------------------------------------------------------------------------------
    if not ValidarVersion('Orion2008_MM.exe', VarSesion.Version, ObtenerFechaArchivo(ObtenerDirectorioActual + '\Orion2008_MM.exe'), TxtError) then
    begin
      MessageDlg(TxtError, mtError, [mbOK], 0);
      Application.Terminate;
    end
    else
    begin
      //---------------------------------------------------------------------------------------------------------------------------------------------
      // Validar Version de los Servidores
      //---------------------------------------------------------------------------------------------------------------------------------------------
      //RastreaDirServidores('\\' + VarSesion.Host +'\Servidores');
      //---------------------------------------------------------------------------------------------------------------------------------------------
    end;
  end;
//  edtUsuario.Text := '088FREDYN';
//  edtPassword.Text := 'AMERICA';
}
end;


end.

