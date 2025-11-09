unit UAsociacion;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uExploracion, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.DBCGrids, Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids,
  Vcl.DBGrids, Data.DB, Vcl.Mask, frxClass, System.RegularExpressions,
  Data.Bind.EngExt, Vcl.Bind.DBEngExt, System.Rtti, System.Bindings.Outputs,
  Data.Bind.Components, CodeSiteLogging;

type
  TFrmAsociacion = class(TfExploracion)
    pnlTop: TPanel;
    lblOrden: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Image2: TImage;
    edtNroOrden: TEdit;
    btnDer: TBitBtn;
    btnIzq: TBitBtn;
    pnlCodigo: TPanel;
    Label3: TLabel;
    edtCodigo: TEdit;
    RgCriterio: TRadioGroup;
    BtnBuscarRegistro: TSpeedButton;
    SpdBtnBuscaOrden: TSpeedButton;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    DBEditRazonSocial: TDBEdit;
    DSOrden: TDataSource;
    DBEditNegocio: TDBEdit;
    Label1: TLabel;
    DBEditFaltantes: TDBEdit;
    Label2: TLabel;
    DBEditAsociados: TDBEdit;
    Label4: TLabel;
    DBEditNombre: TDBEdit;
    DSCargue: TDataSource;
    DSMedios: TDataSource;
    Label5: TLabel;
    DBEditIdentificacion: TDBEdit;
    DSAsociados: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure SpdBtnBuscaOrdenClick(Sender: TObject);
    procedure BtnBuscarRegistroClick(Sender: TObject);
    procedure edtNroOrdenKeyPress(Sender: TObject; var Key: Char);
    procedure edtCodigoKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAsociacion: TFrmAsociacion;

implementation

{$R *.dfm}

uses UdmAsociacion, uVarSesion;

procedure TFrmAsociacion.BtnBuscarRegistroClick(Sender: TObject);
var
 valorcodigo : String;
 regexpr : TRegEx;
 match   : TMatch;
