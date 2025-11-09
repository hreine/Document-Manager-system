unit UOficinas;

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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, Vcl.DBCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, cxGrid, Vcl.ComCtrls, Data.DB, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridLevel, dxSkinsdxStatusBarPainter, dxStatusBar, cxContainer, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxTextEdit, Vcl.StdCtrls, cxLookupEdit,
  cxDBLookupEdit, cxDBExtLookupComboBox, cxDBLookupComboBox, cxGroupBox,
  cxRadioGroup, cxDBNavigator;

type
  TFrmOficinas = class(TFrmPlantillaMaestros)
    DSOficinas: TDataSource;
    cxGridMaestroDBTableView1: TcxGridDBTableView;
    cxGridMaestroDBTableView2: TcxGridDBTableView;
    cxGridMaestroLevel1: TcxGridLevel;
    cxGridMaestroDBTableView2sed_ncodigo: TcxGridDBColumn;
    cxGridMaestroDBTableView2sed_cnombre: TcxGridDBColumn;
    cxGridMaestroDBTableView2sed_cdireccion: TcxGridDBColumn;
    cxGridMaestroDBTableView2cli_ncodigo: TcxGridDBColumn;
    cxGridMaestroDBTableView2ciu_ncodigo: TcxGridDBColumn;
    cxGridMaestroDBTableView2sed_ctelefono: TcxGridDBColumn;
    cxGridMaestroDBTableView2ofi_ccod_oficina: TcxGridDBColumn;
    cxGridMaestroDBTableView2sed_cprincipal: TcxGridDBColumn;
    cxGridMaestroDBTableView2sed_cpiso: TcxGridDBColumn;
    cxGridMaestroDBTableView2sed_coficina: TcxGridDBColumn;
    cxGridMaestroDBTableView2sed_ncodpadre: TcxGridDBColumn;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label2: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label3: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    DSCliente: TDataSource;
    DSCiudad: TDataSource;
    cxDBLookupCmbCliente: TcxDBLookupComboBox;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    cxDBRadioGroup1: TcxDBRadioGroup;
    cxGroupBoxCobertura: TcxGroupBox;
    cxGrid1: TcxGrid;
    cxGridMaestroDBTableView2Column1: TcxGridDBColumn;
    Label8: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    Label9: TLabel;
    DSRed_mens: TDataSource;
    DSRed_mens_det: TDataSource;
    DSCiudad_cubrimiento: TDataSource;
    cxGrid1DBTableView2: TcxGridDBTableView;
    cxGrid1Level2: TcxGridLevel;
    cxGrid1DBTableView2ciu_ncodigo: TcxGridDBColumn;
    cxGrid1DBTableView2rcc_clun: TcxGridDBColumn;
    cxGrid1DBTableView2rcc_cmar: TcxGridDBColumn;
    cxGrid1DBTableView2rcc_cmie: TcxGridDBColumn;
    cxGrid1DBTableView2rcc_cjue: TcxGridDBColumn;
    cxGrid1DBTableView2rcc_cvie: TcxGridDBColumn;
    cxGrid1DBTableView2rcc_csab: TcxGridDBColumn;
    cxGrid1DBTableView2rcc_cdom: TcxGridDBColumn;
    cxDBNavCobertura: TcxDBNavigator;
    Label10: TLabel;
    cxDBComboBox1: TcxDBComboBox;
    Label11: TLabel;
    cxDBComboBox2: TcxDBComboBox;
    Label12: TLabel;
    cxDBComboBox3: TcxDBComboBox;
    cxDBComboBox4: TcxDBComboBox;
    cxDBComboBox5: TcxDBComboBox;
    cxDBComboBox6: TcxDBComboBox;
    cxDBComboBox7: TcxDBComboBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label18: TLabel;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBNavPrincipalClick(Sender: TObject; Button: TNavigateBtn);
    procedure cxDBNavigator1ButtonsButtonClick(Sender: TObject;
      AButtonIndex: Integer; var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmOficinas: TFrmOficinas;

implementation

{$R *.dfm}

uses UMaestros, uVarSesion;

procedure TFrmOficinas.cxDBNavigator1ButtonsButtonClick(Sender: TObject;
  AButtonIndex: Integer; var ADone: Boolean);
begin
  inherited;
      if cxDBNavCobertura.DataSource.DataSet.State in [dsEdit,dsInsert] then
    begin
        cxDBNavCobertura.DataSource.DataSet.FieldByName('sed_ncodigo').AsFloat:= DtmMaestros.FDQryOficinas.FieldByName('sed_ncodigo').AsFloat;
        cxDBNavCobertura.DataSource.DataSet.FieldByName('aud_cusuario').AsString:= VarSesion.Usuario;
        cxDBNavCobertura.DataSource.DataSet.FieldByName('aud_cestado').AsString:= 'A';
    end;
end;

procedure TFrmOficinas.DBNavPrincipalClick(Sender: TObject;
  Button: TNavigateBtn);
begin
  inherited;
   if PGPrincipal.ActivePage = TSFormulario then
   begin
      if DBNavPrincipal.DataSource.DataSet.State in [dsEdit] then
       begin
           DtmMaestros.FDQryRed_mensajeria.Close;
           DtmMaestros.FDQryRed_mensajeria.Open;

           DtmMaestros.FDQryCiudades_red.Close;
           DtmMaestros.FDQryCiudades_red.Open;

           DtmMaestros.FDQryRed_mens_detalle.Close;
           DtmMaestros.FDQryRed_mens_detalle.ParamByName('sed_ncodigo').AsFMTBCD:= DtmMaestros.FDQryOficinas.FieldByName('sed_ncodigo').AsFloat;
           DtmMaestros.FDQryRed_mens_detalle.Open;

           cxGroupBoxCobertura.Enabled:=True;
           end
       else begin
           cxGroupBoxCobertura.Enabled:=False;
           DtmMaestros.FDQryRed_mensajeria.Close;
           DtmMaestros.FDQryCiudades_red.Close;
           DtmMaestros.FDQryRed_mens_detalle.Close;
       end;
   end;
end;

procedure TFrmOficinas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  DtmMaestros.FDQryOficinas.Close;
  DtmMaestros.FDQryCiudades.Close;
  DtmMaestros.FDQryClientes.Close;
end;

procedure TFrmOficinas.FormShow(Sender: TObject);
begin
  inherited;

  if DtmMaestros = nil then
       Application.CreateForm(TDtmMaestros, DtmMaestros);

  DtmMaestros.FDQryClientes.Close;
  DtmMaestros.FDQryClientes.Open;

  DtmMaestros.FDQryCiudades.Close;
  DtmMaestros.FDQryCiudades.Open;

  DtmMaestros.FDQryOficinas.Close;
  DtmMaestros.FDQryOficinas.Open;


end;

end.
