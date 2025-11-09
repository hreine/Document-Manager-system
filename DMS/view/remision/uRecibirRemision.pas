unit uRecibirRemision;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uExploracion, StdCtrls, Buttons, ExtCtrls, GIFImg, ComCtrls, DBCtrls,
  Mask, DBCGrids, DB, Vcl.Imaging.pngimage, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxTextEdit, cxDBEdit;

type
  TfRecibirRemision = class(TfExploracion)
    GbBuscarGp: TGroupBox;
    Label2: TLabel;
    BtnBuscarGp: TBitBtn;
    EdtGp: TEdit;
    GbMaestroRemision: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label1: TLabel;
    Label5: TLabel;
    EdtRemision: TDBEdit;
    GbBuscarRemision: TGroupBox;
    Label7: TLabel;
    BtnBuscarRemision: TBitBtn;
    EdtBuscarRemision: TEdit;
    GbDetalle: TGroupBox;
    GrdDManifiesto: TDBCtrlGrid;
    dbtGP: TDBText;
    DBText7: TDBText;
    TxtImagen: TDBText;
    GbSobrantes: TGroupBox;
    DBCtrlGrid1: TDBCtrlGrid;
    DBText2: TDBText;
    DBText3: TDBText;
    Label10: TLabel;
    GbPie: TGroupBox;
    DBText9: TDBText;
    Label11: TLabel;
    BtnRemisionRecibida: TButton;
    DsRemisionM: TDataSource;
    DsRemisionD: TDataSource;
    EdtFecha: TDBEdit;
    DsSobrantes: TDataSource;
    BtnBuscarRem: TBitBtn;
    btnAncCerrar: TBitBtn;
    btnAncEliminar: TBitBtn;
    btnAncAgregar: TBitBtn;
    cxDBTxtEdtDestino: TcxDBTextEdit;
    cxDBTxtEdtOrigen: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    MmObservacionO: TDBMemo;
    GroupBox2: TGroupBox;
    MmObservacionD: TDBMemo;
    function VisualizarGb(p_GbBuscarRemi, p_GbBuscarGp, p_GbMaeRemi, p_GbDetRemi, p_GbSobrantes, p_GbPie: Boolean; out p_TxtError: string): Boolean;
    procedure FormCreate(Sender: TObject);
    procedure BtnBuscarRemisionClick(Sender: TObject);
    procedure DsRemisionMDataChange(Sender: TObject; Field: TField);
    procedure MmObservacionDKeyPress(Sender: TObject; var Key: Char);
    procedure MmObservacionDExit(Sender: TObject);
    procedure DBText2DblClick(Sender: TObject);
    procedure BtnBuscarGpClick(Sender: TObject);
    function RecibirGp(p_gp: string; p_rem_ncodigo: Double; out p_TxtError: string): Boolean;
    procedure BtnBuscarRemClick(Sender: TObject);
    procedure GrdDManifiestoPaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
    procedure EdtGpKeyPress(Sender: TObject; var Key: Char);
    procedure BtnRemisionRecibidaClick(Sender: TObject);
    procedure dbtGPDblClick(Sender: TObject);
    procedure EdtBuscarRemisionKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    TxtError: string;
    cerrar: Boolean;
    procedure CargarParametrosRemision;
  public
    { Public declarations }
  end;

var
  fRecibirRemision: TfRecibirRemision;

implementation

uses UFunciones,uVarSesion, udmManifiesto;

{$R *.dfm}

procedure TfRecibirRemision.BtnBuscarGpClick(Sender: TObject);
begin

  if DtmManifiesto.FDqryRemisionMREM_NCODIGO.IsNull then
    GuardarLogErrores('No Hay una Remisión cargada.', 'No Hay una Remisión cargada.', Self.Caption, True);

  if DtmManifiesto.FDqryRemisionMrem_cestado.AsString <> 'C' then
    GuardarLogErrores('La Remisión NO se encuentra en estado CERRADA. NO puede Recibir GPs', 'La Remisión NO se encuentra en estado CERRADA. NO puede Recibir GPs', Self.Caption, True);

  // Garantizar que el Usuario que recibe los productos corresponda a la sede de destino
  if (DtmManifiesto.FDqryRemisionMsed_ndestino.AsFloat <> VarSesion.SedeOrigen) and (VarSesion.Usuario <> 'ADMIN') then
    GuardarLogErrores('Su Usuario NO pertenece a [' + cxDBTxtEdtDestino.Text + '], NO puede recibir los productos de esta Remisión.', 'Su Usuario NO pertenece a [' + cxDBTxtEdtDestino.Text + '], NO puede recibir los productos de esta Remisión.', Self.Caption, True);

  if not RecibirGp(EdtGp.Text, DtmManifiesto.FDqryRemisionMREM_NCODIGO.AsFloat, TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);

  EdtGp.Text := '';
  EdtGp.SetFocus;