begin

    DtmAsociacion.FDQryCarguebyord.Close;
    DtmAsociacion.FDQryCarguebyord.ParamByName('ord_ncodigo').Value:=edtNroOrden.Text;
    DtmAsociacion.FDQryCarguebyord.ParamByName('car_casociacion').Value:=edtCodigo.Text;
    DtmAsociacion.FDQryCarguebyord.Open;
    edtCodigo.Clear;

    CodeSite.Send('Asociacion =[Referencia:'+edtCodigo.Text+' ]');


    if  DtmAsociacion.FDQryCarguebyord.IsEmpty then
    begin
     DtmAsociacion.FDQryMediosByCargue.Close;
     ShowMessage('Busqueda sin resultado');
     edtCodigo.Clear;
     edtCodigo.SetFocus;
    end
    else begin
      DtmAsociacion.FDQryMediosByCargue.Close;
      DtmAsociacion.FDQryMediosByCargue.ParamByName('car_ncodigo').Value := DtmAsociacion.FDQryCarguebyord.FieldByName('car_ncodigo').Value;
      DtmAsociacion.FDQryMediosByCargue.Open;

      if not DtmAsociacion.FDQryMediosByCargue.IsEmpty then
        begin
        DtmAsociacion.FDQryMediosByCargue.First;
         while not DtmAsociacion.FDQryMediosByCargue.Eof do
          begin
            valorcodigo:='';
            if InputQuery('Digite el Medio '+DtmAsociacion.FDQryMediosByCargue.FieldByName('med_cnombre').AsString+':',DtmAsociacion.FDQryMediosByCargue.FieldByName('med_cnombre').AsString,valorcodigo) then
            begin
              if valorcodigo =':Q' then Exit;
              //valida medio con patron e inventario
              regexpr := TRegEx.Create(DtmAsociacion.FDQryMediosByCargue.FieldByName('med_cregex').AsString,[roIgnoreCase,roMultiline]);
              match := regexpr.Match(valorcodigo);
              if match.Success then
              begin
              {

                 DtmAsociacion.ZQryInventarioByItem.Close;
                 DtmAsociacion.ZQryInventarioByItem.ParamByName('pinv_ccodigo').AsString := valorcodigo;
                 DtmAsociacion.ZQryInventarioByItem.ParamByName('pmed_ncodigo').Value := DtmAsociacion.ZQryMediosByCarguemed_ncodigo.Value;
                 DtmAsociacion.ZQryInventarioByItem.Open;

                 if DtmAsociacion.ZQryInventarioByItem.IsEmpty then
                 begin
                   ShowMessage('El valor digitado no esta en el inventario');
                   Continue;
                 end;

                 }
                  if DtmAsociacion.FDQryMediosByCargue.FieldByName('med_casignacion').AsString = 'A' then //Comparacion  Obligatoria con la Base
                  begin
                   if DtmAsociacion.FDQryMediosByCargue.FieldByName('rcm_casociacion').Value <> valorcodigo then
                   begin
                     ShowMessage('El valor digitado no corresponde con la base');
                     Continue;
                   end;
                end else
                if (DtmAsociacion.FDQryMediosByCargue.FieldByName('med_casignacion').AsString ='L') or (DtmAsociacion.FDQryMediosByCargue.FieldByName('med_casignacion').AsString = 'O') then //Libre con inventario
                begin
                     // que se valida si es libre.
                end else
                begin
                 ShowMessage('El medio no esta corectamente configurado');
                   Continue;
                end;

                CodeSite.Send('Asociacion =[Referencia:'+edtCodigo.Text+';'+DtmAsociacion.FDQryMediosByCargue.FieldByName('med_cnombre').AsString+':'+valorcodigo+']');


                DtmAsociacion.FDQryZMedios.Close;
                DtmAsociacion.FDQryZMedios.Params.ParamByName('rcm_ncodigo').Value:=DtmAsociacion.FDQryMediosByCargue.FieldByName('rcm_ncodigo').Value;
                if DtmAsociacion.FDQryMediosByCargue.FieldByName('med_casignacion').AsString = 'A' then
                begin
                  DtmAsociacion.FDQryZMedios.Params.ParamByName('rcm_casociacion').Value:=valorcodigo;
                end
                else begin
                  DtmAsociacion.FDQryZMedios.Params.ParamByName('rcm_casociacion').Value:=valorcodigo;
                end;
                DtmAsociacion.FDQryZMedios.Params.ParamByName('rcm_cestado').Value:= 'A';
                DtmAsociacion.FDQryZMedios.Params.ParamByName('aud_cusuario').Value:= VarSesion.Usuario;
                DtmAsociacion.FDQryZMedios.ExecSQL;

                //DtmAsociacion.ZQryMediosByCargue.Edit;
                //if DtmAsociacion.ZQryMediosByCarguemed_casignacion.AsString <> 'A' then DtmAsociacion.ZQryMediosByCarguercm_casociacion.Value:= valorcodigo;
                //DtmAsociacion.ZQryMediosByCarguercm_cestado.Value:= 'A';
                //DtmAsociacion.ZQryMediosByCargueaud_cusuario.Value:= VarSesion.Usuario;
                //DtmAsociacion.ZQryMediosByCargue.Post;

                DtmAsociacion.FDQryMediosByCargue.Next;
              end
              else begin
                 CodeSite.Send('Asociacion =[Referencia:'+edtCodigo.Text+';'+DtmAsociacion.FDQryMediosByCargue.FieldByName('med_cnombre').AsString+':'+valorcodigo+'][El valor digitado no es valido]');
                 ShowMessage('El valor digitado no es valido');
              end;
            end;
          end;
           if DtmAsociacion.FDQryMediosByCargue.Eof then
           begin
               DtmAsociacion.FDStoredProcAsociacion.Connection.StartTransaction;
               try
                 DtmAsociacion.FDStoredProcAsociacion.ParamByName('p_ncarcodigo').AsFMTBCD:=DtmAsociacion.FDQryCarguebyordcar_ncodigo.AsFloat;
                 DtmAsociacion.FDStoredProcAsociacion.ParamByName('p_cusucodigo').Value:= VarSesion.Usuario;
                 DtmAsociacion.FDStoredProcAsociacion.ExecProc;
                 DtmAsociacion.FDStoredProcAsociacion.Connection.Commit;

                 DtmAsociacion.FDQryAsociadosBarras.Close;
                 DtmAsociacion.FDQryAsociadosBarras.ParamByName('car_ncodigo').AsFMTBCD:=DtmAsociacion.FDQryCarguebyordcar_ncodigo.AsFloat;
                 DtmAsociacion.FDQryAsociadosBarras.Open;
                 if not DtmAsociacion.FDQryAsociadosBarras.IsEmpty then DtmAsociacion.frxReportBarras.ShowReport();

                 DtmAsociacion.FDQryMediosByCargue.Close;
                 DtmAsociacion.FDQryCarguebyord.Close;

                 DtmAsociacion.FDQryOrdenesbyCodigo.Refresh;
                 DtmAsociacion.FDQryAsociados.Refresh;

                except on E: Exception do
                  begin
                    ShowMessage(E.Message);
                    DtmAsociacion.FDStoredProcAsociacion.Connection.Rollback;
                  end;
              end;

           end;
        end;
    end;
