inherited fGenerarPlano: TfGenerarPlano
  Left = 0
  Top = 0
  Caption = 'Generar Archivs Planos'
  ClientHeight = 460
  ClientWidth = 794
  ExplicitLeft = -13
  ExplicitWidth = 800
  ExplicitHeight = 489
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlAreaTrabajo: TPanel
    Width = 794
    Height = 387
    ExplicitWidth = 794
    ExplicitHeight = 387
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 794
      Height = 387
      Align = alClient
      BevelInner = bvLowered
      Color = clWhite
      Ctl3D = True
      ParentBackground = False
      ParentCtl3D = False
      TabOrder = 0
      object Panel1: TPanel
        Left = 11
        Top = 295
        Width = 770
        Height = 81
        BevelInner = bvLowered
        Color = clWhite
        ParentBackground = False
        TabOrder = 0
        object bitnGenerarPlano: TBitBtn
          Left = 278
          Top = 22
          Width = 185
          Height = 37
          Caption = 'Generar Plano'
          Glyph.Data = {
            F6060000424DF606000000000000360000002800000018000000180000000100
            180000000000C0060000120B0000120B00000000000000000000FF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFE7E7E7C1C2C3
            B4B4B3A8A8A8A7A7A7AAAAAAB6B6B5CFCFCFF3F3F3FF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFE9E9E9B3
            B3B2A88D6EC0884BCD893DD38A3AD58B39D18A3BC8873FB68956A79782C5C5C5
            F9F9F9FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFCFCFCFA78F74D08A3DE99232F2952FFCA039FFA33DFFA43EFEA23CF79B35F0
            942FE49033BD8544A5A29DEAEAEAFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
            FF00FFFF00FFC7C7C6B78B58ED9533F99D37FFAE4AFFB04FFFAD4EFFAB4DFFAB
            4DFFAC4EFFAD4EFFB04EFFAD48F49831D98F3BAB977EEAEAEAFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFD9D9D9C08E56F39934FFA945FFAF50FCAA4EF9A84D
            F9A84DF9A84DF9A84DF9A84DF9A84DFAA94DFDAB4EFFB151F79D37E69438AB9D
            8DF5F5F5FF00FFFF00FFFF00FFFF00FFF3F3F3B89770F29B37FFAE4BFDAC50FB
            AB4FFCAC4FFFAE50FFB051FFB152FFB152FFB051FFAE50FCAC4FFBAB4FFBAB4F
            FFB051F69E38E0943ECABEABFF00FFFF00FFFF00FFFF00FFCBC3BAE6993EFAA5
            42FDAE51FDAE51FFB152FFB454FFB755FFB552FFAA46FAA541FFAD4AFFB755FF
            B454FFB152FDAE51FDAE51FFB153F59E37C99252F0F0F0FF00FFFF00FFF8F8F8
            CB9C62F49E38FFB253FFB153FFB454FFB756FFBB58FAA43EF6A13BF6AA4CF3AC
            57F3A546F49E38FFAE4AFFBA57FFB856FFB555FFB253FEAD4CEE9E3DC7BAABFF
            00FFFF00FFE6E0DAE49C45F8A848FFB456FFB657FFB958FFBD5AF5A13CF2A84F
            FCE6CAFEF9F3FEFCF8FDF7EFF7CC94F6A23FFFB049FFAF49FFAE48FFAC47FAA8
            46F5A13BE5B169FF00FFFF00FFE1D3BEF1A13EFFB455FFB858FFBA59FFBD5BFF
            B450EBA247FCEEDBFF00FFFF00FFFF00FFFF00FFFF00FFF8B35AF6B159F9B35A
            F6B159F4AF59F1AD58EFAD5AF8C986FF00FFFF00FFD5BD99EEA03EFFBB5BFFBC
            5CFFBF5DFFBF5DEFA23EE6BA7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFE1C295
            EBA03EFFC05EFFC05EFFC15EFFBD5AE99F41DCC29EFF00FFFF00FFFF00FF8B8B
            8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8BFF
            00FFFF00FFE4C89DEEA442FFC461FFC461FFC461FFC05DE8A142C9AE85FF00FF
            FF00FFFF00FFFFB749FFB749FFB749FFB749FFB749FFB749FFB749FFB749FFB7
            49FFB749FFB749FF00FFFF00FFF4DDBEF4A944FFC964FFC864FFC763FFC562F3
            A946D6A156D6D6D6FF00FFFF00FFFEFDF9FFBA4BFFBA4BFFDC6DFFDC6DFFDC6D
            FFDC6DFFDC6DFFDC6DFFDC6DFFBA4BFF00FFFF00FFF3ECE1F2AB4BFFC661FFCC
            67FFCA66FFC865FFC561FAB44DBE9E69C0C0C1D3D5D9E4E4E4CFCFCFF1A946FF
            C764FFC865FFC865FFC865FFC865FFC865FFC764F1A946FF00FFFF00FFFDFBF8
            E8B46CFFB951FFD16AFFCE69FFCB67FFCB67FFC55CFABE52CEA662B69D72B19A
            76B39468DBA04EFFBA56FFCC67FFCC67FFCC67FFCC67FFCC67FFCA66F3AC48FF
            00FFFF00FFFF00FFF9E0BBFBB651FFD26AFFD36DFFD06BFFCE6AFFD06BFFD86D
            FFC554FCC354F8C155FFC554FFBD59FFCE6AFFD06BFFD06BFFD06BFFD06BFFD0
            6BFFCE69F5AF4BFF00FFFF00FFFF00FFFFFDFCF6C573FFBD53FFDA71FFD66FFF
            D36DFFD16CFFD36DFFDD72FFE072FFDD6FFFE174FFD76FFFD26CFFD36DFFD56E
            FFD56EFFD56EFFD46EFFD26CF7B24DFF00FFFF00FFFF00FFFF00FFF1F4E3F8C3
            62FFC95CFFDE73FFDA71FFD770FFD46EFFD46EFFD56EFFD66FFFD46EFFD56EFF
            D770FFDA71FFDC72FFDE73FFDD72FFDB72FFD66FFAB64FFF00FFFF00FFFF00FF
            FF00FFFF00FFFCEBCAF9C967FFC759FFE175FFE075FFDD74FFDB73FFDA72FFDA
            72FFDB73FFDD74FFE075FFE377FFDF71FFC758FFC658FFC256FFDD73FEB952FF
            00FFFF00FFFF00FFFF00FFFF00FFFF00FFFDF4E3FAD47FFECC5BFFD261FFE373
            FFE879FFE778FFE778FFE979FFE97AFFDE6DFFCD5BFCCF61FAD783FEFAF2FFCC
            5AFFC657FFC055FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFEFDFC
            EAC0F9D681FDD162FFD05EFFD05EFFD05EFFD05EFFD15EFAD26DF9DB94FDEFD3
            FF00FFFF00FFFF00FFFFCC5CFFC659FF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFEFDF8FCF2DDFCEDC9FBE8B5FBE8B3FBE8B8FDF1D6FD
            F6E7FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFCB5BFF00FF}
          TabOrder = 0
          OnClick = bitnGenerarPlanoClick
        end
      end
      object pnlFiltros: TPanel
        Left = 11
        Top = 14
        Width = 770
        Height = 275
        BevelInner = bvLowered
        Color = clWhite
        ParentBackground = False
        TabOrder = 1
        object rgTipoPlano: TRadioGroup
          Left = 28
          Top = 195
          Width = 202
          Height = 73
          Caption = 'Plano a Generar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Reporte de Asignaci'#243'n'
            'Reporte de Gesti'#243'n'
            'Reporte de Docs Recolectados')
          ParentFont = False
          TabOrder = 0
        end
        object rgFiltro: TRadioGroup
          Left = 28
          Top = 20
          Width = 298
          Height = 42
          Caption = 'Generar por:'
          Columns = 2
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ItemIndex = 0
          Items.Strings = (
            'N'#250'mero de Orden'
            'Fecha')
          ParentFont = False
          TabOrder = 1
          OnClick = rgFiltroClick
        end
        object pnFecha: TPanel
          Left = 28
          Top = 118
          Width = 435
          Height = 69
          BevelInner = bvLowered
          Ctl3D = False
          ParentColor = True
          ParentCtl3D = False
          TabOrder = 2
          object gbFechaHoraFin: TGroupBox
            Left = 223
            Top = 7
            Width = 202
            Height = 54
            TabOrder = 1
            object Label1: TLabel
              Left = 9
              Top = 4
              Width = 34
              Height = 15
              Caption = 'Fecha'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object Label4: TLabel
              Left = 107
              Top = 4
              Width = 27
              Height = 15
              Caption = 'Hora'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object dtFechaFin: TDateTimePicker
              Left = 9
              Top = 20
              Width = 85
              Height = 21
              CalColors.TitleBackColor = clGreen
              CalColors.TitleTextColor = clLime
              CalColors.TrailingTextColor = clMoneyGreen
              Date = 0.412932210645522000
              Time = 0.412932210645522000
              TabOrder = 0
            end
            object dtHoraFin: TDateTimePicker
              Left = 107
              Top = 20
              Width = 75
              Height = 21
              CalColors.TitleBackColor = clGreen
              CalColors.TrailingTextColor = clMoneyGreen
              Date = 0.416666666666666700
              Format = 'HH:mm'
              Time = 0.416666666666666700
              DragMode = dmAutomatic
              Kind = dtkTime
              TabOrder = 1
            end
          end
          object gbFechaHoraIni: TPanel
            Left = 11
            Top = 7
            Width = 202
            Height = 54
            BevelInner = bvLowered
            ParentColor = True
            TabOrder = 0
            object lblFechaIni: TLabel
              Left = 9
              Top = 4
              Width = 34
              Height = 15
              Caption = 'Fecha'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object lblHoraIni: TLabel
              Left = 107
              Top = 4
              Width = 27
              Height = 15
              Caption = 'Hora'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
              Transparent = True
            end
            object dtFechaIni: TDateTimePicker
              Left = 9
              Top = 20
              Width = 85
              Height = 21
              CalColors.TitleBackColor = clGreen
              CalColors.TitleTextColor = clLime
              CalColors.TrailingTextColor = clMoneyGreen
              Date = 0.412932210645522000
              Time = 0.412932210645522000
              TabOrder = 0
            end
            object dtHoraIni: TDateTimePicker
              Left = 107
              Top = 20
              Width = 75
              Height = 21
              CalColors.TitleBackColor = clGreen
              CalColors.TrailingTextColor = clMoneyGreen
              Date = 0.416666666666666700
              Format = 'HH:mm'
              Time = 0.416666666666666700
              DragMode = dmAutomatic
              Kind = dtkTime
              TabOrder = 1
            end
          end
        end
        object pnSolicitud: TPanel
          Left = 28
          Top = 65
          Width = 130
          Height = 47
          BevelInner = bvLowered
          ParentColor = True
          TabOrder = 3
          object lblNumSolicitud: TLabel
            Left = 8
            Top = 3
            Width = 84
            Height = 15
            Caption = 'N'#250'm. de Orden'
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
          object edtNumOrd: TEdit
            Left = 8
            Top = 20
            Width = 110
            Height = 21
            TabOrder = 0
            OnExit = edtNumOrdExit
          end
        end
        object Panel3: TPanel
          Left = 493
          Top = 20
          Width = 258
          Height = 245
          BevelInner = bvLowered
          Ctl3D = False
          ParentColor = True
          ParentCtl3D = False
          TabOrder = 4
        end
      end
      object MemoRespuesta: TMemo
        Left = 520
        Top = 48
        Width = 233
        Height = 217
        Lines.Strings = (
          'MemoRespuesta')
        ReadOnly = True
        TabOrder = 2
      end
    end
  end
  inherited pnlOpciones: TPanel
    Width = 794
    ExplicitWidth = 794
  end
  object OpenDialog1: TOpenDialog
    Left = 720
    Top = 120
  end
end