end;

procedure TfRecibirRemision.BtnBuscarRemClick(Sender: TObject);
begin
  if not VisualizarGb(True, False, False, False, False, False, TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
end;


procedure TfRecibirRemision.BtnBuscarRemisionClick(Sender: TObject);
var
  p_TxtError, mensaje, bRecepcionEspecial: string;
  recepcionEspecial: Boolean;
begin

  p_TxtError := '';
  try
    BtnBuscarGp.Enabled := True;
    EdtGp.Enabled := True;
    if EdtBuscarRemision.Text <> '' then
    begin

      DtmManifiesto.RefrescarMaestroRemision(EdtBuscarRemision.Text);

      if DtmManifiesto.FDqryRemisionM.IsEmpty then
        GuardarLogErrores('No se encontro la Remisión: ' + EdtBuscarRemision.Text + ' en el Sistema.', 'No se encontro la Remisión: ' + EdtBuscarRemision.Text + ' en el Sistema.', Self.Caption, True);

      if not VisualizarGb(False, True, True, True, True, True, TxtError) then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);

    end;
  except on E: Exception do
    begin
      BtnBuscarRem.Click;
      if p_TxtError = '' then
        p_TxtError := 'Se generó un Error al Recibir Remisión. ['+E.Message+']';
      Raise Exception.Create(p_TxtError);
    end;
  end;
end;

procedure TfRecibirRemision.BtnRemisionRecibidaClick(Sender: TObject);
begin

  TxtError := '';
  if DtmManifiesto.FDqryRemisionM.IsEmpty then
    GuardarLogErrores('No se ha cargado una Remisión.', 'No se ha cargado una Remisión.', Self.Caption, True);

  // Cerrar la remision
  DtmManifiesto.RecibirRemisionM(VarSesion.Usuario,DtmManifiesto.FDqryRemisionMREM_CNUMERO.AsString,DtmManifiesto.FDqryRemisionMrem_cobservacion_destino.AsString);

  ShowMessage('La Remisión: ' + DtmManifiesto.FDqryRemisionMREM_CNUMERO.AsString + ' ha sido Recibida.');
  DtmManifiesto.FDqryRemisionM.Close;
  DtmManifiesto.FDqryRemisionD.Close;
  DtmManifiesto.FDqryRemisionDS.Close;
  if not VisualizarGb(True, False, False, False, False, False, TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);


  // 82 :Esto Remision = Cerrada
  {if fDmRemision.CdRemisionMPAR_NESTADO.AsFloat = 82 then
  begin
    if not cerrar then
      GuardarLogErrores('Existen Guías sin Recibir debe Seleccionarlos Como Faltantes.', 'Existen Guías sin Recibir debe Seleccionarlos Como Faltantes.', Self.Caption, True);
    fDmRemision.CdRemisionM.Edit;
    fDmRemision.CdRemisionMPAR_NESTADO.AsFloat := 83;
    fDmRemision.CdRemisionMUSU_CRECIBE.AsString := VarSesion.Usuario;
    fDmRemision.CdRemisionMREM_FRECIBE.AsDateTime := Fecha;
    if not GuardarCd(fDmRemision.CdRemisionM, 'Guardar Nuevo Estado de la Remisión', TxtError) then
      GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    ShowMessage('La Remisión: ' + fDmRemision.CdRemisionMREM_CNUMERO.AsString + ' ha sido Recibida.');
    fDmRemision.CdRemisionM.Close;
    fDmRemision.CdRecibirRecpD.Close;
    fDmRemision.CdSobranteRemision.Close;
    if not VisualizarGb(True, False, False, False, False, False, TxtError) then
      GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
  end
  else
    ShowMessage('El Estado de la remisión es diferente a CERRADA, NO puede utilizar esta opción');}
