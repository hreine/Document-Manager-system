unit uReportes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uExploracion, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, DBCtrls,
  DB, ComCtrls, Menus, DateUtils, CategoryButtons, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdExplicitTLSClientServerBase, IdFTP,
  Vcl.Imaging.pngimage, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, frxClass, frxExportCSV;

type
  TfReportes = class(TfExploracion)
    pnlReporte: TPanel;
    cbReporte: TDBLookupComboBox;
    Label1: TLabel;
    pnlGrilla: TPanel;
    grdReporte: TDBGrid;
    Label2: TLabel;
    DsReporte: TDataSource;
    chkParametros: TCheckBox;
    btnGenerar: TBitBtn;
    pnlParam1: TGridPanel;
    btnLimpiar: TBitBtn;
    PopMnuExportar: TPopupMenu;
    ExportaraExcel1: TMenuItem;
    ExportaraCVS1: TMenuItem;
    txtDescripcion: TDBText;
    Label3: TLabel;
    cbCondicion: TComboBox;
    LblRegistros: TLabel;
    Mensaje1: TLabel;
    Mensaje2: TLabel;
    PnRessultado: TPanel;
    ExportaraPDF1: TMenuItem;
    chkOcultarColParams: TCheckBox;
    chkQuitarComillas: TCheckBox;
    pnlParam2: TGridPanel;
    pnlParam3: TGridPanel;
    SaveDialog1: TSaveDialog;
    btnAncAgregar: TBitBtn;
    DsNmbReporte: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure chkParametrosClick(Sender: TObject);
    procedure btnGenerarClick(Sender: TObject);
    procedure grdReporteDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btnLimpiarClick(Sender: TObject);
    procedure ExportaraExcel1Click(Sender: TObject);
    procedure grdReporteTitleClick(Column: TColumn);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DsNmbReporteDataChange(Sender: TObject; Field: TField);
    procedure ExportaraCVS1Click(Sender: TObject);
    procedure ExportaraPDF1Click(Sender: TObject);
  private
    { Private declarations }
    TxtError: string;
    procedure CrearTEdit(p_caption: string; p_tipo: string; p_panel: TGridPanel);
    procedure CrearTDateTimePicker(p_caption: string; p_panel: TGridPanel);
    function ObtenerCondicionEdit(p_edit: TEdit): string;
    function ObtenerCondicionDate(p_date: TDateTimePicker): string;
    function ReporteCreado(p_Reporte: string; out p_Nombre: string): Boolean;
    function GenerarZipEnviarCorreo(p_archivo: string): Boolean;
    function DescargarArchivo(p_Archivo: String; out p_RutaArchivo : string): Integer;
    procedure ExportarPDF;
    //procedure XLSExportDBGridSaveColumn(Column: TColumn; XLSCell: TCell);
    //procedure XLSExportDBGridSaveTitle(ColIndex: Integer; XLSCell: TCell);
  public
    { Public declarations }
    procedure Condicion(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
  end;

var
  fReportes: TfReportes;

implementation

uses  uVarSesion, UFunciones, UdmReportes;

{$R *.dfm}

procedure TfReportes.Condicion(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin

  try
    TxtError := '';
    if Button = mbLeft then
    begin
      if (TEdit(Sender).Tag = 1) and
         ((cbCondicion.Text = '>') or
          (cbCondicion.Text = '>=') or
          (cbCondicion.Text = '<') or
          (cbCondicion.Text = '<=')) then
      begin
        //nada
      end;

      TEdit(Sender).Text := StringReplace(TEdit(Sender).Text, '=', '', [rfReplaceAll, rfIgnoreCase]);
      TEdit(Sender).Text := StringReplace(TEdit(Sender).Text, '>', '', [rfReplaceAll, rfIgnoreCase]);
      TEdit(Sender).Text := StringReplace(TEdit(Sender).Text, '<', '', [rfReplaceAll, rfIgnoreCase]);
      TEdit(Sender).Text := StringReplace(TEdit(Sender).Text, '>=', '', [rfReplaceAll, rfIgnoreCase]);
      TEdit(Sender).Text := StringReplace(TEdit(Sender).Text, '<=', '', [rfReplaceAll, rfIgnoreCase]);
      TEdit(Sender).Text := StringReplace(TEdit(Sender).Text, 'IS NULL', '', [rfReplaceAll, rfIgnoreCase]);
      TEdit(Sender).Text := StringReplace(TEdit(Sender).Text, 'IN', '', [rfReplaceAll, rfIgnoreCase]);
      if cbCondicion.Text <> 'IS NULL' then
      begin
        if Pos(' ', TEdit(Sender).Text) = 0 then
          TEdit(Sender).Text := cbCondicion.Text + ' ' + TEdit(Sender).Text
        else
          TEdit(Sender).Text := cbCondicion.Text + TEdit(Sender).Text;
      end
      else
      begin
        TEdit(Sender).Text := cbCondicion.Text
      end;
      TEdit(Sender).SelStart := Length(TEdit(Sender).Text);
    end;
  except on E: Exception do
    begin
      if TxtError <> '' then
       // GuardarLogErrores(TxtError, TxtError, Self.Caption, True)
      else
       // GuardarLogErrores(E.Message, 'Se generó el error [' + E.Message + '] al definir el criterio', Self.Caption, True);
    end;
  end;

end;

procedure TfReportes.CrearTEdit(p_caption: string; p_tipo: string; p_panel: TGridPanel);
var
  lbl: TLabel;
  edt: TEdit;

begin

  try
    lbl := TLabel.Create(p_panel);
    with lbl do
    begin
      Alignment := taRightJustify;
      Visible := True;
      Name := 'lbl' + p_caption;
      Parent := p_panel;
      Caption := Copy(p_caption, 2, 1) + LowerCase(Copy(p_caption, 3, Length(p_caption)));
      Caption := AjustarCadena(Caption, TxtError);
    end;
    edt := TEdit.Create(p_panel);
    with edt do
    begin
      Visible := True;
      Name := p_caption;
      Parent := p_panel;
      Text := '';
      if p_tipo = 'NUMERIC' then
        Tag := 0
      else if (p_tipo = 'CHARACTER VARYING') or (p_tipo = 'TEXT') then
        Tag := 1;
      //BevelInner := bvRaised;
      //BevelKind := bkFlat;
      //BevelOuter := bvNone;
      //BorderStyle := bsNone;
      //Height := 18;
      Width := 110;
      OnMouseDown := Condicion;
    end;
  except on E: Exception do
   // GuardarLogErrores(E.Message, 'Se generó un error al presentar los parametros', Self.Caption, True);
  end;

end;

procedure TfReportes.DsNmbReporteDataChange(Sender: TObject; Field: TField);
begin
{
  if dmReportes.antrpt <> dmReportes.cdsNmbReporteREP_CNOMBRE.AsString then
  begin
    if chkParametros.Checked then
      chkParametros.Checked := False;
  end;
  }
end;

procedure TfReportes.ExportaraCVS1Click(Sender: TObject);
var
  archivo : string;
  I : integer;
 // campo : TAsciiField;
begin
{
  try
    TxtError := '';
    archivo := '';
    // archivo := 'C:\Orion 2008\Generados\' + FloatToStr(VarSesion.CiudadOrigen) + ' - Reporte ' + cbReporte.Text + ' ' + DecodificarFecha(now) + '.csv';
    if not DialogoGuardarArchivo('Archivo de Texto', 'csv', TxtError, archivo) then
      Abort;

    // Oculta la visibilidad de los campos de parametros (empiezan con 'X')
    DataToAscii.Quote := '"';
    DataToAscii.Fields.Clear;
    for I := 0 to DataToAscii.DataSet.FieldCount - 1 do
    begin
      if chkOcultarColParams.Checked then
      begin
        if UpperCase(Copy(DataToAscii.DataSet.Fields[I].FieldName,1,1)) <> 'X' then
        begin
          campo := DataToAscii.Fields.Add;
          campo.DataField := DataToAscii.DataSet.Fields[I].FieldName;
          campo.Title := DataToAscii.DataSet.Fields[I].FieldName;
        end;
      end else
      begin
        campo := DataToAscii.Fields.Add;
        campo.DataField := DataToAscii.DataSet.Fields[I].FieldName;
        campo.Title := DataToAscii.DataSet.Fields[I].FieldName;
      end;
    end;

    DataToAscii.Options := [qaSaveHeaders,qaRemoveCR,qaRemoveLF];
    if chkQuitarComillas.Checked then
    begin
      DataToAscii.Options := [qaRemoveCR,qaRemoveLF];
      DataToAscii.Quote := Char(0);
    end;

    //DataToAscii.Fields.
    DataToAscii.SaveToFile(archivo);
    ShowMessage('Se ha generado correctamente el archivo: ' + archivo);
    if MessageDlg('Desea enviar por correo a la cuenta ' + VarSesion.Email + ' el reporte generado?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
    // Enviar un correo al usuario con el reporte generado en un zip
    //------------------------------------------------------------------------------------------
      GenerarZipEnviarCorreo(archivo);
    //------------------------------------------------------------------------------------------
    end;
    //DataToAscii.Free;
  except on E: Exception do
    begin
      if TxtError <> '' then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True)
      else
        GuardarLogErrores(E.Message, 'Se generó el error [' + E.Message + '] al exportar el reporte a formato CSV', Self.Caption, True);
    end;
  end;
  }
end;

procedure TfReportes.ExportaraExcel1Click(Sender: TObject);
var
  //XLSExportFile : TXLSExportFile;
  archivo: string;
begin
{
  try
    TxtError := '';
    archivo := '';
    XLSExportFile := TXLSExportFile.Create(nil);
    XLSExportDBGrid.XLSExportFile := XLSExportFile;
    XLSExportDBGrid.ExportData(0, 1, 0);
    with XLSExportFile.Workbook.Sheets[0] do
    begin
      Cells[0, 0].FontName := 'Tahoma';
      Cells[0, 1].FontName := 'Tahoma';
      Cells[0, 2].FontName := 'Tahoma';
      Cells[0, 0].FontHeight := 8;
      Cells[0, 1].FontHeight := 8;
      Cells[0, 2].FontHeight := 8;
      Cells[0, 0].FontBold := True;
      Cells[0, 1].FontBold := True;
      Cells[0, 2].FontBold := True;
      Cells[0, 0].Value := 'REPORTE DE ' + cbReporte.Text;
      Cells[0, 1].Value := 'USUARIO: ' + VarSesion.Usuario;
      Cells[0, 2].Value := 'FECHA DE GENERACION: ' + DateTimeToStr(Now);
    end;
    // archivo := 'C:\Orion 2008\Generados\' + FloatToStr(VarSesion.CiudadOrigen) + ' - Reporte ' + cbReporte.Text + ' ' + DecodificarFecha(now) + '.xls';
    if not DialogoGuardarArchivo('Archivo de Excel', 'xls', TxtError, archivo) then
      Abort;
    XLSExportFile.Workbook.Sheets[0].Columns.AutoFit(0, XLSExportFile.Workbook.Sheets[0].Columns.Count - 1);
    XLSExportFile.SaveToFile(archivo);
    ShowMessage('Se ha generado correctamente el archivo: ' + archivo);
    if MessageDlg('Desea enviar por correo a la cuenta ' + VarSesion.Email + ' el reporte generado?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
    // Enviar un correo al usuario con el reporte generado en un zip
    //------------------------------------------------------------------------------------------
      GenerarZipEnviarCorreo(archivo);
    //------------------------------------------------------------------------------------------
    end;
    XLSExportFile.Free;

  except on E: Exception do
    begin
      if TxtError <> '' then
        GuardarLogErrores(TxtError, TxtError, Self.Caption, True)
      else
        GuardarLogErrores(E.Message, 'Se generó el error [' + E.Message + '] al exportar el reporte a excel', Self.Caption, True);
    end;
  end;
  }
end;

procedure TfReportes.ExportarPDF;
var
  ArchivoRAV : string;
begin
         {
  if dmReportes.cdsReporte.IsEmpty then
  begin
    Application.MessageBox('La consulta no contiene registros. Por favor verifique', 'Consulta sin registros', MB_OK + MB_ICONHAND);
    Exit;
  end;

  ArchivoRAV := dmReportes.cdsNmbReporteREP_CPLANTILLA.AsString;
  if ArchivoRAV = '' then
  begin
    Application.MessageBox('Este reporte no tiene esta funciòn habilitada', 'Reporte sin PDF', MB_OK + MB_ICONHAND);
    Exit;
  end;

  dmReportes.RvProjReporte.Close;
  //cambiarPapel(papelCarta);
  try
    CopiarRAV(VarSesion.Usuario, ArchivoRAV);
    if FileExists('\\' + VarSesion.Host + '\reportes\' + VarSesion.Usuario + '\' + ArchivoRAV) then
      dmReportes.RvProjReporte.ProjectFile := '\\' + VarSesion.Host + '\reportes\' + VarSesion.Usuario + '\' + ArchivoRAV
    else
      dmReportes.RvProjReporte.ProjectFile := '\\' + VarSesion.Host + '\reportes\' + ArchivoRAV;
    dmReportes.RvProjReporte.Open;
    dmReportes.RvProjReporte.Execute;
  except on E: Exception do
    begin
    if TxtError = '' then
      GuardarLogErrores(E.Message, 'Se generó un error al imprimir ', Self.Caption, True)
    else
      GuardarLogErrores(E.Message, TxtError, Self.Caption, True);
    end;
  end;
  }
end;

procedure TfReportes.ExportaraPDF1Click(Sender: TObject);
begin
  ExportarPDF;
end;

procedure TfReportes.CrearTDateTimePicker(p_caption: string; p_panel: TGridPanel);
var
  lbli, lblf: TLabel;
  dtpi, dtpf: TDateTimePicker;
begin

  try
    lbli := TLabel.Create(p_panel);
    with lbli do
    begin
      Alignment := taRightJustify;
      Visible := True;
      Name := 'lbli' + p_caption;
      Parent := p_panel;
      Caption := AjustarCadena(Copy(p_caption, 2, Length(p_caption)), TxtError)  + ' >=';
    end;
    dtpi := TDateTimePicker.Create(p_panel);
    with dtpi do
    begin
      Visible := True;
      Name := 'i' + p_caption;
      Parent := p_panel;
      Date := Date;
      Tag := 1;
      Width := 110;
    end;
    lblf := TLabel.Create(p_panel);
    with lblf do
    begin
      Alignment := taRightJustify;
      Visible := True;
      Name := 'lblf' + p_caption;
      Parent := p_panel;
      Caption := AjustarCadena(Copy(p_caption, 2, Length(p_caption)), TxtError)  + ' <=';
    end;
    dtpf := TDateTimePicker.Create(p_panel);
    with dtpf do
    begin
      Visible := True;
      Name := 'f' + p_caption;
      Parent := p_panel;
      Date := Date;
      Tag := 1;
      Width := 110;
    end;
  except on E: Exception do
    //GuardarLogErrores(E.Message, 'Se generó un error al validar el número de orden', Self.Caption, True);
  end;

end;

function TfReportes.ObtenerCondicionEdit(p_edit: TEdit): string;
var
  valor: string;
  pesp: integer;
begin

  try
    TxtError := '';
    Result := '';
    if (p_edit.Tag = 0) or (p_edit.Text = 'IS NULL') then
    begin
      if Copy(p_edit.Text,1,3) = 'IN ' then
      begin
        pesp := Pos(' ', p_edit.Text);
        if pesp <> 0 then
          valor := Copy(p_edit.Text, 1, pesp) + BusquedaParamIn(Copy(p_edit.Text, pesp + 1, Length(p_edit.Text)),p_edit.Tag)
      end
      else
        valor := p_edit.Text;
    end
    else if (p_edit.Tag = 1) and (p_edit.Text <> 'IS NULL') then
    begin
      pesp := Pos(' ', p_edit.Text);
      if pesp <> 0 then
      begin
        if Copy(p_edit.Text,1,3) = 'IN ' then
          valor := Copy(p_edit.Text, 1, pesp) + BusquedaParamIn(Copy(p_edit.Text, pesp + 1, Length(p_edit.Text)),p_edit.Tag)
        else
          valor := Copy(p_edit.Text, 1, pesp) + #39 + Copy(p_edit.Text, pesp + 1, Length(p_edit.Text)) + #39;
      end;
    end;
    //showmessage((Temp as TEdit).Name);
    Result := valor;
  except on E: Exception do
    begin
      if TxtError <> '' then
        //GuardarLogErrores(TxtError, TxtError, Self.Caption, True)
      else
        //GuardarLogErrores(E.Message, 'Se generó el error [' + E.Message + '] al realizar la consulta', Self.Caption, True);
    end;
  end;

end;

function TfReportes.ObtenerCondicionDate(p_date: TDateTimePicker): string;
var
  valor: string;
  a, m, d: word;
  sa, sm, sd: string;
begin

  try
    TxtError := '';
    Result := '';
    a := 0;
    m := 0;
    d := 0;
    sa := '';
    sm := '';
    sd := '';
    DecodeDate(p_date.Date, a, m, d);
    sa := IntToStr(a);
    if m <= 9 then
      sm := '0' + IntToStr(m)
    else
      sm := IntToStr(m);
    if d <= 9 then
      sd := '0' + IntToStr(d)
    else
      sd := IntToStr(d);
    if p_date.Tag = 1 then
      valor := #39 + sa + sm + sd + #39;
    Result := valor;
  except on E: Exception do
    begin
      if TxtError <> '' then
        //GuardarLogErrores(TxtError, TxtError, Self.Caption, True)
      else
        //GuardarLogErrores(E.Message, 'Se generó el error [' + E.Message + '] al realizar la consulta', Self.Caption, True);
    end;
  end;

end;

function TfReportes.GenerarZipEnviarCorreo(p_Archivo: string): Boolean;
var
  generado: string;
begin

 {
  Result := False;
  try
    TxtError := '';
    generado := ExtractFilePath(p_archivo) + Copy( ExtractFileName(p_archivo), 1, Length(ExtractFileName(p_archivo)) - 4) + '.zip';
    if not GenerarZip(p_archivo, generado, TxtError) then
      Abort;
    if not EnviarEmail('orion.reportes@thomasexpress.com.co', VarSesion.Email, '', '', 'REPORTE GENERADO' , generado, memMensaje, True, TxtError) then
      Abort;
    ShowMessage('Mensaje enviado a la cuenta de correo ' + VarSesion.Email);
  except on E: Exception do
    begin
      //Result := False;
      if TxtError <> '' then
        raise Exception.Create('Se generó el error [' + TxtError + '] al generar el zip y enviar el correo')
      else
        raise Exception.Create('Se generó el error [' + E.Message + '] al generar el zip y enviar el correo');
    end;
  end;
  }

end;

function TfReportes.ReporteCreado(p_Reporte: string; out p_Nombre: string): Boolean;
var
  nombre: string;
  ficheros: TStringList;
  i: integer;
  sfecha: string;
  posicion: integer;
  fechaarc: TDateTime;
begin
{
  try
    Result := False;
    TxtError := '';
    sfecha := '';
    MemGenerados.Lines.Clear;
    nombre := 'Reporte ' + Trim(p_reporte);
    ficheros := TStringList.Create;
    BuscaFicheros('C:\Orion 2008\Generados\', nombre + '*.*', ficheros, True, 'Listado de archivos generados con anterioridad:');
    MemGenerados.Lines.Assign(ficheros);
    MemGenerados.Lines.Add('--------------------------------------------------------------------------------------------------------------------------------');
    Ficheros.Free;
    sfecha := Copy(DecodificarFecha(Date), 1, 8);
    for i := 0 to MemGenerados.Lines.Count - 1 do
    begin
      posicion := AnsiPos(sfecha, MemGenerados.Lines.ValueFromIndex[i]);
      if posicion <> 0 then
      begin
        fechaarc := EncodeDateTime(StrToInt(Copy(MemGenerados.Lines.ValueFromIndex[i], posicion, 4)), StrToInt(Copy(MemGenerados.Lines.ValueFromIndex[i], posicion + 4, 2)), StrToInt(Copy(MemGenerados.Lines.ValueFromIndex[i], posicion + 6, 2)), StrToInt(Copy(MemGenerados.Lines.ValueFromIndex[i], posicion + 8, 2)), StrToInt(Copy(MemGenerados.Lines.ValueFromIndex[i], posicion + 10, 2)), StrToInt(Copy(MemGenerados.Lines.ValueFromIndex[i], posicion + 12, 2)), 0);
        if HoursBetween(Now, fechaarc) < 2 then
        begin
          p_Nombre := MemGenerados.Lines.ValueFromIndex[i];
          Result := True;
          Break;
        end;
      end;
    end;
  except on E: Exception do
    begin
      //Result := False;
      if TxtError <> '' then
        raise Exception.Create('Se generó el error [' + TxtError + '] al validar la creación del reporte')
      else
        raise Exception.Create('Se generó el error [' + E.Message + '] al validar la creación del reporte');
    end;
  end;
  }
end;





procedure TfReportes.btnGenerarClick(Sender: TObject);
var
  i: integer;
  Temp: TComponent;
  condicion: widestring;
  precond: string;
  valor: string;
  reporte: string;
  Excel: String;
  HostFtp: String;
  lArchivo: String;
  RutaArchivo : string;
begin

  try
    TxtError  := '';
    condicion := '';
    precond   := '';

    PnRessultado.Visible := False;
    if cbReporte.KeyValue = Null then
    begin
      TxtError := 'Debe seleccionar el nombre de reporte';
      Abort;
    end;
    // Validar si el reporte ya fue creado con una hora de anterioridad
    // o si lo estan ejecutando actualmente
    reporte := '';
    {
    if ReporteCreado(cbReporte.Text, reporte) then
    begin
      TxtError := 'Ya se generó este reporte con menos de una hora de anterioridad, por favor valide el reporte: ' + reporte;
      Abort;
    end;
    }
    //dmReportes.cdsReporte.Close;
    Screen.Cursor := crHourGlass;

    //DtmReportes.ZQryReporte.IndexDefs.Update;
    //for i := 0 to dmReportes.cdsReporte.IndexDefs.Count - 1 do
    //begin      if (dmReportes.cdsReporte.IndexDefs[i].Name <> 'DEFAULT_ORDER') and (dmReportes.cdsReporte.IndexDefs[i].Name <> 'CHANGEINDEX') then
    //    dmReportes.cdsReporte.DeleteIndex(dmReportes.cdsReporte.IndexDefs[i].Name);
    //end;

    //Si : Archivo Genrado por el Servidor - No: Proceso Normal
    if MessageDlg('Desea Exportar Directamente a Excel?',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      Excel := 'S'
    else
      Excel := 'N';

    //dmReportes.cdsReporte.IndexDefs.Update;
    LblRegistros.Caption:='Cantidad Registros: 0';
    with pnlParam1 do
    begin
      if Visible then
      begin
        for i := 0 to ControlCount - 1 do
        begin
          Temp := Components[i];
          if (Temp is TEdit) and ((Temp as TEdit).Text <> '') then
          begin
            precond := ObtenerCondicionEdit((Temp as TEdit));
            //showmessage((Temp as TEdit).Name);
            if condicion = '' then
              condicion := 'WHERE ' + (Temp as TEdit).Name + ' ' + precond
            else
              condicion := condicion + ' AND ' + (Temp as TEdit).Name + ' ' + precond;
          end;
          if (Temp is TDateTimePicker) then
          begin
            precond := ObtenerCondicionDate(Temp as TDateTimePicker);
            //showmessage((Temp as TEdit).Name);
            if condicion = '' then
            begin
              if Copy((Temp as TDateTimePicker).Name, 1, 1) = 'i' then
                condicion := 'WHERE TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') >= ' + precond
              else
                condicion := 'WHERE TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') <= ' + precond;
            end
            else
            begin
              if Copy((Temp as TDateTimePicker).Name, 1, 1) = 'i' then
                condicion := condicion + ' AND TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') >= ' + precond
              else
                condicion := condicion + ' AND TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') <= ' + precond
            end;
          end;
         end;
      end;
    end;

    with pnlParam2 do
    begin
      if Visible then
      begin
        for i := 0 to ControlCount - 1 do
        begin
          Temp := Components[i];
          if (Temp is TEdit) and ((Temp as TEdit).Text <> '') then
          begin
            precond := ObtenerCondicionEdit((Temp as TEdit));
            //showmessage((Temp as TEdit).Name);
            if condicion = '' then
              condicion := 'WHERE ' + (Temp as TEdit).Name + ' ' + precond
            else
              condicion := condicion + ' AND ' + (Temp as TEdit).Name + ' ' + precond;
          end;
          if (Temp is TDateTimePicker) then
          begin
            precond := ObtenerCondicionDate(Temp as TDateTimePicker);
            //showmessage((Temp as TEdit).Name);
            if condicion = '' then
            begin
              if Copy((Temp as TDateTimePicker).Name, 1, 1) = 'i' then
                condicion := 'WHERE TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') >= ' + precond
              else
                condicion := 'WHERE TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') <= ' + precond;
            end
            else
            begin
              if Copy((Temp as TDateTimePicker).Name, 1, 1) = 'i' then
                condicion := condicion + ' AND TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') >= ' + precond
              else
                condicion := condicion + ' AND TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') <= ' + precond
            end;
          end;
        end;
      end;
    end;

    with pnlParam3 do
    begin
      if Visible then
      begin
        for i := 0 to ControlCount - 1 do
        begin
          Temp := Components[i];
          if (Temp is TEdit) and ((Temp as TEdit).Text <> '') then
          begin
            precond := ObtenerCondicionEdit((Temp as TEdit));
            //showmessage((Temp as TEdit).Name);
            if condicion = '' then
              condicion := 'WHERE ' + (Temp as TEdit).Name + ' ' + precond
            else
              condicion := condicion + ' AND ' + (Temp as TEdit).Name + ' ' + precond;
          end;
          if (Temp is TDateTimePicker) then
          begin
            precond := ObtenerCondicionDate(Temp as TDateTimePicker);
            //showmessage((Temp as TEdit).Name);
            if condicion = '' then
            begin
              if Copy((Temp as TDateTimePicker).Name, 1, 1) = 'i' then
                condicion := 'WHERE TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') >= ' + precond
              else
                condicion := 'WHERE TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') <= ' + precond;
            end
            else
            begin
              if Copy((Temp as TDateTimePicker).Name, 1, 1) = 'i' then
                condicion := condicion + ' AND TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') >= ' + precond
              else
                condicion := condicion + ' AND TO_CHAR(' + Copy((Temp as TDateTimePicker).Name, 2, Length((Temp as TDateTimePicker).Name)) + ', ''YYYYMMDD'') <= ' + precond
            end;
          end;
        end;
      end;
    end;

    //ShowMessage(condicion);

    DtmReportes.FDQryExecReporte.Close;
    DtmReportes.FDQryExecReporte.SQL.Clear;
    DtmReportes.FDQryExecReporte.SQL.Add('SELECT * FROM MES.'+DtmReportes.FDQryReporterep_cvista.AsString+' '+condicion);

    //ShowMessage(DtmReportes.ZQryExecReporte.SQL.Text);

    if Excel = 'N' then
    begin
      try
        DtmReportes.FDQryExecReporte.Open;
      except on E: Exception do
        e.Message := e.Message;
      end;
      chkParametros.Checked := False;
      Screen.Cursor := crDefault;
      //SetGridColumnWidths(grdReporte);
      if DtmReportes.FDQryExecReporte.Active then
        LblRegistros.Caption:='Cantidad Registros: '+IntToStr(DtmReportes.FDQryExecReporte.RecordCount);
    end
    else
    begin

      if DescargarArchivo(lArchivo, RutaArchivo) <> 0 then
      begin
        chkParametros.Checked := False;
        Screen.Cursor := crDefault;
        if DtmReportes.FDQryExecReporte.Active then
          LblRegistros.Caption:='Cantidad Registros: '+IntToStr(DtmReportes.FDQryExecReporte.RecordCount);

        Raise Exception.Create(TxtError)
      end
      else
      begin
        chkParametros.Checked := False;
        Screen.Cursor := crDefault;
        Mensaje2.Caption := 'Archivo Generado en [' + RutaArchivo + ']';
        PnRessultado.Visible := True;
      end;
    end;

  except on E: Exception do
    begin
      Screen.Cursor := crDefault;
      if TxtError <> '' then
        //GuardarLogErrores(TxtError, TxtError, Self.Caption, True)
      else
        //GuardarLogErrores(E.Message, 'Se generó el error [' + E.Message + '] al realizar la consulta', Self.Caption, True);
    end;
  end;
