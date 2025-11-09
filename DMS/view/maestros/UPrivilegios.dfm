inherited FrmPrivilegios: TFrmPrivilegios
  Caption = 'Privilegios'
  ExplicitLeft = -25
  ExplicitWidth = 800
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlAreaTrabajo: TPanel
    inherited PGPrincipal: TPageControl
      inherited TSListado: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 786
        ExplicitHeight = 450
        inherited cxGridMaestro: TcxGrid
          object cxGridMaestroDBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.KeyFieldNames = 'gru_ncodigo'
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            object cxGridMaestroDBTableView1gru_ncodigo: TcxGridDBColumn
              Caption = 'Cod'#237'go'
              DataBinding.FieldName = 'gru_ncodigo'
            end
            object cxGridMaestroDBTableView1gru_cnombre: TcxGridDBColumn
              Caption = 'Nombre'
              DataBinding.FieldName = 'gru_cnombre'
            end
          end
          object cxGridMaestroDBTableView2: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = DsPrivilegios
            DataController.KeyFieldNames = 'gru_ncodigo'
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            object cxGridMaestroDBTableView2Column1: TcxGridDBColumn
              Caption = 'Cliente'
              DataBinding.FieldName = 'cli_crazon_social'
              Width = 150
            end
            object cxGridMaestroDBTableView2gru_ncodigo: TcxGridDBColumn
              Caption = 'Codigo'
              DataBinding.FieldName = 'gru_ncodigo'
            end
            object cxGridMaestroDBTableView2gru_cnombre: TcxGridDBColumn
              Caption = 'Nombre'
              DataBinding.FieldName = 'gru_cnombre'
            end
          end
          object cxGridMaestroLevel1: TcxGridLevel
            Caption = 'cxGridMaestroLevel1'
            GridView = cxGridMaestroDBTableView2
          end
        end
      end
      inherited TSFormulario: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 786
        ExplicitHeight = 450
        inherited PnlFormulario: TPanel
          object Label2: TLabel
            Left = 47
            Top = 21
            Width = 33
            Height = 13
            Caption = 'Cod'#237'go'
            FocusControl = cxDBTextEdit2
          end
          object Label3: TLabel
            Left = 432
            Top = 21
            Width = 37
            Height = 13
            Caption = 'Nombre'
            FocusControl = cxDBTextEdit3
          end
          object Label4: TLabel
            Left = 189
            Top = 21
            Width = 37
            Height = 13
            Caption = 'Cliente:'
          end
          object cxDBTextEdit2: TcxDBTextEdit
            Left = 47
            Top = 37
            DataBinding.DataField = 'gru_ncodigo'
            DataBinding.DataSource = DsPrivilegios
            Enabled = False
            TabOrder = 0
            Width = 121
          end
          object cxDBTextEdit3: TcxDBTextEdit
            Left = 432
            Top = 37
            DataBinding.DataField = 'gru_cnombre'
            DataBinding.DataSource = DsPrivilegios
            TabOrder = 1
            Width = 305
          end
          object cxDBLookupCmbCliente: TcxDBLookupComboBox
            Left = 189
            Top = 37
            DataBinding.DataField = 'cli_ncodigo'
            DataBinding.DataSource = DsPrivilegios
            Properties.KeyFieldNames = 'cli_ncodigo'
            Properties.ListColumns = <
              item
                Caption = 'Cliente'
                FieldName = 'cli_crazon_social'
              end>
            Properties.ListSource = DsCliente
            TabOrder = 2
            Width = 221
          end
          object cxGroupBoxOpMenu: TcxGroupBox
            Left = 47
            Top = 64
            Caption = 'Opciones de menu'
            TabOrder = 3
            Height = 369
            Width = 690
            object BtnPermitirObjeto: TBitBtn
              Left = 322
              Top = 64
              Width = 41
              Height = 25
              Hint = 'Autorizar una opci'#243'n del men'#250
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
                EBEBEBC5B39FCDBD9FD2CEC5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA4978EF2A53EFFCC5EFBCE5CC7B17AF2
                F2F2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                A39589F9A824FFCB55FFDE7DFFE277D5B368E2E0DEFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA3968BF9AD20FDAD1CFFD756FFE28EFF
                E186E9C075D2CCC4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                A3978BF8A81FFEBD24FFE441FFD857FFE3A1FFEFC8F0B35FC3B4A5FFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA3978BF8AD1FFFCE2DFFE846FFCF27FF
                CC4CFFE4AEFFEBCCF2A967B99A88FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                A3978BF9BA27FFD22EFFEA49FFD42FFFC121FFBE3BFEE1B2FCEBDAEFA57AB17C
                6DEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFA3978BF9BB27FFD22EFFEA49FFD430FF
                C42AFFB41DFBA523F7D1A7F7E3DAEEB6A5B7736EFFFFFFFFFFFFFFFFFFFFFFFF
                A3978BF9BB27FFD22EFFEA49FFD430FFC429FFB31DFAA322F7D1A7F6E2D9EEB8
                A9BD706AFFFFFFFFFFFFFFFFFFFFFFFFA3978BF9B925FFCF2EFFE848FFD12FFF
                BE20FFBB38FEDFB0FAE5D3EDA47DBB7765EBE9E9FFFFFFFFFFFFFFFFFFFFFFFF
                A3978BF8A91FFFCB2CFFE545FFCA25FFC745FFE2AAFDE9CDF3A86BBD927CFAFA
                FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA3968BF79B1AFEB822FFE03EFFD14EFF
                E09EFFECC9F9B060CBAF9AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                A2968BF79D1AFEB11EFFD04EFFDE8BFFDB88F3B65ED2C4B6FFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA09389F2991DFFC34BFFD87AFFDC79ED
                BB62E1DAD1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                A2948BF49C3FFFCB66FFD565D5B36EECEAE9FFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE6E6E6B79E88C4AB8CCDC1ADFAFAFAFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
              OnClick = BtnPermitirObjetoClick
            end
            object BtnNoPermitirObjeto: TBitBtn
              Left = 322
              Top = 95
              Width = 41
              Height = 25
              Hint = 'Restringir una opci'#243'n del men'#250
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2CEC5CDBD9FC5B3
                9FEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFF2F2F2C7B17AFBCE5CFFCC5EF2A53EA4978EFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E0DED5B368FFE277FFDE7DFFCB55F9A8
                24A39589FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2CCC4E9
                C075FFE186FFE28EFFD756FDAD1CF9AD20A3968BFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFC3B4A5F0B35FFFEFC8FFE3A1FFD857FFE441FEBD24F8A8
                1FA3978BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEB99A88F2A967FFEBCCFF
                E4AEFFCC4CFFCF27FFE846FFCE2DF8AD1FA3978BFFFFFFFFFFFFFFFFFFFFFFFF
                EFEFEFB17C6DEFA57AFCEBDAFEE1B2FFBE3BFFC121FFD42FFFEA49FFD22EF9BA
                27A3978BFFFFFFFFFFFFFFFFFFFFFFFFB7736EEEB6A5F7E3DAF7D1A7FBA523FF
                B41DFFC42AFFD430FFEA49FFD22EF9BB27A3978BFFFFFFFFFFFFFFFFFFFFFFFF
                BD706AEEB8A9F6E2D9F7D1A7FAA322FFB31DFFC429FFD430FFEA49FFD22EF9BB
                27A3978BFFFFFFFFFFFFFFFFFFFFFFFFEBE9E9BB7765EDA47DFAE5D3FEDFB0FF
                BB38FFBE20FFD12FFFE848FFCF2EF9B925A3978BFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFAFAFABD927CF3A86BFDE9CDFFE2AAFFC745FFCA25FFE545FFCB2CF8A9
                1FA3978BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCBAF9AF9B060FF
                ECC9FFE09EFFD14EFFE03EFEB822F79B1AA3968BFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFD2C4B6F3B65EFFDB88FFDE8BFFD04EFEB11EF79D
                1AA2968BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1
                DAD1EDBB62FFDC79FFD87AFFC34BF2991DA09389FFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECEAE9D5B36EFFD565FFCB66F49C
                3FA2948BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFAFAFACDC1ADC4AB8CB79E88E6E6E6FFFFFFFFFFFF}
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              OnClick = BtnNoPermitirObjetoClick
            end
            object GrNoPermitidas: TDBGrid
              Left = 8
              Top = 33
              Width = 285
              Height = 166
              Hint = 'Opciones del men'#250' Restringidas'
              DataSource = DsMenuDisponible
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ReadOnly = True
              ShowHint = True
              TabOrder = 2
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clGreen
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              Columns = <
                item
                  Expanded = False
                  FieldName = 'men_cdescripcion'
                  Title.Caption = 'Nombre'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -11
                  Title.Font.Name = 'Tahoma'
                  Title.Font.Style = []
                  Width = 118
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'men_ccategoria'
                  Title.Caption = 'Categoria'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -11
                  Title.Font.Name = 'Tahoma'
                  Title.Font.Style = []
                  Width = 118
                  Visible = True
                end>
            end
            object DBGrid1: TDBGrid
              Left = 385
              Top = 33
              Width = 285
              Height = 166
              Hint = 'Opciones del men'#250' Restringidas'
              DataSource = DsMenuPermitido
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ReadOnly = True
              ShowHint = True
              TabOrder = 3
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clGreen
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              Columns = <
                item
                  Expanded = False
                  FieldName = 'men_cdescripcion'
                  Title.Caption = 'Nombre'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -11
                  Title.Font.Name = 'Tahoma'
                  Title.Font.Style = []
                  Width = 118
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'men_ccategoria'
                  Title.Caption = 'Categoria'
                  Title.Font.Charset = DEFAULT_CHARSET
                  Title.Font.Color = clBlack
                  Title.Font.Height = -11
                  Title.Font.Name = 'Tahoma'
                  Title.Font.Style = []
                  Width = 140
                  Visible = True
                end>
            end
          end
        end
      end
    end
  end
  inherited pnlOpciones: TPanel
    inherited DBNavPrincipal: TDBNavigator
      Top = 3
      DataSource = DsPrivilegios
      Hints.Strings = ()
      ExplicitTop = 3
    end
  end
  object DsPrivilegios: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryPrivilegios
    Left = 676
    Top = 9
  end
  object DsCliente: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryClientes
    Left = 756
    Top = 9
  end
  object DsMenuPermitido: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryMenuPermitido
    Left = 724
    Top = 65
  end
  object DsMenuDisponible: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryMenuDisponible
    Left = 628
    Top = 65
  end
end
