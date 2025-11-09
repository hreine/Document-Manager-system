inherited dlgUsuarios: TdlgUsuarios
  Left = 195
  Top = 187
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'CODI - Elecciones 2007 - Usuario'
  ClientHeight = 442
  ClientWidth = 653
  Color = clBtnHighlight
  OldCreateOrder = True
  Position = poDesktopCenter
  OnCreate = FormCreate
  ExplicitWidth = 659
  ExplicitHeight = 474
  PixelsPerInch = 96
  TextHeight = 13
  object pnlFondo: TPanel [0]
    Left = 8
    Top = 8
    Width = 633
    Height = 393
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Color = clBtnHighlight
    TabOrder = 0
    object Label2: TLabel
      Left = 12
      Top = 129
      Width = 45
      Height = 13
      Caption = 'Opciones'
      FocusControl = cmbPerfil
      Transparent = False
    end
    object Label5: TLabel
      Tag = 21
      Left = 12
      Top = 157
      Width = 114
      Height = 13
      Caption = 'Opciones No Asignadas'
      FocusControl = cmbPerfil
      Transparent = False
    end
    object Label6: TLabel
      Tag = 21
      Left = 348
      Top = 157
      Width = 97
      Height = 13
      Caption = 'Opciones Asignadas'
      FocusControl = cmbPerfil
      Transparent = False
    end
    object cmbPerfil: TDBLookupComboBox
      Left = 63
      Top = 126
      Width = 250
      Height = 21
      BevelWidth = 0
      DropDownRows = 12
      KeyField = 'PER_NCOD_PADRE'
      ListField = 'PER_CDESC'
      ListSource = dsOpciones
      TabOrder = 1
      OnClick = cmbPerfilClick
    end
    object dbgPerNoAsigna: TDBGrid
      Left = 8
      Top = 175
      Width = 277
      Height = 209
      DataSource = dsPerNoAsigna
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'PER_CDESC'
          Width = 240
          Visible = True
        end>
    end
    object btnEliminar: TBitBtn
      Left = 296
      Top = 239
      Width = 33
      Height = 24
      Caption = '>>'
      TabOrder = 5
      OnClick = btnEliminarClick
    end
    object btnAgregar: TBitBtn
      Left = 296
      Top = 205
      Width = 33
      Height = 24
      Caption = '>'
      TabOrder = 4
      OnClick = btnAgregarClick
    end
    object BitBtn1: TBitBtn
      Left = 296
      Top = 331
      Width = 33
      Height = 24
      Caption = '<<'
      TabOrder = 7
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 296
      Top = 298
      Width = 33
      Height = 24
      Caption = '<'
      TabOrder = 6
      OnClick = BitBtn2Click
    end
    object dbgPerAsigna: TDBGrid
      Left = 344
      Top = 175
      Width = 276
      Height = 209
      DataSource = dsPerAsigna
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 3
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'Perfil'
          Title.Caption = 'Descripci'#243'n'
          Width = 240
          Visible = True
        end>
    end
    object pnlUsuario: TPanel
      Left = 8
      Top = 0
      Width = 619
      Height = 97
      BevelInner = bvRaised
      BevelOuter = bvLowered
      ParentColor = True
      TabOrder = 0
      object Label1: TLabel
        Tag = 1
        Left = 361
        Top = 10
        Width = 36
        Height = 13
        Caption = 'Usuario'
        FocusControl = edtUsuario
        Transparent = False
      end
      object Label3: TLabel
        Tag = 1
        Left = 490
        Top = 10
        Width = 54
        Height = 13
        Caption = 'Contrase'#241'a'
        FocusControl = edtContarsena
        Transparent = False
      end
      object Label4: TLabel
        Tag = 1
        Left = 9
        Top = 10
        Width = 42
        Height = 13
        Caption = 'Nombres'
        FocusControl = edtNombre
        Transparent = False
      end
      object Label7: TLabel
        Tag = 1
        Left = 177
        Top = 10
        Width = 42
        Height = 13
        Caption = 'Apellidos'
        FocusControl = edtApe
        Transparent = False
      end
      object Label8: TLabel
        Tag = 21
        Left = 9
        Top = 52
        Width = 39
        Height = 13
        Caption = 'Secci'#243'n'
        FocusControl = dblSecciones
        Transparent = False
      end
      object Label9: TLabel
        Tag = 1
        Left = 438
        Top = 52
        Width = 24
        Height = 13
        Caption = 'Color'
        FocusControl = DBEdit1
        Transparent = False
      end
      object edtUsuario: TDBEdit
        Tag = 1
        Left = 357
        Top = 28
        Width = 124
        Height = 21
        BevelWidth = 0
        CharCase = ecUpperCase
        DataField = 'USU_CUSUARIO'
        DataSource = dsBase
        TabOrder = 2
        OnExit = edtUsuarioExit
      end
      object edtContarsena: TDBEdit
        Tag = 1
        Left = 488
        Top = 28
        Width = 120
        Height = 20
        BevelWidth = 0
        CharCase = ecUpperCase
        DataField = 'USU_CCLAVE'
        DataSource = dsBase
        Font.Charset = SYMBOL_CHARSET
        Font.Color = 16744448
        Font.Height = -11
        Font.Name = 'Wingdings'
        Font.Style = []
        ParentFont = False
        PasswordChar = 'l'
        TabOrder = 3
      end
      object edtNombre: TDBEdit
        Tag = 1
        Left = 7
        Top = 28
        Width = 158
        Height = 21
        BevelWidth = 0
        CharCase = ecUpperCase
        DataField = 'USU_CNOMBRES'
        DataSource = dsBase
        TabOrder = 0
      end
      object edtApe: TDBEdit
        Tag = 1
        Left = 174
        Top = 28
        Width = 174
        Height = 21
        BevelWidth = 0
        CharCase = ecUpperCase
        DataField = 'USU_CAPELLIDOS'
        DataSource = dsBase
        TabOrder = 1
      end
      object dblSecciones: TDBLookupComboBox
        Left = 7
        Top = 68
        Width = 418
        Height = 21
        BevelWidth = 0
        DataField = 'USU_CSECCION'
        DataSource = dsBase
        DropDownRows = 12
        KeyField = 'SEC_CSECCION'
        ListField = 'SEC_CDESC'
        ListSource = dsSecciones
        TabOrder = 4
        OnClick = cmbPerfilClick
      end
      object DBEdit1: TDBEdit
        Tag = 1
        Left = 435
        Top = 67
        Width = 174
        Height = 21
        BevelWidth = 0
        CharCase = ecUpperCase
        DataField = 'USU_CSECCION'
        DataSource = dsBase
        ReadOnly = True
        TabOrder = 5
      end
    end
  end
  object btnAceptar: TBitBtn [1]
    Left = 462
    Top = 408
    Width = 80
    Height = 25
    Caption = 'Aceptar'
    TabOrder = 1
    OnClick = btnAceptarClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333333333333330000333333333333333333333333F33333333333
      00003333344333333333333333388F3333333333000033334224333333333333
      338338F3333333330000333422224333333333333833338F3333333300003342
      222224333333333383333338F3333333000034222A22224333333338F338F333
      8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
      33333338F83338F338F33333000033A33333A222433333338333338F338F3333
      0000333333333A222433333333333338F338F33300003333333333A222433333
      333333338F338F33000033333333333A222433333333333338F338F300003333
      33333333A222433333333333338F338F00003333333333333A22433333333333
      3338F38F000033333333333333A223333333333333338F830000333333333333
      333A333333333333333338330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  object btnCancelar: TBitBtn [2]
    Left = 558
    Top = 408
    Width = 80
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    Default = True
    ModalResult = 2
    TabOrder = 2
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333333333000033338833333333333333333F333333333333
      0000333911833333983333333388F333333F3333000033391118333911833333
      38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
      911118111118333338F3338F833338F3000033333911111111833333338F3338
      3333F8330000333333911111183333333338F333333F83330000333333311111
      8333333333338F3333383333000033333339111183333333333338F333833333
      00003333339111118333333333333833338F3333000033333911181118333333
      33338333338F333300003333911183911183333333383338F338F33300003333
      9118333911183333338F33838F338F33000033333913333391113333338FF833
      38F338F300003333333333333919333333388333338FFF830000333333333333
      3333333333333333333888330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  inherited dsBase: TDataSource
    Left = 508
    Top = 80
  end
  object dsOpciones: TDataSource
    DataSet = dmConexion.cdsOpciones
    Left = 328
    Top = 120
  end
  object dsPerNoAsigna: TDataSource
    DataSet = dmConexion.cdsPerNoAsigna
    Left = 128
    Top = 208
  end
  object dsPerAsigna: TDataSource
    DataSet = dmConexion.cdsPerAsigna
    Left = 464
    Top = 208
  end
  object dsSecciones: TDataSource
    DataSet = dmConexion.cdsSecciones
    Left = 336
    Top = 64
  end
end
