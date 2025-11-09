unit UCargaEoffice;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,
  Vcl.DBCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids;

type
  TFrmCargaEoffice = class(TForm)
    ODMaestro: TOpenDialog;
    ODDetalle: TOpenDialog;
    EdtArchMaestro: TEdit;
    EdtArcDetalle: TEdit;
    ListBox1: TListBox;
    BtnBuscar: TSpeedButton;
    BtnBuscar2: TSpeedButton;
    btnCargar: TBitBtn;
    DBLookupComboBoxNegocio: TDBLookupComboBox;
    DsNegocio: TDataSource;
    lblLblCliente: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    procedure BtnBuscarClick(Sender: TObject);
    procedure BtnBuscar2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCargarClick(Sender: TObject);
    procedure DBLookupComboBoxNegocioClick(Sender: TObject);
  private
    { Private declarations }
    indMaestro:Double;
    indDetalle:Double;
  public
    { Public declarations }
  end;

var
  FrmCargaEoffice: TFrmCargaEoffice;

implementation

{$R *.dfm}

uses UdmOrdenes, uVarSesion;

procedure TFrmCargaEoffice.BtnBuscarClick(Sender: TObject);
begin
  try
    //TxtError := '';
    if ODMaestro.Execute then
      EdtArchMaestro.Text := ODMaestro.FileName;
  except on E: Exception do
  // GuardarLogErrores(E.Message, 'Error al buscar el Archivo', Self.Caption,True);
  end;
end;

procedure TFrmCargaEoffice.btnCargarClick(Sender: TObject);
begin

  if DMOrdenes.FDQryParCarga.RecordCount = 0 then
  begin
    ShowMessage('El proceso ' + DMOrdenes.FDQryNegocioneg_cnombre.AsString +
      ' de no tiene parametros de carga de bases');
    Exit;
  end
  else
  begin

    if EdtArchMaestro.Enabled = True then
    begin
      if not FileExists(EdtArchMaestro.Text) then
      begin
        ShowMessage('El archivo maestro ' + EdtArchMaestro.Text + ' no existe');
        Exit;
      end;
    end;

    if EdtArcDetalle.Enabled = True then
    begin
      if not FileExists(EdtArcDetalle.Text) then
      begin
        ShowMessage('El archivo detalle ' + EdtArcDetalle.Text + ' no existe');
        Exit;
      end;
    end;

    try

    DMOrdenes.FDQryOrdenes.Connection.StartTransaction;

    DMOrdenes.FDSProcSeqOrden.ExecProc;
    DMOrdenes.FDQryOrdenesbyCodigo.Close;
    DMOrdenes.FDQryOrdenesbyCodigo.ParamByName('ord_ncodigo').AsFMTBCD:=DMOrdenes.FDSProcSeqOrden.ParamByName('result').AsFMTBCD;
    DMOrdenes.FDQryOrdenesbyCodigo.Open;

    DMOrdenes.FDQryOrdenesbyCodigo.Insert;
    DMOrdenes.FDQryOrdenesbyCodigoord_ncodigo.Value:=DMOrdenes.FDSProcSeqOrden.ParamByName('result').AsFMTBCD;
    DMOrdenes.FDQryOrdenesbyCodigoaud_cusuario.Value := 'admin';
    DMOrdenes.FDQryOrdenesbyCodigoaud_cestado.Value := 'A';
    DMOrdenes.FDQryOrdenesbyCodigoaud_ffecha.AsDateTime := Now();
    DMOrdenes.FDQryOrdenesbyCodigoneg_ncodigo.AsVariant := DBLookupComboBoxNegocio.KeyValue;
    DMOrdenes.FDQryOrdenesbyCodigosed_ncodigo.AsVariant:= trunc(VarSesion.SedeOrigen);
    DMOrdenes.FDQryOrdenesbyCodigo.Post;


    if EdtArchMaestro.Enabled = True then
    begin
      if FileExists(EdtArchMaestro.Text) = True then
      begin
          DMOrdenes.ImportarArchivo(DMOrdenes.FDQryOrdenesbyCodigoord_ncodigo,1,indMaestro,EdtArchMaestro.Text);
      end;
    end;
    if EdtArcDetalle.Enabled = True then
    begin
      if FileExists(EdtArcDetalle.Text) = True then
      begin
       DMOrdenes.ImportarArchivo(DMOrdenes.FDQryOrdenesbyCodigoord_ncodigo,2,indDetalle,EdtArcDetalle.Text);
      end;
    end;

    DMOrdenes.FDStoredProcCargue.ParamByName('p_cusucodigo').AsString:=VarSesion.Usuario;
    DMOrdenes.FDStoredProcCargue.ParamByName('p_nordcodigo').AsFMTBCD:=DMOrdenes.FDQryOrdenesbyCodigoord_ncodigo.AsFloat;
    DMOrdenes.FDStoredProcCargue.ExecProc;
    DMOrdenes.FDQryOrdenes.Connection.Commit;

    ShowMessage('Se ha generado una orden con el codigo # '+DMOrdenes.FDQryOrdenesbyCodigoord_ncodigo.AsString);
    except on E: Exception do
        begin
      //Result := 1;
      //if TxtError = '' then
       // TxtError :=
      ShowMessage(E.Message+'. Estructura Invalida');
      DMOrdenes.FDQryOrdenes.Connection.Rollback;
    end;

    end;

  end;



