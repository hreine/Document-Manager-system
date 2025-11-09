unit UPrivilegios;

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
  dxStatusBar, Vcl.DBCtrls, Vcl.ExtCtrls, cxGrid, Vcl.ComCtrls, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxClasses, cxGridLevel, cxContainer, cxTextEdit, cxDBEdit, Vcl.StdCtrls,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxGroupBox, cxListBox, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids;

type
  TFrmPrivilegios = class(TFrmPlantillaMaestros)
    DsPrivilegios: TDataSource;
    cxGridMaestroDBTableView1: TcxGridDBTableView;
    cxGridMaestroDBTableView1gru_ncodigo: TcxGridDBColumn;
    cxGridMaestroDBTableView1gru_cnombre: TcxGridDBColumn;
    cxGridMaestroDBTableView2: TcxGridDBTableView;
    cxGridMaestroLevel1: TcxGridLevel;
    cxGridMaestroDBTableView2gru_ncodigo: TcxGridDBColumn;
    cxGridMaestroDBTableView2gru_cnombre: TcxGridDBColumn;
    cxGridMaestroDBTableView2Column1: TcxGridDBColumn;
    Label2: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label3: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label4: TLabel;
    cxDBLookupCmbCliente: TcxDBLookupComboBox;
    DsCliente: TDataSource;
    cxGroupBoxOpMenu: TcxGroupBox;
    BtnPermitirObjeto: TBitBtn;
    BtnNoPermitirObjeto: TBitBtn;
    DsMenuPermitido: TDataSource;
    GrNoPermitidas: TDBGrid;
    DBGrid1: TDBGrid;
    DsMenuDisponible: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBNavPrincipalClick(Sender: TObject; Button: TNavigateBtn);
    procedure BtnPermitirObjetoClick(Sender: TObject);
    procedure BtnNoPermitirObjetoClick(Sender: TObject);
    procedure BtnPermitirAllClick(Sender: TObject);
    procedure BtnNoPermitirAllClick(Sender: TObject);
  private
    function DarPermiso: Boolean;
    procedure RefrescarTodosLosMenus;
    function QuitarPermiso: Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPrivilegios: TFrmPrivilegios;

implementation

{$R *.dfm}

uses UMaestros, UFunciones;




procedure TFrmPrivilegios.BtnNoPermitirAllClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    with DtmMaestros.FDQryMenuPermitido do
    begin
      First;
      while not Eof do
      begin
        if not QuitarPermiso then
          Abort;
        Next;
      end;
    end;
    RefrescarTodosLosMenus;
    Screen.Cursor := crDefault;
  except on E:Exception do
    begin
      Screen.Cursor := crDefault;
      GuardarLogErrores(E.Message, 'Se generó Error al Permitir todas las opciones del menu.', Self.Caption, True);
    end;
  end;
end;

procedure TFrmPrivilegios.BtnNoPermitirObjetoClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if not QuitarPermiso then
  begin
      Screen.Cursor := crDefault;
  end;
  Screen.Cursor := crDefault;
  RefrescarTodosLosMenus;
end;

procedure TFrmPrivilegios.BtnPermitirAllClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    with DtmMaestros.FDQryMenuDisponible do
    begin
      First;
      while not Eof do
      begin
        if not DarPermiso then
          Abort;
        Next;
      end;
    end;
    RefrescarTodosLosMenus;
    Screen.Cursor := crDefault;
  except on E:Exception do
    begin
      Screen.Cursor := crDefault;
      GuardarLogErrores(E.Message, 'Se generó Error al Permitir todas las opciones del menu.', Self.Caption, True);
    end;
  end;
end;

procedure TFrmPrivilegios.BtnPermitirObjetoClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if not DarPermiso then
  begin
      Screen.Cursor := crDefault;
  end;
  Screen.Cursor := crDefault;
  RefrescarTodosLosMenus;
end;


function TFrmPrivilegios.QuitarPermiso(): Boolean;
begin
  Result := False;
  try
    if not DtmMaestros.FDQryMenuPermitido.FieldByName('MEN_NCODIGO').IsNull then
    begin
      with DtmMaestros.FDQryMenuPermitido do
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


function TFrmPrivilegios.DarPermiso(): Boolean;
begin
  Result := False;
  try
    if not DtmMaestros.FDQryMenuDisponible.FieldByName('MEN_NCODIGO').IsNull then
    begin
      with DtmMaestros.FDQryMenuPermitido do
      begin
        Insert;
        FieldByName('gru_ncodigo').AsFloat  := DtmMaestros.FDQryPrivilegios.FieldByName('gru_ncodigo').AsFloat;
        FieldByName('men_ncodigo').AsFloat   := DtmMaestros.FDQryMenuDisponible.FieldByName('men_ncodigo').AsFloat;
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

procedure TFrmPrivilegios.RefrescarTodosLosMenus;
begin
  DtmMaestros.FDQryMenuPermitido.Close;
  DtmMaestros.FDQryMenuPermitido.ParamByName('gru_ncodigo').AsFMTBCD := DtmMaestros.FDQryPrivilegios.FieldByName('gru_ncodigo').AsFloat;
  DtmMaestros.FDQryMenuPermitido.Open;
  DtmMaestros.FDQryMenuDisponible.Close;
  DtmMaestros.FDQryMenuDisponible.ParamByName('gru_ncodigo').AsFMTBCD := DtmMaestros.FDQryPrivilegios.FieldByName('gru_ncodigo').AsFloat;
  DtmMaestros.FDQryMenuDisponible.Open;
end;


procedure TFrmPrivilegios.DBNavPrincipalClick(Sender: TObject;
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
           DtmMaestros.FDQryMenuPermitido.Close;
           DtmMaestros.FDQryMenuDisponible.Close;
       end;
   end;
end;

procedure TFrmPrivilegios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  DtmMaestros.FDQryClientes.Close;
  DtmMaestros.FDQryPrivilegios.Close;
end;

procedure TFrmPrivilegios.FormShow(Sender: TObject);
begin
  inherited;
  if DtmMaestros = nil then
       Application.CreateForm(TDtmMaestros, DtmMaestros);

  DtmMaestros.FDQryPrivilegios.Close;
  DtmMaestros.FDQryPrivilegios.Open;

  DtmMaestros.FDQryClientes.Close;
  DtmMaestros.FDQryClientes.Open;

end;

end.
