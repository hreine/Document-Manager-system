unit UMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  Vcl.Ribbon, Vcl.RibbonLunaStyleActnCtrls, System.Actions, Vcl.ActnList,
  Vcl.ImgList, Vcl.Buttons, Vcl.ActnMenus, Vcl.ExtCtrls, Vcl.ComCtrls,CodeSiteLogging,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxClasses, cxLookAndFeels, dxSkinsForm, dxScreenTip, dxBar;

type
  TFrmMain = class(TForm)
    AMDms: TActionManager;
    ActionCargaOrdenes: TAction;
    RibbonPrincipal: TRibbon;
    RibbonPageOrdenes: TRibbonPage;
    RibbonGroupOrdenes: TRibbonGroup;
    RibbonPageMaestros: TRibbonPage;
    RibbonGroupMaestros: TRibbonGroup;
    ActionAsociacion: TAction;
    pnlAreaTrabajo: TPanel;
    StatusBar: TStatusBar;
    IlImagenes: TImageList;
    ActionCiudades: TAction;
    RibbonPageImpresion: TRibbonPage;
    RibbonGroupImpresion: TRibbonGroup;
    ActionImpresion: TAction;
    ActionTapas: TAction;
    ActionUsuarios: TAction;
    ActionOficinas: TAction;
    ActionPrivilegios: TAction;
    ActionConsGuia: TAction;
    RibbonPage1: TRibbonPage;
    ActionReportes: TAction;
    RibbonGroupReportes: TRibbonGroup;
    RibbonPage2: TRibbonPage;
    RibbonPage3: TRibbonPage;
    ActionCrearRemision: TAction;
    RibbonGroupRemisiones: TRibbonGroup;
    ActionRecibirRemision: TAction;
    ActionCrearManifiesto: TAction;
    RibbonGroupManifiestos: TRibbonGroup;
    ActionPlanosRespuesta: TAction;
    RibbonGroupArchivos: TRibbonGroup;
    procedure ActionCargaOrdenesExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionAsociacionExecute(Sender: TObject);
    procedure ActionCiudadesExecute(Sender: TObject);
    procedure ActionImpresionExecute(Sender: TObject);
    procedure ActionUsuariosExecute(Sender: TObject);
    procedure ActionConsGuiaExecute(Sender: TObject);
    procedure ActionReportesExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionCrearRemisionExecute(Sender: TObject);
    procedure ActionOficinasExecute(Sender: TObject);
    procedure ActionRecibirRemisionExecute(Sender: TObject);
    procedure ActionPrivilegiosExecute(Sender: TObject);
    procedure ActionCrearManifiestoExecute(Sender: TObject);
    procedure ActionPlanosRespuestaExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMain: TFrmMain;

implementation

{$R *.dfm}

uses uVarSesion,UCargaEoffice, UAsociacion, UCiudad, UImpresion, uConsultarGp,
  uReportes, UdmMain, udmUsuarios, uCrearRemision, UOficinas, uRecibirRemision,
  UPrivilegios, uManifiesto, UUsuarios1, uGenerarPlano;

procedure TFrmMain.ActionCargaOrdenesExecute(Sender: TObject);
begin

if not Assigned(FrmCargaEoffice) then
Application.CreateForm(TFrmCargaEoffice, FrmCargaEoffice);
try
  FrmCargaEoffice.ShowModal;
finally
  FreeAndNil(FrmCargaEoffice);
end;

end;

procedure TFrmMain.ActionCiudadesExecute(Sender: TObject);
begin
if not Assigned(FrmCiudad) then
Application.CreateForm(TFrmCiudad, FrmCiudad);
try
  FrmCiudad.ShowModal;
finally
  FreeAndNil(FrmCiudad);
end;
end;

procedure TFrmMain.ActionConsGuiaExecute(Sender: TObject);
begin
  if not Assigned(FrmConsGuia)  then
    Application.CreateForm(TFrmConsGuia, FrmConsGuia);
  try
     FrmConsGuia.ShowModal;
  finally
    FreeAndNil(FrmConsGuia);
  end;
end;

procedure TFrmMain.ActionCrearManifiestoExecute(Sender: TObject);
begin
 if not Assigned(fManifiesto)  then
    Application.CreateForm(TfManifiesto, fManifiesto);
try
   fManifiesto.ShowModal;
finally
  FreeAndNil(fManifiesto);
end;
end;

procedure TFrmMain.ActionCrearRemisionExecute(Sender: TObject);
begin
if not Assigned(FrmCrearRemision)  then
Application.CreateForm(TFrmCrearRemision, FrmCrearRemision);
try
   FrmCrearRemision.ShowModal;
