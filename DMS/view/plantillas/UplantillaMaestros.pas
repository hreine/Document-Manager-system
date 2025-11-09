unit UplantillaMaestros;

interface

uses
  Data.DB,Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxGrid, dxSkinsdxStatusBarPainter, dxStatusBar,
  dxGDIPlusClasses;

type
  TFrmPlantillaMaestros = class(TForm)
    pnlAreaTrabajo: TPanel;
    pnlOpciones: TPanel;
    Image1: TImage;
    DBNavPrincipal: TDBNavigator;
    PGPrincipal: TPageControl;
    TSListado: TTabSheet;
    TSFormulario: TTabSheet;
    cxGridMaestro: TcxGrid;
    PnlFormulario: TPanel;
    dxStatusBarMaestros: TdxStatusBar;
    procedure FormShow(Sender: TObject);
    procedure DBNavPrincipalClick(Sender: TObject; Button: TNavigateBtn);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPlantillaMaestros: TFrmPlantillaMaestros;

implementation

{$R *.dfm}

uses uVarSesion;

procedure TFrmPlantillaMaestros.DBNavPrincipalClick(Sender: TObject;
  Button: TNavigateBtn);
begin

  if DBNavPrincipal.DataSource.DataSet.Active =  True then
  begin
    if DBNavPrincipal.DataSource.DataSet.State in [dsEdit,dsInsert] then
    begin

        if Assigned(DBNavPrincipal.DataSource.DataSet.FindField('aud_cusuario')) then
          DBNavPrincipal.DataSource.DataSet.FieldByName('aud_cusuario').AsString:= VarSesion.Usuario;

        if Assigned(DBNavPrincipal.DataSource.DataSet.FindField('aud_cestado')) then
            DBNavPrincipal.DataSource.DataSet.FieldByName('aud_cestado').AsString:= 'A';

        TSFormulario.TabVisible:=True;
        TSListado.TabVisible:= not TSFormulario.TabVisible;
        PGPrincipal.ActivePage:=TSFormulario;
    end else begin
        TSFormulario.TabVisible:=False;
        TSListado.TabVisible:= not TSFormulario.TabVisible;
        PGPrincipal.ActivePage:=TSListado;
    end;
  end;

   {
    if Button in [nbInsert,nbEdit] then begin
       //DBNavPrincipal.DataSource.DataSet.FieldList.
       DBNavPrincipal.DataSource.DataSet.FieldByName('aud_cusuario').AsString:= VarSesion.Usuario;
       DBNavPrincipal.DataSource.DataSet.FieldByName('aud_cestado').AsString:= 'A';
    end;
   }
end;

procedure TFrmPlantillaMaestros.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if DBNavPrincipal.DataSource.DataSet.State in [dsEdit,dsInsert] then
    begin
      DBNavPrincipal.DataSource.DataSet.Cancel;
    end;
end;

procedure TFrmPlantillaMaestros.FormShow(Sender: TObject);
begin
  TSFormulario.TabVisible:=False;
  TSListado.TabVisible:= not TSFormulario.TabVisible;
  PGPrincipal.ActivePage:=TSListado;
end;

end.
