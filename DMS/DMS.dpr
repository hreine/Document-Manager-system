program DMS;

uses
  Vcl.Forms,
  Controls,
  Classes,
  Vcl.Themes,
  Vcl.Styles,
  FireDAC.VCLUI.Wait,
  uExploracion in 'view\plantillas\uExploracion.pas' {fExploracion},
  UMain in 'UMain.pas' {FrmMain},
  uInicio in 'view\uInicio.pas' {fInicio},
  UFunciones in 'utilidades\UFunciones.pas',
  uVarSesion in 'utilidades\uVarSesion.pas',
  MD5 in 'utilidades\MD5.pas',
  Hashes in 'utilidades\Hashes.pas',
  cHash in 'utilidades\cHash.pas',
  udmUsuarios in 'model\udmUsuarios.pas' {dmUsuarios: TDataModule},
  UdmMain in 'model\UdmMain.pas' {DtmMain: TDataModule},
  UCargaEoffice in 'view\ordenes\UCargaEoffice.pas' {FrmCargaEoffice},
  UdmOrdenes in 'model\UdmOrdenes.pas' {DMOrdenes: TDataModule},
  UAsociacion in 'view\ordenes\UAsociacion.pas' {FrmAsociacion},
  UdmAsociacion in 'model\UdmAsociacion.pas' {DtmAsociacion: TDataModule},
  UCiudad in 'view\maestros\UCiudad.pas' {FrmCiudad},
  UdmImpresion in 'model\UdmImpresion.pas' {DtmImpresion: TDataModule},
  UMaestros in 'model\UMaestros.pas' {DtmMaestros: TDataModule},
  UImpresion in 'view\UImpresion.pas' {FrmImpresion},
  uConsultarGp in 'view\uConsultarGp.pas' {FrmConsGuia},
  UdmReportes in 'model\UdmReportes.pas' {DtmReportes: TDataModule},
  uReportes in 'view\reportes\uReportes.pas' {fReportes},
  UAgenda in 'view\UAgenda.pas' {FrmAgenda},
  uCrearRemision in 'view\remision\uCrearRemision.pas' {FrmCrearRemision},
  uRecibirRemision in 'view\remision\uRecibirRemision.pas' {fRecibirRemision},
  UdmManifiesto in 'model\UdmManifiesto.pas' {DtmManifiesto: TDataModule},
  UplantillaMaestros in 'view\plantillas\UplantillaMaestros.pas' {FrmPlantillaMaestros},
  UOficinas in 'view\maestros\UOficinas.pas' {FrmOficinas},
  UDocumentos in 'view\maestros\UDocumentos.pas' {FrmPlantillaMaestros1},
  UPrivilegios in 'view\maestros\UPrivilegios.pas' {FrmPrivilegios},
  uManifiesto in 'view\manifiesto\uManifiesto.pas' {fManifiesto},
  UUsuarios1 in 'view\maestros\UUsuarios1.pas' {FrmUsuarios1},
  uGenerarPlano in 'view\reportes\uGenerarPlano.pas' {fGenerarPlano};

{$R *.res}

begin

  Application.Initialize;
  TStyleManager.TrySetStyle('Iceberg Classico');
  Application.Title := 'DMS - Delivery Manager System';
  Application.Hint := 'DMS - Delivery Manager System';
  Application.CreateForm(TDtmMain, DtmMain);
  try
     fInicio:= TfInicio.Create(nil);
     if fInicio.ShowModal = mrOk then
          begin
            Application.CreateForm(TFrmMain, FrmMain);
            Application.MainFormOnTaskbar := True;
            Application.MainForm.WindowState := wsMaximized;
          end;
          //Application.ExeName
   finally
      Application.ProcessMessages;
      Application.Run;
    end;
end.
