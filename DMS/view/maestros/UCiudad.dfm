inherited FrmCiudad: TFrmCiudad
  Caption = 'Ciudades'
  ExplicitWidth = 806
  ExplicitHeight = 629
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlAreaTrabajo: TPanel
    object Label1: TLabel
      Left = 440
      Top = 88
      Width = 56
      Height = 13
      Caption = 'ciu_ncodigo'
    end
    object cxGrid1: TcxGrid
      Left = 0
      Top = 0
      Width = 800
      Height = 542
      Align = alClient
      TabOrder = 0
      LookAndFeel.Kind = lfStandard
      LookAndFeel.NativeStyle = True
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = DSciudad
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        object cxGrid1DBTableView1ciu_ncodigo: TcxGridDBColumn
          Caption = 'Codigo'
          DataBinding.FieldName = 'ciu_ncodigo'
          Width = 126
        end
        object cxGrid1DBTableView1ciu_cnombre: TcxGridDBColumn
          Caption = 'Nombre'
          DataBinding.FieldName = 'ciu_cnombre'
          Width = 270
        end
        object cxGrid1DBTableView1ciu_csigla: TcxGridDBColumn
          Caption = 'Sigla'
          DataBinding.FieldName = 'ciu_csigla'
          Width = 128
        end
        object cxGrid1DBTableView1dep_cnombre: TcxGridDBColumn
          Caption = 'Departamento'
          DataBinding.FieldName = 'dep_cnombre'
          Width = 226
        end
      end
      object cxGrid1DBTableView2: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Visible = True
        DataController.DataSource = DSciudad
        DataController.KeyFieldNames = 'ciu_ncodigo'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        object cxGrid1DBTableView2ciu_ncodigo: TcxGridDBColumn
          Caption = 'Codigo'
          DataBinding.FieldName = 'ciu_ncodigo'
          Width = 123
        end
        object cxGrid1DBTableView2ciu_cnombre: TcxGridDBColumn
          Caption = 'Nombre'
          DataBinding.FieldName = 'ciu_cnombre'
          Width = 318
        end
        object cxGrid1DBTableView2ciu_csigla: TcxGridDBColumn
          Caption = 'Sigla'
          DataBinding.FieldName = 'ciu_csigla'
          Width = 100
        end
        object cxGrid1DBTableView2dep_cnombre: TcxGridDBColumn
          Caption = 'Departamento'
          DataBinding.FieldName = 'dep_cnombre'
          Width = 233
        end
      end
      object cxGrid1Level2: TcxGridLevel
        Caption = 'cxGrid1Level2'
        GridView = cxGrid1DBTableView2
      end
    end
  end
  object DSciudad: TDataSource
    AutoEdit = False
    DataSet = DtmMaestros.FDQryCiudades
    Left = 368
    Top = 16
  end
end
