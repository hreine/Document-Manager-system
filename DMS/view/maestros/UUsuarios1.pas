unit UUsuarios1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UplantillaMaestros, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxStatusBarPainter,
  dxStatusBar, Vcl.DBCtrls, Vcl.ExtCtrls, cxGrid, Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.Mask, Data.DB, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxClasses, cxGridLevel, cxContainer,
  Vcl.Grids, Vcl.DBGrids, Vcl.Buttons, cxGroupBox;

type
  TFrmUsuarios1 = class(TFrmPlantillaMaestros)
    DSUsuarios: TDataSource;
    DSOficinas: TDataSource;
    GbDatos: TGroupBox;
    Label2: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label3: TLabel;
    Label16: TLabel;
    RgContactenos: TDBRadioGroup;
    EdtCedula: TDBEdit;
    EdtUsuario: TDBEdit;
    EdtClave: TDBEdit;
    EdtNombres: TDBEdit;
    EdtApellidos: TDBEdit;
    EdtMail: TDBEdit;
    RgObliga: TDBRadioGroup;
    CbSede: TDBLookupComboBox;
    RgInhabilitado: TDBRadioGroup;
    cxGridMaestroDBTableView1: TcxGridDBTableView;
    cxGridMaestroLevel1: TcxGridLevel;
    cxGridMaestroDBTableView1usu_ccodigo: TcxGridDBColumn;
    cxGridMaestroDBTableView1usu_ccedula: TcxGridDBColumn;
    cxGridMaestroDBTableView1usu_cnombre: TcxGridDBColumn;
    cxGridMaestroDBTableView1usu_capellido: TcxGridDBColumn;
    cxGridMaestroDBTableView1usu_cemail: TcxGridDBColumn;
    cxGridMaestroDBTableView1sed_cnombre: TcxGridDBColumn;
    cxGroupBoxOpMenu: TcxGroupBox;
    BtnPermitirObjeto: TBitBtn;
    BtnNoPermitirObjeto: TBitBtn;
    GrNoPermitidas: TDBGrid;
    DBGrid1: TDBGrid;
    DsGrupoDisponible: TDataSource;
    DsGrupoPermitido: TDataSource;
    Label1: TLabel;
    Label4: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBNavPrincipalClick(Sender: TObject; Button: TNavigateBtn);
    procedure FormShow(Sender: TObject);
    procedure BtnPermitirObjetoClick(Sender: TObject);
    procedure BtnNoPermitirObjetoClick(Sender: TObject);
  private
    procedure RefrescarTodosLosMenus;
    function DarPermiso: Boolean;
    function QuitarPermiso: Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmUsuarios1: TFrmUsuarios1;

implementation

{$R *.dfm}

uses  UMaestros, UFunciones, uVarSesion;


procedure TFrmUsuarios1.RefrescarTodosLosMenus;
begin

  DtmMaestros.FDQryGrupoPermitido.Close;
  DtmMaestros.FDQryGrupoPermitido.ParamByName('usuccodigo').AsString := DtmMaestros.FDQryUsuarios.FieldByName('usu_ccodigo').AsString;
  DtmMaestros.FDQryGrupoPermitido.Open;

  DtmMaestros.FDQryGrupoDisponible.Close;
  DtmMaestros.FDQryGrupoDisponible.ParamByName('usuccodigo').AsString :=   DtmMaestros.FDQryUsuarios.FieldByName('usu_ccodigo').AsString;
  DtmMaestros.FDQryGrupoDisponible.ParamByName('sedncodigo').AsFloat :=   DtmMaestros.FDQryUsuarios.FieldByName('sed_ncodigo').AsFloat;

  DtmMaestros.FDQryGrupoDisponible.Open;

end;

procedure TFrmUsuarios1.BtnNoPermitirObjetoClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if not QuitarPermiso then
  begin
      Screen.Cursor := crDefault;
  end;
  Screen.Cursor := crDefault;
  RefrescarTodosLosMenus;
end;



function TFrmUsuarios1.QuitarPermiso(): Boolean;
begin
  Result := False;
  try
    if not DtmMaestros.FDQryGrupoPermitido.FieldByName('gru_ncodigo').IsNull then
    begin
      with DtmMaestros.FDQryGrupoPermitido do
      begin
        Delete;
      end;
    end;
    Result := True;
  except on E: Exception do
    begin
      GuardarLogErrores(E.Message, 'Se generó Error al Otorgar Permiso', Self.Caption, False);
    end;
  end;
end;

function TFrmUsuarios1.DarPermiso(): Boolean;
begin
  Result := False;
  try
    if not DtmMaestros.FDQryGrupoDisponible.FieldByName('gru_ncodigo').IsNull then
    begin
      with DtmMaestros.FDQryGrupoPermitido do
      begin
        Insert;
        FieldByName('aud_cestado').AsString   := 'A';
        FieldByName('aud_cusuario').AsString   := VarSesion.Usuario;
        FieldByName('aud_ffecha').AsDateTime   := Now;
        FieldByName('gru_ncodigo').AsFloat   := DtmMaestros.FDQryGrupoDisponible.FieldByName('gru_ncodigo').AsFloat;
        FieldByName('usu_ccodigo').AsString  := DtmMaestros.FDQryUsuarios.FieldByName('usu_ccodigo').AsString;
        CheckBrowseMode;
      end;
    end;
    Result := True;
  except on E: Exception do
    begin
      GuardarLogErrores(E.Message, E.Message, Self.Caption, False);
    end;
  end;
end;

procedure TFrmUsuarios1.BtnPermitirObjetoClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if not DarPermiso then
  begin
      Screen.Cursor := crDefault;
  end;
  Screen.Cursor := crDefault;
  RefrescarTodosLosMenus;
end;

procedure TFrmUsuarios1.DBNavPrincipalClick(Sender: TObject;
  Button: TNavigateBtn);
begin
  inherited;
  if PGPrincipal.ActivePage = TSFormulario then
   begin
      if DBNavPrincipal.DataSource.DataSet.State in [dsEdit] then
       begin
           cxGroupBoxOpMenu.Enabled:=True;
           RefrescarTodosLosMenus;
           end
       else begin
           cxGroupBoxOpMenu.Enabled:=False;
           DtmMaestros.FDQryGrupoPermitido.Close;
           DtmMaestros.FDQryGrupoDisponible.Close;
       end;
   end;
end;

procedure TFrmUsuarios1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  DtmMaestros.FDQryUsuarios.Close;
  DtmMaestros.FDQryOficinas.Close;
end;

procedure TFrmUsuarios1.FormShow(Sender: TObject);
begin
  inherited;
  if DtmMaestros = nil then
       Application.CreateForm(TDtmMaestros, DtmMaestros);

  DtmMaestros.FDQryOficinas.Close;
  DtmMaestros.FDQryOficinas.Open;

  DtmMaestros.FDQryUsuarios.Close;
  DtmMaestros.FDQryUsuarios.Open;
end;

end.