end;

procedure TFrmCargaEoffice.DBLookupComboBoxNegocioClick(Sender: TObject);
begin

 TDBLookupComboBox(Sender).Hint := DMOrdenes.FDQryNegocioneg_cnombre.AsString;
 DMOrdenes.FDQryParCarga.Close;
 DMOrdenes.FDQryParCarga.Params.ParamByName('pneg_ncodigo').AsFloat := DMOrdenes.FDQryNegocioneg_ncodigo.AsFloat;
 DMOrdenes.FDQryParCarga.Open;

 if DMOrdenes.FDQryParCarga.RecordCount =0 then
 begin
   EdtArchMaestro.Enabled:=False;
   EdtArcDetalle.Enabled:=False;
   btnCargar.Enabled:=False;
   BtnBuscar.Enabled:=False;
   BtnBuscar2.Enabled:=False;
 end else
 begin

 DMOrdenes.FDQryParCarga.First;
 while not DMOrdenes.FDQryParCarga.Eof do
 begin

   if DMOrdenes.FDQryParCargapbd_ctipo.AsString='M' then
   begin
     EdtArchMaestro.Enabled:=True;
     BtnBuscar.Enabled:=True;
     ODMaestro.Filter:=  DMOrdenes.FDQryParCargapbd_mascara.AsString;
     indMaestro:= DMOrdenes.FDQryParCargapbd_ncodigo.AsFloat;
   end;

   if DMOrdenes.FDQryParCargapbd_ctipo.AsString='D' then
   begin
     EdtArcDetalle.Enabled:=True;
     BtnBuscar2.Enabled:=True;
     ODDetalle.Filter:=  DMOrdenes.FDQryParCargapbd_mascara.AsString;
     indDetalle:= DMOrdenes.FDQryParCargapbd_ncodigo.AsFloat;
   end;

   DMOrdenes.FDQryParCarga.Next;
 end;

 btnCargar.Enabled:=True;
 end;


end;

procedure TFrmCargaEoffice.FormClose(Sender: TObject; var Action: TCloseAction);
begin
// Action := caFree;
end;

procedure TFrmCargaEoffice.FormCreate(Sender: TObject);
begin

  if DMOrdenes = nil then
       Application.CreateForm(TDMOrdenes, DMOrdenes);
  DMOrdenes.FDQryNegocio.Close;
  DMOrdenes.FDQryNegocio.Open;

end;

procedure TFrmCargaEoffice.BtnBuscar2Click(Sender: TObject);
begin
  try
    //TxtError := '';
    if ODDetalle.Execute then
      EdtArcDetalle.Text := ODDetalle.FileName;
  except on E: Exception do
  // GuardarLogErrores(E.Message, 'Error al buscar el Archivo', Self.Caption,True);
  end;
end;

end.
