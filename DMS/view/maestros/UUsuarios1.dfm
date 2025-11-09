inherited FrmUsuarios1: TFrmUsuarios1
  Caption = 'FrmUsuarios1'
  ClientWidth = 797
  ExplicitTop = -128
  ExplicitWidth = 803
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlAreaTrabajo: TPanel
    Width = 797
    ExplicitWidth = 797
    inherited PGPrincipal: TPageControl
      Width = 797
      ExplicitWidth = 797
      inherited TSListado: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 789
        ExplicitHeight = 450
        inherited cxGridMaestro: TcxGrid
          Width = 789
          ExplicitWidth = 789
          object cxGridMaestroDBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = DSUsuarios
            DataController.KeyFieldNames = 'usu_ccedula;usu_cnombre;usu_capellido;usu_cemail;sed_cnombre'
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            object cxGridMaestroDBTableView1sed_cnombre: TcxGridDBColumn
              Caption = 'Oficina'
              DataBinding.FieldName = 'sed_cnombre'
              Width = 138
            end
            object cxGridMaestroDBTableView1usu_ccodigo: TcxGridDBColumn
              Caption = 'Usuario'
              DataBinding.FieldName = 'usu_ccodigo'
            end
            object cxGridMaestroDBTableView1usu_ccedula: TcxGridDBColumn
              Caption = 'Identificacion'
              DataBinding.FieldName = 'usu_ccedula'
            end
            object cxGridMaestroDBTableView1usu_cnombre: TcxGridDBColumn
              Caption = 'Nombre'
              DataBinding.FieldName = 'usu_cnombre'
              Width = 158
            end
            object cxGridMaestroDBTableView1usu_capellido: TcxGridDBColumn
              Caption = 'Apellido'
              DataBinding.FieldName = 'usu_capellido'
              Width = 155
            end
            object cxGridMaestroDBTableView1usu_cemail: TcxGridDBColumn
              Caption = 'Correo electronico'
              DataBinding.FieldName = 'usu_cemail'
            end
          end
          object cxGridMaestroLevel1: TcxGridLevel
            Caption = 'cxGridMaestroLevel1'
            GridView = cxGridMaestroDBTableView1
          end
        end
      end
      inherited TSFormulario: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 789
        ExplicitHeight = 450
        inherited PnlFormulario: TPanel
          Width = 789
          ExplicitWidth = 789
          object GbDatos: TGroupBox
            Left = 1
            Top = 1
            Width = 787
            Height = 447
            Align = alTop
            TabOrder = 0
            object Label2: TLabel
              Left = 9
              Top = 78
              Width = 36
              Height = 13
              Caption = 'Usuario'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 96
              Top = 78
              Width = 27
              Height = 13
              Caption = 'Clave'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 10
              Top = 37
              Width = 33
              Height = 13
              Caption = 'Cedula'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 97
              Top = 37
              Width = 42
              Height = 13
              Caption = 'Nombres'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 293
              Top = 37
              Width = 42
              Height = 13
              Caption = 'Apellidos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 814
              Top = 38
              Width = 28
              Height = 13
              Caption = 'E-mail'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 10
              Top = 0
              Width = 33
              Height = 13
              Caption = 'Oficina'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object RgContactenos: TDBRadioGroup
              Left = 851
              Top = 7
              Width = 129
              Height = 30
              Caption = ' Contactar a Tecnologia '
              Columns = 2
              DataField = 'USU_CCONTACTENOS'
              Items.Strings = (
                'Si'
                'No')
              TabOrder = 2
              Values.Strings = (
                'S'
                'N')
            end
            object EdtCedula: TDBEdit
              Left = 10
              Top = 51
              Width = 85
              Height = 21
              CharCase = ecUpperCase
              DataField = 'usu_ccedula'
              DataSource = DSUsuarios
              TabOrder = 3
            end
            object EdtUsuario: TDBEdit
              Left = 9
              Top = 91
              Width = 86
              Height = 21
              CharCase = ecUpperCase
              DataField = 'USU_CCODIGO'
              DataSource = DSUsuarios
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
            end
            object EdtClave: TDBEdit
              Left = 97
              Top = 91
              Width = 90
              Height = 21
              DataField = 'usu_cclave'
              DataSource = DSUsuarios
              MaxLength = 16
              PasswordChar = '*'
              TabOrder = 7
            end
            object EdtNombres: TDBEdit
              Left = 97
              Top = 51
              Width = 194
              Height = 21
              CharCase = ecUpperCase
              DataField = 'usu_cnombre'
              DataSource = DSUsuarios
              TabOrder = 4
            end
            object EdtApellidos: TDBEdit
              Left = 293
              Top = 51
              Width = 200
              Height = 21
              CharCase = ecUpperCase
              DataField = 'usu_capellido'
              DataSource = DSUsuarios
              TabOrder = 5
            end
            object EdtMail: TDBEdit
              Left = 814
              Top = 51
              Width = 166
              Height = 21
              DataField = 'USU_CEMAIL'
              TabOrder = 8
            end
            object RgObliga: TDBRadioGroup
              Left = 325
              Top = 3
              Width = 115
              Height = 30
              Caption = ' Obliga cambiar clave'
              Columns = 2
              DataField = 'usu_cobliga'
              DataSource = DSUsuarios
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'Si'
                'No')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                'S'
                'N')
            end
            object CbSede: TDBLookupComboBox
              Left = 8
              Top = 15
              Width = 291
              Height = 21
              BevelWidth = 0
              DataField = 'sed_ncodigo'
              DataSource = DSUsuarios
              DropDownRows = 12
              KeyField = 'SED_NCODIGO'
              ListField = 'SED_CNOMBRE'
              ListSource = DSOficinas
              TabOrder = 0
            end
            object RgInhabilitado: TDBRadioGroup
              Left = 446
              Top = 3
              Width = 111
              Height = 30
              Caption = ' Inhabilitado '
              Columns = 2
              DataField = 'aud_cestado'
              DataSource = DSUsuarios
              Items.Strings = (
                'Si'
                'No')
              TabOrder = 9
              Values.Strings = (
                'I'
                'A')
            end
            object cxGroupBoxOpMenu: TcxGroupBox
              Left = 10
              Top = 128
              Caption = 'Roles y perfiles'
              TabOrder = 10
              Height = 297
              Width = 690
              object Label1: TLabel
                Left = 8
                Top = 34
                Width = 58
                Height = 13
                Caption = 'Disponible'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label4: TLabel
                Left = 385
                Top = 37
                Width = 52
                Height = 13
                Caption = 'Asignado'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object BtnPermitirObjeto: TBitBtn
                Left = 322
                Top = 124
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
                Top = 155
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
                Top = 56
                Width = 285
                Height = 217
                Hint = 'Opciones del men'#250' Restringidas'
                DataSource = DsGrupoDisponible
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
                    FieldName = 'gru_cnombre'
                    Title.Caption = 'Nombre'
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
                Top = 56
                Width = 285
                Height = 217
                Hint = 'Opciones del men'#250' Restringidas'
                DataSource = DsGrupoPermitido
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
                    FieldName = 'gru_cnombre'
                    Title.Caption = 'Nombre'
                    Title.Font.Charset = DEFAULT_CHARSET
                    Title.Font.Color = clBlack
                    Title.Font.Height = -11
                    Title.Font.Name = 'Tahoma'
                    Title.Font.Style = []
                    Width = 118
                    Visible = True
                  end>
              end
            end
          end
        end
      end
    end
  end
  inherited pnlOpciones: TPanel
    Width = 797
    ExplicitWidth = 797
    inherited DBNavPrincipal: TDBNavigator
      DataSource = DSUsuarios
      Hints.Strings = ()
    end
  end
  inherited dxStatusBarMaestros: TdxStatusBar
    Width = 797
    ExplicitWidth = 797
  end
  object DSUsuarios: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryUsuarios
    Left = 664
    Top = 32
  end
  object DSOficinas: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryOficinas
    Left = 728
    Top = 32
  end
  object DsGrupoDisponible: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryGrupoDisponible
    Left = 612
    Top = 113
  end
  object DsGrupoPermitido: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryGrupoPermitido
    Left = 708
    Top = 113
  end
end
