unit UUsuarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uExploracion, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.DBCtrls, Vcl.StdCtrls,
  Vcl.Mask, Data.DB;

type
  TFrmUsuarios = class(TfExploracion)
    PageControl1: TPageControl;
    TSListado: TTabSheet;
    TSFormulario: TTabSheet;
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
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
    DSUsuarios: TDataSource;
    RgInhabilitado: TDBRadioGroup;
    DSOficinas: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmUsuarios: TFrmUsuarios;

implementation

{$R *.dfm}

uses UMaestros;

procedure TFrmUsuarios.DBGrid1DblClick(Sender: TObject);
begin
  inherited;
  PageControl1.TabIndex:=1;
end;

procedure TFrmUsuarios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DtmMaestros.FDQryOficinas.Close;
  DtmMaestros.FDQryUsuarios.Close;
end;

procedure TFrmUsuarios.FormCreate(Sender: TObject);
begin
  if DtmMaestros = nil then
       Application.CreateForm(TDtmMaestros, DtmMaestros);

  DtmMaestros.FDQryOficinas.Close;
  DtmMaestros.FDQryOficinas.Open;

  DtmMaestros.FDQryUsuarios.Close;
  DtmMaestros.FDQryUsuarios.Open;



end;

end.
