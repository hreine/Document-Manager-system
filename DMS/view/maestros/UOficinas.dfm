inherited FrmOficinas: TFrmOficinas
  Caption = 'Oficinas'
  ExplicitWidth = 800
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  object Label12: TLabel [0]
    Left = 307
    Top = 73
    Width = 28
    Height = 13
    Caption = 'Lunes'
  end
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
            DataController.DataSource = DSOficinas
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
          end
          object cxGridMaestroDBTableView2: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = DSOficinas
            DataController.KeyFieldNames = 'sed_ncodigo'
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsSelection.MultiSelect = True
            object cxGridMaestroDBTableView2sed_ncodigo: TcxGridDBColumn
              Caption = 'C'#243'digo'
              DataBinding.FieldName = 'sed_ncodigo'
              Width = 104
            end
            object cxGridMaestroDBTableView2sed_cnombre: TcxGridDBColumn
              Caption = 'Nombre'
              DataBinding.FieldName = 'sed_cnombre'
              Width = 143
            end
            object cxGridMaestroDBTableView2sed_cdireccion: TcxGridDBColumn
              Caption = 'Direcc'#237'on'
              DataBinding.FieldName = 'sed_cdireccion'
              Width = 100
            end
            object cxGridMaestroDBTableView2cli_ncodigo: TcxGridDBColumn
              Caption = 'Cliente'
              DataBinding.FieldName = 'cli_crazon_social'
              Width = 139
            end
            object cxGridMaestroDBTableView2ciu_ncodigo: TcxGridDBColumn
              Caption = 'Ciudad'
              DataBinding.FieldName = 'ciudaddepto'
              Width = 165
            end
            object cxGridMaestroDBTableView2sed_ctelefono: TcxGridDBColumn
              Caption = 'Telefono'
              DataBinding.FieldName = 'sed_ctelefono'
              Width = 100
            end
            object cxGridMaestroDBTableView2ofi_ccod_oficina: TcxGridDBColumn
              Caption = 'Referencia'
              DataBinding.FieldName = 'ofi_ccod_oficina'
              Width = 100
            end
            object cxGridMaestroDBTableView2sed_cprincipal: TcxGridDBColumn
              Caption = 'Principal'
              DataBinding.FieldName = 'sed_cprincipal'
              Width = 100
            end
            object cxGridMaestroDBTableView2Column1: TcxGridDBColumn
              Caption = 'Fecha'
              DataBinding.FieldName = 'aud_ffecha'
              Width = 100
            end
            object cxGridMaestroDBTableView2sed_cpiso: TcxGridDBColumn
              Caption = 'Capacidad'
              DataBinding.FieldName = 'sed_ncapacidad'
            end
            object cxGridMaestroDBTableView2sed_coficina: TcxGridDBColumn
              Caption = 'Referencia'
              DataBinding.FieldName = 'sed_coficina'
              Visible = False
            end
            object cxGridMaestroDBTableView2sed_ncodpadre: TcxGridDBColumn
              Caption = 'Oficina principal'
              DataBinding.FieldName = 'sed_ncodpadre'
              Visible = False
              Width = 100
            end
          end
          object cxGridMaestroLevel1: TcxGridLevel
            Caption = 'cxGridMaestroLevel1'
            GridView = cxGridMaestroDBTableView2
          end
        end
      end
      inherited TSFormulario: TTabSheet
        Enabled = True
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 786
        ExplicitHeight = 450
        inherited PnlFormulario: TPanel
          object Label1: TLabel
            Left = 37
            Top = 17
            Width = 37
            Height = 13
            Caption = 'C'#243'digo:'
            FocusControl = cxDBTextEdit1
          end
          object Label2: TLabel
            Left = 207
            Top = 17
            Width = 41
            Height = 13
            Caption = 'Nombre:'
            FocusControl = cxDBTextEdit2
          end
          object Label3: TLabel
            Left = 363
            Top = 17
            Width = 47
            Height = 13
            Caption = 'Direccion:'
            FocusControl = cxDBTextEdit3
          end
          object Label4: TLabel
            Left = 207
            Top = 65
            Width = 37
            Height = 13
            Caption = 'Cliente:'
          end
          object Label5: TLabel
            Left = 527
            Top = 17
            Width = 37
            Height = 13
            Caption = 'Ciudad:'
          end
          object Label6: TLabel
            Left = 37
            Top = 62
            Width = 46
            Height = 13
            Caption = 'Telefono:'
            FocusControl = cxDBTextEdit6
          end
          object Label7: TLabel
            Left = 363
            Top = 65
            Width = 56
            Height = 13
            Caption = 'Referencia:'
            FocusControl = cxDBTextEdit7
          end
          object Label18: TLabel
            Left = 631
            Top = 65
            Width = 54
            Height = 13
            Caption = 'Capacidad:'
            FocusControl = cxDBTextEdit4
          end
          object cxDBTextEdit1: TcxDBTextEdit
            Left = 37
            Top = 33
            DataBinding.DataField = 'sed_ncodigo'
            DataBinding.DataSource = DSOficinas
            Enabled = False
            TabOrder = 0
            Width = 150
          end
          object cxDBTextEdit2: TcxDBTextEdit
            Left = 207
            Top = 33
            DataBinding.DataField = 'sed_cnombre'
            DataBinding.DataSource = DSOficinas
            TabOrder = 1
            Width = 150
          end
          object cxDBTextEdit3: TcxDBTextEdit
            Left = 363
            Top = 33
            DataBinding.DataField = 'sed_cdireccion'
            DataBinding.DataSource = DSOficinas
            TabOrder = 2
            Width = 150
          end
          object cxDBTextEdit6: TcxDBTextEdit
            Left = 37
            Top = 81
            DataBinding.DataField = 'sed_ctelefono'
            DataBinding.DataSource = DSOficinas
            TabOrder = 3
            Width = 150
          end
          object cxDBTextEdit7: TcxDBTextEdit
            Left = 363
            Top = 81
            DataBinding.DataField = 'ofi_ccod_oficina'
            DataBinding.DataSource = DSOficinas
            TabOrder = 4
            Width = 150
          end
          object cxDBLookupCmbCliente: TcxDBLookupComboBox
            Left = 207
            Top = 81
            DataBinding.DataField = 'cli_ncodigo'
            DataBinding.DataSource = DSOficinas
            Properties.KeyFieldNames = 'cli_ncodigo'
            Properties.ListColumns = <
              item
                Caption = 'Cliente'
                FieldName = 'cli_crazon_social'
              end>
            Properties.ListSource = DSCliente
            TabOrder = 5
            Width = 150
          end
          object cxDBLookupComboBox2: TcxDBLookupComboBox
            Left = 527
            Top = 33
            DataBinding.DataField = 'ciu_ncodigo'
            DataBinding.DataSource = DSOficinas
            Properties.KeyFieldNames = 'ciu_ncodigo'
            Properties.ListColumns = <
              item
                Caption = 'Ciudad'
                FieldName = 'ciu_cnombre'
              end
              item
                Caption = 'Departamento'
                FieldName = 'dep_cnombre'
              end
              item
                Caption = 'Ciudad - Departamento'
                FieldName = 'nombrecompleto'
              end>
            Properties.ListFieldIndex = 2
            Properties.ListSource = DSCiudad
            TabOrder = 6
            Width = 230
          end
          object cxDBRadioGroup1: TcxDBRadioGroup
            Left = 527
            Top = 64
            Caption = 'Principal:'
            DataBinding.DataField = 'sed_cprincipal'
            DataBinding.DataSource = DSOficinas
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = 'S'#237
                Value = 'S'
              end
              item
                Caption = 'No'
                Value = 'N'
              end>
            TabOrder = 7
            Height = 38
            Width = 98
          end
          object cxGroupBoxCobertura: TcxGroupBox
            Left = 37
            Top = 113
            Caption = 'Ciudades de cubrimiento'
            TabOrder = 8
            Height = 325
            Width = 720
            object Label8: TLabel
              Left = 14
              Top = 23
              Width = 96
              Height = 13
              Caption = 'Red de cubrimiento:'
            end
            object Label9: TLabel
              Left = 14
              Top = 65
              Width = 37
              Height = 13
              Caption = 'Ciudad:'
            end
            object Label10: TLabel
              Left = 217
              Top = 65
              Width = 28
              Height = 13
              Caption = 'Lunes'
            end
            object Label11: TLabel
              Left = 277
              Top = 65
              Width = 33
              Height = 13
              Caption = 'Martes'
            end
            object Label13: TLabel
              Left = 337
              Top = 65
              Width = 44
              Height = 13
              Caption = 'Miercoles'
            end
            object Label14: TLabel
              Left = 397
              Top = 65
              Width = 34
              Height = 13
              Caption = 'Jueves'
            end
            object Label15: TLabel
              Left = 457
              Top = 65
              Width = 35
              Height = 13
              Caption = 'Viernes'
            end
            object Label16: TLabel
              Left = 517
              Top = 65
              Width = 36
              Height = 13
              Caption = 'Sabado'
            end
            object Label17: TLabel
              Left = 577
              Top = 65
              Width = 41
              Height = 13
              Caption = 'Domingo'
            end
            object cxGrid1: TcxGrid
              Left = 2
              Top = 105
              Width = 716
              Height = 218
              Align = alBottom
              TabOrder = 0
              object cxGrid1DBTableView2: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DSRed_mens_det
                DataController.KeyFieldNames = 'ciu_ncodigo;sed_ncodigo;rdm_ncodigo'
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsData.Deleting = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                object cxGrid1DBTableView2ciu_ncodigo: TcxGridDBColumn
                  Caption = 'Ciudad'
                  DataBinding.FieldName = 'ciudad'
                  FooterAlignmentHorz = taRightJustify
                  GroupSummaryAlignment = taRightJustify
                  Width = 199
                end
                object cxGrid1DBTableView2rcc_clun: TcxGridDBColumn
                  Caption = 'Lunes'
                  DataBinding.FieldName = 'rcc_clun'
                  Width = 60
                end
                object cxGrid1DBTableView2rcc_cmar: TcxGridDBColumn
                  Caption = 'Martes'
                  DataBinding.FieldName = 'rcc_cmar'
                  Width = 60
                end
                object cxGrid1DBTableView2rcc_cmie: TcxGridDBColumn
                  Caption = 'Miercoles'
                  DataBinding.FieldName = 'rcc_cmie'
                  Width = 60
                end
                object cxGrid1DBTableView2rcc_cjue: TcxGridDBColumn
                  Caption = 'Jueves'
                  DataBinding.FieldName = 'rcc_cjue'
                  Width = 60
                end
                object cxGrid1DBTableView2rcc_cvie: TcxGridDBColumn
                  Caption = 'Viernes'
                  DataBinding.FieldName = 'rcc_cvie'
                  Width = 60
                end
                object cxGrid1DBTableView2rcc_csab: TcxGridDBColumn
                  Caption = 'Sabado'
                  DataBinding.FieldName = 'rcc_csab'
                  Width = 60
                end
                object cxGrid1DBTableView2rcc_cdom: TcxGridDBColumn
                  Caption = 'Domingo'
                  DataBinding.FieldName = 'rcc_cdom'
                  Width = 60
                end
              end
              object cxGrid1Level2: TcxGridLevel
                Caption = 'cxGrid1Level2'
                GridView = cxGrid1DBTableView2
              end
            end
            object cxDBLookupComboBox1: TcxDBLookupComboBox
              Left = 14
              Top = 37
              DataBinding.DataField = 'rdm_ncodigo'
              DataBinding.DataSource = DSRed_mens_det
              Properties.KeyFieldNames = 'rdm_ncodigo'
              Properties.ListColumns = <
                item
                  Caption = 'Red de cubrimiento'
                  FieldName = 'rdm_cnombre'
                end>
              Properties.ListSource = DSRed_mens
              TabOrder = 1
              Width = 140
            end
            object cxDBLookupComboBox3: TcxDBLookupComboBox
              Left = 14
              Top = 78
              DataBinding.DataField = 'ciu_ncodigo'
              DataBinding.DataSource = DSRed_mens_det
              Properties.KeyFieldNames = 'ciu_ncodigo'
              Properties.ListColumns = <
                item
                  Caption = 'Ciudad'
                  FieldName = 'ciu_cnombre'
                end
                item
                  Caption = 'Departamento'
                  FieldName = 'dep_cnombre'
                end
                item
                  Caption = 'Ciudad - Departamento'
                  FieldName = 'nombrecompleto'
                end>
              Properties.ListFieldIndex = 2
              Properties.ListSource = DSCiudad_cubrimiento
              TabOrder = 2
              Width = 194
            end
            object cxDBNavCobertura: TcxDBNavigator
              Left = 364
              Top = 33
              Width = 257
              Height = 25
              Buttons.OnButtonClick = cxDBNavigator1ButtonsButtonClick
              Buttons.CustomButtons = <>
              Buttons.SaveBookmark.Enabled = False
              Buttons.GotoBookmark.Enabled = False
              Buttons.Filter.Enabled = False
              Buttons.Filter.Visible = True
              DataSource = DSRed_mens_det
              TabOrder = 3
            end
            object cxDBComboBox1: TcxDBComboBox
              Left = 217
              Top = 78
              DataBinding.DataField = 'rcc_clun'
              DataBinding.DataSource = DSRed_mens_det
              Properties.Items.Strings = (
                'T'
                'A'
                'P'
                'N')
              Properties.Nullstring = 'N'
              TabOrder = 4
              Width = 50
            end
            object cxDBComboBox2: TcxDBComboBox
              Left = 277
              Top = 78
              DataBinding.DataField = 'rcc_cmar'
              DataBinding.DataSource = DSRed_mens_det
              Properties.Items.Strings = (
                'T'
                'A'
                'P'
                'N')
              Properties.Nullstring = 'N'
              TabOrder = 5
              Width = 50
            end
            object cxDBComboBox3: TcxDBComboBox
              Left = 337
              Top = 78
              DataBinding.DataField = 'rcc_cmie'
              DataBinding.DataSource = DSRed_mens_det
              Properties.Items.Strings = (
                'T'
                'A'
                'P'
                'N')
              Properties.Nullstring = 'N'
              TabOrder = 6
              Width = 50
            end
            object cxDBComboBox4: TcxDBComboBox
              Left = 397
              Top = 78
              DataBinding.DataField = 'rcc_cjue'
              DataBinding.DataSource = DSRed_mens_det
              Properties.Items.Strings = (
                'T'
                'A'
                'P'
                'N')
              Properties.Nullstring = 'N'
              TabOrder = 7
              Width = 50
            end
            object cxDBComboBox5: TcxDBComboBox
              Left = 457
              Top = 78
              DataBinding.DataField = 'rcc_cvie'
              DataBinding.DataSource = DSRed_mens_det
              Properties.Items.Strings = (
                'T'
                'A'
                'P'
                'N')
              Properties.Nullstring = 'N'
              TabOrder = 8
              Width = 50
            end
            object cxDBComboBox6: TcxDBComboBox
              Left = 517
              Top = 78
              DataBinding.DataField = 'rcc_csab'
              DataBinding.DataSource = DSRed_mens_det
              Properties.Items.Strings = (
                'T'
                'A'
                'P'
                'N')
              Properties.Nullstring = 'N'
              TabOrder = 9
              Width = 50
            end
            object cxDBComboBox7: TcxDBComboBox
              Left = 577
              Top = 78
              DataBinding.DataField = 'rcc_cdom'
              DataBinding.DataSource = DSRed_mens_det
              Properties.Items.Strings = (
                'T'
                'A'
                'P'
                'N')
              Properties.Nullstring = 'N'
              TabOrder = 10
              Width = 50
            end
          end
          object cxDBTextEdit4: TcxDBTextEdit
            Left = 631
            Top = 80
            DataBinding.DataField = 'sed_ncapacidad'
            DataBinding.DataSource = DSOficinas
            TabOrder = 9
            Width = 126
          end
        end
      end
    end
  end
  inherited pnlOpciones: TPanel
    inherited DBNavPrincipal: TDBNavigator
      DataSource = DSOficinas
      Hints.Strings = ()
    end
  end
  object DSOficinas: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryOficinas
    Left = 726
    Top = 212
  end
  object DSCliente: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryClientes
    Left = 726
    Top = 262
  end
  object DSCiudad: TDataSource
    DataSet = DtmMaestros.FDQryCiudades
    Left = 726
    Top = 311
  end
  object DSRed_mens: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryRed_mensajeria
    Left = 726
    Top = 375
  end
  object DSRed_mens_det: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryRed_mens_detalle
    Left = 726
    Top = 431
  end
  object DSCiudad_cubrimiento: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryCiudades_red
    Left = 726
    Top = 495
  end
end
