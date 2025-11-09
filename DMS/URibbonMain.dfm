object FrmRibbonMain: TFrmRibbonMain
  Left = 0
  Top = 0
  Caption = 'DMS - Delivery Management System'
  ClientHeight = 480
  ClientWidth = 686
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object dxRibbon1: TdxRibbon
    Left = 0
    Top = 0
    Width = 686
    Height = 155
    BarManager = dxBarManager
    Style = rs2013
    ColorSchemeName = 'White'
    QuickAccessToolbar.Toolbar = dxBarManager1Bar1
    SupportNonClientDrawing = True
    Contexts = <>
    TabOrder = 0
    TabStop = False
    ExplicitWidth = 640
    object dxRibbon1Tab1: TdxRibbonTab
      Active = True
      Caption = 'dxRibbon1Tab1'
      Groups = <
        item
          ToolbarName = 'dxBarManagerBar1'
        end
        item
        end
        item
        end>
      Index = 0
    end
  end
  object dxRibbonStatusBar1: TdxRibbonStatusBar
    Left = 0
    Top = 457
    Width = 686
    Height = 23
    Panels = <>
    Ribbon = dxRibbon1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clDefault
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ExplicitWidth = 640
  end
  object dxBarManager: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Categories.Strings = (
      'Default')
    Categories.ItemsVisibles = (
      2)
    Categories.Visibles = (
      True)
    PopupMenuLinks = <>
    UseSystemFont = True
    Left = 520
    Top = 8
    DockControlHeights = (
      0
      0
      0
      0)
    object dxBarManager1Bar1: TdxBar
      Caption = 'Quick Access Toolbar'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 0
      FloatTop = 0
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <>
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarManagerBar1: TdxBar
      Caption = 'Custom 1'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 720
      FloatTop = 8
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <>
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
  end
  object dxSkinController: TdxSkinController
    SkinName = 'Office2013White'
    Left = 440
    Top = 8
  end
  object dxTabbedMDIManager1: TdxTabbedMDIManager
    Active = False
    TabProperties.CloseButtonMode = cbmEveryTab
    TabProperties.CustomButtons.Buttons = <>
    Left = 618
    Top = 8
  end
  object dxBarApplicationMenu1: TdxBarApplicationMenu
    BarManager = dxBarManager
    Buttons = <>
    ExtraPane.Items = <>
    ItemLinks = <>
    UseOwnFont = False
    Left = 520
    Top = 64
  end
  object alActions: TActionList
    Left = 618
    Top = 72
    object acNew: TAction
      Caption = '&New'
      Hint = 'New'
      ImageIndex = 0
      ShortCut = 16462
    end
    object acExit: TAction
      Caption = 'E&xit'
      Hint = 'Exit'
      ShortCut = 32883
    end
    object acOpen: TAction
      Caption = '&Open'
      Hint = 'Open'
      ImageIndex = 1
      ShortCut = 16463
    end
    object acSave: TAction
      Caption = '&Save'
      Hint = 'Save'
      ImageIndex = 2
      ShortCut = 16467
    end
    object acSaveAs: TAction
      Caption = 'Save As...'
      Hint = 'Save As'
      ImageIndex = 2
      ShortCut = 24659
    end
    object acCut: TAction
      Caption = 'Cu&t'
      Hint = 'Cut'
      ImageIndex = 6
    end
    object acCopy: TAction
      Caption = '&Copy'
      Hint = 'Copy'
      ImageIndex = 7
    end
    object acPaste: TAction
      Caption = '&Paste'
      Hint = 'Paste'
      ImageIndex = 5
    end
    object acClear: TAction
      Caption = 'C&lear'
      Hint = 'Clear'
      ImageIndex = 10
    end
    object acSelectAll: TAction
      Caption = 'Select &All'
      Hint = 'Select All'
      ImageIndex = 23
      ShortCut = 16449
    end
    object acPrint: TAction
      Caption = '&Print'
      Hint = 'Print'
      ImageIndex = 3
      ShortCut = 16464
    end
    object acFont: TAction
      Caption = '&Font'
      Hint = 'Font'
      ImageIndex = 31
    end
    object acBold: TAction
      AutoCheck = True
      Caption = 'Bold'
      Hint = 'Bold'
      ImageIndex = 24
      ShortCut = 16450
    end
    object acItalic: TAction
      AutoCheck = True
      Caption = 'Italic'
      Hint = 'Italic'
      ImageIndex = 25
      ShortCut = 16457
    end
    object acUnderline: TAction
      AutoCheck = True
      Caption = 'Underline'
      Hint = 'Underline'
      ImageIndex = 26
      ShortCut = 16469
    end
    object acAlignLeft: TAction
      AutoCheck = True
      Caption = 'Align &Left'
      GroupIndex = 1
      Hint = 'Align Left'
      ImageIndex = 27
      ShortCut = 16460
    end
    object acAlignRight: TAction
      Tag = 1
      AutoCheck = True
      Caption = 'Align &Right'
      GroupIndex = 1
      Hint = 'Align Right'
      ImageIndex = 29
      ShortCut = 16466
    end
    object acAlignCenter: TAction
      Tag = 2
      AutoCheck = True
      Caption = '&Center'
      GroupIndex = 1
      Hint = 'Center'
      ImageIndex = 28
      ShortCut = 16453
    end
    object acBullets: TAction
      AutoCheck = True
      Caption = 'B&ullets'
      Hint = 'Bullets'
      ImageIndex = 30
    end
    object acFontColor: TAction
      Caption = 'Font Color'
      Hint = 'Font Color'
      ImageIndex = 34
    end
    object acFind: TAction
      Caption = '&Find'
      Hint = 'Find'
      ImageIndex = 8
      ShortCut = 16454
    end
    object acReplace: TAction
      Caption = '&Replace'
      Hint = 'Replace'
      ImageIndex = 9
      ShortCut = 16456
    end
    object acUndo: TAction
      Caption = '&Undo'
      Hint = 'Undo'
      ImageIndex = 11
      ShortCut = 16474
    end
    object acRedo: TAction
      Caption = '&Redo'
      Hint = 'Redo'
      ImageIndex = 39
      ShortCut = 16473
    end
    object acQATAboveRibbon: TAction
      Caption = 'Ab&ove the Ribbon'
      GroupIndex = 3
    end
    object acQATBelowRibbon: TAction
      Tag = 1
      Caption = 'B&elow the Ribbon'
      GroupIndex = 3
    end
  end
end
