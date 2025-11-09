unit dUsuario;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, DB, ExtCtrls, Grids, DBGrids,
  Buttons, uDialogo;

type
  TdlgUsuarios = class(TfDialogo)
    pnlFondo: TPanel;
    Label2: TLabel;
    cmbPerfil: TDBLookupComboBox;
    btnAceptar: TBitBtn;
    btnCancelar: TBitBtn;
    dbgPerNoAsigna: TDBGrid;
    btnEliminar: TBitBtn;
    btnAgregar: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label5: TLabel;
    Label6: TLabel;
    dbgPerAsigna: TDBGrid;
    dsOpciones: TDataSource;
    dsPerNoAsigna: TDataSource;
    dsPerAsigna: TDataSource;
    dsSecciones: TDataSource;
    pnlUsuario: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    edtUsuario: TDBEdit;
    edtContarsena: TDBEdit;
    edtNombre: TDBEdit;
    edtApe: TDBEdit;
    Label8: TLabel;
    dblSecciones: TDBLookupComboBox;
    Label9: TLabel;
    DBEdit1: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure btnAceptarClick(Sender: TObject);
    procedure cmbPerfilClick(Sender: TObject);
    procedure btnAgregarClick(Sender: TObject);
    procedure btnEliminarClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure edtUsuarioExit(Sender: TObject);
  private
    { Private declarations }
  public
    procedure Agregar;
    procedure Eliminar;
    procedure FiltraPerfiles(Perfil: string);
    function UsuarioAsigna(Usuario: string): boolean;
  end;

var
  dlgUsuarios: TdlgUsuarios;

implementation

uses uValidaciones, udmConexion, uVarSesion;

{$R *.dfm}

procedure TdlgUsuarios.FormCreate(Sender: TObject);
begin
  with dmConexion do
  begin
    cdsOpciones.Close;
    cdsOpciones.Open;
    cdsPerNoAsigna.Close;
    cdsPerNoAsigna.Params.ParamByName('Usuario').Value := cdsUsuarios.FieldByName('usu_cusuario').Text;
    cdsPerNoAsigna.Open;
    cdsPerAsigna.Close;
    cdsPerAsigna.Params.ParamByName('Usuario').Value := cdsUsuarios.FieldByName('usu_cusuario').Text;
    cdsPerAsigna.Open;
    cdsSecciones.Close;
    cdsSecciones.Open;
    cdsOpciones.First;
  end; // with

  cmbPerfil.KeyValue := 100;
  FiltraPerfiles('100');

  if not assigned(dsBase.DataSet) then
    dsBase.DataSet := dmConexion.cdsUsuarios;
  inherited;
end;

procedure TdlgUsuarios.FiltraPerfiles(Perfil: string);
begin
  with dmConexion.cdsPerNoAsigna do
  begin
    Filtered := False;
    Filter := 'PER_NCOD_PADRE = ' + Perfil;
    Filtered := True;
  end; // with

  with dmConexion.cdsPerAsigna do
  begin
    Filtered := False;
    Filter := 'PER_NCOD_PADRE = ' + Perfil;
    Filtered := True;
  end; // with
end;

procedure TdlgUsuarios.Agregar;
begin
  with dmConexion do
  begin
    if cdsUsuarios.State in [dsEdit, dsInsert] then
    begin
      cdsUsuarios.CheckBrowseMode;
      if cdsUsuarios.ApplyUpdates(0) > 0 then
        Abort;
    end;
    with cdsPerAsigna do
    begin
      Append;
      FieldByName('usu_cusuario').Text := cdsUsuarios.FieldByName('usu_cusuario').Text;
      FieldByName('per_ncodigo').Text := cdsPerNoAsigna.FieldByName('per_ncodigo').Text;
      FieldByName('per_ncod_padre').Text := cdsPerNoAsigna.FieldByName('per_ncod_padre').Text;
      FieldByName('upu_cestado').Text := 'A';
      FieldByName('upu_cusuario').Text := VarSesion.Usuario;
      FieldByName('ele_ncodigo').AsInteger := 1;
      // FieldByName('upu_fecha').AsDateTime  := GetFecha;
      CheckBrowseMode;
      if ApplyUpdates(0) > 0 then
        Abort;
    end;
    cdsPerNoAsigna.Delete;
  end;
end;

procedure TdlgUsuarios.Eliminar;
begin
  with dmConexion do
  begin
    cdsPerAsigna.Delete;
    if cdsPerAsigna.ApplyUpdates(0) > 0 then
      Abort;
    cdsPerNoAsigna.Close;
    cdsPerNoAsigna.Params.ParamByName('Usuario').Value := cdsUsuarios.FieldByName('usu_cusuario').Text;
    cdsPerNoAsigna.Open;
  end;
end;

procedure TdlgUsuarios.btnAceptarClick(Sender: TObject);
begin
  if not ValidarComponentesPanel(pnlUsuario) then
    Exit;

  if not UsuarioAsigna(edtUsuario.Text) then
    ModalResult := mrOk
  else
    edtUsuario.SetFocus;
end;

procedure TdlgUsuarios.cmbPerfilClick(Sender: TObject);
begin
  inherited;
  FiltraPerfiles(dmConexion.cdsOpciones.FieldByName('PER_NCOD_PADRE').Text);
end;

procedure TdlgUsuarios.btnAgregarClick(Sender: TObject);
begin
  Agregar;
end;

procedure TdlgUsuarios.btnEliminarClick(Sender: TObject);
begin
  with dmConexion.cdsPerNoAsigna do
  begin
    First;
    while not Eof do
      Agregar;
  end; // with
end;

procedure TdlgUsuarios.BitBtn2Click(Sender: TObject);
begin
  Eliminar;
end;

procedure TdlgUsuarios.BitBtn1Click(Sender: TObject);
begin
  with dmConexion.cdsPerAsigna do
  begin
    First;
    while not Eof do
      Eliminar;
  end; // with
end;

function TdlgUsuarios.UsuarioAsigna(Usuario: string): boolean;
begin
  if dsBase.DataSet.State in [dsEdit, dsBrowse] then
  begin
    Result := false;
    Exit;
  end;
  dmConexion.cdsBuscaUsuario.Close;
  dmConexion.cdsBuscaUsuario.Params.ParamByName('Usuario').Value := Usuario;
  dmConexion.cdsBuscaUsuario.Open;
  if not dmConexion.cdsBuscaUsuario.IsEmpty then
  begin
    Application.MessageBox('Este nombre de usuario se encuentra asignado. Por favor intente con otro', 'Usuario asignado', MB_OK + MB_ICONWARNING);
    Result := True;
    Exit;
  end;
  Result := not dmConexion.cdsBuscaUsuario.IsEmpty;
end;

procedure TdlgUsuarios.edtUsuarioExit(Sender: TObject);
begin
  inherited;
  UsuarioAsigna(edtUsuario.Text);
end;

end.
