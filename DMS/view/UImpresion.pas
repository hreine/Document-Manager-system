unit UImpresion;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uExploracion, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, Data.DB,Printers;


type
  TFrmImpresion = class(TfExploracion)
    Panel2: TPanel;
    DgSolicitud: TDBGrid;
    pnlActionButons: TPanel;
    bImpresionFormas: TBitBtn;
    bImpresionFormassel: TBitBtn;
    pnlBusqueda: TPanel;
    BtnBuscar: TButton;
    gbBuscarOrden: TGroupBox;
    lbl2: TLabel;
    edtOrden: TEdit;
    chkTurf: TCheckBox;
    DSsolicitudes: TDataSource;
    procedure BtnBuscarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bImpresionFormasselClick(Sender: TObject);
    procedure edtOrdenKeyPress(Sender: TObject; var Key: Char);
    procedure bImpresionFormasClick(Sender: TObject);
  private
    { Private declarations }
  ApplicationPath:string;
  public
    { Public declarations }
  end;

var
  FrmImpresion: TFrmImpresion;

implementation

{$R *.dfm}

uses UdmImpresion, UFunciones;

procedure TFrmImpresion.bImpresionFormasClick(Sender: TObject);
var
  printDialog:TPrintDialog;
  pidx:Integer;
begin

  ApplicationPath:=ExtractFilePath (Application.ExeName);

  printDialog := TPrintDialog.Create(self);
  if (printDialog.Execute()) then
  begin
   pidx:=Printer.PrinterIndex;
   DgSolicitud.Enabled:=false;
   with DtmImpresion do
   begin
     FDQrySolicitudes.First;
     while not FDQrySolicitudes.Eof do
     begin
      Impf(ApplicationPath,FDQrySolicitudes.FieldByName('car_ncodigo').AsFloat,pidx);
      FDQrySolicitudes.Next;
     end;
   end;
   DgSolicitud.Enabled:=true;
  end;

end;

procedure TFrmImpresion.bImpresionFormasselClick(Sender: TObject);
var
  printDialog:TPrintDialog;
  idx: Integer;
  pidx:Integer;
begin
  ApplicationPath:=ExtractFilePath (Application.ExeName);
  if DgSolicitud.SelectedRows.Count > 0 then
  begin
    printDialog := TPrintDialog.Create(self);
    if (printDialog.Execute()) then
    begin
     pidx:=Printer.PrinterIndex;
     DgSolicitud.Enabled:=false;
      for idx := 0 to DgSolicitud.SelectedRows.Count - 1 do
      begin
       with DgSolicitud.DataSource,DtmImpresion do
       begin
          DataSet.GotoBookmark(Pointer(DgSolicitud.SelectedRows.Items[idx]));
          Impf(ApplicationPath,DataSet.FieldByName('car_ncodigo').AsFloat,pidx);
       end;
      end;
     DgSolicitud.Enabled:=true;
    end;
  end;
end;

procedure TFrmImpresion.BtnBuscarClick(Sender: TObject);
begin
    DtmImpresion.FDQrySolicitudes.Close;
    DtmImpresion.FDQrySolicitudes.Params.ParamByName('pord_ncodigo').Value := edtOrden.Text;
    DtmImpresion.FDQrySolicitudes.Open;
end;

procedure TFrmImpresion.edtOrdenKeyPress(Sender: TObject; var Key: Char);
begin
if Key = #32 then
  begin
    Key := #0;
    Exit;
  end
  else if Key = #13 then
    BtnBuscar.Click;

end;

procedure TFrmImpresion.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    DtmImpresion.FDQrySolicitudes.Close;
    DtmImpresion.FDqryReporte.Close;
    DtmImpresion.FDqryFormatoSolicitud.Close;
end;

procedure TFrmImpresion.FormCreate(Sender: TObject);
begin
  if DtmImpresion = nil then
       Application.CreateForm(TDtmImpresion, DtmImpresion);

    DtmImpresion.FDQrySolicitudes.Close;
    DtmImpresion.FDqryReporte.Close;
    DtmImpresion.FDqryFormatoSolicitud.Close;


end;

end.
