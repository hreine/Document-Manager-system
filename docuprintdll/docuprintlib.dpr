library docuprintlib;

{ Important note about DLL memory management: ShareMem must be the
  first unit in your library's USES clause AND your project's (select
  Project-View Source) USES clause if your DLL exports any procedures or
  functions that pass strings as parameters or function results. This
  applies to all strings passed to and from your DLL--even those that
  are nested in records and classes. ShareMem is the interface unit to
  the BORLNDMM.DLL shared memory manager, which must be deployed along
  with your DLL. To avoid using BORLNDMM.DLL, pass string information
  using PChar or ShortString parameters. }

uses
  SysUtils,
  Classes, Dialogs, DB, RPDevice, Printers, INIFiles,
  Unit2 in 'Unit2.pas' { dmEOffice: TDataModule } ;


{$R *.res}




function Impf(ApplicationPath: AnsiString; carncodigo: Double;
  printerindex: Integer): Integer; overload; stdcall;
begin
  try
    if dmEOffice = nil then
      dmEOffice := TdmEOffice.Create(nil);
    dmEOffice.CargaParamConexion(ApplicationPath);
    try
      rpdev.SelectPrinter(Printer.Printers[printerindex], true);
      dmEOffice.imprimirDocumentos(carncodigo, false);
      if dmEOffice.ZConnSimes.Connected then
        dmEOffice.ZConnSimes.Disconnect;
      Result := 1;
    finally
      // Ini.Free;
      // dmEOffice.Free;
    end;
  except
    on E: Exception do
    begin
      Result := 0;
      ShowMessage('Error en la impresion de documentos' + E.Message);
    end;
  end;
end;

function ImpRemision(NombreUsuario,ApplicationPath: AnsiString; remncodigo: Double): Integer;
  overload; stdcall;
begin
    if dmEOffice = nil then
      dmEOffice := TdmEOffice.Create(nil);
     dmEOffice.CargaParamConexion(ApplicationPath);
     dmEOffice.ImprimirRemision(NombreUsuario,remncodigo);
  Result := 1;
end;

function ImpManifiesto(NombreUsuario,ApplicationPath: AnsiString; manncodigo: Double): Integer;
  overload; stdcall;
begin
    if dmEOffice = nil then
      dmEOffice := TdmEOffice.Create(nil);

     dmEOffice.CargaParamConexion(ApplicationPath);
    // dmEOffice.ImprimirRemision(NombreUsuario,remncodigo);
  Result := 1;
end;

function ImpLabelAsociacion(NombreUsuario,ApplicationPath: AnsiString; carncodigo: Double): Integer;
  overload; stdcall;
begin
    if dmEOffice = nil then
      dmEOffice := TdmEOffice.Create(nil);
     dmEOffice.CargaParamConexion(ApplicationPath);
    // dmEOffice.ImprimirRemision(NombreUsuario,remncodigo);
  Result := 1;
end;


exports
  Impf(ApplicationPath: AnsiString; carncodigo: Double;printerindex: Integer)name 'Impf',
  ImpRemision(NombreUsuario,ApplicationPath: AnsiString; remncodigo: Double)  name 'ImpRemision',
  ImpManifiesto(NombreUsuario,ApplicationPath: AnsiString; manncodigo: Double) name 'ImpManifiesto',
  ImpLabelAsociacion(NombreUsuario,ApplicationPath: AnsiString; carncodigo: Double) name 'ImpLabelAsociacion';

begin

end.