end;


procedure TfReportes.btnLimpiarClick(Sender: TObject);
var
  i: integer;
  Temp: TComponent;
begin

  try
    TxtError := '';
    PnRessultado.Visible := False;
    if pnlParam1.Visible then
    begin
      for i := 0 to pnlParam1.ControlCount - 1 do
      begin
        Temp := pnlParam1.Components[i];
        if (Temp is TEdit) and ((Temp as TEdit).Text <> '') then
          (Temp as TEdit).Text := ''
        else if (Temp is TDateTimePicker) then
          (Temp as TDateTimePicker).Date := Date();
      end;
    end;
    if pnlParam2.Visible then
    begin
      for i := 0 to pnlParam2.ControlCount - 1 do
      begin
        Temp := pnlParam2.Components[i];
        if (Temp is TEdit) and ((Temp as TEdit).Text <> '') then
          (Temp as TEdit).Text := ''
        else if (Temp is TDateTimePicker) then
          (Temp as TDateTimePicker).Date := Date();
      end;
    end;
    if pnlParam3.Visible then
    begin
      for i := 0 to pnlParam3.ControlCount - 1 do
      begin
        Temp := pnlParam3.Components[i];
        if (Temp is TEdit) and ((Temp as TEdit).Text <> '') then
          (Temp as TEdit).Text := ''
        else if (Temp is TDateTimePicker) then
          (Temp as TDateTimePicker).Date := Date();
      end;
    end;
    if chkParametros.Checked then
      chkParametros.Checked := False;
    cbReporte.KeyValue := Null;
    DtmReportes.FDQryReporte.Close;
  except on E: Exception do
    begin
      if TxtError <> '' then
        //GuardarLogErrores(TxtError, TxtError, Self.Caption, True)
      else
        //GuardarLogErrores(E.Message, 'Se generó el error [' + E.Message + '] al limpiar la parametrización del reporte', Self.Caption, True);
    end;
  end;
