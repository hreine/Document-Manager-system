unit uIngreso;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons;

type
  Tlogintype = (lt_nada, lt_IngresoExitoso, lt_maxintentos, lt_vencioclave, lt_noingreso,
    lt_inhabilitado, lt_claveErrada, lt_avisoVence, lt_noexiste, lt_conectado);

  TFMensaje = procedure(value : string) of Object;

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
  TFIngreso = class(TForm)
    edtUsuario: TEdit;
    edtPassword: TEdit;
    btnCerrar: TBitBtn;
    LblVersion: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure btnCerrarClick(Sender: TObject);
    procedure edtUsuarioEnter(Sender: TObject);
    procedure edtUsuarioKeyPress(Sender: TObject; var Key: Char);
    procedure edtPasswordKeyPress(Sender: TObject; var Key: Char);
    procedure edtPasswordKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    TxtError: string;
    Intentos: integer;
    bIngreso: Boolean;
    fMensaje : TFMensaje;

//    procedure WMNCHitTest(var Msg: TWMNCHitTest);
//    message WM_NCHitTest;
    function ValidarUsuarioP(Ingreso : Integer) : Boolean;
    procedure MostrarMensaje(informacion : string);
  public
    { Public declarations }
    procedure IngresoDominio;
    property Ingreso : Boolean read bIngreso;
    property Mensaje : TFMensaje write fMensaje;
  end;

var
  FIngreso: TFIngreso;

implementation

uses uVarSesion, MD5, UFunciones, udmUsuarios;

{$R *.dfm}

procedure TFIngreso.btnCerrarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  VarSesion.Destroy;
end;

procedure TFIngreso.edtPasswordKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_TAB then
    ValidarUsuarioP(1);
end;

procedure TFIngreso.edtPasswordKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    ValidarUsuarioP(1);
end;

procedure TFIngreso.edtUsuarioEnter(Sender: TObject);
begin
  ValidarUsuarioP(1);
end;

procedure TFIngreso.edtUsuarioKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    edtPassword.SetFocus;
end;

procedure TFIngreso.FormCreate(Sender: TObject);
var
  Major, Minor, Release, Build: word;
  //FileSearch: TSearchRec;
  BD: string;
begin

end;

procedure TFIngreso.IngresoDominio;
var
  usuario, dominio, mensaje : string;
begin
{
  try
    // Leer si parametro general de ingreso por dominio habilita la utilizacion
    // del dominio THOMASGREG.COM para la validacion del usuario
    if not VarSesion.IngresoDominio then
    begin
      MostrarMensaje('Validación de Ingreso con Usuario de Dominio Deshabilitada, Ingrese Utilizando su Usuario y Contraseña de TGTrazer');
      exit;
    end;
    if not DatosLogin(usuario, dominio) then
    begin
      // Si no se obtuvo informacion de la sesion, realizar el login con los datos de sistema
      MostrarMensaje('Error al Obtener la Información de Usuario y Dominio de la Sesión. Debe Realizar el Login con sus Datos de Sistema');
      exit;
    end
    else
    begin
      // Realizar el login con los datos de sistema
      VarSesion.UsuarioDominio := PAnsichar(usuario);
      VarSesion.Dominio := PAnsichar(dominio);
      if Pos('THOMASGREG',VarSesion.Dominio) <> 0 then
      begin
        if not ValidarUsuarioDominio(VarSesion.UsuarioDominio,VarSesion.Dominio, mensaje) then
        begin
          bIngreso := False;
          MostrarMensaje(mensaje);
          Exit;
        end;
        VarSesion.IngresoDominio := True;

        // Validacion de dominio
        if VarSesion.IngresoDominio then
          bIngreso := ValidarUsuarioP(1);

        if not VarSesion.IngresoDominio then
          MostrarMensaje('El Usuario de Dominio [' + VarSesion.UsuarioDominio + '] no Está Autorizado para Validación por el Dominio [' + VarSesion.Dominio + ']. Debe Ingresar Utilizando el Usuario del Sistema TGTrazer');

        if bIngreso then
          MostrarMensaje(mensaje);
      end
      else
      begin
        MostrarMensaje('El Usuario de Dominio [' + VarSesion.UsuarioDominio + '] no Está Autorizado para Validación por el Dominio [' + VarSesion.Dominio + ']. Debe Ingresar Utilizando el Usuario del Sistema TGTrazer');
        VarSesion.IngresoDominio := False;
      end;
    end;
  except
    on E:Exception do
    begin
      ShowMessage('Error al Obtener la Información de Usuario y Dominio de la Sesión. Debe Realizar el Login con sus Datos de Sistema [' + E.Message + ']');
      Exit;
    end;
  end;
  }
end;

procedure TFIngreso.MostrarMensaje(informacion: string);
begin
  if Assigned(fMensaje) then
    fMensaje(informacion)
  else
    ShowMessage(informacion);
end;

function TFIngreso.ValidarUsuarioP(Ingreso: Integer): Boolean;
var
  Msg: string;
  Password: string;
  CodigoError, UsuarioLogin: OleVariant;
  NomUsuario, CiuOrigen, NomCiudad, Email : OleVariant;
  Timeout, SesionID: Integer;
