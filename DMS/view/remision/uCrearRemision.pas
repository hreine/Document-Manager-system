unit uCrearRemision;

interface

uses
  Windows, Messages, uExploracion, Vcl.Menus, Data.DB, Vcl.DBCGrids,
  Vcl.StdCtrls, Vcl.DBCtrls, Vcl.Buttons, Vcl.ComCtrls, Vcl.Mask, Vcl.Graphics,
  Vcl.Controls, Vcl.ExtCtrls, System.Classes,Vcl.Dialogs,Vcl.Forms,
  Vcl.Imaging.pngimage,System.SysUtils, cxGraphics,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid;

type
  TFrmCrearRemision = class(TfExploracion)
    GbDetalleManifiesto: TGroupBox;
    DBText9: TDBText;
    Label6: TLabel;
    BtnImprimirRemision: TBitBtn;
    BtnCerrarRemision: TBitBtn;
    DsMaestro: TDataSource;
    DsDetalle: TDataSource;
    DsSedeOrigen: TDataSource;
    DsSedeDestino: TDataSource;
    BtnBuscarRem: TBitBtn;
    GbMaestroRemision: TGroupBox;
    Label3: TLabel;
    EdtRemision: TDBEdit;
    Label4: TLabel;
    CbSedeOrigen: TDBLookupComboBox;
    Label1: TLabel;
    CbSedeDestino: TDBLookupComboBox;
    Label5: TLabel;
    DtpFecha: TDateTimePicker;
    BtnAceptar: TBitBtn;
    GbBuscarGp: TGroupBox;
    BtnBuscarGp: TBitBtn;
    EdtGp: TEdit;
    Label2: TLabel;
    GbBuscarRemision: TGroupBox;
    Label7: TLabel;
    BtnBuscarRemision: TBitBtn;
    EdtBuscarRemision: TEdit;
    Label8: TLabel;
    PopUpM: TPopupMenu;
    Eliminar1: TMenuItem;
    Label11: TLabel;
    btnAncAgregar: TBitBtn;
    btnAncEliminar: TBitBtn;
    btnAncCerrar: TBitBtn;
    GrdDManifiesto: TDBCtrlGrid;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText7: TDBText;
    LblCant: TLabel;
    MmObservacionO: TMemo;
    procedure FormCreate(Sender: TObject);
    function CargarParametrosRemision(out p_TxtError: string): Boolean;
    function VisualizarGb(p_GbBuscarRemi, p_GbBuscarGp, p_GbMaeRemi,
      p_GbDetRemi: Boolean; out p_TxtError: string): Boolean;
    procedure btnAncAgregarClick(Sender: TObject);
    procedure BtnBuscarRemClick(Sender: TObject);
    procedure BtnAceptarClick(Sender: TObject);
    procedure DsMaestroDataChange(Sender: TObject; Field: TField);
    function CrearMaestroRemision(out p_TxtError: string): Boolean;
    procedure BtnBuscarGpClick(Sender: TObject);
    function AgregarDetalleRemision(p_gp: string; p_rem_ncodigo: Double;
      out p_TxtError: string): Boolean;
    procedure EdtGpKeyPress(Sender: TObject; var Key: Char);
    procedure BtnBuscarRemisionClick(Sender: TObject);
    procedure EdtBuscarRemisionKeyPress(Sender: TObject; var Key: Char);
    procedure btnAncEliminarClick(Sender: TObject);
    procedure BtnCerrarRemisionClick(Sender: TObject);
    procedure BtnImprimirRemisionClick(Sender: TObject);
    procedure MmObservacionOKeyPress(Sender: TObject; var Key: Char);
    procedure MmObservacionOExit(Sender: TObject);
    procedure Eliminar1Click(Sender: TObject);
    procedure DsDetalleDataChange(Sender: TObject; Field: TField);
    function CambiarTrackingHijos(p_cli_ncodigo: Double; p_pro_ccodigo: string;
      p_par_ncodigo: Double; out p_TxtError: string): Boolean;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
      ApplicationPath:string;
    TxtError: string;
  public
    { Public declarations }
  end;