end;

function TfRecibirRemision.RecibirGp(p_gp: string; p_rem_ncodigo: Double; out p_TxtError: string): Boolean;
var
  tipoElemento, mensaje: string;
  estadoElemento: string;
  sobrante: Boolean;
begin
  Result := False;
  p_TxtError := '';
  TxtError := '';

  try

    if DtmManifiesto.RecibirItemRemision(VarSesion.Usuario,p_gp,DtmManifiesto.FDqryRemisionMREM_NCODIGO.AsFloat) <> 0 then
    begin
      TxtError := '';
      Abort;
    end;

    if not VisualizarGb(False, True, True, True, True, True, p_TxtError) then
      Abort;
    Result := True;
  except on E: Exception do
    begin
      if p_TxtError = '' then
        p_TxtError := 'Se generó un Error al Recibir RecibirGp. ['+E.Message+']';
      GuardarLogErrores(p_TxtError,p_TxtError,Self.Caption, True);
    end;
  end;
end;



procedure TfRecibirRemision.CargarParametrosRemision;
begin

  cerrar := True;
  if DtmManifiesto = nil then
    DtmManifiesto := TDtmManifiesto.Create(nil);

  if not VisualizarGb(True, False, False, False, False, False, TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);

end;

procedure TfRecibirRemision.DBText2DblClick(Sender: TObject);
begin
   {
  if fDmRemision.CdRemisionMESTADO.AsString <> 'CERRADA' then
    GuardarLogErrores('NO puede Anular este Sobrante, el Estado de la Remisión es diferente a CERRADA.', 'NO puede Anular este Sobrante, el Estado de la Remisión es diferente a CERRADA.', Self.Caption, True);
  if not fDmRemision.CdSobranteRemisionSOB_GP.Isnull then
  begin
    if MessageDlg('Esta seguro de Anular este Sobrante del Manifiesto? ', mtConfirmation, mbOKCancel, 0) = mrOk then
    begin
      fDmRemision.CdSobranteRemision.Edit;
      fDmRemision.CdSobranteRemisionAUD_CESTADO.AsString := 'I';
      if not GuardarCd(fDmRemision.CdSobranteRemision, 'Anular Sobrante', TxtError) then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
      fDmRemision.CdSobranteRemision.Close;
      fDmRemision.CdSobranteRemision.Params.ParamByName('P_REM_NCODIGO').AsFloat := fDmRemision.CdRemisionMREM_NCODIGO.AsFloat;
      fDmRemision.CdSobranteRemision.Open;
    end;
  end;
  }
end;

procedure TfRecibirRemision.dbtGPDblClick(Sender: TObject);
var
  tipoElemento, estadoElemento: string;
begin
  TxtError := '';
  try
  {
    if (fDmRemision.CdRecibirRecpDPAR_NESTADO.AsFloat = 85) and (fDmRemision.CdRemisionMESTADO.AsString = 'CERRADA') then
    begin
      // Confirmacion de producto faltante
      if MessageDlg('Esta seguro en dejar esta Guía como FALTANTE? ', mtConfirmation, mbOKCancel, 0) <> mrOk then
        Exit;

      if fDmRemision.SckRemision.AppServer.InfoElementoRemision(VarSesion.Usuario,fDmRemision.CdRemisionM.FieldByName('REM_CNUMERO').AsString,
        (Sender as TDBText).Caption,tipoElemento, estadoElemento) <> 0 then
      begin
        TxtError := fDmRemision.SckRemision.AppServer.TxtError;
        Abort;
      end;

      if fDmRemision.SckRemision.AppServer.RecepcionElemento(VarSesion.Usuario,fDmRemision.CdRemisionM.FieldByName('REM_CNUMERO').AsString,(Sender as TDBText).Caption,
        tipoElemento,'F') <> 0 then
      begin
        TxtError := fDmRemision.SckRemision.AppServer.TxtError;
        Abort;
      end;

      if not VisualizarGb(False, True, True, True, True, True, TxtError) then
        Abort;
    end;
    }
  except
    on E:Exception do
    begin
      if TxtError = '' then
        TxtError := E.Message;
      GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    end;
  end;
