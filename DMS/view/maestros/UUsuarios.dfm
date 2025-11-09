inherited FrmUsuarios: TFrmUsuarios
  Caption = 'FrmUsuarios'
  ClientHeight = 571
  ClientWidth = 794
  ExplicitWidth = 800
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlAreaTrabajo: TPanel
    Width = 794
    Height = 498
    ExplicitWidth = 794
    ExplicitHeight = 498
    object PageControl1: TPageControl
      Left = 0
      Top = 0
      Width = 794
      Height = 498
      ActivePage = TSListado
      Align = alClient
      TabOrder = 0
      object TSListado: TTabSheet
        Caption = 'Listado'
        object DBGrid1: TDBGrid
          Left = 0
          Top = 0
          Width = 786
          Height = 470
          Align = alClient
          DataSource = DSUsuarios
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          OnDblClick = DBGrid1DblClick
          Columns = <
            item
              Expanded = False
              FieldName = 'usu_ccodigo'
              Title.Caption = 'Usuario'
              Width = 98
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'usu_ccedula'
              Title.Caption = 'Identificacion'
              Width = 128
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'usu_cnombre'
              Title.Caption = 'Nombre'
              Width = 160
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'usu_capellido'
              Title.Caption = 'Apellido'
              Width = 185
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'sed_cnombre'
              Title.Caption = 'Oficina'
              Width = 176
              Visible = True
            end>
        end
      end
      object TSFormulario: TTabSheet
        Caption = 'Formulario'
        Enabled = False
        ImageIndex = 1
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object GbDatos: TGroupBox
          Left = 0
          Top = 0
          Width = 786
          Height = 121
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
        end
      end
    end
  end
  inherited pnlOpciones: TPanel
    Width = 794
    ExplicitWidth = 794
    object DBNavigator1: TDBNavigator
      Left = 392
      Top = 22
      Width = 260
      Height = 30
      DataSource = DSUsuarios
      Ctl3D = False
      ParentCtl3D = False
      TabOrder = 0
    end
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
end
