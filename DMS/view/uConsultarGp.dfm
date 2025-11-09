inherited FrmConsGuia: TFrmConsGuia
  Left = 0
  Top = 0
  ActiveControl = edtGP
  Caption = 'DMS - Consultar Guia'
  ClientHeight = 602
  ClientWidth = 1031
  Font.Height = -19
  Font.Name = 'Segoe UI Light'
  Position = poScreenCenter
  OnShow = FormShow
  ExplicitWidth = 1037
  ExplicitHeight = 631
  PixelsPerInch = 96
  TextHeight = 25
  inherited pnlAreaTrabajo: TPanel
    Width = 1031
    Height = 529
    ExplicitWidth = 1031
    ExplicitHeight = 529
    object PnlCriterios: TPanel
      Left = 20
      Top = 3
      Width = 978
      Height = 320
      BevelInner = bvLowered
      Color = clBtnHighlight
      ParentBackground = False
      TabOrder = 0
      object pnlEstado: TPanel
        Left = 866
        Top = 21
        Width = 103
        Height = 21
        BevelInner = bvRaised
        BevelOuter = bvLowered
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
      end
      object PnlBusqueda: TPanel
        Left = 2
        Top = 2
        Width = 974
        Height = 55
        Align = alTop
        TabOrder = 2
        object Label1: TLabel
          Left = 207
          Top = 5
          Width = 46
          Height = 13
          Caption = 'Consultar'
        end
        object btnBuscar: TSpeedButton
          Left = 332
          Top = 21
          Width = 23
          Height = 21
          Glyph.Data = {
            F6060000424DF606000000000000360000002800000018000000180000000100
            180000000000C0060000120B0000120B00000000000000000000FF00FFFF00FF
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
            FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFFF00FFFF00FFFBFBFBC7C7C7A6A6A68B8B8B8B8B8B8B8B8B8B8B8B
            8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8B8BA5A5A5C7C7C7FBFB
            FBFF00FFFF00FFFF00FFFF00FFFF00FFF2F2F2A09E9BBD8D55E6973BFFA032FF
            A032FFA032FFA032FFA032FFA032FFA032FFA032FFA032FFA032FFA032FFA032
            E7973AC290539D9A96F2F2F2FF00FFFF00FFFF00FFFBFBFBA69B8DED9B38FFA2
            33FFAE3FFFBB4CFFBB4CFFBB4CFFBB4CFFBB4CFFBB4CFFBB4CFFBB4CFFBB4CFF
            BB4CFFBB4CFFBB4CFFAE3FFFA233EE9B38AA9883FBFBFBFF00FFFF00FFC8C6C4
            ED9E3BFFA435FFAD47F8A243ED9B40ED9B40ED9B40ED9B40ED9B40ED9B40ED9B
            40ED9B40ED9B40ED9B40ED9B40ED9B40F8A243FFAD47FFA435ED9E3BC8C6C4FF
            00FFFF00FFCD9D5FFFA337F6A244EE9D42EE9D42EE9D42EF9E42EF9E42EF9E42
            EF9E42EF9E42EF9E42EF9E42EF9E42EF9E42EFA552F5C48EF2B36CEE9D42F6A2
            44FFA337CD9D5FFF00FFFF00FFE9A141EE9C3DF0A044F0A044F2A145F3A245F3
            A245F3A245F3A245F3A245F3A245F3A245F3A245F3A245F5AF5FFEF5EBFFFFFF
            FFFFFFF3B56EF0A044EE9C3DE9A141FF00FFFF00FFF59E38F1A245F3A446F4A4
            47F5A547F5A547F5A547F5A547F6AF5AF8C17FF8BC77F5A950F5A547F6B261FE
            F5ECFFFFFFFFFFFFFFFFFFF8CC97F2A346F0A144F39D39FF00FFFF00FFEA9836
            F5A648F7A749F8A849F8A849F8A849FAC17CFEF4E7FFFFFFFFFFFFFFFFFFFFFF
            FFFEEDDAFEF7EFFFFFFFFFFFFFFFFFFFFFFAF4F9B361F6A748F5A648EA9836FF
            00FFFF00FFE49637F9AA4CFAAB4CFAAB4CFAAB4CFDDCB5FFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAF4FBBD72FAAB4CF9AA
            4CF7A94BE59637FF00FFFF00FFE59839FBAD4EFCAE4EFCAE4EFDCC8FFFFFFFFF
            FFFFFFFFFFFFFEFDFEEFDCFFF2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFBF7FDBF73
            FCAE4EFCAE4EFCAE4EFAAD4DE59839FF00FFFF00FFE89D3CFDB151FEB251FEB7
            5DFFFAF3FFFFFFFFFFFFFFECD4FEBA63FEB251FEB251FEC276FFF8EFFFFFFFFF
            FFFFFFEED9FEB251FEB251FEB251FEB251FCB150E79C3CFF00FFFF00FFEBA03E
            FFB453FFB553FFCF90FFFFFFFFFFFFFFFAF3FFBB61FFB553FFB553FFB553FFB5
            53FFC77DFFFFFFFFFFFFFFFEFDFFBD65FFB553FFB553FFB553FFB452EA9F3EFF
            00FFFF00FFEDA441FFB856FFB956FFDEAFFFFFFFFFFFFFFFE6C3FFB956FFB956
            FFB956FFB956FFB956FFB956FFFAF3FFFFFFFFFFFFFFCB82FFB956FFB956FFB9
            56FFB855ECA341FF00FFFF00FFF0A743FFBB58FFBC58FFE1B4FFFFFFFFFFFFFF
            E7C4FFBC58FFBC58FFBC58FFBC58FFBC58FFBC58FFFAF3FFFFFFFFFFFFFFCE85
            FFBC58FFBC58FFBC58FFBB57EFA643FF00FFFF00FFF2AA46FFBF5BFFBF5BFFDA
            A0FFFFFFFFFFFFFFFBF5FFC469FFBF5BFFBF5BFFBF5BFFBF5BFFCF84FFFFFFFF
            FFFFFFFFFFFFC974FFBF5BFFBF5BFFBF5BFFBE5AF1A946FF00FFFF00FFF4AD48
            FFC25DFFC25DFFCA72FFFEFDFFFFFFFFFFFFFFF0D7FFC86EFFC25DFFC25DFFD0
            81FFF9EEFFFFFFFFFFFFFFF5E4FFC25DFFC25DFFC25DFFC25DFFC25DF3AC48FF
            00FFFF00FFF7B04CFFC560FFC661FFC661FFE7BEFFFFFFFFFFFFFFFFFFFFFFFF
            FFF3DFFFF6E7FFFFFFFFFFFFFFFFFFFFFFFFFFD791FFC560FFC560FFC661FFC6
            61FFC560F6B04BFF00FFFF00FFF9B44EFFC962FFCA63FFC963FFCA68FFF2DAFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4B1FFC862FFC862
            FFC963FFC963FFCA63FFC962F9B44EFF00FFFF00FFF2B75EFFC55CFFCE65FFCD
            65FFCC65FFCB64FFE2A9FFFDFAFFFFFFFFFFFFFFFFFFFFFFFFFFF9EFFFDA90FF
            CB64FFCB64FFCC65FFCC65FFCE65FFCF66FFC55CF2B75DFF00FFFF00FFF8D396
            FFC055FFD46AFFD168FFCF67FFCE67FFCE67FFCF6DFFD98CFFE4ACFFE1A3FFD7
            85FFCD66FFCD66FFCE67FFCE67FFCF67FFD067FFD269FFD56AFFC055F8D396FF
            00FFFF00FFFEFDF8FBC962FFC758FFDA6CFFD76BFFD66AFFD569FFD569FFD569
            FFD569FFD569FFD569FFD569FFD569FFD569FFD66AFFD66AFFD96BFFDC6DFFC8
            58FAC763FEFDF8FF00FFFF00FFFF00FFFDF4E3FCD067FFCE5CFFD766FFDF6FFF
            DF70FFDF70FFDF70FFDF70FFDF70FFDF70FFDF70FFDF70FFDF70FFE070FFE070
            FFD867FFCE5CFBCD69FDF4E3FF00FFFF00FFFF00FFFF00FFFF00FFFEFDF8FAE1
            A2FBD573FFD561FFD45FFFD45FFFD45FFFD45FFFD45FFFD45FFFD45FFFD45FFF
            D45FFFD560FFD561FCD76FF9DC9BFEFDF8FF00FFFF00FFFF00FF}
          OnClick = btnBuscarClick
        end
        object Label5: TLabel
          Left = 361
          Top = 5
          Width = 64
          Height = 13
          Caption = 'Identificaci'#243'n'
        end
        object Label6: TLabel
          Left = 445
          Top = 5
          Width = 37
          Height = 13
          Caption = 'Nombre'
        end
        object Label12: TLabel
          Left = 706
          Top = 5
          Width = 68
          Height = 13
          Caption = #218'ltima Gesti'#243'n'
        end
        object Label20: TLabel
          Left = 866
          Top = 5
          Width = 33
          Height = 13
          Caption = 'Estado'
        end
        object rgConsultar: TRadioGroup
          Left = 16
          Top = 7
          Width = 186
          Height = 35
          Caption = 'Consultar Por:'
          Columns = 2
          ItemIndex = 0
          Items.Strings = (
            'Gu'#237'a'
            'Identificacion')
          TabOrder = 0
          OnClick = rgConsultarClick
        end
        object edtGP: TEdit
          Left = 208
          Top = 21
          Width = 121
          Height = 21
          CharCase = ecUpperCase
          TabOrder = 1
          OnKeyPress = edtGPKeyPress
        end
        object edtIdentif: TDBEdit
          Left = 361
          Top = 21
          Width = 78
          Height = 21
          DataField = 'car_cidentificacion'
          DataSource = dsProducto
          Enabled = False
          TabOrder = 2
        end
        object edtNombre: TDBEdit
          Left = 445
          Top = 21
          Width = 255
          Height = 21
          DataField = 'car_cnombre'
          DataSource = dsProducto
          Enabled = False
          TabOrder = 3
        end
        object edtGestion: TDBEdit
          Left = 706
          Top = 21
          Width = 153
          Height = 21
          DataField = 'TRK_CDESCRIPCION'
          DataSource = dsProducto
          Enabled = False
          TabOrder = 4
        end
        object edtEstado: TDBEdit
          Left = 864
          Top = 20
          Width = 103
          Height = 22
          DataField = 'eg_cdescripcion'
          DataSource = dsProducto
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 5
        end
      end
      object PageContDetalles: TPageControl
        Left = 2
        Top = 57
        Width = 974
        Height = 270
        ActivePage = tsProducto
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        MultiLine = True
        ParentFont = False
        TabOrder = 1
        OnChange = PageContDetallesChange
        object tsProducto: TTabSheet
          Caption = 'Envio'
          object cxDBVerticalGrid1: TcxDBVerticalGrid
            Left = 0
            Top = 0
            Width = 966
            Height = 242
            Align = alClient
            LayoutStyle = lsBandsView
            OptionsView.RowHeaderWidth = 275
            Navigator.Buttons.CustomButtons = <>
            TabOrder = 0
            DataController.DataSource = dsProducto
            Version = 1
            object cxDBVerticalGrid1CategoryRowRemitente: TcxCategoryRow
              Properties.Caption = 'Remitente'
              ID = 0
              ParentID = -1
              Index = 0
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow1: TcxDBEditorRow
              Properties.Caption = 'Cliente:'
              Properties.DataBinding.FieldName = 'cli_crazon_social'
              ID = 1
              ParentID = 0
              Index = 0
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow2: TcxDBEditorRow
              Properties.Caption = 'Sucursal:'
              Properties.DataBinding.FieldName = 'car_ccod_sucursal'
              ID = 2
              ParentID = 0
              Index = 1
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow3: TcxDBEditorRow
              Properties.Caption = 'Negocio:'
              Properties.DataBinding.FieldName = 'neg_cnombre'
              ID = 3
              ParentID = 0
              Index = 2
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow5: TcxDBEditorRow
              Properties.Caption = 'Estado:'
              Properties.DataBinding.FieldName = 'eg_cdescripcion'
              ID = 4
              ParentID = 0
              Index = 3
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow4: TcxDBEditorRow
              Properties.Caption = 'Tracking:'
              Properties.DataBinding.FieldName = 'trk_cdescripcion'
              ID = 5
              ParentID = 0
              Index = 4
              Version = 1
            end
            object cxDBVerticalGrid1CategoryRow2: TcxCategoryRow
              Properties.Caption = 'Destinatario'
              ID = 6
              ParentID = -1
              Index = 1
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow9: TcxDBEditorRow
              Properties.Caption = 'Guia No:'
              Properties.DataBinding.FieldName = 'pro_cguia'
              ID = 7
              ParentID = 6
              Index = 0
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow20: TcxDBEditorRow
              Properties.Caption = 'Identificacion:'
              Properties.DataBinding.FieldName = 'car_cidentificacion'
              ID = 8
              ParentID = 6
              Index = 1
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow21: TcxDBEditorRow
              Properties.Caption = 'Nombre:'
              Properties.DataBinding.FieldName = 'car_cnombre'
              ID = 9
              ParentID = 6
              Index = 2
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow10: TcxDBEditorRow
              Properties.Caption = 'Ciudad destino:'
              Properties.DataBinding.FieldName = 'ciu_cnombre'
              ID = 10
              ParentID = 6
              Index = 3
              Version = 1
            end
            object cxDBVerticalGrid1CategoryRowOrden: TcxCategoryRow
              Expanded = False
              Properties.Caption = 'Orden'
              ID = 11
              ParentID = -1
              Index = 2
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow6: TcxDBEditorRow
              Properties.Caption = 'Orden:'
              Properties.DataBinding.FieldName = 'ord_ncodigo'
              ID = 12
              ParentID = 11
              Index = 0
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow8: TcxDBEditorRow
              Properties.Caption = 'Archivo:'
              Properties.DataBinding.FieldName = 'ORD_CARCHIVO'
              ID = 13
              ParentID = 11
              Index = 1
              Version = 1
            end
            object cxDBVerticalGrid1CategoryRow1: TcxCategoryRow
              Expanded = False
              Properties.Caption = 'Contacto:'
              ID = 14
              ParentID = -1
              Index = 3
              Version = 1
            end
            object cxDBVerticalGrid1CategoryRow3: TcxCategoryRow
              Expanded = False
              Properties.Caption = 'Contacto 1'
              ID = 15
              ParentID = 14
              Index = 0
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow13: TcxDBEditorRow
              Properties.Caption = 'Ciudad:'
              Properties.DataBinding.FieldName = 'car_cnom_ciudad1'
              ID = 16
              ParentID = 15
              Index = 0
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow12: TcxDBEditorRow
              Properties.Caption = 'Direcci'#243'n:'
              Properties.DataBinding.FieldName = 'car_cdireccion1'
              ID = 17
              ParentID = 15
              Index = 1
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow11: TcxDBEditorRow
              Properties.Caption = 'Telefono:'
              Properties.DataBinding.FieldName = 'car_ctelefono1'
              ID = 18
              ParentID = 15
              Index = 2
              Version = 1
            end
            object cxDBVerticalGrid1CategoryRow4: TcxCategoryRow
              Expanded = False
              Properties.Caption = 'Contacto 2'
              ID = 19
              ParentID = 14
              Index = 1
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow14: TcxDBEditorRow
              Properties.Caption = 'Telefono:'
              Properties.DataBinding.FieldName = 'car_ctelefono2'
              ID = 20
              ParentID = 19
              Index = 0
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow15: TcxDBEditorRow
              Properties.Caption = 'Direcci'#243'n:'
              Properties.DataBinding.FieldName = 'car_cdireccion2'
              ID = 21
              ParentID = 19
              Index = 1
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow16: TcxDBEditorRow
              Properties.Caption = 'Ciudad:'
              Properties.DataBinding.FieldName = 'car_cnom_ciudad2'
              ID = 22
              ParentID = 19
              Index = 2
              Version = 1
            end
            object cxDBVerticalGrid1CategoryRow5: TcxCategoryRow
              Expanded = False
              Properties.Caption = 'Contacto 3'
              ID = 23
              ParentID = 14
              Index = 2
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow17: TcxDBEditorRow
              Properties.Caption = 'Telefono:'
              Properties.DataBinding.FieldName = 'car_ctelefono3'
              ID = 24
              ParentID = 23
              Index = 0
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow18: TcxDBEditorRow
              Properties.Caption = 'Direcci'#243'n:'
              Properties.DataBinding.FieldName = 'car_cdireccion3'
              ID = 25
              ParentID = 23
              Index = 1
              Version = 1
            end
            object cxDBVerticalGrid1DBEditorRow19: TcxDBEditorRow
              Properties.Caption = 'Ciudad:'
              Properties.DataBinding.FieldName = 'car_cnom_ciudad3'
              ID = 26
              ParentID = 23
              Index = 2
              Version = 1
            end
          end
        end
        object TsMedios: TTabSheet
          Caption = 'Medios'
          ImageIndex = 5
          object DBGrid1: TDBGrid
            Left = 0
            Top = 0
            Width = 966
            Height = 242
            Align = alClient
            DataSource = dsMedios
            ReadOnly = True
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
            Columns = <
              item
                Expanded = False
                FieldName = 'aud_ffecha'
                Title.Caption = 'Fecha'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'med_cnombre'
                Title.Caption = 'Medio'
                Width = 244
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'rcm_casociacion'
                Title.Caption = 'Valor asociado'
                Width = 169
                Visible = True
              end>
          end
        end
        object tsDocumentos: TTabSheet
          Caption = 'Documentos        '
          ImageIndex = 13
          object grdDocsRecolectar: TDBGrid
            Left = 0
            Top = 0
            Width = 966
            Height = 242
            Align = alClient
            DataSource = dsDocsRecolectar
            ReadOnly = True
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
            Columns = <
              item
                Expanded = False
                FieldName = 'doc_ctipo'
                Title.Caption = 'Tipo'
                Width = 52
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'doc_cnombre'
                Title.Caption = 'Descripcion'
                Width = 253
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'doc_npaginas'
                Title.Caption = 'Paginas'
                Width = 123
                Visible = True
              end>
          end
        end
        object tsGestionTel: TTabSheet
          Caption = 'Gesti'#243'n Telef'#243'nica             '
          ImageIndex = 12
          object lblTitEstadoGestionTel: TLabel
            Left = 707
            Top = 3
            Width = 124
            Height = 13
            Caption = 'Estado Gesti'#243'n Telef'#243'nica'
          end
          object lblPermiteGestionTel: TLabel
            Left = 707
            Top = 44
            Width = 132
            Height = 13
            Caption = 'Permite Gesti'#243'n Telef'#243'nica?'
          end
          object grGestionTel: TDBGrid
            Left = 0
            Top = 0
            Width = 696
            Height = 242
            Align = alLeft
            DataSource = dsGestionTel
            ReadOnly = True
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
            Columns = <
              item
                Expanded = False
                FieldName = 'GTE_FFECHA_INICIAL'
                Title.Caption = 'FECHA INICIAL'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'GTE_FFECHA_FINAL'
                Title.Caption = 'FECHA FINAL'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'USU_CNOMBRE_COMPLETO'
                Title.Caption = 'AGENTE'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'TIPO_LLAMADA'
                Title.Caption = 'TIPO LLAMADA'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'ESTADO_GESTION'
                Title.Caption = 'ESTADO GESTION'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'SUBMOTIVO_GESTION'
                Title.Caption = 'SUBMOTIVO GESTION'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'GTE_COBSERVACION'
                Title.Caption = 'OBSERVACION'
                Width = 385
                Visible = True
              end>
          end
          object edtEstadoGestionTel: TEdit
            Left = 707
            Top = 19
            Width = 159
            Height = 19
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -9
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object edtPermiteGestionTel: TEdit
            Left = 707
            Top = 60
            Width = 159
            Height = 19
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -9
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
        end
        object tsAgenda: TTabSheet
          Caption = 'Agenda'
          ImageIndex = 2
          object DBGrid2: TDBGrid
            Left = 0
            Top = 0
            Width = 966
            Height = 242
            Align = alClient
            DataSource = dsCita
            ReadOnly = True
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
            Columns = <
              item
                Expanded = False
                FieldName = 'CIT_FFECHA'
                Width = 137
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'TIPOCITA'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'USU_CNOMBRE_COMPLETO'
                Width = 211
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'OFI_CCOD_OFICINA'
                Title.Caption = 'C'#243'd. Sede'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'SED_CNOMBRE'
                Width = 124
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'PAR_CVALOR'
                Width = 85
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'JORNADA'
                Width = 72
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'PRT_CTELEFONO'
                Width = 117
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CIU_CNOMBRE'
                Width = 119
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'PRD_CDIRECCION'
                Width = 238
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'PRD_CBARRIO'
                Width = 163
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CIU_DIRECC'
                Width = 144
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CIT_CTERCERO_ENTREGA'
                Width = 98
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CIT_CTERCERO_CEDULA'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CIT_CTERCERO_NOMBRE'
                Width = 191
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CIT_COBSERVACION'
                Width = 255
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CIT_FFECHA_CREA'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CIT_FFECHA_CANCELA'
                Title.Caption = 'Fecha Cancelaci'#243'n'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'USUARIO_CANCELA'
                Title.Caption = 'Usuario de Cancelaci'#243'n'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CIT_FFECHA_CANCELA'
                Title.Caption = 'Fecha Cancelaci'#243'n'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'USUARIO_CANCELA'
                Title.Caption = 'Usuario de Cancelaci'#243'n'
                Visible = True
              end>
          end
        end
        object tsManifiesto: TTabSheet
          Caption = 'Manifiesto                 '
          ImageIndex = 3
          object grManifiesto: TDBGrid
            Left = 0
            Top = 0
            Width = 966
            Height = 242
            Align = alClient
            DataSource = dsManifiesto
            ReadOnly = True
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
            OnDrawColumnCell = grManifiestoDrawColumnCell
            Columns = <
              item
                Expanded = False
                FieldName = 'MAD_CTIPO'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'MAN_FCREA'
                Width = 132
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'MAN_FFECHA'
                Width = 133
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'MAN_CNUMERO'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'MAN_CTIPO'
                Width = 135
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'DETALLE'
                Width = 96
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'MANIFIESTO'
                Width = 189
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CIU_CNOMBRE'
                Width = 94
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'MENSAJERO'
                Width = 129
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'LEG_FFECHA'
                Width = 148
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'LEGALIZA'
                Width = 159
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'PAR_CVALOR'
                Width = 139
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'MAD_COBSERVACION'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'MAN_CNUEVO'
                Visible = True
              end>
          end
        end
      end
    end
    object PnlGestion: TPanel
      Left = 20
      Top = 325
      Width = 978
      Height = 206
      BevelInner = bvLowered
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object Label23: TLabel
        Left = 2
        Top = 2
        Width = 974
        Height = 14
        Align = alTop
        Caption = 'GESTI'#211'N'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        ExplicitWidth = 52
      end
      object DBGrdGestion: TDBGrid
        Left = 2
        Top = 16
        Width = 974
        Height = 188
        Align = alClient
        DataSource = dsProGestion
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'fecha'
            Title.Caption = 'Fecha'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'descripcion'
            Title.Caption = 'Descripcion'
            Width = 245
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'usuario'
            Title.Caption = 'Usuario'
            Width = 97
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ciudad'
            Title.Caption = 'Ciudad'
            Width = 129
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'observacion'
            Title.Caption = 'Observacion'
            Width = 200
            Visible = True
          end>
      end
    end
  end
  inherited pnlOpciones: TPanel
    Width = 1031
    ExplicitWidth = 1031
  end
  object dsProducto: TDataSource
    AutoEdit = False
    DataSet = DtmReportes.FDQryProducto
    OnStateChange = dsStateChange
    OnDataChange = dsProductoDataChange
    Left = 552
    Top = 16
  end
  object dsProGestion: TDataSource
    DataSet = DtmReportes.FDQryGestion
    OnStateChange = dsStateChange
    Left = 640
    Top = 16
  end
  object dsManifiesto: TDataSource
    OnStateChange = dsStateChange
    Left = 992
    Top = 264
  end
  object dsCita: TDataSource
    OnStateChange = dsStateChange
    Left = 992
    Top = 216
  end
  object dsRemision: TDataSource
    Left = 992
    Top = 312
  end
  object dsSobRemis: TDataSource
    Left = 992
    Top = 360
  end
  object dsReversion: TDataSource
    Left = 992
    Top = 408
  end
  object dsSolictud: TDataSource
    Left = 992
    Top = 456
  end
  object dsErrRealce: TDataSource
    Left = 992
    Top = 504
  end
  object dsMedios: TDataSource
    DataSet = DtmReportes.FDQryMediosByCargue
    Left = 714
    Top = 16
  end
  object dsSubProductos: TDataSource
    OnStateChange = dsStateChange
    Left = 992
    Top = 600
  end
  object dsGPHijos: TDataSource
    OnStateChange = dsStateChange
    Left = 992
    Top = 648
  end
  object dsGestionTel: TDataSource
    Left = 992
    Top = 176
  end
  object dsDocsDiligenciar: TDataSource
    Left = 992
    Top = 136
  end
  object dsDocsRecolectar: TDataSource
    DataSet = DtmReportes.FDQryDocumentosbyCargue
    Left = 768
    Top = 24
  end
  object dsInfGeneral: TDataSource
    Left = 992
    Top = 688
  end
end
