unit uManifiesto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uExploracion, StdCtrls, Buttons, ExtCtrls, DBCtrls, Mask, ComCtrls,
  Grids, DB, DateUtils, GIFImg, Menus,ShellAPi, DBCGrids, Vcl.Imaging.pngimage;

const
  InputBoxMessage = WM_USER + 200;

type
  TfManifiesto = class(TfExploracion)
    GbCrearManifiesto: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    EdtManifiesto: TDBEdit;
    CbSucursal: TDBLookupComboBox;
    DtpFecha: TDateTimePicker;
    CbMensajero: TDBLookupComboBox;
    DsManifiestoD: TDataSource;
    DsManifiestoM: TDataSource;
    DsMensajeros: TDataSource;
    BtnAceptar: TBitBtn;
    EdtMAN_CNUMERO: TEdit;
    BtnBuscar: TBitBtn;
    LblManifiesto: TLabel;
    CbCodigoMensajero: TDBLookupComboBox;
    EdtGp: TEdit;
    Label2: TLabel;
    LblNroCitas: TLabel;
    BtnImprimirManifiesto: TBitBtn;
    GrdDManifiesto: TDBCtrlGrid;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    DBText6: TDBText;
    DBText7: TDBText;
    DBText8: TDBText;
    DBText9: TDBText;
    Label6: TLabel;
    BtnCerrarManifiesto: TBitBtn;
    BtnBuscarGp: TBitBtn;
    RgTipoMan: TDBRadioGroup;
    CbSedesCliente: TDBLookupComboBox;
    DsSucursal: TDataSource;
    LblTipoManifiesto: TLabel;
    PopUpM: TPopupMenu;
    Eliminar1: TMenuItem;
    ReImprimirGP1: TMenuItem;
    ReImprimirVentaContado1: TMenuItem;
    ReImprimirVCdesdeesteGP1: TMenuItem;
    RelacionarVentadeContado1: TMenuItem;
    btnIzq: TBitBtn;
    Image2: TImage;
    btnDer: TBitBtn;
    BitBtnRecrearMan: TBitBtn;
    edtSedesCliente: TEdit;
    gbTipoManifiesto: TGroupBox;
    cbTipoManifiesto: TDBLookupComboBox;
    Label7: TLabel;
    dsTipoManifiesto: TDataSource;
    cbReexpedicion: TDBComboBox;
    Label8: TLabel;
    btnAncAgregar: TBitBtn;
    btnAncEliminar: TBitBtn;
    btnAncCerrar: TBitBtn;
    function InsertarMaestroManifiesto(out p_TxtError: string): Boolean;
    function MaestroManifiesto(out p_TxtError: string): Boolean;
    procedure btnAncAgregarClick(Sender: TObject);
    procedure BtnAceptarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure EdtMAN_CNUMEROKeyPress(Sender: TObject; var Key: Char);
    procedure BtnBuscarClick(Sender: TObject);
    procedure BusquedaVisible(p_estado: Boolean);
    function BuscarManifiesto(p_man_cnumero: string; out p_TxtError: string): Boolean;
    function VisualizarDetalle(p_estado: Boolean; out p_TxtError: string): Boolean;
    procedure EdtGpExit(Sender: TObject);
    procedure EdtMAN_CNUMEROExit(Sender: TObject);
    procedure EdtGpKeyPress(Sender: TObject; var Key: Char);
    procedure ActualizarDatosPantalla;
    procedure DsManifiestoMDataChange(Sender: TObject; Field: TField);
    procedure BtnImprimirManifiestoClick(Sender: TObject);
    procedure btnAncEliminarClick(Sender: TObject);
    procedure BtnCerrarManifiestoClick(Sender: TObject);
    procedure ImprimirGPManifiesto(p_cit_ncodigo: double);
    procedure BtnBuscarGpClick(Sender: TObject);
    procedure RgTipoManChange(Sender: TObject);
    procedure ReImprimirGP1Click(Sender: TObject);
    procedure Eliminar1Click(Sender: TObject);
    function AnularGpManifiesto(p_man_ncodigo, p_ciu_ncodigo, p_cli_ncodigo, p_estado_cita: Double; p_pro_ccodigo, p_man_ctipo, p_gp, p_man_cnumero: string; p_cit_ncodigo: Double; p_EsHijo: Boolean; out p_TxtError: string): Boolean;
    procedure ReImprimirVentaContado1Click(Sender: TObject);
    procedure PopUpMPopup(Sender: TObject);
    procedure ReImprimirVCdesdeesteGP1Click(Sender: TObject);
    procedure BtnRelGPVCClick(Sender: TObject);
    procedure RelacionarVentadeContado1Click(Sender: TObject);
    function WinExecAndWait32(FileName: string; Visibility: integer): integer;
    procedure BitBtn1Click(Sender: TObject);
    function crearKml(p_man_ncodigo, p_ciu_ncodigo: Double; out p_TxtError: string): Boolean;
    procedure btnIzqClick(Sender: TObject);
    procedure btnDerClick(Sender: TObject);
    procedure InputBoxSetPasswordChar(var Msg: TMessage); message InputBoxMessage;
    procedure CbSucursalCloseUp(Sender: TObject);
    procedure DsCiudadesDataChange(Sender: TObject; Field: TField);
    procedure BitBtnRecrearManClick(Sender: TObject);
    procedure DsManifiestoDDataChange(Sender: TObject; Field: TField);
    procedure edtSedesClienteKeyPress(Sender: TObject; var Key: Char);
    procedure CbSedesClienteClick(Sender: TObject);
    procedure CbSedesClienteKeyPress(Sender: TObject; var Key: Char);
    procedure CbSedesClienteDropDown(Sender: TObject);
    procedure cbTipoManifiestoClick(Sender: TObject);
    procedure cbReexpedicionClick(Sender: TObject);
  private
    { Private declarations }
    TxtError: string;
    Cliente: double;
    procedure AnularManifiestoActual;
    procedure ValidaTipoEntrega(pCodProducto: string; pCodCliente, pCodProceso: Integer);
    function CargarParametrosManifiesto(out p_TxtError: string): Boolean;
  public

    { Public declarations }
  end;

var
  fManifiesto: TfManifiesto;

implementation

uses uVarSesion, UFunciones, UdmManifiesto;

{$R *.dfm}

function TfManifiesto.InsertarMaestroManifiesto(out p_TxtError: string): Boolean;
var
  codigo: Double;
  ciudad, numero, RequiereSede: string;