end;

procedure TfRecibirRemision.DsRemisionMDataChange(Sender: TObject;
  Field: TField);
begin

  if DtmManifiesto.FDqryRemisionMrem_cestado.AsString = 'C' then
    BtnRemisionRecibida.Visible := True
  else
    BtnRemisionRecibida.Visible := False;

end;

procedure TfRecibirRemision.EdtBuscarRemisionKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then
    BtnBuscarRemisionClick(nil);
end;

procedure TfRecibirRemision.EdtGpKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    BtnBuscarGpClick(nil);
end;

procedure TfRecibirRemision.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

    DtmManifiesto.FDQrySedeDestino.Close;
    DtmManifiesto.FDQrySedeOrigen.Close;

    DtmManifiesto.FDqryRemisionDS.Close;
    DtmManifiesto.FDqryRemisionD.Close;
    DtmManifiesto.FDqryRemisionM.Close;
end;

procedure TfRecibirRemision.FormCreate(Sender: TObject);
begin
   CargarParametrosRemision;
end;

procedure TfRecibirRemision.GrdDManifiestoPaintPanel(DBCtrlGrid: TDBCtrlGrid;
  Index: Integer);
var R : TRect;
begin
  {
 if index = DBCtrlGrid.PanelIndex then
  begin
  }
    { the following line restores the beveled border of the panel,
     which is otherwise destroyed by painting the canvas }
     {
    R := Self.ClientRect;
    if DBCtrlGrid.PanelBorder = gbRaised then InflateRect(R, -2, -2);
    DBCtrlGrid.Canvas.Brush.Color := clRed;
    DBCtrlGrid.Canvas.FillRect(R);
    }

  dbtGP.Hint :=DBCtrlGrid.DataSource.DataSet.FieldByName('pro_cguia').AsString;
  if DBCtrlGrid.DataSource.DataSet.FieldByName('drm_cestado').AsString ='R' then
  begin
    R := Self.ClientRect;
    if DBCtrlGrid.PanelBorder = gbRaised then InflateRect(R, -2, -2);
    DBCtrlGrid.Canvas.Brush.Color := clGreen;
    DBCtrlGrid.Canvas.FillRect(R);

    TxtImagen.Font.Color := not DBCtrlGrid.Canvas.Brush.Color; //clGreen;
    TxtImagen.Hint := 'Guía Recibida';


  end;

  if DBCtrlGrid.DataSource.DataSet.FieldByName('drm_cestado').AsString ='N' then
  begin
    R := Self.ClientRect;
    if DBCtrlGrid.PanelBorder = gbRaised then InflateRect(R, -2, -2);
    DBCtrlGrid.Canvas.Brush.Color := clRed;
    DBCtrlGrid.Canvas.FillRect(R);
    TxtImagen.Hint := 'Guía SIN Recibir';
    TxtImagen.Font.Color := clRed;
  end;

  if DBCtrlGrid.DataSource.DataSet.FieldByName('drm_cestado').AsString ='F' then
  begin
    R := Self.ClientRect;
    if DBCtrlGrid.PanelBorder = gbRaised then InflateRect(R, -2, -2);
    DBCtrlGrid.Canvas.Brush.Color := clBlue;
    DBCtrlGrid.Canvas.FillRect(R);
    TxtImagen.Hint := 'Guía FALTANTE';
    TxtImagen.Font.Color := clBlue;
  end;


  //end;



  {
  if fDmRemision.CdRecibirRecpDPAR_NESTADO.AsFloat = 86 then //R
  begin
    TxtImagen.Font.Color := clGreen;
    TxtImagen.Hint := 'Guía Recibida';
  end;

  if fDmRemision.CdRecibirRecpDPAR_NESTADO.AsFloat = 85 then //N
  begin
    cerrar := false;
    TxtImagen.Hint := 'Guía SIN Recibir';
    TxtImagen.Font.Color := clRed;
  end;

  if fDmRemision.CdRecibirRecpDPAR_NESTADO.AsFloat = 87 then  //F
  begin
    TxtImagen.Hint := 'Guía FALTANTE';
    TxtImagen.Font.Color := clBlue;
  end;
}
end;

