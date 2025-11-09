unit uBienvenida;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls;

type
  TfBienvenida = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    lblMensaje: TLabel;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    espera : Boolean;
  public
    { Public declarations }
    procedure MostrarMensaje(mensaje : string);
    constructor Create(Owner : TComponent);
  end;

var
  fBienvenida: TfBienvenida;
  const TIEMPO_MENSAJE = 50;
  const LONGITUD_LINEA = 95;

implementation

{$R *.dfm}

{ TfBienvenida }

constructor TfBienvenida.Create(Owner: TComponent);
begin
  inherited Create(Owner);
end;

procedure TfBienvenida.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caNone;
end;

procedure TfBienvenida.FormKeyPress(Sender: TObject; var Key: Char);
begin
  espera := False;
end;

procedure TfBienvenida.FormShow(Sender: TObject);
begin
  lblMensaje.Caption := '';
  Application.ProcessMessages;
  Cursor := crHourGlass;
end;

procedure TfBienvenida.MostrarMensaje(mensaje: string);
var
  texto : string;
  ciclo : Integer;
begin
  // Se muestra el mensaje por un tiempo de diez segundos o hasta que se presione una tecla
  Show;
  ciclo := TIEMPO_MENSAJE;
  espera := True;
  texto := mensaje + '. Presione una tecla para continuar';
  texto := WrapText(texto,LONGITUD_LINEA);
  lblMensaje.Caption := texto;
  while espera and (ciclo > 0)do
  begin
    Sleep(100);
    Application.ProcessMessages;
    Dec(ciclo);
  end;
  Hide;
end;

end.