finally
  FreeAndNil(FrmCrearRemision);
end;
end;

procedure TFrmMain.ActionImpresionExecute(Sender: TObject);
begin
if not Assigned(FrmImpresion)  then
Application.CreateForm(TFrmImpresion, FrmImpresion);
try
   FrmImpresion.ShowModal;
finally
  FreeAndNil(FrmImpresion);

end;
end;

procedure TFrmMain.ActionOficinasExecute(Sender: TObject);
begin
if not Assigned(FrmCiudad) then
Application.CreateForm(TFrmOficinas, FrmOficinas);
try
  FrmOficinas.ShowModal;
finally
  FreeAndNil(FrmOficinas);
end;
end;

procedure TFrmMain.ActionPlanosRespuestaExecute(Sender: TObject);
begin
if not Assigned(fGenerarPlano)  then
Application.CreateForm(TfGenerarPlano, fGenerarPlano);
try
   fGenerarPlano.ShowModal;
finally
  FreeAndNil(fGenerarPlano);
end;
end;

procedure TFrmMain.ActionPrivilegiosExecute(Sender: TObject);
begin
if not Assigned(FrmPrivilegios)  then
Application.CreateForm(TFrmPrivilegios, FrmPrivilegios);
try
   FrmPrivilegios.ShowModal;
finally
  FreeAndNil(FrmPrivilegios);
end;
end;

procedure TFrmMain.ActionUsuariosExecute(Sender: TObject);
begin
if not Assigned(FrmUsuarios1)  then
Application.CreateForm(TFrmUsuarios1, FrmUsuarios1);
try
   FrmUsuarios1.ShowModal;
finally
  FreeAndNil(FrmUsuarios1);
end;
end;

procedure TFrmMain.ActionRecibirRemisionExecute(Sender: TObject);
begin
  if not Assigned(fRecibirRemision)  then
  Application.CreateForm(TfRecibirRemision, fRecibirRemision);
  try
     fRecibirRemision.ShowModal;
  finally
    FreeAndNil(fRecibirRemision);
  end;
end;

procedure TFrmMain.ActionReportesExecute(Sender: TObject);
begin
if not Assigned(fReportes)  then
Application.CreateForm(TfReportes, fReportes);
try
   fReportes.ShowModal;
finally
  FreeAndNil(fReportes);
end;
end;

procedure TFrmMain.ActionAsociacionExecute(Sender: TObject);
begin
if not Assigned(FrmAsociacion)  then
Application.CreateForm(TFrmAsociacion, FrmAsociacion);
try
   FrmAsociacion.ShowModal;
finally
  FreeAndNil(FrmAsociacion);
end;
end;


procedure TFrmMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if DtmMain.FDConnSimes.Connected then DtmMain.FDConnSimes.Connected:=False;
  Action := caFree;
end;



procedure TFrmMain.FormShow(Sender: TObject);
var
 idx:Integer;
 ActionName:string;
begin
    StatusBar.Panels[0].Text := GetLongHint(Application.Hint);
    StatusBar.Panels[0].Text := DateToStr(VarSesion.FechaIni);
    StatusBar.Panels[2].Text := 'Usuario: ' + VarSesion.NombreUsuario;
    StatusBar.Panels[1].Text := 'V.' + VarSesion.Version;
    StatusBar.Panels[3].Text := 'Ciudad : '+Varsesion.NombreCiudad;
    StatusBar.Panels[4].Text := 'Base de datos: ' + DtmMain.FDConnSimes.Params.Text+':'+DtmMain.FDConnSimes.Params.Database;

    dmUsuarios.cargaPermisos(VarSesion.Usuario);
    //if VarSesion.Usuario <> 'ADMIN!' then
    //begin
      for idx := 0 To AMDms.ActionCount - 1 do
      begin
        if AMDms.Actions[idx] is TAction then
        begin
          //if AMDms.Actions[idx] = sBtnVentanas then Continue;
           ActionName := TAction(AMDms.Actions[idx]).Name;
           if dmUsuarios.PermisoValido(ActionName) = True then
           begin
              TAction(AMDms.Actions[idx]).Enabled:=True;
              TAction(AMDms.Actions[idx]).Hint:=dmUsuarios.FDQryMenubyUsuariomen_ctxtayuda.AsString;
            end
            else begin
              //TAction(AMDms.Actions[idx]).Enabled:=False;
           end;
        end;
      end;
    //end;
    dmUsuarios.DescargaPermisos(VarSesion.Usuario);
end;

end.