end;

procedure TfReportes.chkParametrosClick(Sender: TObject);
var
  i: integer;
begin

  try
    TxtError := '';
    i := 0;
    if cbReporte.Text = '' then
    begin
      TxtError := 'Debe seleccionar un reporte antes de realizar la parametrización';
      Abort;
    end;
    PnRessultado.Visible  := False;
    if chkParametros.Checked then
    begin
      if not DtmReportes.FDQryReporteREP_CVISTA.IsNull then
      begin
        DtmReportes.FDQryCamposReporte.Close;
        DtmReportes.FDQryCamposReporte.Params.ParamByName('NOMBRE').Value :=DtmReportes.FDQryReporteREP_CVISTA.AsString;
        DtmReportes.FDQryCamposReporte.Open;

        if not DtmReportes.FDQryCamposReporte.IsEmpty then
        begin
          cbCondicion.Enabled := True;
          while not DtmReportes.FDQryCamposReporte.Eof do
          begin
            pnlParam1.Visible := True;
            if UpperCase(Copy(DtmReportes.FDQryCamposReporte.FieldByName('CAMPO').AsString, 1, 1)) = 'X' then
            begin
              if (UpperCase(DtmReportes.FDQryCamposReporteTIPO.AsString) = 'NUMERIC') or
                 (UpperCase(DtmReportes.FDQryCamposReporteTIPO.AsString) = 'CHARACTER VARYING') or
                 (UpperCase(DtmReportes.FDQryCamposReporteTIPO.AsString) = 'TEXT')
                 then
              begin
                if i <= 7 then
                  CrearTEdit(DtmReportes.FDQryCamposReporteCAMPO.AsString, DtmReportes.FDQryCamposReporteTIPO.AsString, pnlParam1)
                else if (i > 7) and (i <= 14) then
                begin
                  pnlParam2.Visible := True;
                  CrearTEdit(DtmReportes.FDQryCamposReporteCAMPO.AsString, DtmReportes.FDQryCamposReporteTIPO.AsString, pnlParam2);
                end
                else if (i > 14) and (i <= 21) then
                begin
                  pnlParam3.Visible := True;
                  CrearTEdit(DtmReportes.FDQryCamposReporteCAMPO.AsString, DtmReportes.FDQryCamposReporteTIPO.AsString, pnlParam3);
                end;
              end;
              if (DtmReportes.FDQryCamposReporteTIPO.AsString = 'DATE') then
              begin
                if i <= 6 then
                  CrearTDateTimePicker(DtmReportes.FDQryCamposReporteCAMPO.AsString, pnlParam1)
                else if (i > 6) and (i <= 13) then
                begin
                  pnlParam2.Visible := True;
                  CrearTDateTimePicker(DtmReportes.FDQryCamposReporteCAMPO.AsString, pnlParam2);
                end
                else if (i > 13) and (i <= 20) then
                begin
                  pnlParam2.Visible := True;
                  CrearTDateTimePicker(DtmReportes.FDQryCamposReporteCAMPO.AsString, pnlParam3);
                end
              end;
              i := i + 1;
            end;
            DtmReportes.FDQryCamposReporte.Next;
          end;
          pnlParam1.SetFocus;
        end;
      end;
    end
    else
    begin
      cbCondicion.Enabled := False;
      if pnlParam1.Visible then
      begin
        pnlParam1.ControlCollection.Clear;
        pnlParam1.Visible := False;
      end;
      if pnlParam2.Visible then
      begin
        pnlParam2.ControlCollection.Clear;
        pnlParam2.Visible := False;
      end;
      if pnlParam3.Visible then
      begin
        pnlParam3.ControlCollection.Clear;
        pnlParam3.Visible := False;
      end;
    end;
  except on E: Exception do
    begin
      chkParametros.Checked := False;
      if TxtError <> '' then
        //GuardarLogErrores(TxtError, TxtError, Self.Caption, True)
      else
        //GuardarLogErrores(E.Message, 'Se generó el error [' + E.Message + '] al realizar la consulta', Self.Caption, True);
    end;
  end;
