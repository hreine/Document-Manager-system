inherited FrmPlantillaMaestros1: TFrmPlantillaMaestros1
  Caption = 'Documentos'
  ExplicitWidth = 800
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlAreaTrabajo: TPanel
    ExplicitLeft = 0
    ExplicitTop = 73
    ExplicitWidth = 784
    ExplicitHeight = 468
    inherited PGPrincipal: TPageControl
      ExplicitHeight = 468
      inherited TSListado: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 776
        ExplicitHeight = 440
        inherited cxGridMaestro: TcxGrid
          ExplicitWidth = 776
          ExplicitHeight = 440
        end
      end
      inherited TSFormulario: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 776
        ExplicitHeight = 440
        inherited PnlFormulario: TPanel
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 776
          ExplicitHeight = 440
        end
      end
    end
  end
  inherited pnlOpciones: TPanel
    inherited DBNavPrincipal: TDBNavigator
      Hints.Strings = ()
    end
  end
  inherited dxStatusBarMaestros: TdxStatusBar
    ExplicitTop = 541
    ExplicitWidth = 784
  end
end
