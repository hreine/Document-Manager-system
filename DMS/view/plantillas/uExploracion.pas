unit uExploracion;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBClient, Grids, DBGrids, ExtCtrls, StdCtrls, Buttons,
  Vcl.Imaging.pngimage;

type
  TfExploracion = class(TForm)
    pnlAreaTrabajo: TPanel;
    pnlOpciones: TPanel;
    Image1: TImage;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAncCerrarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Close;
  private

    {procedure WMSysCommand(var Msg: TWMSysCommand);}
  public
    Editor: TFormClass;
    class function Lanzar: TfExploracion;
  end;

implementation

{$R *.dfm}

procedure EnableAnimation(Enable: Boolean);
var
  Info: TAnimationInfo;

begin
  Info.cbSize := SizeOf(TAnimationInfo);
  LongBool(Info.iMinAnimate) := Enable;
  Assert(SystemParametersInfo(SPI_SETANIMATION, SizeOf(Info), @Info, 0), 'Falló la modificación de la animación');
end;

{procedure TfExploracion.WMSysCommand(var Msg: TWMSysCommand);
begin
  if (Msg.CmdType and $FFF0 = SC_MAXIMIZE) or (Msg.CmdType and $FFF0 = SC_RESTORE) then
  begin
    EnableAnimation(false);
    inherited;
    EnableAnimation(true);
  end
  else
    inherited;
end;}

class function TfExploracion.Lanzar: TfExploracion;
var
  I: Integer;
  F: TForm;
begin
  for I := Screen.FormCount - 1 downto 0 do
  begin
    F := Screen.Forms[I];
    if F.ClassType = Self then
    begin
      if F.WindowState = wsMinimized then
        F.WindowState := wsNormal;
      F.BringToFront;
      Result := TfExploracion(F);
      Exit;
    end;
  end;
  Result := Self.Create(Application);
end;

procedure TfExploracion.btnAncCerrarClick(Sender: TObject);
begin
  Close;
end;

procedure TfExploracion.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  //Action := caFree;
end;

procedure TfExploracion.FormCreate(Sender: TObject);
begin
//  Self.WindowState := wsMaximized;
end;

procedure TfExploracion.Close;
var
  CloseAction: TCloseAction;
begin
  if fsModal in FFormState then
    ModalResult := mrCancel
  else
    if CloseQuery then begin
      if FormStyle = fsMDIChild then
        if biMinimize in BorderIcons then
          CloseAction := caMinimize
        else
          CloseAction := caNone
      else
        CloseAction := caHide;
      DoClose(CloseAction);
      if CloseAction <> caNone then
        if Application.MainForm = Self then
          Application.Terminate
        else if CloseAction = caHide then
          Hide
        else if CloseAction = caMinimize then
          WindowState := wsMinimized
        else
          Release;
    end;
end;

end.