var
  FrmCrearRemision: TFrmCrearRemision;

implementation

uses UFunciones, uVarSesion, UdmManifiesto;

{$R *.dfm}

procedure TFrmCrearRemision.BtnAceptarClick(Sender: TObject);
begin
  if not CrearMaestroRemision(TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
  if not VisualizarGb(False, True, True, True, TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
end;

function TFrmCrearRemision.CrearMaestroRemision(out p_TxtError: string): Boolean;
var
  codigo: Integer;
  numero: string;
begin

  Result := False;
  p_TxtError := '';
  try
    numero := '';

    // Validaciones
    if DtmManifiesto.FDqryRemisionMsed_ndestino.IsNull then
    begin
      CbSedeDestino.SetFocus;
      p_TxtError := 'Debe Seleccionar la sede Destino.';
      Abort;
    end;

    if DtmManifiesto.FDqryRemisionMsed_NORIGEN.AsFloat = DtmManifiesto.FDqryRemisionMsed_ndestino.AsFloat then
    begin
      CbSedeDestino.SetFocus;
      p_TxtError := 'La sede Destino no puede ser la misma que la sede Origen.';
      Abort;
    end;

    DtmManifiesto.CrearRemisionM(VarSesion.Usuario,DtmManifiesto.FDqryRemisionMsed_NORIGEN.AsFloat,DtmManifiesto.FDqryRemisionMsed_ndestino.AsFloat,DtmManifiesto.FDqryRemisionMrem_cobservacion_origen.AsString);

    DtmManifiesto.FDqryRemisionM.Cancel;
    DtmManifiesto.FDqryRemisionM.Close;
    DtmManifiesto.FDqryRemisionM.ParamByName('P_REM_CNUMERO').AsString:=DtmManifiesto.FDStrPrCrearRemision.ParamByName('result').AsString;
    DtmManifiesto.FDqryRemisionM.Open;

    BtnAceptar.Enabled:=False;
    Result := True;
  except
    on E: Exception do
    begin
      if p_TxtError = '' then
      begin
        p_TxtError := E.Message;
      end;
      GuardarLogErrores(E.Message, p_TxtError, Self.Caption, False);
    end;
  end;

end;

procedure TFrmCrearRemision.btnAncAgregarClick(Sender: TObject);
begin
  try
    DtmManifiesto.FDqryRemisionM.Close;
    DtmManifiesto.FDqryRemisionM.Open;
    DtmManifiesto.FDqryRemisionM.Insert;
    if not VisualizarGb(False, False, True, False, TxtError) then
      Abort;
    BtnAceptar.Enabled:=True;
    LblCant.Caption := '0';
  except
    on E: Exception do
    begin
      if TxtError = '' then
        TxtError := 'Se Generó Error al Agregar Remisión.';
      GuardarLogErrores(E.Message, TxtError, Self.Caption, True);
    end;
  end;
end;

procedure TFrmCrearRemision.btnAncEliminarClick(Sender: TObject);
begin
{
  TxtError := '';
  try
    if MessageDlg('Esta seguro de Anular la Remisión? ', mtConfirmation,
      mbOKCancel, 0) <> mrOk then
      Exit;

    if fDmRemision.SckRemision.AppServer.AnularRemision(VarSesion.Usuario,
      fDmRemision.CdRemisionM.FieldByName('REM_CNUMERO').Value) <> 0 then
    begin
      TxtError := fDmRemision.SckRemision.AppServer.TxtError;
      Abort;
    end;

    // Actualizar la informacion de la remision en pantalla
    EdtBuscarRemision.Text := fDmRemision.CdRemisionMREM_CNUMERO.AsString;
    BtnBuscarRemisionClick(Nil);
  except
    on E: Exception do
    begin
      if TxtError = '' then
        TxtError := 'Se genero Error al Anular Remision';
      GuardarLogErrores(E.Message, TxtError, Self.Caption, True);
    end;
  end;
  }
end;

function TFrmCrearRemision.AgregarDetalleRemision(p_gp: string;
  p_rem_ncodigo: Double; out p_TxtError: string): Boolean;
begin

  Result := False;
  p_TxtError := '';
  try

    DtmManifiesto.IngresoItemRemision(VarSesion.Usuario, p_gp, DtmManifiesto.FDqryRemisionMrem_ncodigo.AsFloat);
    DtmManifiesto.RefrescarDetalleRemision(p_rem_ncodigo);

    Result := True;
  except
    on E: Exception do
    begin
      if p_TxtError = '' then
      begin
        p_TxtError := E.Message;
       // p_TxtError := 'Se generó un Error al Agregar Detalle a la Remisión.';
      end;
      GuardarLogErrores(E.Message, p_TxtError, Self.Caption, False);
    end;
  end;

end;

procedure TFrmCrearRemision.BtnBuscarGpClick(Sender: TObject);
begin

  if DtmManifiesto.FDqryRemisionMREM_NCODIGO.IsNull then
    GuardarLogErrores('No hay una Remision cargada a la que pueda agregar Gps.','No hay una Remision cargada a la que pueda agregar Gps.',Self.Caption, True)
  else
  begin
    if EdtGp.Text <> '' then
    begin
      if DtmManifiesto.FDqryRemisionMrem_cestado.AsString <> 'A' then
        GuardarLogErrores('La remisión no esta en estado Abierta, NO puede Relacionar mas Guias.','La remisión no esta en estado Abierta, NO puede Relacionar mas Guias.',Self.Caption, True);
      // Garantizar que el Usuario que agrega los productos corresponda a la ciudad origen
      if (DtmManifiesto.FDqryRemisionMsed_norigen.AsFloat <> CbSedeOrigen.KeyValue)
        and (VarSesion.Usuario <> 'ADMIN') then
        GuardarLogErrores('Su Usuario NO tiene permisos para [' +CbSedeOrigen.Text +'], NO puede agregar productos en esta Remisión.','Su Usuario NO tiene permisos para [' + CbSedeOrigen.Text +'], NO puede agregar productos en esta Remisión.',Self.Caption, True);
      if not AgregarDetalleRemision(EdtGp.Text,DtmManifiesto.FDqryRemisionMREM_NCODIGO.AsFloat, TxtError) then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
      EdtGp.Text := '';
      EdtGp.SetFocus;
    end;
  end;
end;

procedure TFrmCrearRemision.BtnBuscarRemClick(Sender: TObject);
begin
  DtmManifiesto.FDqryRemisionM.Close;
  DtmManifiesto.FDqryRemisionM.Open;
  if not VisualizarGb(True, False, False, False, TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
  EdtBuscarRemision.SetFocus;
end;

procedure TFrmCrearRemision.BtnBuscarRemisionClick(Sender: TObject);
begin
  TxtError := '';
  if EdtBuscarRemision.Text <> '' then
  begin
    DtmManifiesto.RefrescarMaestroRemision(EdtBuscarRemision.Text);

     if DtmManifiesto.FDqryRemisionM.IsEmpty then
     begin
      GuardarLogErrores('No se encontro la Remisión: ' + EdtBuscarRemision.Text
        + ' en el Sistema.', 'No se encontro la Remisión: ' +
        EdtBuscarRemision.Text + ' en el Sistema.', Self.Caption, True);
     end;

     MmObservacionO.Lines.Add(DtmManifiesto.FDqryRemisionMrem_cobservacion_origen.AsString);
     if DtmManifiesto.FDqryRemisionMrem_cestado.AsString = 'A' then
     begin
          if not VisualizarGb(False, True, True, True, TxtError) then
            GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
     end else begin
          if not VisualizarGb(False, False, True, True, TxtError) then
            GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
     end;

    // Verificar permisos de usuario
    {
    if fDmRemision.SckRemision.AppServer.PermisoRemision(VarSesion.Usuario,
      fDmRemision.CdRemisionM.FieldByName('REM_CNUMERO').AsString) <> 0 then
    begin
      TxtError := fDmRemision.SckRemision.AppServer.TxtError;
      GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    end;
    }

  end;

end;

procedure TFrmCrearRemision.BtnCerrarRemisionClick(Sender: TObject);
begin
  TxtError := '';
  try
    if MessageDlg('Esta seguro de Cerrar la Remisión? ', mtConfirmation,
      mbOKCancel, 0) <> mrOk then
      Exit;
    DtmManifiesto.CerrarRemisionM(VarSesion.Usuario,DtmManifiesto.FDqryRemisionM.FieldByName('REM_CNUMERO').AsString,DtmManifiesto.FDqryRemisionMrem_cobservacion_origen.AsString);
    // Actualizar la informacion de la remision en pantalla
    EdtBuscarRemision.Text := DtmManifiesto.FDqryRemisionMREM_CNUMERO.AsString;
    BtnBuscarRemisionClick(nil);
  except
    on E: Exception do
    begin
      if TxtError = '' then
        TxtError := E.Message;
      GuardarLogErrores(TxtError, TxtError, 'uCrearRemision', True);
    end;
  end;
end;

procedure TFrmCrearRemision.BtnImprimirRemisionClick(Sender: TObject);
begin

  if DtmManifiesto.FDqryRemisionM.IsEmpty = false then
  begin
    if DtmManifiesto.FDqryRemisionMrem_cestado.AsString = 'C' then
    begin
      ApplicationPath:=ExtractFilePath (Application.ExeName);
      ImpRemision(VarSesion.Usuario,ApplicationPath,DtmManifiesto.FDqryRemisionMREM_NCODIGO.AsFloat);
    end
    else
      GuardarLogErrores('No puede Imprimir la Remisión porque NO esta Cerrado',
        'No puede Imprimir la Remisión porque NO esta Cerrado',
        Self.Caption, True);
 end;

end;

function TFrmCrearRemision.CambiarTrackingHijos(p_cli_ncodigo: Double;
  p_pro_ccodigo: string; p_par_ncodigo: Double; out p_TxtError: string)
  : Boolean;
begin
{
  Result := False;
  p_TxtError := '';
  try
    if fdmManifiesto = nil then
      fdmManifiesto := TfdmManifiesto.Create(nil);
    fdmManifiesto.CdGpHijos.Close;
    fdmManifiesto.CdGpHijos.Params.ParamByName('P_CLI_NCODIGO').AsFloat :=
      p_cli_ncodigo;
    fdmManifiesto.CdGpHijos.Params.ParamByName('P_PRO_CCODIGO').AsString :=
      p_pro_ccodigo;
    fdmManifiesto.CdGpHijos.Open;
    while not fdmManifiesto.CdGpHijos.Eof do
    begin
      if not CambiarTracking(fdmManifiesto.CdGpHijosCLI_NCODIGO.AsFloat,
        fdmManifiesto.CdGpHijosPRO_CCODIGO.AsString, 21, 0, p_TxtError) then
        GuardarLogErrores(p_TxtError, p_TxtError, Self.Caption, True);

      fdmManifiesto.CdGpHijos.Next;
    end;
    fdmManifiesto.CdGpHijos.Close;
    Result := True;
  except
    on E: Exception do
    begin
      if p_TxtError = '' then
        p_TxtError :=
          'Se Generó Error al Cambiar Tracking Guía''s dependientes de [' +
          p_pro_ccodigo + ']';
      GuardarLogErrores(E.Message, p_TxtError, 'uCrearRemision', False);
    end;
  end;
  }
end;



function TFrmCrearRemision.CargarParametrosRemision(out p_TxtError
  : string): Boolean;
begin

  Result := False;
  p_TxtError := '';

  try

    if DtmManifiesto = nil then
      DtmManifiesto := TDtmManifiesto.Create(nil);

    DtmManifiesto.FDQrySedeOrigen.Close;
    DtmManifiesto.FDQrySedeOrigen.Params.ParamByName('usu_ccodigo').AsString :=VarSesion.Usuario;
    DtmManifiesto.FDQrySedeOrigen.Open;

    DtmManifiesto.FDQrySedeDestino.Close;
    DtmManifiesto.FDQrySedeDestino.Params.ParamByName('usu_ccodigo').AsString :=VarSesion.Usuario;
    DtmManifiesto.FDQrySedeDestino.Open;

    if not VisualizarGb(True, False, False, False, TxtError) then
      Abort;
    Result := True;
  except
    on E: Exception do
    begin
      if p_TxtError = '' then
      begin
        p_TxtError := E.Message;
        p_TxtError := 'Se generó un Error al Cargar Parametros Remisión.';
      end;
      GuardarLogErrores(E.Message, p_TxtError, Self.Caption, False);
    end;
  end;
end;

procedure TFrmCrearRemision.DsDetalleDataChange(Sender: TObject; Field: TField);
begin

  inherited;
  if not(DtmManifiesto.FDqryRemisionD.State in [dsInactive]) then
    LblCant.Caption := IntToStr(DtmManifiesto.FDqryRemisionD.RecordCount)
  else
    LblCant.Caption := '0';
end;

procedure TFrmCrearRemision.DsMaestroDataChange(Sender: TObject; Field: TField);
begin

  if (DtmManifiesto.FDqryRemisionMrem_cestado.AsString = 'A') then
    BtnCerrarRemision.Visible := True
  else
    BtnCerrarRemision.Visible := False;
  if not DtmManifiesto.FDqryRemisionMrem_forigen.IsNull then
  begin
    DtpFecha.Visible := True;
    DtpFecha.Date := DtmManifiesto.FDqryRemisionMrem_forigen.AsDateTime;
  end
  else
  begin
    DtpFecha.Visible := False;
  end;

end;

procedure TFrmCrearRemision.EdtBuscarRemisionKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then
    BtnBuscarRemisionClick(nil);
end;

procedure TFrmCrearRemision.EdtGpKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    BtnBuscarGpClick(nil);
end;

procedure TFrmCrearRemision.Eliminar1Click(Sender: TObject);
begin

  TxtError := '';
  if not DtmManifiesto.FDqryRemisionDpro_cguia.IsNull then
  begin
    if DtmManifiesto.FDqryRemisionMrem_cestado.AsString = 'A' then
    begin
      if MessageDlg('Esta seguro de Eliminar la guia [' +
        DtmManifiesto.FDqryRemisionDpro_cguia.AsString +
        '] de la Remisión? Despues NO lo podrá adicionar en esta Remisión.',
        mtConfirmation, mbOKCancel, 0) = mrOk then
      begin
        try
          DtmManifiesto.EliminarItemRemision(VarSesion.Usuario, DtmManifiesto.FDqryRemisionDpro_cguia.AsString, DtmManifiesto.FDqryRemisionMrem_ncodigo.AsFloat);
          EdtBuscarRemision.Text := DtmManifiesto.FDqryRemisionMREM_CNUMERO.AsString;
          BtnBuscarRemisionClick(nil);
        except
          on E: Exception do
          begin
            if TxtError = '' then
              TxtError := 'Se Generó Error al Eliminar Guía de la Remisión.';
            GuardarLogErrores(E.Message, TxtError, Self.Caption, True);
          end;
        end;
      end;
    end
    else
      ShowMessage('No puede Eliminar Guía de la Remisión porque no esta Abierta.');
  end;

end;

function TFrmCrearRemision.VisualizarGb(p_GbBuscarRemi, p_GbBuscarGp, p_GbMaeRemi,
  p_GbDetRemi: Boolean; out p_TxtError: string): Boolean;
var
  Cantidad: string;
begin
  Result := False;
  p_TxtError := '';
  try
    GbBuscarRemision.Visible := p_GbBuscarRemi;
    GbBuscarGp.Visible := p_GbBuscarGp;
    GbMaestroRemision.Visible := p_GbMaeRemi;
    GbDetalleManifiesto.Visible := p_GbDetRemi;
    if p_GbBuscarRemi and not p_GbBuscarGp and not p_GbMaeRemi and not p_GbDetRemi
    then
    begin
       DtmManifiesto.FDqryRemisionM.Close;
       DtmManifiesto.FDqryRemisionD.Close;
       EdtBuscarRemision.Clear;
    end;
    if not p_GbBuscarRemi and not p_GbBuscarGp and p_GbMaeRemi and not p_GbDetRemi
    then
    begin
      CbSedeOrigen.KeyValue := VarSesion.SedeOrigen;
      DtmManifiesto.FDqryRemisionMsed_norigen.AsFloat := VarSesion.SedeOrigen;
      BtnAceptar.Visible := True;
      CbSedeDestino.Enabled := True;
      CbSedeOrigen.Enabled := True;
      CbSedeDestino.SetFocus;
    end;
    if not p_GbBuscarRemi and p_GbBuscarGp and p_GbMaeRemi and p_GbDetRemi then
    begin
      BtnAceptar.Visible := False;
      CbSedeDestino.Enabled := False;
      CbSedeOrigen.Enabled := False;
      DtmManifiesto.RefrescarDetalleRemision(DtmManifiesto.FDqryRemisionMrem_ncodigo.AsFloat);
      EdtGp.SetFocus;
    end;
    Cantidad := '0';
    if DtmManifiesto.FDqryRemisionD.Active then
    begin
      Cantidad := IntToStr(DtmManifiesto.FDqryRemisionD.RecordCount);
    end;
    LblCant.Caption := Cantidad;
    Application.ProcessMessages;
    Result := True;
  except
    on E: Exception do
    begin
      if p_TxtError = '' then
      begin
        p_TxtError := E.Message;
        p_TxtError := 'Se generó un Error al Cargar Pantalla de Remisión.';
      end;
      GuardarLogErrores(E.Message, p_TxtError, Self.Caption, False);
    end;
  end;
end;

procedure TFrmCrearRemision.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

    DtmManifiesto.FDQrySedeDestino.Close;
    DtmManifiesto.FDQrySedeOrigen.Close;

    DtmManifiesto.FDqryRemisionDS.Close;
    DtmManifiesto.FDqryRemisionD.Close;

    DtmManifiesto.FDqryRemisionM.Close;
end;

procedure TFrmCrearRemision.FormCreate(Sender: TObject);
begin
  if not CargarParametrosRemision(TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
end;

procedure TFrmCrearRemision.MmObservacionOExit(Sender: TObject);
begin
{
  if DtmManifiesto.FDqryRemisionMrem_cestado.AsString <> 'A' then
    Abort;
  if (DtmManifiesto.FDqryRemisionM.State in [dsEdit, dsInsert]) then
  begin
    if MessageDlg('Desea guardar la observación de la Remisión? ',
      mtConfirmation, mbOKCancel, 0) = mrOk then
    begin
      if not GuardarCd(fDmRemision.CdRemisionM, 'Guardar Observación', TxtError)
      then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    end
    else
      DtmManifiesto.FDqryRemisionM.CancelUpdates;
  end;
       }
end;

procedure TFrmCrearRemision.MmObservacionOKeyPress(Sender: TObject;
  var Key: Char);
begin
{
  if fDmRemision.CdRemisionMPAR_NESTADO.AsFloat <> 81 then
    Abort;
  if (Key = #13) and (fDmRemision.CdRemisionM.State in [dsEdit, dsInsert]) then
  begin
    if MessageDlg('Desea guardar la observación de la Remisión? ',
      mtConfirmation, mbOKCancel, 0) = mrOk then
    begin
      if not GuardarCd(fDmRemision.CdRemisionM, 'Guardar Observación', TxtError)
      then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    end
    else
      fDmRemision.CdRemisionM.CancelUpdates;
  end;
  }
end;

end.