begin
{
  p_TxtError := '';
  Result := False;
  ciudad := '';
  numero := '';
  try
    p_TxtError := '';
    if fdmManifiesto.CdManifiestoMCIU_NCODIGO.IsNull then
    begin
      p_TxtError := 'Debe seleccionar la Ciudad';
      Abort;
    end;
    if fdmManifiesto.CdManifiestoMMAN_CMENSAJERO.Isnull then
    begin
      p_TxtError := 'Debe seleccionar el Mensajero';
      Abort;
    end;
    if fdmManifiesto.CdManifiestoMMAN_CTIPO.Isnull then
    begin
      p_TxtError := 'Debe seleccionar el Tipo de Manifiesto';
      Abort;
    end;
    if fdmAgendamiento.SckAgendamiento.AppServer.ManifiestoRequiereSede(fdmManifiesto.CdManifiestoMMAN_CTIPO.Value,RequiereSede) <> 0 then
    begin
      p_TxtError := fdmAgendamiento.SckAgendamiento.AppServer.TxtError;
      Abort;
    end;
    if RequiereSede = 'N' then
      fdmManifiesto.CdManifiestoMSED_NCODIGO.AsFloat := 0
    else
    begin
      if (fdmManifiesto.CdManifiestoMSED_NCODIGO.Isnull) or
        (fdmManifiesto.CdManifiestoMSED_NCODIGO.AsFloat = 0) then
      begin
        p_TxtError := 'Debe seleccionar la Sede que va a recibir la Devolución';
        Abort;
      end;
    end;
    if (fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString = 'E') or
      (fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString = 'C') or
      (fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString = 'R') then
    begin
      if DtpFecha.Date < DateOf(Fecha) then
      begin
        p_TxtError := 'No puede crear un Manifiesto con una fecha anterior a: ' + FormatDateTime('YYYY/MM/DD', Fecha);
        Abort;
      end;
    end;
    //Validar Si ya existe un manifiesto para el mensajero en la misma fecha y ciudad
    fdmManifiesto.CdBuscarManifiesto.Close;
    fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_MENSAJERO').Value := fdmManifiesto.CdManifiestoMMAN_CMENSAJERO.AsString;
    //fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_CIUDAD').Value := VarSesion.CiudadOrigen;
    fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_CIUDAD').Value := CbCiudad.KeyValue;
    fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_MAN_CTIPO').Value := fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString;
    fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_SED_NCODIGO').Value := fdmManifiesto.CdManifiestoMSED_NCODIGO.AsFloat;
    fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_FECHA').Value := FormatDateTime('DD/MM/YYYY', DtpFecha.Date);
    fdmManifiesto.CdBuscarManifiesto.Open;
    if not fdmManifiesto.CdBuscarManifiesto.IsEmpty then
    begin
      p_TxtError := 'Existe un manifiesto creado para esa fecha y mensajero. Por favor utilice el Manifiesto: ' + fdmManifiesto.CdBuscarManifiestoMAN_CNUMERO.AsString;
      Abort;
    end;
    //Insertar Registro
    fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat := CbCiudad.KeyValue;
    fdmManifiesto.CdManifiestoMMAN_FFECHA.AsDateTime := DtpFecha.Date;
    fdmManifiesto.CdManifiestoMMAN_CMENSAJERO.AsString := CbMensajero.KeyValue;
    fdmManifiesto.CdManifiestoMUSU_CMANIFIESTO.AsString := VarSesion.Usuario;
    // 41 - Estados Manifiesto:ABIERTO
    fdmManifiesto.CdManifiestoMPAR_NESTADO.AsFloat := 41;
    if not fdmAgendamiento.SckAgendamiento.AppServer.Consecutivo('MANIFIESTO', CbCiudad.KeyValue, CbCiudad.Text, codigo, TxtError) then
      Abort;
    fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat := codigo;
    ciudad := FloatToStr(CbCiudad.KeyValue);
    // garantizar 4 digitos
    while Length(ciudad) < 4 do
      ciudad := '0' + Ciudad;
    numero := fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsString;
    //garantizar 8 digitos
    while Length(numero) < 8 do
      numero := '0' + numero;
    fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString := ciudad + '-' + numero;
    if not GuardarCd(fdmManifiesto.CdManifiestoM, 'Guardar Encabezado del Manifiesto', TxtError) then
      Abort;
    if not CargarManifiesto(fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString, p_TxtError) then
      Abort;
    if not VisualizarDetalle(True, p_TxtError) then
      Abort;
    EdtGp.Visible := True;
    Label2.Visible := True;
    BtnBuscarGp.Visible := True;
    Result := True;
  except on E: Exception do
    begin
      if p_TxtError = '' then
        p_TxtError := E.Message;
      GuardarLogErrores(p_TxtError, p_TxTError, Self.Caption, False);
    end;
  end;
  }
end;

function TfManifiesto.VisualizarDetalle(p_estado: Boolean; out p_TxtError: string): Boolean;
begin
  Result := False;
  try
    CbMensajero.Enabled := not p_estado;
    CbCodigoMensajero.Enabled := not p_estado;
    BtnAceptar.Visible := not p_estado;
    CbSedesCliente.Enabled := not p_estado;
    edtSedesCliente.Enabled := not p_estado;
    RgTipoMan.Enabled := not p_estado;
    DtpFecha.Enabled := not p_estado;
    CbSucursal.Enabled := not p_estado;
    cbTipoManifiesto.Enabled := not p_estado;
    cbReexpedicion.Enabled := not p_estado;
    if DtpFecha.Enabled then
    begin
      if VarSesion.ManifiestosFuturos = 'N' then
        DtpFecha.Enabled := False;
    end;
    EdtGp.Visible := p_estado;
    Label2.Visible := p_estado;
    BtnBuscarGp.Visible := p_estado;
    GrdDManifiesto.Visible := p_estado;
    if p_estado then
    begin
    {
      edtSedesCliente.Text := fdmManifiesto.CdManifiestoM.FieldByName('SEDE_DEVOLUCION').Text;
      if not fdmManifiesto.CdManifiestoMMAN_FFECHA.IsNull then
        DtpFecha.Date := fdmManifiesto.CdManifiestoMMAN_FFECHA.AsDateTime;
      if not CargarDetalleManifiesto(fdmManifiesto.CdManifiestoD, fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat, fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat, p_TxtError) then
        Abort;
      if not CargarCitasDia(DtpFecha.Date, p_TxtError) then
        Abort;
        }
    end
    else
    begin
     // fdmManifiesto.CdManifiestoD.Close;
    end;
    Result := True;
  except on E: exception do
    begin
      if p_TxtError = '' then
        p_TxtError := 'Se generó Error al Visualizar detalle Manifiesto.';
      GuardarLogErrores(E.Message, p_TxTError, Self.Caption, False);
    end;
  end;
end;

procedure TfManifiesto.BtnCerrarManifiestoClick(Sender: TObject);
begin
{
  if fdmManifiesto.CdManifiestoD.IsEmpty then
    GuardarLogErrores('No puede cerrar el Manifiesto, No hay GPs asociados.', 'No puede cerrar el Manifiesto, No hay GPs asociados.', Self.Caption, True);
  if MessageDlg('Esta seguro de Cerrar el Manifiesto? ', mtConfirmation, mbOKCancel, 0) = mrOk then
  begin
    // 42 : Estados Manifiestos = Cerrado
    if not CambiarEstadoManifiesto(fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString, 42, TxtError) then
      GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    EdtMAN_CNUMERO.Text := fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString;
    EdtMAN_CNUMEROExit(nil);
  end;
  }
end;

procedure TfManifiesto.btnDerClick(Sender: TObject);
begin
  VarSesion.LadoImp := 'è';
end;