begin
  Result := false;
  VarSesion.IP := BuscarIP();
  if not VarSesion.IngresoDominio then
  begin
  {
    VarSesion.Usuario := UpperCase(trim(edtUsuario.Text));
    Password := Encriptar(trim(edtPassword.Text));
    edtPassword.Text := 'Thomas_Express2008';
    if (VarSesion.Usuario = '') or (Password = '') then
    begin
      Msg := 'Usuario o contraseña no válidos. Por favor verifique.';
      Application.MessageBox(pchar(Msg), 'Thomas Express - Usuario no válido', MB_OK + MB_ICONERROR);
      Exit;
    end;
    if (Length(VarSesion.Usuario) < 6) or (Length(Password) < 4) then
    begin
      Msg := 'Usuario o contraseña no válidos. Por favor verifique.';
      Application.MessageBox(pchar(Msg), 'Thomas Express - Usuario no válido', MB_OK + MB_ICONERROR);
      Exit;
    end;
    VarSesion.Ciudad := copy(VarSesion.Usuario, 1, 3);
    VarSesion.Usuario := copy(VarSesion.Usuario, 4, Length(VarSesion.Usuario));
  end
  else
    VarSesion.Usuario := VarSesion.UsuarioDominio;

  try
    dmConexion.sckPrincipal.AppServer.LoginP(VarSesion.IngresoDominio,VarSesion.Usuario,
                                             Password,VarSesion.IP,VarSesion.Dominio,NomUsuario,CodigoError,CiuOrigen,
                                             NomCiudad,Email,VarSesion.PreLegalizar,VarSesion.ValorVD,VarSesion.ManifiestosFuturos,VarSesion.VentaContadoObligatoria,
                                             UsuarioLogin,Timeout,SesionID);

    if NomUsuario <> Null then
      VarSesion.NombreUsuario := NomUsuario;
    if CiuOrigen <> Null then
      VarSesion.CiudadOrigen := CiuOrigen;
    if NomCiudad <> Null then
      VarSesion.NombreCiudad := NomCiudad;
    if Email <> Null then
      VarSesion.Email := Email;
    VarSesion.Timeout := Timeout;
    VarSesion.IDSesion := SesionID;
    

    if CodigoError = 10 then
    begin
      VarSesion.IngresoDominio := False;
      Exit;
    end;    
  except
    raise;
  end;
  case CodigoError of
    0: // IngresoExitoso:
      begin
        if Ingreso = 1 then
        begin
          if not ParametrosRFID(VarSesion.IP_Entrada, VarSesion.AntenaEntrada, VarSesion.IP_Salida, VarSesion.AntenaSalida,
                          VarSesion.IP_Despacho, VarSesion.AntenaDespacho, VarSesion.IP_PreLegalizacion, VarSesion.AntenaPreLegalizacion, TxtError) then
            Application.MessageBox(pchar(TxtError), 'Thomas Express - RFID', MB_OK + MB_ICONERROR)
          else
          begin
            if VarSesion.IngresoDominio then
            begin
              VarSesion.Ciudad := IntToStr(Trunc(VarSesion.CiudadOrigen));
              VarSesion.Usuario := UsuarioLogin;
            end;
            ModalResult := MrOk;
            Result := True;
          end;
        end
        else
        begin
          // Tfrmcmbcont.Create(WebApplication).Show;
        end;
      end;
    1: // Usuario No existe:
      begin
        Application.MessageBox(pchar(RScodigoNoValido), 'Thomas Express - Usuario errado', MB_OK + MB_ICONERROR);
      end;
    2: // Contraseña vencida
      begin
        Application.MessageBox(pchar(RSCodigoInhabilitado_nouso), 'Thomas Express - Usuario errado', MB_OK + MB_ICONERROR);
      end;
    3: // Usuario o Contraseña Errada
      begin
        Application.MessageBox(pchar(RSclaveNoValida), 'Thomas Express - Usuario errado', MB_OK + MB_ICONERROR);
      end;
    4: // Usuario inhabilitado
      begin
        Application.MessageBox(pchar(RSCodigoInhabilitado_admin), 'Thomas Express - Usuario inhabilitado', MB_OK + MB_ICONERROR);
      end;
    5: // Usuario agotó el número máximo de intentos
      begin
        Application.MessageBox(pchar(RSCodigoInhabilitado_intentos), 'Thomas Express - Máximo número de intentos', MB_OK + MB_ICONERROR);
      end;
    6: // Aviso de vencimiento para cambio de contraseña
      begin
        //solo muestra el aviso de vencimiento...
        VarSesion.CambiarPass := True;
        ShowMessage('Debe Cambiar la clave, ya cumplio la vigencia.');
        if VarSesion.IngresoDominio then
        begin
          VarSesion.Ciudad := IntToStr(Trunc(VarSesion.CiudadOrigen));
          VarSesion.Usuario := UsuarioLogin;
        end;
        ModalResult := MrOk;
        Result := True;
      end;
    7: // Usuario Errado
      begin
        Application.MessageBox(pchar(RScodigoNoValido), 'Thomas Express - Usuario no creado', MB_OK + MB_ICONERROR);
      end;
    8: // Usuario inhabilitado
      begin
        Application.MessageBox(pchar(RSCodigoInhabilitado_nouso), 'Thomas Express - Usuario inhabilitado', MB_OK + MB_ICONERROR);
      end;
    9: // Usuario inhabilitado
      begin
        Application.MessageBox(pchar('NO puede Ingresar, debe comunicarse con el Grupo de Tecnologia.'), 'Thomas Express - Comuniquese con Tecnologia', MB_OK + MB_ICONERROR);
        edtPassword.Text := '';
      end;
  end;
  }
end;

{
procedure TFIngreso.WMNCHitTest(var Msg: TWMNCHitTest);
begin
  inherited;
  if Msg.Result = htClient then
    Msg.Result := htCaption;
end;

}
end;
end.