procedure TfRecibirRemision.MmObservacionDExit(Sender: TObject);
begin
{
  if fDmRemision.CdRemisionMPAR_NESTADO.AsFloat <> 81 then
    Abort;
  if (fDmRemision.CdRemisionM.State in [dsEdit, dsInsert]) then
  begin
    if MessageDlg('Desea guardar la observación de la Remisión? ', mtConfirmation, mbOKCancel, 0) = mrOk then
    begin
      if not GuardarCd(fDmRemision.CdRemisionM, 'Guardar Observación', TxtError) then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    end
    else
      fDmRemision.CdRemisionM.CancelUpdates;
  end;
  }
end;

procedure TfRecibirRemision.MmObservacionDKeyPress(Sender: TObject;
  var Key: Char);
begin
{
  if fDmRemision.CdRemisionMPAR_NESTADO.AsFloat <> 82 then
    Abort;
  if (key = #13) and (fDmRemision.CdRemisionM.State in [dsEdit, dsInsert]) then
  begin
    if MessageDlg('Desea guardar la observación de la Remisión? ', mtConfirmation, mbOKCancel, 0) = mrOk then
    begin
      if not GuardarCd(fDmRemision.CdRemisionM, 'Guardar Observación', TxtError) then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    end
    else
      fDmRemision.CdRemisionM.CancelUpdates;
  end;
  }
end;

function TfRecibirRemision.VisualizarGb(p_GbBuscarRemi, p_GbBuscarGp, p_GbMaeRemi, p_GbDetRemi, p_GbSobrantes, p_GbPie: Boolean; out p_TxtError: string): Boolean;
var
  RemNCodigo: Double;
begin
  p_TxtError := '';
  try
    GbBuscarRemision.Visible := p_GbBuscarRemi;
    GbMaestroRemision.Visible := p_GbMaeRemi;
    GbDetalle.Visible := p_GbDetRemi;
    GbBuscarGp.Visible := p_GbBuscarGp;
    GbSobrantes.Visible := p_GbSobrantes;
    GbPie.Visible := p_GbPie;
    if (p_GbBuscarRemi) and
      (not p_GbBuscarGp) and
      (not p_GbMaeRemi) and
      (not p_GbDetRemi) and
      (not p_GbSobrantes) and
      (not p_GbPie) then
    begin
      EdtBuscarRemision.Text := '';
      {
      fDmRemision.CdRemisionM.Close;
      fDmRemision.CdRecibirRecpD.Close;
      fDmRemision.CdSobranteRemision.Close;
      }
    end;
    if (not p_GbBuscarRemi) and
      (p_GbBuscarGp) and
      (p_GbMaeRemi) and
      (p_GbDetRemi) and
      (p_GbSobrantes) and
      (p_GbPie) then
    begin
      cerrar := True;
      RemNCodigo := DtmManifiesto.FDqryRemisionMREM_NCODIGO.AsFloat;
      //cargar detalle de la Remision
      DtmManifiesto.RefrescarDetalleRemision(RemNCodigo);
      {
      fDmRemision.CdRecibirRecpD.Close;
      fDmRemision.CdRecibirRecpD.Params.ParamByName('P_REM_NCODIGO').AsFloat := RemNCodigo;
      //fDmRemision.CdRecibirRecpD.Params.ParamByName('P_REM_NCODIGO1').AsFloat := RemNCodigo;
      fDmRemision.CdRecibirRecpD.Open;
      }
      //cargar Sobrantes
      {
      fDmRemision.CdSobranteRemision.Close;
      fDmRemision.CdSobranteRemision.Params.ParamByName('P_REM_NCODIGO').AsFloat := RemNCodigo;
      fDmRemision.CdSobranteRemision.Open;
      }
      EdtGp.SetFocus;
    end;
    Result := True;
  except on E: Exception do
    begin
      if p_TxtError = '' then
        p_TxtError := 'Se generó un Error al Recibir VisualizarGb. ['+E.Message+']';
      Raise Exception.Create(p_TxtError);
    end;
  end;
end;
end.


