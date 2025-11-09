object DtmMain: TDtmMain
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 486
  Width = 652
  object IdDecoderMIME1: TIdDecoderMIME
    FillChar = '='
    Left = 32
    Top = 96
  end
  object FDConnSimes: TFDConnection
    Params.Strings = (
      'ConnectionDef=mes')
    FormatOptions.AssignedValues = [fvDataSnapCompatibility]
    FormatOptions.DataSnapCompatibility = True
    ConnectedStoredUsage = [auDesignTime]
    LoginPrompt = False
    Transaction = FDTransactionSimes
    AfterConnect = FDConnSimesAfterConnect
    AfterDisconnect = FDConnSimesAfterDisconnect
    AfterStartTransaction = FDConnSimesAfterStartTransaction
    AfterCommit = FDConnSimesAfterCommit
    Left = 32
    Top = 24
  end
  object FDTransactionSimes: TFDTransaction
    Connection = FDConnSimes
    Left = 128
    Top = 24
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 136
    Top = 96
  end
end
