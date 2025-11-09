unit uConsultarGp;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uExploracion, StdCtrls, Buttons, ExtCtrls, Mask, DBCtrls, ComCtrls,
  Grids, DBGrids, DB, Vcl.Imaging.pngimage, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxEdit, cxInplaceContainer,
  cxVGrid, cxDBVGrid, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmConsGuia = class(TfExploracion)
    PnlCriterios: TPanel;
    PnlGestion: TPanel;
    DBGrdGestion: TDBGrid;
    dsProducto: TDataSource;
    dsProGestion: TDataSource;
    Label23: TLabel;
    dsManifiesto: TDataSource;
    dsCita: TDataSource;
    dsRemision: TDataSource;
    dsSobRemis: TDataSource;
    dsReversion: TDataSource;
    dsSolictud: TDataSource;
    dsErrRealce: TDataSource;
    dsMedios: TDataSource;
    dsSubProductos: TDataSource;
    dsGPHijos: TDataSource;
    dsGestionTel: TDataSource;
    dsDocsDiligenciar: TDataSource;
    dsDocsRecolectar: TDataSource;
    pnlEstado: TPanel;
    dsInfGeneral: TDataSource;
    PnlBusqueda: TPanel;
    rgConsultar: TRadioGroup;
    edtGP: TEdit;
    Label1: TLabel;
    btnBuscar: TSpeedButton;
    Label5: TLabel;
    edtIdentif: TDBEdit;
    Label6: TLabel;
    edtNombre: TDBEdit;
    Label12: TLabel;
    edtGestion: TDBEdit;
    Label20: TLabel;
    PageContDetalles: TPageControl;
    tsProducto: TTabSheet;
    tsAgenda: TTabSheet;
    DBGrid2: TDBGrid;
    tsManifiesto: TTabSheet;
    grManifiesto: TDBGrid;
    tsGestionTel: TTabSheet;
    lblTitEstadoGestionTel: TLabel;
    lblPermiteGestionTel: TLabel;
    grGestionTel: TDBGrid;
    edtEstadoGestionTel: TEdit;
    edtPermiteGestionTel: TEdit;
    tsDocumentos: TTabSheet;
    grdDocsRecolectar: TDBGrid;
    cxDBVerticalGrid1: TcxDBVerticalGrid;
    cxDBVerticalGrid1CategoryRowRemitente: TcxCategoryRow;
    cxDBVerticalGrid1DBEditorRow5: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow4: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow3: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow2: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow1: TcxDBEditorRow;
    cxDBVerticalGrid1CategoryRow2: TcxCategoryRow;
    cxDBVerticalGrid1DBEditorRow9: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow10: TcxDBEditorRow;
    cxDBVerticalGrid1CategoryRowOrden: TcxCategoryRow;
    cxDBVerticalGrid1DBEditorRow6: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow8: TcxDBEditorRow;
    cxDBVerticalGrid1CategoryRow1: TcxCategoryRow;
    cxDBVerticalGrid1CategoryRow3: TcxCategoryRow;
    cxDBVerticalGrid1DBEditorRow13: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow12: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow11: TcxDBEditorRow;
    cxDBVerticalGrid1CategoryRow4: TcxCategoryRow;
    cxDBVerticalGrid1DBEditorRow14: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow15: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow16: TcxDBEditorRow;
    cxDBVerticalGrid1CategoryRow5: TcxCategoryRow;
    cxDBVerticalGrid1DBEditorRow17: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow18: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow19: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow20: TcxDBEditorRow;
    cxDBVerticalGrid1DBEditorRow21: TcxDBEditorRow;
    edtEstado: TDBEdit;
    TsMedios: TTabSheet;
    DBGrid1: TDBGrid;
    procedure edtGPKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btnBuscarClick(Sender: TObject);
    procedure rgConsultarClick(Sender: TObject);
    procedure grManifiestoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid5EditButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure PageContDetallesChange(Sender: TObject);
    procedure dsProductoDataChange(Sender: TObject; Field: TField);
    procedure btnGpPadreClick(Sender: TObject);
    procedure dsStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    TxtError : String;
    { Public declarations }
  end;