procedure TfManifiesto.BitBtn1Click(Sender: TObject);
begin
{
  if fdmManifiesto.CdManifiestoMMAN_NCODIGO.IsNull then
    GuardarLogErrores('No hay un Manifiesto Cargado, NO puede ver la Ubicación de la Rutas. ', 'No hay un Manifiesto Cargado, NO puede ver la Ubicación de la Rutas. ', Self.Caption, True);
  if not crearKml(fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat, fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat, TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
  ShellExecute(Handle, 'open', PChar('C:\Temp\Manifiesto' + fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString + '.Kml'), nil, nil, SW_SHOW);
  }
end;

procedure TfManifiesto.BitBtnRecrearManClick(Sender: TObject);
var
  ManifiestoViejo, ManifiestoNuevo: string;
  {EstadoViejo: Real;
  i: Integer;
  RegistroM: array of Variant;
  RegistroD: TStringList;
  CiuNCodigo: Real;
  ManFFecha: TDateTime;
  ManCMensajero: String;}
begin
  {

  if MessageDlg('Esta operación creará un nuevo Manifiesto Abierto.'#13#10'¿Desea Continuar?', mtConfirmation, mbOkCancel, 0) = mrOk then
  begin
    fdmManifiesto.CdManifiestoD.DisableControls;
    fdmManifiesto.CdManifiestoM.DisableControls;
    Screen.Cursor := crAppStart;

    try
      try
        if not fdmManifiesto.SckAgendamiento.AppServer.RecrearManifiesto(
          VarSesion.Usuario,
          fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat,
          fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat,
          ManifiestoNuevo, TxtError) then
        begin
          Abort;
        end;
        }
        {ManifiestoViejo := fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString;

        // COPIAR REGISTRO MAESTRO
        SetLength(RegistroM, fdmManifiesto.CdManifiestoM.FieldCount);
        for i := 0 to High(RegistroM) do
        begin
          RegistroM[i] := fdmManifiesto.CdManifiestoM.Fields[i].Value;
        end;

        // COPIAR REGISTROS DETALLE
        if not CargarDetalleManifiesto(fdmManifiesto.CdManifiestoD,fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat,fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat,TxtError) then
          Abort;

        fdmManifiesto.CdManifiestoD.First;
        while not fdmManifiesto.CdManifiestoD.Eof do
        begin
          RegistroD.Append(fdmManifiesto.CdManifiestoDGP.AsString);
          fdmManifiesto.CdManifiestoD.Next;
        end;

        // ANULAR VIEJO
        EstadoViejo := fdmManifiesto.CdManifiestoMPAR_NESTADO.AsFloat;
        AnularManifiestoActual;

        CiuNCodigo := fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat;
        ManFFecha := fdmManifiesto.CdManifiestoMMAN_FFECHA.AsDateTime;
        ManCMensajero := fdmManifiesto.CdManifiestoMMAN_CMENSAJERO.AsString;

        fdmManifiesto.CdBuscarManifiesto.Close;
        fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_MENSAJERO').Value := ManCMensajero;
        fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_CIUDAD').Value := CiuNCodigo;
        fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_MAN_CTIPO').Value := fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString;
        fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_SED_NCODIGO').Value := fdmManifiesto.CdManifiestoMSED_NCODIGO.AsFloat;
        fdmManifiesto.CdBuscarManifiesto.Params.ParamByName('P_FECHA').Value := FormatDateTime('DD/MM/YYYY',ManFFecha);
        fdmManifiesto.CdBuscarManifiesto.Open;
        i := fdmManifiesto.CdBuscarManifiesto.RecordCount;
        ManifiestoNuevo := fdmManifiesto.CdBuscarManifiestoMAN_CNUMERO.AsString;
        fdmManifiesto.CdBuscarManifiesto.Close;

        if i = 0 then
        begin
          // INSERT MAESTRO
          if not MaestroManifiesto(TxtError) then
            GuardarLogErrores(TxtError, TxtError, Self.Caption, True);

          // CAMPOS MAESTRO
          for I := 0 to fdmManifiesto.CdManifiestoM.FieldCount - 1 do
          begin
            if (RegistroM[i] = Null) then
            begin
              Continue;
            end;

            fdmManifiesto.CdManifiestoM.Fields[i].Value := RegistroM[i];
          end;

          // GUARDAR MAESTRO
          CbCiudad.KeyValue := CiuNCodigo;
          DtpFecha.Date := ManFFecha;
          CbMensajero.KeyValue := ManCMensajero;

          if not InsertarMaestroManifiesto(TxtError) then
            GuardarLogErrores(TxtError, TxtError, Self.Caption, True);

          ManifiestoNuevo := fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString;
        end;

        try
          // INSERT DETALLE
          if not BuscarManifiesto(ManifiestoNuevo, TxtError) then
            GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
          for i := 0 to RegistroD.Count - 1 do
          begin
            EdtGp.Text := RegistroD.Strings[i];
            EdtGpExit(nil);
          end;
        except
          // CAMBIAR DE ESTADO VIEJO A ANTERIOR
          if not CambiarEstadoManifiesto(ManifiestoViejo, EstadoViejo, TxtError) then
            GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
          raise;
        end;

        // DEJAR NUMERO DE NUEVO EN VIEJO
        if not BuscarManifiesto(ManifiestoViejo, TxtError) then
          GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
        fdmManifiesto.CdManifiestoM.Edit;
        fdmManifiesto.CdManifiestoMMAN_CNUEVO.AsString := ManifiestoNuevo;
        if not GuardarCd(fdmManifiesto.CdManifiestoM, 'Guardar Manifiesto Recreado', TxtError) then
          Abort;}

        // MOSTRAR NUEVO
        {
        //activar
        if not BuscarManifiesto(ManifiestoNuevo, TxtError) then
          GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
        if not VisualizarDetalle(True, TxtError) then
          Abort;

        MessageDlg('Se creó el Manifiesto ' + ManifiestoNuevo + ' exitosamente.', mtInformation, [mbOK], 0);
      except
        on E: Exception do
        begin
          EdtMAN_CNUMERO.Text := ManifiestoViejo;
          EdtMAN_CNUMEROExit(nil);

          if Length(TxtError) = 0 then
            TxtError := 'Se generó Error al Recrear el Manifiesto.' + #13#10 + E.Message;
          GuardarLogErrores(E.Message, TxTError, Self.Caption, True);
        end;
      end;
    finally
      fdmManifiesto.CdManifiestoM.EnableControls;
      fdmManifiesto.CdManifiestoD.EnableControls;
      Screen.Cursor := crDefault;
    end;
  end;
}
end;

procedure TfManifiesto.BtnAceptarClick(Sender: TObject);
begin
  if not InsertarMaestroManifiesto(TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
  EdtGp.Text := '';
  EdtGp.SetFocus;
end;

procedure TfManifiesto.cbTipoManifiestoClick(Sender: TObject);
begin

  if cbTipoManifiesto.ListSource.DataSet.FieldByName(cbTipoManifiesto.KeyField).Value = 1 then
  begin
    CbSedesCliente.Visible := False;
    edtSedesCliente.Visible := False;
  end;
   {
  if (cbTipoManifiesto.ListSource.DataSet.FieldByName(cbTipoManifiesto.KeyField).Value = 'D') or
    (cbTipoManifiesto.ListSource.DataSet.FieldByName(cbTipoManifiesto.KeyField).Value = 'C') then
  begin
    CbSedesCliente.Visible := True;
    edtSedesCliente.Visible := True;
  end;
  if cbTipoManifiesto.ListSource.DataSet.FieldByName(cbTipoManifiesto.KeyField).Value = 'X' then
  begin
    CbSedesCliente.Visible := False;
    edtSedesCliente.Visible := False;
  end;
  if cbTipoManifiesto.ListSource.DataSet.FieldByName(cbTipoManifiesto.KeyField).Value = 'P' then //Tipo Pendiente por reutilizar
  begin
    CbSedesCliente.Visible := False;
    edtSedesCliente.Visible := False;
  end;
  }
end;

function TfManifiesto.crearKml(p_man_ncodigo, p_ciu_ncodigo: Double; out p_TxtError: string): Boolean;
var
  f: TextFile;
//  txt: String;
begin
  Result:=True;
end;

procedure TfManifiesto.BusquedaVisible(p_estado: Boolean);
begin
  LblManifiesto.Visible := p_estado;
  EdtMAN_CNUMERO.Visible := p_estado;
  EdtMAN_CNUMERO.Text := '';
  GbCrearManifiesto.Visible := not (p_estado);
end;

procedure TfManifiesto.CbSucursalCloseUp(Sender: TObject);
begin
  if CbSucursal.KeyValue <> Null then
  begin
    DtmManifiesto.FDQryMensajero.Close;
    DtmManifiesto.FDQryMensajero.Params.ParamByName('sedncodigo').Value := VarSesion.SedeOrigen;
    DtmManifiesto.FDQryMensajero.Open;
  end;
end;

procedure TfManifiesto.cbReexpedicionClick(Sender: TObject);
begin
{
  if (CbCiudad.KeyValue <> Null) and
    (cbReexpedicion.ItemIndex <> -1) then
  begin
    fdmManifiesto.CdMensajeros.Close;
    fdmManifiesto.CdMensajeros.Params.ParamByName('CIU_NCODIGO').AsFloat := CbCiudad.KeyValue;
    fdmManifiesto.CdMensajeros.Params.ParamByName('MAN_CREEXPEDICION').AsString := cbReexpedicion.Items[cbReexpedicion.ItemIndex];
    fdmManifiesto.CdMensajeros.Open;
    if fdmManifiesto.CdMensajeros.IsEmpty then
    begin
      fdmManifiesto.CdManifiestoM.FieldByName('MAN_CMENSAJERO').Value := Null;
      MessageDlg('No se Encontró Ningún Mensajero Asociado al Tipo de Manifiesto Seleccionado en la Ciudad [' + CbCiudad.Text + '] (Reexpedición: ' + cbReexpedicion.Items[cbReexpedicion.ItemIndex] + ')',mtError,[mbOK],0);
    end;
  end;
  }
end;

procedure TfManifiesto.CbSedesClienteClick(Sender: TObject);
begin
  //edtSedesCliente.Text := fdmManifiesto.CdSedes.FieldByName('sede').Text;
end;

procedure TfManifiesto.CbSedesClienteDropDown(Sender: TObject);
var
  I, ancho : Integer;
begin
{
  fdmManifiesto.CdSedes.DisableControls;
  fdmManifiesto.CdSedes.First;
  for I := 0 to fdmManifiesto.CdSedes.RecordCount - 1 do
  begin
     ancho := TComboBox(CbSedesCliente).Canvas.TextWidth(fdmManifiesto.CdSedes.FieldByName(CbSedesCliente.ListField).Text);
    if CbSedesCliente.DropDownWidth < ancho then
      CbSedesCliente.DropDownWidth := ancho + 50;
    fdmManifiesto.CdSedes.Next;
  end;
  fdmManifiesto.CdSedes.First;
  fdmManifiesto.CdSedes.EnableControls;
  }
end;

procedure TfManifiesto.CbSedesClienteKeyPress(Sender: TObject; var Key: Char);
begin
  //edtSedesCliente.Text := fdmManifiesto.CdSedes.FieldByName('sede').Text;
end;

function TfManifiesto.MaestroManifiesto(out p_TxtError: string): Boolean;
begin

  Result := False;
  p_TxtError := '';

  try
    BusquedaVisible(False);
    if not VisualizarDetalle(False, p_TxtError) then
      Abort;
    GbCrearManifiesto.Visible := True;

    DtmManifiesto.FDQryMensajero.Close;
    DtmManifiesto.FDQryMensajero.Open;

    DtmManifiesto.FDQryManifiestoM.Open;
    DtmManifiesto.FDQryManifiestoM.Insert;

    CbSucursal.KeyValue := Null;
   //DtmManifiesto.FDQrySucursalsed_ncodigo.AsFloat := VarSesion.SedeOrigen;
    cbReexpedicion.ItemIndex := 1;
    cbReexpedicionClick(nil);

    //permite crear el manifiesto para el mismo dia si es antes de las 7pm
    {
    if HourOf(Fecha) > 18 then
      DtpFecha.Date := IncDay(Fecha)
    else
      DtpFecha.Date := Fecha;
    }
    Result := True;
  except on E: exception do
    begin
      if p_TxtError = '' then
        p_TxtError := 'Se generó Error al Insertar el Maestro del Manifiesto.';
      GuardarLogErrores(E.Message, p_TxTError, Self.Caption, False);
    end;
  end;
end;

procedure TfManifiesto.PopUpMPopup(Sender: TObject);
begin
{
  ReImprimirVentaContado1.Enabled := (fdmManifiesto.CdManifiestoDCLI_NCODIGO.Value = 999);
  Eliminar1.Enabled := (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString = 'ABIERTO');
  }
end;

procedure TfManifiesto.ReImprimirGP1Click(Sender: TObject);
begin
  {
  try
    if not fdmManifiesto.CdManifiestoDCIT_NCODIGO.IsNull then
      ImprimirGPManifiesto(fdmManifiesto.CdManifiestoDCIT_NCODIGO.Value);
  except on E: Exception do
      GuardarLogErrores(e.Message, 'Se Generó Error al ReImprimir GP', Self.Caption, True);
  end;
  }
end;

procedure TfManifiesto.ReImprimirVCdesdeesteGP1Click(Sender: TObject);
var
  ImpCiudad: string;
begin
{
  try
    while not fdmManifiesto.CdManifiestoD.Eof do
    begin
      fdmManifiesto.SysManifiesto.SystemSetups := [];
      with fdmManifiesto.PrjManifiesto do
      begin
        //ProjectFile := 'C:\Orion 2008\reportes\Stick Venta Contado.rav';
        ProjectFile := '\\' + VarSesion.Host + '\reportes\Stick Venta Contado.rav';
        Open;
        ImpCiudad := fdmManifiesto.CdManifiestoD.FieldByName('CIU_CNOMBRE').AsString;
        SetParam('Ciudad', ImpCiudad);
        SetParam('Destinatario', fdmManifiesto.CdManifiestoD.FieldByName('PRO_CNOMBRE_COMPLETO').AsString);
        SetParam('Identificacion', fdmManifiesto.CdManifiestoD.FieldByName('PRO_CIDENTIFICACION').AsString);
        //SetParam('Proceso', CadenaCeros(dmVerificacion.cdsRptGuiaP.FieldByName('PRC_NCODIGO').AsString, 2) + ' - ' + dmVerificacion.cdsRptGuiaP.FieldByName('PRC_CDESCRIPCION').AsString);
        //SetParam('Cliente', CadenaCeros(dmVerificacion.cdsRptGuiaP.FieldByName('CLI_NCODIGO').AsString, 4) + ' - ' + dmVerificacion.cdsRptGuiaP.FieldByName('CLI_CRAZON_SOCIAL').AsString);
        SetParam('Direccion', fdmManifiesto.CdManifiestoD.FieldByName('DIRECCION').AsString);
        SetParam('Telefono', fdmManifiesto.CdManifiestoD.FieldByName('PRT_CTELEFONO').AsString);
        Execute;
        Close;
      end;
      fdmManifiesto.CdManifiestoD.Next;

    end;
  except on E: Exception do
      GuardarLogErrores(E.Message, E.Message, Self.Caption, True);
  end;
  }
end;

procedure TfManifiesto.ReImprimirVentaContado1Click(Sender: TObject);
var
  ImpCiudad: string;
begin
{
  try
    fdmManifiesto.SysManifiesto.SystemSetups := [ssAllowSetup, ssAllowCopies, ssAllowCollate, ssAllowDuplex, ssAllowDestPreview, ssAllowDestPrinter, ssAllowDestFile, ssAllowPrinterSetup, ssAllowPreviewSetup];
    with fdmManifiesto.PrjManifiesto do
    begin
      //ProjectFile := 'C:\Orion 2008\reportes\Stick Venta Contado.rav';
      ProjectFile := '\\' + VarSesion.Host + '\reportes\Stick Venta Contado.rav';
      Open;
      ImpCiudad := fdmManifiesto.CdManifiestoD.FieldByName('CIU_CNOMBRE').AsString;
      SetParam('Ciudad', ImpCiudad);
      SetParam('Destinatario', fdmManifiesto.CdManifiestoD.FieldByName('PRO_CNOMBRE_COMPLETO').AsString);
      SetParam('Identificacion', fdmManifiesto.CdManifiestoD.FieldByName('PRO_CIDENTIFICACION').AsString);
      //SetParam('Proceso', CadenaCeros(dmVerificacion.cdsRptGuiaP.FieldByName('PRC_NCODIGO').AsString, 2) + ' - ' + dmVerificacion.cdsRptGuiaP.FieldByName('PRC_CDESCRIPCION').AsString);
      //SetParam('Cliente', CadenaCeros(dmVerificacion.cdsRptGuiaP.FieldByName('CLI_NCODIGO').AsString, 4) + ' - ' + dmVerificacion.cdsRptGuiaP.FieldByName('CLI_CRAZON_SOCIAL').AsString);
      SetParam('Direccion', fdmManifiesto.CdManifiestoD.FieldByName('DIRECCION').AsString);
      SetParam('Telefono', fdmManifiesto.CdManifiestoD.FieldByName('PRT_CTELEFONO').AsString);
      Execute;
      Close;
    end;
  except on E: Exception do
      GuardarLogErrores(E.Message, 'Se Generó Error al Generar Reporte de Venta de Contado', Self.Caption, True);
  end;
  }
end;

procedure TfManifiesto.RelacionarVentadeContado1Click(Sender: TObject);
begin
{
  VarSesion.GuiaProducto := fdmManifiesto.CdManifiestoDGP.Value;
  Application.CreateForm(TfRelGPVentaContado, fRelGPVentaContado);
  MostrarVentana(fRelGPVentaContado);
  }
end;

procedure TfManifiesto.RgTipoManChange(Sender: TObject);
begin
  if RgTipoMan.Value = 'E' then
  begin
    CbSedesCliente.Visible := False;
    edtSedesCliente.Visible := False;
  end;
  if (RgTipoMan.Value = 'D') or
    (RgTipoMan.Value = 'C') then
  begin
    CbSedesCliente.Visible := True;
    edtSedesCliente.Visible := True;
  end;
  if RgTipoMan.Value = 'X' then
  begin
    CbSedesCliente.Visible := False;
    edtSedesCliente.Visible := False;
  end;
  if RgTipoMan.Value = 'P' then //Tipo Pendiente por reutilizar
  begin
    CbSedesCliente.Visible := False;
    edtSedesCliente.Visible := False;
  end;
end;

procedure TfManifiesto.btnAncAgregarClick(Sender: TObject);
begin
  if not MaestroManifiesto(TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
  {LblNroCitas.Caption := 'Citas Asignadas al Manifiesto: 0';}
end;

procedure TfManifiesto.btnAncEliminarClick(Sender: TObject);
begin
  {
  if not (fdmManifiesto.CdManifiestoMMAN_CNUMERO.IsNull) and
    not (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString = 'ANULADO') then
  begin
    if (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString <> 'ABIERTO') and
      (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString <> 'CERRADO') then
      GuardarLogErrores('No puede Anular el Manifiesto porque esta en estado [' + fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString + ']', 'No puede Anular el Manifiesto porque esta en estado [' + fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString + ']', Self.Caption, True);
    if MessageDlg('Esta seguro de Anular el Manifiesto? ', mtConfirmation, mbOKCancel, 0) = mrOk then
    begin
      AnularManifiestoActual;
    end;
  end;
  }
end;

procedure TfManifiesto.DsCiudadesDataChange(Sender: TObject; Field: TField);
begin
  if (CbSucursal.KeyValue <> Null) then
  begin
    DtmManifiesto.FDQryMensajero.Close;
    DtmManifiesto.FDQryMensajero.Params.ParamByName('sedncodigo').AsFloat := CbSucursal.KeyValue;
    DtmManifiesto.FDQryMensajero.Open;
  end;
end;

procedure TfManifiesto.DsManifiestoDDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  // LblNroCitas.Caption := 'Citas Asignadas al Manifiesto: ' + IntToStr(fdmManifiesto.CdManifiestoD.RecordCount);
end;

procedure TfManifiesto.DsManifiestoMDataChange(Sender: TObject; Field: TField);
begin
{
  if (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString = 'ABIERTO') then
  begin
    BtnCerrarManifiesto.Visible := True;
  end
  else
  begin
    BtnCerrarManifiesto.Visible := False;
  end;

  if (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString = 'CERRADO') then //!
  begin
    BitBtnRecrearMan.Enabled := True;
  end
  else
  begin
    BitBtnRecrearMan.Enabled := False;
  end;
  }
end;

procedure TfManifiesto.BtnBuscarClick(Sender: TObject);
begin
  BusquedaVisible(True);
  EdtMAN_CNUMERO.SetFocus;
end;

procedure TfManifiesto.BtnBuscarGpClick(Sender: TObject);
begin
  EdtGpExit(nil);
end;

procedure TfManifiesto.BtnImprimirManifiestoClick(Sender: TObject);
//var
//  CiuNCodigo, ManNCodigo: Double;
begin
  TxtError := '';

  try
  {
    if (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString <> 'CERRADO') and
      (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString <> 'PRE-LEGALIZADO') and
      (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString <> 'LEGALIZADO') and
      (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString <> 'ANULADO') then
    begin
      GuardarLogErrores('No puede Imprimir el Manifiesto porque NO esta Cerrado', 'No puede Imprimir el Manifiesto porque NO esta Cerrado', Self.Caption, True);
    end;
    ImprimirManifiesto(VarSesion.Usuario,fdmManifiesto.CdManifiestoM.FieldByName('MAN_CNUMERO').Text,fdmManifiesto.CdManifiestoM.FieldByName('MAN_CTIPO').Text);
     }

{    CiuNCodigo := fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat;
    ManNCodigo := fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat;

    fdmManifiesto.SysManifiesto.SystemSetups := [ssAllowSetup, ssAllowCopies, ssAllowCollate, ssAllowDuplex, ssAllowDestPreview, ssAllowDestPrinter, ssAllowDestFile, ssAllowPrinterSetup, ssAllowPreviewSetup];
    fdmManifiesto.CdManifiestoD.Last;
    fdmManifiesto.CdManifiestoD.First;
    fdmManifiesto.CdItmLeg.Close;
    fdmManifiesto.CdItmLeg.Params.ParamByName('P_CIU_NCODIGO').AsFloat := CiuNCodigo;
    fdmManifiesto.CdItmLeg.Params.ParamByName('P_MAN_NCODIGO').AsFloat := ManNCodigo;
    fdmManifiesto.CdItmLeg.Params.ParamByName('P_PCL_CVALOR').AsString := fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString;
    fdmManifiesto.CdItmLeg.Open;
    if fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString = 'E' then
    begin
      fdmManifiesto.CdDocumentos.Close;
      fdmManifiesto.CdDocumentos.Params.ParamByName('P_MAN_NCODIGO1').AsFloat := ManNCodigo;
      fdmManifiesto.CdDocumentos.Params.ParamByName('P_CIU_NCODIGO1').AsFloat := CiuNCodigo;
      fdmManifiesto.CdDocumentos.Params.ParamByName('P_MAN_NCODIGO2').AsFloat := ManNCodigo;
      fdmManifiesto.CdDocumentos.Params.ParamByName('P_CIU_NCODIGO2').AsFloat := CiuNCodigo;
      fdmManifiesto.CdDocumentos.Open;

      fdmManifiesto.CdTercerosM.Close;
      fdmManifiesto.CdTercerosM.Params.ParamByName('P_MAN_NCODIGO').AsFloat := ManNCodigo;
      fdmManifiesto.CdTercerosM.Params.ParamByName('P_CIU_NCODIGO').AsFloat := CiuNCodigo;
      fdmManifiesto.CdTercerosM.Open;
    end;
    with fdmManifiesto.PrjManifiesto do
    begin
      //ProjectFile := 'C:\Orion 2008\reportes\Manifiesto.rav';
//      ProjectFile := '\\' + VarSesion.Host + '\reportes\' + plantilla;
      Open;
      SetParam('CANTIDAD', FloatToStr(fdmManifiesto.CdManifiestoD.RecordCount));
      SetParam('CANTIDAD_TAG', '0');
      SetParam('USUARIO', VarSesion.NombreUsuario);
      if fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString = 'P' then
      begin
        SetParam('DEVOLUCION', 'MANIFIESTO PENDIENTES POR REUTILIZAR');
      end
      else if fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString = 'C' then
      begin
        SetParam('DEVOLUCION', 'MANIFIESTO RADICACION: ' + edtSedesCliente.Text);
      end
      else
        if fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString = 'D' then
        begin
          SetParam('DEVOLUCION', 'MANIFIESTO DEVOLUCIÓN: ' + edtSedesCliente.Text);
        end
        else if fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString = 'C' then
        begin
          SetParam('DEVOLUCION', 'MANIFIESTO RADICACION: ' + edtSedesCliente.Text);
        end
        else
        begin
          SetParam('DEVOLUCION', '');
        end;
      Execute;
    end;
    fdmManifiesto.CdTercerosM.Close;
    fdmManifiesto.CdDocumentos.Close;
    fdmManifiesto.CdItmLeg.Close;}
  except
    on E:Exception do
    begin
      if TxtError = '' then
        TxtError := E.Message;
      GuardarLogErrores(TxtError,TxtError,Self.Caption,True);
    end;
  end;
end;

procedure TfManifiesto.btnIzqClick(Sender: TObject);
begin
  VarSesion.LadoImp := 'ç';
end;

procedure TfManifiesto.BtnRelGPVCClick(Sender: TObject);
begin
{
  Application.CreateForm(TfRelGPVentaContado, fRelGPVentaContado);
  MostrarVentana(fRelGPVentaContado);
  }
end;

procedure TfManifiesto.ImprimirGPManifiesto(p_cit_ncodigo: double);
begin
{
  try
    // Imprimir GP de Manifiesto
    if VarSesion.LadoImp = '' then
    begin
      TxtError := 'Debe seleccionar un lado de impresión antes de iniciar sesión';
      Abort;
    end;
    fdmManifiesto.CdRptGPManf.Close;
    fdmManifiesto.CdRptGPManf.Params.ParamByName('CIT_NCODIGO').Value := p_cit_ncodigo;
    fdmManifiesto.CdRptGPManf.Open;
    fdmManifiesto.CdRptGPManf.Last;
    fdmManifiesto.CdRptGPManf.First;
    //ShowMessage(IntToStr(fdmManifiesto.CdRptGPManf.RecordCount));
    with fdmManifiesto.PrjGPManf do
    begin
      //ProjectFile := 'C:\Orion 2008\reportes\Stick Manifiesto 1 Columna Small.rav';
      ProjectFile := '\\' + VarSesion.Host + '\reportes\Stick Manifiesto 1 Columna Small.rav';
      if fdmManifiesto.CdRptGPManf.FieldByName('CIT_CTERCERO_ENTREGA').AsString = 'N' then
      begin
        SetParam('TERCERO', 'XXXXXXX - NO APLICA');
      end
      else
      begin
        SetParam('TERCERO', fdmManifiesto.CdRptGPManf.FieldByName('CIT_CTERCERO_CEDULA').AsString + ' - ' + fdmManifiesto.CdRptGPManf.FieldByName('CIT_CTERCERO_NOMBRE').AsString);
      end;
      if VarSesion.LadoImp = 'è' then
        SetParam('LadoDer', VarSesion.LadoImp);
      //SetParam('LadoIzq', VarSesion.LadoImp);
      if VarSesion.LadoImp = 'ç' then
        SetParam('LadoIzq', VarSesion.LadoImp);
      //SetParam('LadoDer', VarSesion.LadoImp);
      Open;
      Execute;
      Close;
    end;
  except on E: Exception do
      GuardarLogErrores(E.Message, 'Se Generó Error al Imprimir GP del Manifiesto.', Self.Caption, True);
  end;
  }
end;

procedure TfManifiesto.EdtGpExit(Sender: TObject);
var
  codCliente, codProceso: Double;
  prodCodigo: string;
begin
{
  fdmManifiesto.CdManifiestoD.DisableControls;
  try
    if Length(VarSesion.LadoImp) = 0 then
    begin
      TxtError := 'Debe seleccionar un lado de impresión antes de iniciar sesión';
      GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    end;
    if Length(EdtGp.Text) > 0 then
    begin
      if not (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString = 'ABIERTO') and
        (Length(fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString) > 0) then
      begin
        EdtGp.Clear;
        GuardarLogErrores('El Manifiesto esta "' + UpperCase(fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString) + '", NO puede adicionar Citas', 'El Manifiesto esta "' + UpperCase(fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString) + '", NO puede adicionar Citas', Self.Caption, True);
      end;

      // Obtener informacion de producto
      if not LeerGP(EdtGp.Text, codCliente, prodCodigo, codProceso, TxtError) then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);

      // Acuerdo de Servicio
      fdmManifiesto.cdsAcuerdoServicio.Close;
      fdmManifiesto.cdsAcuerdoServicio.Params.ParamByName('CLI_NCODIGO').Value := codCliente;
      fdmManifiesto.cdsAcuerdoServicio.Params.ParamByName('PRC_NCODIGO').Value := codProceso;
      fdmManifiesto.cdsAcuerdoServicio.Open;
      if fdmManifiesto.cdsAcuerdoServicio.IsEmpty then
      begin
        TxtError := 'Acuerdo de Servicio no Encontrado para el Producto [' + EdtGp.Text + ']. Contacte con el Administrador del Sistema';
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
      end;

      if (fdmManifiesto.cdsAcuerdoServicio.FieldByName('ACS_CVAL_TIPO_ENTREGA').Text = 'S') and
        ((fdmManifiesto.CdManifiestoM.FieldByName('MAN_CTIPO').Text = 'E')) then
      begin
        ValidaTipoEntrega(EdtGp.Text,Trunc(codCliente),Trunc(codProceso));
      end;

      if not fdmAgendamiento.SckAgendamiento.AppServer.InsertarManifiestoDetalle(VarSesion.Usuario,
        fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat, fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat, EdtGp.Text,
        VarSesion.EstadoCita, TxtError) then
      begin
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
      end;

      if not CargarDetalleManifiesto(fdmManifiesto.CdManifiestoD, fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat, fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat, TxtError) then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
      ActualizarDatosPantalla;
      EdtGp.Clear;
      EdtGp.SetFocus;
    end;
  finally
    fdmManifiesto.CdManifiestoD.EnableControls;
  end;
  }
end;

procedure TfManifiesto.EdtGpKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    EdtGpExit(nil);
end;

procedure TfManifiesto.EdtMAN_CNUMEROExit(Sender: TObject);
begin
  if Length(EdtMAN_CNUMERO.Text) > 0 then
  begin
    if not BuscarManifiesto(EdtMAN_CNUMERO.Text, TxtError) then
      GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    ActualizarDatosPantalla;
  end;
end;

procedure TfManifiesto.EdtMAN_CNUMEROKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    EdtMAN_CNUMEROExit(nil)
  else if Key <> '-' then
    PermitirSoloNumeros(Key);
end;

procedure TfManifiesto.edtSedesClienteKeyPress(Sender: TObject; var Key: Char);
begin
{
  if Key = #13 then
  begin
    try
      fdmManifiesto.CdSedes.Close;
      fdmManifiesto.CdSedes.Params.ParamByName('p_parametro1').Text := edtSedesCliente.Text;
      fdmManifiesto.CdSedes.Params.ParamByName('p_parametro2').Text := edtSedesCliente.Text;
      fdmManifiesto.CdSedes.Open;

      CbSedesCliente.SetFocus;
      CbSedesCliente.DropDown;
    except
      on E: Exception do
      begin
        ShowMessage(E.Message);
      end;
    end;
  end;
  }
end;

function TfManifiesto.AnularGpManifiesto(p_man_ncodigo, p_ciu_ncodigo, p_cli_ncodigo, p_estado_cita: Double; p_pro_ccodigo, p_man_ctipo, p_gp, p_man_cnumero: string; p_cit_ncodigo: Double; p_EsHijo: Boolean; out p_TxtError: string): Boolean;
begin
{
  Result := False;
  p_TxtError := '';
  try
    if not fdmManifiesto.SckAgendamiento.AppServer.AnularGpManifiesto(VarSesion.Usuario,
      p_man_ncodigo, p_ciu_ncodigo, p_cli_ncodigo, p_estado_cita, p_pro_ccodigo, p_man_ctipo,
      p_gp, p_man_cnumero, p_cit_ncodigo, p_EsHijo, TxtError) then
    begin
      Abort;
    end;
    Result := True;
  except on E: Exception do
    begin
      if p_TxtError = '' then
        p_TxtError := 'Se generó Error al Anular GP del Manifiesto';
      GuardarLogErrores(E.Message, p_TxTError, Self.Caption, True);
    end;
  end;
  }
end;

procedure TfManifiesto.AnularManifiestoActual;
begin
{
  fdmManifiesto.CdManifiestoD.DisableControls;
  try
    fdmManifiesto.CdManifiestoD.First;
    while not fdmManifiesto.CdManifiestoD.Eof do
    begin
      if not AnularGpManifiesto(fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat, fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat, fdmManifiesto.CdManifiestoDCLI_NCODIGO.AsFloat, 23, fdmManifiesto.CdManifiestoDPRO_CCODIGO.AsString, fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString, fdmManifiesto.CdManifiestoDGP.AsString, fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString, fdmManifiesto.CdManifiestoDCIT_NCODIGO.AsFloat, True, TxtError) then
        Abort;
      fdmManifiesto.CdManifiestoD.Next;
    end;
    if not CambiarEstadoManifiesto(fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString, 58, TxtError) then
      GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    EdtMAN_CNUMERO.Text := fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString;
    EdtMAN_CNUMEROExit(nil);
  finally
    fdmManifiesto.CdManifiestoD.EnableControls;
  end;
  }
end;

procedure TfManifiesto.Eliminar1Click(Sender: TObject);
begin
{
  TxtError := '';
  if not fdmManifiesto.CdManifiestoDGP.IsNull then
  begin
    if (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString = 'ABIERTO') or
      (fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString = 'CERRADO') then
    begin
      if FormatDateTime('YYYY/MM/DD', fdmManifiesto.CdManifiestoMMAN_FFECHA.AsDateTime) < FormatDateTime('YYYY/MM/DD', fecha) then
        GuardarLogErrores('No puede Eliminar GPs de un Manifiesto de días Anteriores.', 'No puede Eliminar GPs de un Manifiesto de días Anteriores.', Self.Caption, True);
      if fdmManifiesto.CdManifiestoD.FieldByName('PRO_CCODIGO').Text <> fdmManifiesto.CdManifiestoD.FieldByName('GP_PADRE').Text then
      begin
        MessageDlg('El Producto [' + fdmManifiesto.CdManifiestoD.FieldByName('PRO_CCODIGO').Text + '] No es un GP Padre. Si lo Desea Debe Eliminar el [' + fdmManifiesto.CdManifiestoD.FieldByName('GP_PADRE').Text + '].',
          mtError, [mbOK], 0);
        Abort;
      end;
      if MessageDlg('Esta seguro de Eliminar el [' + fdmManifiesto.CdManifiestoDGP.AsString + '] del Manifiesto? Despues NO lo podrá adicionar en este Manifiesto. ', mtConfirmation, mbOKCancel, 0) = mrOk then
      begin
        try
          if not AnularGpManifiesto(fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat, fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat, fdmManifiesto.CdManifiestoDCLI_NCODIGO.AsFloat, 23, fdmManifiesto.CdManifiestoDPRO_CCODIGO.AsString, fdmManifiesto.CdManifiestoMMAN_CTIPO.AsString, fdmManifiesto.CdManifiestoDGP.AsString, fdmManifiesto.CdManifiestoMMAN_CNUMERO.AsString, fdmManifiesto.CdManifiestoDCIT_NCODIGO.AsFloat, False, TxtError) then
            Abort;
          if not CargarDetalleManifiesto(fdmManifiesto.CdManifiestoD, fdmManifiesto.CdManifiestoMMAN_NCODIGO.AsFloat, fdmManifiesto.CdManifiestoMCIU_NCODIGO.AsFloat, TxtError) then
            Abort;
          ActualizarDatosPantalla;
        except on E: Exception do
          begin
            if TxtError = '' then
              TxtError := 'Se Generó Error al Eliminar GP del Manifiesto.';
            GuardarLogErrores(E.Message, TxTError, Self.Caption, True);
          end;
        end;
      end;
    end
    else
      MessageDlg('No puede Eliminar GPs del Manifiesto porque esta en estado [' + fdmManifiesto.CdManifiestoMPAR_CVALOR.AsString + ']',
        mtError, [mbOK], 0);
  end;
  }
end;


function TfManifiesto.CargarParametrosManifiesto(out p_TxtError: string): Boolean;
begin
  Result := False;
  p_TxtError := '';
  try
   if DtmManifiesto = nil then
    DtmManifiesto := TDtmManifiesto.Create(nil);

    DtmManifiesto.FDQrySucursal.Close;
    DtmManifiesto.FDQrySucursal.Params.ParamByName('P_USU_CCODIGO').AsString := VarSesion.Usuario;
    DtmManifiesto.FDQrySucursal.Open;

    Result := True;
  except on E: Exception do
    begin
      if p_TxtError = '' then
      begin
        p_TxtError := E.Message;
        p_TxtError := 'Se generó Error al Cargar Parametros del Manifiesto';
      end;
      GuardarLogErrores(E.Message, p_TxtError, 'uFunciones CargarParametrosManifiesto', False);
    end;
  end;
end;

procedure TfManifiesto.FormCreate(Sender: TObject);
begin
  VarSesion.LadoImp := '';
  VarSesion.LadoImp := 'è';
  //Crear datamodulo si es necesario
  if DtmManifiesto = nil then
    DtmManifiesto := TDtmManifiesto.Create(nil);

  DtpFecha.Date := Now;

  CbCodigoMensajero.KeyValue := Null;
  CbMensajero.KeyValue := Null;

  Cliente := 0;

  DtmManifiesto.FDQryTipoManifiesto.Close;
  DtmManifiesto.FDQryTipoManifiesto.Open;


  if not CargarParametrosManifiesto(TxtError) then
    GuardarLogErrores(TxtError, TxtError, Self.Caption, True);

end;

function TfManifiesto.BuscarManifiesto(p_man_cnumero: string; out p_TxtError: string): Boolean;
begin
{
  Result := False;
  try
    if not CargarManifiesto(p_man_cnumero, p_TxtError) then
      Abort
    else
    begin
      if fdmManifiesto.CdManifiestoM.FieldByName('MAN_CREEXPEDICION').Value = 'S' then
        cbReexpedicion.ItemIndex := 0
      else
        cbReexpedicion.ItemIndex := 1;
      BusquedaVisible(False);
      if not VisualizarDetalle(True, p_TxtError) then
        Abort;
    end;
    cbReexpedicionClick(nil);
    Result := True;
  except on E: Exception do
    begin
      if p_TxtError = '' then
        p_TxtError := 'Se generó Error al Buscar Manifiesto';
      GuardarLogErrores(E.Message, p_TxTError, Self.Caption, False);
    end;
  end;
  }
end;

procedure TfManifiesto.ActualizarDatosPantalla;
begin
  {fdmManifiesto.CdManifiestoD.Last;
  fdmManifiesto.CdManifiestoD.First;
  LblNroCitas.Caption := 'Citas Asignadas al Manifiesto: ' + IntToStr(fdmManifiesto.CdManifiestoD.RecordCount);}
  DsManifiestoDDataChange(DsManifiestoD.DataSet, nil);
end;

function TfManifiesto.WinExecAndWait32(FileName: string; Visibility: integer): integer;
var
  zAppName: array[0..512] of char;
  zCurDir: array[0..255] of char;
  WorkDir: string;
  StartupInfo: TStartupInfo;
  ProcessInfo: TProcessInformation;
  Resultado, exitCode: DWord;
begin
  StrPCopy(zAppName, FileName);
  GetDir(0, WorkDir);
  StrPCopy(zCurDir, WorkDir);
  FillChar(StartupInfo, Sizeof(StartupInfo), #0);
  StartupInfo.cb := Sizeof(StartupInfo);

  StartupInfo.dwFlags := STARTF_USESHOWWINDOW;
  StartupInfo.wShowWindow := Visibility;
  CreateProcess(nil,
    zAppName, { pointer to command line string }
    nil, { pointer to process security attributes}
    nil, { pointer to thread security attributes}
    false, { handle inheritance flag }
    CREATE_NEW_CONSOLE or { creation flags }
    NORMAL_PRIORITY_CLASS,
    nil, { pointer to new environment block }
    nil, { pointer to current directory name }
    StartupInfo, { pointer to STARTUPINFO }
    ProcessInfo);

   {Espera a que termine la ejecucion}
   {Wait until execution finish}
  repeat
    exitCode := WaitForSingleObject(ProcessInfo.hProcess, 1000);
    Application.ProcessMessages;
  until (exitCode <> WAIT_TIMEOUT);
  GetExitCodeProcess(ProcessInfo.hProcess, Resultado);
  MessageBeep(0);
  CloseHandle(ProcessInfo.hProcess);
  Result := Resultado;
end;

procedure TfManifiesto.InputBoxSetPasswordChar(var Msg: TMessage);
var
  hInputForm, hEdit {, hButton}: HWND;
begin
  hInputForm := Screen.Forms[0].Handle;
  if (hInputForm <> 0) then
  begin
    hEdit := FindWindowEx(hInputForm, 0, 'TEdit', nil);
    {
      // Change button text:
      hButton := FindWindowEx(hInputForm, 0, 'TButton', nil);
      SendMessage(hButton, WM_SETTEXT, 0, Integer(PChar('Cancel')));
    }
    SendMessage(hEdit, EM_SETPASSWORDCHAR, Ord('*'), 0);
  end;
end;

procedure TfManifiesto.ValidaTipoEntrega(pCodProducto: string; pCodCliente, pCodProceso: Integer);

  //validar: TFrmVerificarTipoEntrega;
begin
{
  TxtError := '';
  try
    validar := TFrmVerificarTipoEntrega.Create(Self);
    try
      validar.CodProducto := pCodProducto;
      validar.CodCliente := pCodCliente;
      validar.CodProceso := pCodProceso;
      if not validar.CargarInformacion then
      begin
        TxtError := validar.MsjError;
        Abort;
      end;

      // Si no se debe validar, salir
      if validar.Validar = 'NV' then
        Exit;
      
      if validar.ShowModal <> mrOk then
      begin
        TxtError := validar.MsjError;
        if TxtError = '' then
          TxtError := 'No se Validó el Tipo de Entrega Asociado al Producto';
        Abort;
      end;      
    finally
      if validar <> nil then
        validar.Release;
    end;
  except on E: Exception do
    begin
      if TxtError = '' then
        TxtError := E.Message;
        
      GuardarLogErrores(TxtError, TxtError, Self.Caption, True);
    end;
  end;
  }
end;

end.