end;

procedure TFrmAsociacion.edtCodigoKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if Key = #32 then
  begin
    Key := #0;
    Exit;
  end
  else if Key = #13 then
    BtnBuscarRegistro.Click;
end;

procedure TFrmAsociacion.edtNroOrdenKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if Key = #32 then
  begin
    Key := #0;
    Exit;
  end
  else if Key = #13 then
    SpdBtnBuscaOrden.Click;
end;

procedure TFrmAsociacion.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DtmAsociacion.FDQryCarguebyord.Close;
  DtmAsociacion.FDQryMediosByCargue.Close;
  DtmAsociacion.FDQryOrdenesbyCodigo.Close;
end;

procedure TFrmAsociacion.FormCreate(Sender: TObject);
begin
  if DtmAsociacion = nil then
     Application.CreateForm(TDtmAsociacion, DtmAsociacion);

  DtmAsociacion.FDQryCarguebyord.Close;
  DtmAsociacion.FDQryMediosByCargue.Close;
  DtmAsociacion.FdQryOrdenesbyCodigo.Close;

end;

procedure TFrmAsociacion.SpdBtnBuscaOrdenClick(Sender: TObject);
begin

  CodeSite.Send('Orden no: '+edtNroOrden.Text);
  DtmAsociacion.FDQryCarguebyord.Close;
  DtmAsociacion.FDQryMediosByCargue.Close;
  DtmAsociacion.FDQryAsociados.Close;

  DtmAsociacion.FDQryOrdenesbyCodigo.Close;
  DtmAsociacion.FDQryOrdenesbyCodigo.ParamByName('p_ord_ncodigo').Value:=edtNroOrden.Text;
  DtmAsociacion.FdQryOrdenesbyCodigo.Open;

  if DtmAsociacion.FDQryOrdenesbyCodigo.IsEmpty then
  begin
     ShowMessage('Busqueda sin resultado');
     edtNroOrden.Clear;
     edtNroOrden.SetFocus;
     edtCodigo.Enabled:=False;
     BtnBuscarRegistro.Enabled:=False;
     end
  else begin
       if DtmAsociacion.FDQryOrdenesbyCodigo.FieldByName('no_asociados').Value > 0 then
       begin
         DtmAsociacion.FDQryAsociados.Close;
         DtmAsociacion.FDQryAsociados.ParamByName('ord_ncodigo').Value:=DtmAsociacion.FDQryOrdenesbyCodigo.ParamByName('p_ord_ncodigo').Value;
         DtmAsociacion.FdQryAsociados.Open;

         edtCodigo.Enabled:=True;
         BtnBuscarRegistro.Enabled:=True;
         edtCodigo.Clear;
         edtCodigo.SetFocus;
       end else
       begin
          ShowMessage('No existen registros pendientes');
       end;
  end;

end;

end.