var
  FrmConsGuia: TFrmConsGuia;

implementation

uses uVarSesion, UFunciones, UdmReportes;

{$R *.dfm}

var
  lProducto : String;
  lClientN  : Integer;
  lProcesoN : Integer;
  lGP       : string;
procedure TFrmConsGuia.btnBuscarClick(Sender: TObject);
var
  lCliente,lNoProdu, SQL, lEstado, OrdCestado: String;
  lNoCaract,I : Integer;
  CursorActual: TCursor;
begin
  CursorActual := Screen.Cursor;
  if Length(edtGP.Text) = 0 then Exit;
  try
    DtmReportes.FDQryProducto.Close;
    DtmReportes.FDQryProducto.ParamByName('ppro_cguia').AsString:=edtGP.Text;
    DtmReportes.FDQryProducto.Open;

    if not DtmReportes.FDQryProducto.IsEmpty then
    begin
      DtmReportes.FDQryGestion.Close;
      DtmReportes.FDQryGestion.ParamByName('ppro_cguia').AsString:=edtGP.Text;
      DtmReportes.FDQryGestion.Open;
    end;

  finally
    Screen.Cursor := CursorActual;
  end;
PageContDetalles.ActivePage:=tsProducto;
end;

procedure TFrmConsGuia.btnGpPadreClick(Sender: TObject);
begin
  rgConsultar.ItemIndex := 0;
  //edtGP.Text := dmConsultarGp.cdsProductosPRO_CGPPADRE.AsString;
  btnBuscar.Click;
end;

procedure TFrmConsGuia.DBGrid5EditButtonClick(Sender: TObject);
begin
  {
  if not dmConsultarGp.cdsGPHijos.IsEmpty then
  begin
    rgConsultar.ItemIndex := 0;
    edtGP.Text := dmConsultarGp.cdsGPHijosGP.AsString;
    btnBuscar.Click;
  end;
  }
end;

procedure TFrmConsGuia.dsProductoDataChange(Sender: TObject; Field: TField);
begin
  //btnGpPadre.Enabled := (dmConsultarGp.cdsProductosPRO_CGPPADRE.AsString <> edtGp.Text);
    //JL (Copy(dmConsultarGp.cdsProductosPRO_CGPPADRE.AsString, 1, 2) = 'GP') and
end;

procedure TFrmConsGuia.dsStateChange(Sender: TObject);
begin
  Application.ProcessMessages;
end;

procedure TFrmConsGuia.edtGPKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    btnBuscar.Click;
end;

procedure TFrmConsGuia.FormClose(Sender: TObject; var Action: TCloseAction);
begin
{
  try
    dmConsultarGp.cdsProductos.Close;
    dmConsultarGp.cdsProdGestion.Close;
    dmConsultarGp.cdsErrRealce.Close;
    dmConsultarGp.cdsDescuelgue.Close;
    Action := caFree;

  except on E: Exception do
    raise Exception.Create(E.Message);
  end;
  }
end;

procedure TFrmConsGuia.FormCreate(Sender: TObject);
begin
  if DtmReportes = nil then
       Application.CreateForm(TDtmReportes, DtmReportes);



end;

procedure TFrmConsGuia.FormShow(Sender: TObject);
begin
  PageContDetalles.ActivePage := tsProducto;
end;

procedure TFrmConsGuia.grManifiestoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
{
  try
    TxtError := '';
    if not dmConsultarGp.cdsManifiesto.IsEmpty then
    begin
      if Column.Field.Dataset.FieldbyName('AUD_CESTADO').AsString = 'I' then
      begin
        grManifiesto.Canvas.Font.color := $008080FF;
      end;
      grManifiesto.DefaultDrawColumnCell(rect, DataCol, Column, State);
    end;
  except on E: Exception do
    GuardarLogErrores(E.Message, 'Se presentó un Error al Consultar Manifiestos.', Self.Caption,True);
  end;
  }
