unit UdmMain;

interface

uses
  System.SysUtils, System.Classes,Vcl.Forms,  Data.DB,CodeSiteLogging,System.IOUtils,System.IniFiles,
  IdBaseComponent, IdCoder, IdCoder3to4, IdCoderMIME, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.PG, FireDAC.Phys.PGDef, FireDAC.Comp.Client, FireDAC.VCLUI.Wait,
  FireDAC.Comp.UI;

type
  TDtmMain = class(TDataModule)
    IdDecoderMIME1: TIdDecoderMIME;
    FDConnSimes: TFDConnection;
    FDTransactionSimes: TFDTransaction;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
    procedure FDConnSimesAfterConnect(Sender: TObject);
    procedure FDConnSimesAfterDisconnect(Sender: TObject);
    procedure FDConnSimesAfterCommit(Sender: TObject);
    procedure FDConnSimesAfterStartTransaction(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
     RaveFiles:string;
  end;

var
  DtmMain: TDtmMain;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDtmMain.DataModuleCreate(Sender: TObject);
var
 Ini: TIniFile;
 ApplicationPath:string;
begin
 ApplicationPath:=ExtractFilePath (Application.ExeName);
 Ini := TIniFile.Create( ApplicationPath + 'dms.ini' );
 try

  //FDPhysPgDriverLink.DriverID := 'PG';
  //FDPhysPgDriverLink.VendorHome:=ExtractFilePath (Ini.ReadString('ZDB','LibraryLocation','C:\DMS\db_drv\libpq.dll'));
  //FDPhysPgDriverLink.VendorLib:=Ini.ReadString('ZDB','LibraryLocation','C:\DMS\db_drv\libpq.dll');
  FDConnSimes.DriverName:='PG';
  FDConnSimes.ConnectionDefName:='';
  FDConnSimes.Connected:=False;
  FDConnSimes.LoginPrompt := False;
  FDConnSimes.Params.Add('Server='+Ini.ReadString('ZDB','HostName','192.168.0.15'));
  FDConnSimes.Params.Database := Ini.ReadString('ZDB','Database','simes');
  FDConnSimes.Params.UserName:=IdDecoderMIME1.DecodeString(Ini.ReadString('ZDB','User','postgres'));
  FDConnSimes.Params.Password:= IdDecoderMIME1.DecodeString(Ini.ReadString('ZDB','Password','root'));

  RaveFiles:=Ini.ReadString('GENERAL','RaveFiles','C:\Reportes')+PathDelim;
 finally
  Ini.Free;
 end;
end;

procedure TDtmMain.DataModuleDestroy(Sender: TObject);
begin
  if FDConnSimes.Connected then FDConnSimes.Connected:=False;
end;

procedure TDtmMain.FDConnSimesAfterCommit(Sender: TObject);
begin
  CodeSite.Send('Commit transaccion');
end;

procedure TDtmMain.FDConnSimesAfterConnect(Sender: TObject);
begin
     CodeSite.Send('Conecto con base de datos');
end;

procedure TDtmMain.FDConnSimesAfterDisconnect(Sender: TObject);
begin
 CodeSite.Send('Desconecto con base de datos');
end;

procedure TDtmMain.FDConnSimesAfterStartTransaction(Sender: TObject);
begin
    CodeSite.Send('Inicio transaccion:');
end;

end.