end;

procedure TfReportes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // dmReportes.cdsReporte.Close;
  //Action := caFree;
end;

procedure TfReportes.FormCreate(Sender: TObject);
begin

  if DtmReportes = nil then
     Application.CreateForm(TDtmReportes, DtmReportes);

     DtmReportes.FDQryReporte.Close;
     DtmReportes.FDQryReporte.Open;
end;

procedure TfReportes.grdReporteDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  i: integer;
begin
  for i := 0 to grdReporte.Columns.Count - 1 do
  begin
    if UpperCase(Copy(grdReporte.Columns[i].Title.Caption, 1, 1)) = 'X' then
      grdReporte.Columns[i].Title.Caption := Copy(grdReporte.Columns[i].Title.Caption, 2, 1) + LowerCase(Copy(grdReporte.Columns[i].Title.Caption, 3, Length(grdReporte.Columns[i].Title.Caption)))
    else
      grdReporte.Columns[i].Title.Caption := Copy(grdReporte.Columns[i].Title.Caption, 1, 1) + LowerCase(Copy(grdReporte.Columns[i].Title.Caption, 2, Length(grdReporte.Columns[i].Title.Caption)));
  end;
end;

procedure TfReportes.grdReporteTitleClick(Column: TColumn);
begin
//  SortCustomClientDataset(dmReportes.cdsReporte, Column.FieldName);
end;

function TfReportes.DescargarArchivo(p_Archivo: String; out p_RutaArchivo : string): Integer;
var
  FTP: TIdFTP;
  HostFtp, Archivo, NvoArchivo, Ruta : String;
begin
  Result := 0;
  Archivo := p_Archivo;
  if not DialogoGuardarArchivo('Archivo separado por comas', 'csv', TxtError, NvoArchivo) then Abort;
  ExportDataSetToCVS(True,DtmReportes.FDQryExecReporte,NvoArchivo);
  p_RutaArchivo:=NvoArchivo;
end;

end.