end;

procedure TFrmConsGuia.PageContDetallesChange(Sender: TObject);
var
  CursorActual: TCursor;
  p_vista  : string;
begin

    if not DtmReportes.FDQryProducto.IsEmpty then
    begin
       if PageContDetalles.ActivePage = TsMedios then
         begin
            DtmReportes.FDQryMediosByCargue.Close;
            DtmReportes.FDQryMediosByCargue.ParamByName('car_ncodigo').Value:= DtmReportes.FDQryProducto.FieldByName('car_ncodigo').Value;
            DtmReportes.FDQryMediosByCargue.Open;
         end;

       if PageContDetalles.ActivePage = tsDocumentos then
         begin
            DtmReportes.FDQryDocumentosbyCargue.Close;
            DtmReportes.FDQryDocumentosbyCargue.ParamByName('car_ncodigo').Value:= DtmReportes.FDQryProducto.FieldByName('car_ncodigo').Value;
            DtmReportes.FDQryDocumentosbyCargue.Open;
         end;



      end;

{
  CursorActual := Screen.Cursor;
  Screen.Cursor := crAppStart;
  try
    if PageControl1.ActivePage = tsEntrega then
    begin
      //CITAS
      dmConsultarGp.cdsCita.Close;
      dmConsultarGp.cdsCita.Params.ParamByName('PRO_CCODIGO').Value := lProducto;
      dmConsultarGp.cdsCita.Params.ParamByName('CLI_NCODIGO').Value := lClientN;
      dmConsultarGp.cdsCita.Open;

      //Ajustar Grilla
      SetGridColumnWidths(DBGrid2);
    end else

    if PageControl1.ActivePage = tsManifiesto then
    begin
      //MANIFIESTO
      dmConsultarGp.cdsManifiesto.Close;
      dmConsultarGp.cdsManifiesto.Params.ParamByName('PRO_CCODIGO').Value := lProducto;
      dmConsultarGp.cdsManifiesto.Params.ParamByName('CLI_NCODIGO').Value := lClientN;
      dmConsultarGp.cdsManifiesto.Open;

      //Ajustar Grilla
      SetGridColumnWidths(grManifiesto);
    end else

    if PageControl1.ActivePage = tsRemisiones then
    begin
      //REMISIONES
      dmConsultarGp.cdsRemision.DisableControls;
      dmConsultarGp.cdsRemision.Close;
      dmConsultarGp.cdsRemision.Params.ParamByName('PRO_CCODIGO').Value := lProducto;
      dmConsultarGp.cdsRemision.Params.ParamByName('CLI_NCODIGO').Value := lClientN;
      dmConsultarGp.cdsRemision.Open;
      dmConsultarGp.cdsRemision.EnableControls;

      //Ajustar Grilla
      SetGridColumnWidths(grRemision);

      //SOBRANTE REMISIONES
      dmConsultarGp.cdsSobRemis.DisableControls;
      dmConsultarGp.cdsSobRemis.Close;
      dmConsultarGp.cdsSobRemis.Params.ParamByName('PRO_CCODIGO').Value := lProducto;
      dmConsultarGp.cdsSobRemis.Params.ParamByName('CLI_NCODIGO').Value := lClientN;
      dmConsultarGp.cdsSobRemis.Open;
      dmConsultarGp.cdsSobRemis.EnableControls;

      //Ajustar Grilla
      SetGridColumnWidths(grSobRemis);
    end else

    if PageControl1.ActivePage = tsReversion then
    begin
      //REVERSION
      dmConsultarGp.cdsReversion.Close;
      dmConsultarGp.cdsReversion.Params.ParamByName('PRO_CCODIGO').Value := lProducto;
      dmConsultarGp.cdsReversion.Params.ParamByName('CLI_NCODIGO').Value := lClientN;
      dmConsultarGp.cdsReversion.Open;

      //Ajustar Grilla
      SetGridColumnWidths(grReversion);
    end else

    if PageControl1.ActivePage = tsRNEC then
    begin
      //SOLICITUDES
      dmConsultarGp.cdsSolicitud.Close;
      if lClientN = 999 then
      begin
        dmConsultarGp.cdsSolicitud.Params.ParamByName('PRO_CNUIP').Value := dmConsultarGp.cdsProductosPRO_CIDENTIFICACION.AsString;
        dmConsultarGp.cdsSolicitud.Open;

        //Ajustar Grilla
        SetGridColumnWidths(grSolicitud);
      end;
    end else

    if PageControl1.ActivePage = tsRealce then
    begin
      //ERROR REALCE
      dmConsultarGp.cdsErrRealce.Close;
      dmConsultarGp.cdsErrRealce.Params.ParamByName('PRO_CCODIGO').Value := lProducto;
      dmConsultarGp.cdsErrRealce.Params.ParamByName('CLI_NCODIGO').Value := lClientN;
      dmConsultarGp.cdsErrRealce.Open;

      //Ajustar Grilla
      SetGridColumnWidths(grRealce);
    end else

    if PageControl1.ActivePage = tsDescuelgue then
    begin
      //DESCUELGUE
      dmConsultarGp.cdsDescuelgue.Close;
      dmConsultarGp.cdsDescuelgue.Params.ParamByName('PRO_CCODIGO').Value := lProducto;
      dmConsultarGp.cdsDescuelgue.Params.ParamByName('CLI_NCODIGO').Value := lClientN;
      dmConsultarGp.cdsDescuelgue.Open;
    end else

    if PageControl1.ActivePage = tsGestionTel	then
    begin
      //GESTION TELEFONICA
      dmConsultarGp.cdsGestionTelefonica.Close;
      dmConsultarGp.cdsGestionTelefonica.FetchParams;
      dmConsultarGp.cdsGestionTelefonica.Params.ParamByName('P_ACTION').Value := 'GETBYGP';
      dmConsultarGp.cdsGestionTelefonica.Params.ParamByName('P_GP').Value := lProducto;
      dmConsultarGp.cdsGestionTelefonica.Params.ParamByName('P_TIPODOC').Value := -1;
      dmConsultarGp.cdsGestionTelefonica.Params.ParamByName('P_NUMDOC').Value := '';
      dmConsultarGp.cdsGestionTelefonica.Params.ParamByName('P_CODCLIENTE').Value := lClientN;
      dmConsultarGp.cdsGestionTelefonica.Params.ParamByName('P_CODIGO').Value := -1;
      dmConsultarGp.cdsGestionTelefonica.Open;

      dmConsultarGp.cdsEstadoTelProducto.Close;
      dmConsultarGp.cdsEstadoTelProducto.FetchParams;
      dmConsultarGp.cdsEstadoTelProducto.Params.ParamByName('P_ACTION').Value := 'GETITEM';
      dmConsultarGp.cdsEstadoTelProducto.Params.ParamByName('P_GP').Value := lProducto;
      dmConsultarGp.cdsEstadoTelProducto.Params.ParamByName('P_TIPODOC').Value := -1;
      dmConsultarGp.cdsEstadoTelProducto.Params.ParamByName('P_NUMDOC').Value := '';
      dmConsultarGp.cdsEstadoTelProducto.Params.ParamByName('P_CODCLIENTE').Value := lClientN;
      dmConsultarGp.cdsEstadoTelProducto.Params.ParamByName('P_GESTIONTEL').Value := -1;
      dmConsultarGp.cdsEstadoTelProducto.Open;
      edtEstadoGestionTel.Text := dmConsultarGp.cdsEstadoTelProducto.FieldByName('ESTADO_TEL').Text;
      edtPermiteGestionTel.Text := dmConsultarGp.cdsEstadoTelProducto.FieldByName('PERMITE_GESTION_TEL').Text;

    end else

    if PageControl1.ActivePage = tsDetalle then
    begin
      //SUBPRODUCTOS
      dmConsultarGp.cdsSubProductos.DisableControls;
      dmConsultarGp.cdsSubProductos.Close;
      dmConsultarGp.cdsSubProductos.Params.ParamByName('PRO_CCODIGO').Value := lProducto;
      dmConsultarGp.cdsSubProductos.Params.ParamByName('CLI_NCODIGO').Value := lClientN;
      dmConsultarGp.cdsSubProductos.Open;
      dmConsultarGp.cdsSubProductos.EnableControls;

      //HIJOS
      dmConsultarGp.cdsGPHijos.Close;
      if not btnGpPadre.Enabled then
      begin
        dmConsultarGp.cdsGPHijos.DisableControls;
        dmConsultarGp.cdsGPHijos.Params.ParamByName('P_PRO_CCODIGO').AsString := lProducto;
        dmConsultarGp.cdsGPHijos.Params.ParamByName('P_CLI_NCODIGO').AsFloat := lClientN;
        dmConsultarGp.cdsGPHijos.Open;
        dmConsultarGp.cdsGPHijos.EnableControls;
      end;
    end;

    // Consulta de documentos asignados a producto
    if PageControl1.ActivePage = tsDocumentos then
    begin
      // Documentos a Diligenciar
      dmConsultarGp.cdsDocsRecolectar.DisableControls;
      dmConsultarGp.cdsDocsRecolectar.Close;
      dmConsultarGp.cdsDocsRecolectar.Params.ParamByName('cli_ncodigo').Value := lClientN;
      dmConsultarGp.cdsDocsRecolectar.Params.ParamByName('pro_ccodigo').Value := lProducto;
      dmConsultarGp.cdsDocsRecolectar.Open;
      dmConsultarGp.cdsDocsRecolectar.EnableControls;

      // Documentos a Recolectar
      dmConsultarGp.cdsDocsDiligenciar.DisableControls;
      dmConsultarGp.cdsDocsDiligenciar.Close;
      dmConsultarGp.cdsDocsDiligenciar.Params.ParamByName('cli_ncodigo').Value := lClientN;
      dmConsultarGp.cdsDocsDiligenciar.Params.ParamByName('pro_ccodigo').Value := lProducto;
      dmConsultarGp.cdsDocsDiligenciar.Open;
      dmConsultarGp.cdsDocsDiligenciar.EnableControls;
    end;

    // Consulta de vista asignado en acuerdo de servicio
    if PageControl1.ActivePage = tsInfGeneral then
    begin
      if not (lGP = EmptyStr) then
      begin
        dmConsultarGp.cdsInfVista.DisableControls;
        dmConsultarGp.cdsInfVista.Close;
        dmConsultarGp.cdsInfVista.Params.ParamByName('CLI_NCODIGO').Value := lClientN;
        dmConsultarGp.cdsInfVista.Params.ParamByName('PRC_NCODIGO').Value := lProcesoN;
        dmConsultarGp.cdsInfVista.Open;
        p_vista := dmConsultarGp.cdsInfVista.FieldByName('ACS_CVISTA_INFOR_GENERAL').Text;
        dmConsultarGp.cdsInfGeneral.DisableControls;
        if not(dmConsultarGp.sckConsultarGp.AppServer.CargarVista(lGP,p_vista,TxtError))then
        begin
          grInfVista.Visible := False;
          Raise Exception.Create(txtError);
        end;
        dmConsultarGp.cdsInfGeneral.Close;
        dmConsultarGp.cdsInfGeneral.Open;
        grInfVista.Visible := True;
        dmConsultarGp.cdsInfGeneral.EnableControls;
      end;
    end;

  finally
    Screen.Cursor := CursorActual;
  end;
  }
end;

procedure TFrmConsGuia.rgConsultarClick(Sender: TObject);
begin
  if rgConsultar.ItemIndex = 0 then
    edtGP.Enabled := True
  else
  begin
    edtGP.Clear;
    edtGP.Enabled := False;
  end;
end;

end.
