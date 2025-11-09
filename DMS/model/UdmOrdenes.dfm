object DMOrdenes: TDMOrdenes
  OldCreateOrder = False
  Height = 357
  Width = 531
  object FDQryOrdenes: TFDQuery
    Connection = DtmMain.FDConnSimes
    UpdateOptions.AssignedValues = [uvEInsert, uvUpdateMode, uvLockPoint, uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.KeyFields = 'ord_ncodigo'
    UpdateOptions.AutoIncFields = 'ord_ncodigo'
    SQL.Strings = (
      
        'SELECT aud_cusuario, aud_cestado, aud_ffecha, ord_ncodigo, neg_n' +
        'codigo, '
      '       sed_ncodigo'
      '  FROM mes.torden'
      'where ord_ncodigo=:ord_ncodigo'
      '')
    Left = 63
    Top = 31
    ParamData = <
      item
        Name = 'ORD_NCODIGO'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = '-1'
      end>
    object FDQryOrdenesaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryOrdenesaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      FixedChar = True
      Size = 1
    end
    object FDQryOrdenesaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQryOrdenesord_ncodigo: TFMTBCDField
      AutoGenerateValue = arAutoInc
      FieldName = 'ord_ncodigo'
      Origin = 'ord_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryOrdenesneg_ncodigo: TFMTBCDField
      FieldName = 'neg_ncodigo'
      Origin = 'neg_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryOrdenessed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      Precision = 32
      Size = 0
    end
  end
  object FDQryOrdenesbyCodigo: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'SELECT aud_cusuario, aud_cestado, aud_ffecha, ord_ncodigo, neg_n' +
        'codigo, '
      '       sed_ncodigo'
      '  FROM mes.torden'
      'where ord_ncodigo=:ord_ncodigo')
    Left = 64
    Top = 94
    ParamData = <
      item
        Name = 'ORD_NCODIGO'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = Null
      end>
    object FDQryOrdenesbyCodigoaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryOrdenesbyCodigoaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      FixedChar = True
      Size = 1
    end
    object FDQryOrdenesbyCodigoaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQryOrdenesbyCodigoord_ncodigo: TFMTBCDField
      FieldName = 'ord_ncodigo'
      Origin = 'ord_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryOrdenesbyCodigoneg_ncodigo: TFMTBCDField
      FieldName = 'neg_ncodigo'
      Origin = 'neg_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryOrdenesbyCodigosed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      Precision = 32
      Size = 0
    end
  end
  object FDQryNegocio: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'SELECT  mes.tnegocio.neg_ncodigo, cast(mes.tcliente.cli_crazon_s' +
        'ocial||'#39'-'#39'||mes.tnegocio.neg_cnombre as varchar(300))  as neg_cn' +
        'ombre      '
      
        '  FROM mes.tnegocio join mes.tcliente on (mes.tcliente.cli_ncodi' +
        'go = mes.tnegocio.cli_ncodigo )'
      
        'where mes.tcliente.aud_cestado='#39'A'#39' and mes.tnegocio.aud_cestado=' +
        #39'A'#39' ')
    Left = 61
    Top = 161
    object FDQryNegocioneg_ncodigo: TFMTBCDField
      FieldName = 'neg_ncodigo'
      Origin = 'neg_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 64
      Size = 0
    end
    object FDQryNegocioneg_cnombre: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'neg_cnombre'
      Origin = 'neg_cnombre'
      ReadOnly = True
      Size = 300
    end
  end
  object FDQryParCarga: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT  pbd_ncodigo, '
      '       pbd_ctipo, pbd_cdescripcion,pbd_mascara'
      '  FROM mes.tpardb'
      'where neg_ncodigo =:pneg_ncodigo')
    Left = 56
    Top = 232
    ParamData = <
      item
        Name = 'pneg_ncodigo'
        DataType = ftLargeint
        ParamType = ptInput
        Value = 0
      end>
    object FDQryParCargapbd_ncodigo: TFMTBCDField
      FieldName = 'pbd_ncodigo'
      Origin = 'pbd_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 64
      Size = 0
    end
    object FDQryParCargapbd_ctipo: TWideStringField
      FieldName = 'pbd_ctipo'
      Origin = 'pbd_ctipo'
      Size = 1
    end
    object FDQryParCargapbd_cdescripcion: TWideStringField
      FieldName = 'pbd_cdescripcion'
      Origin = 'pbd_cdescripcion'
      Size = 8190
    end
    object FDQryParCargapbd_mascara: TWideStringField
      FieldName = 'pbd_mascara'
      Origin = 'pbd_mascara'
      Size = 50
    end
  end
  object FDQryCargue_fisico: TFDQuery
    Connection = DtmMain.FDConnSimes
    UpdateOptions.AssignedValues = [uvGeneratorName]
    UpdateOptions.GeneratorName = 'mes.seq_carguefisico'
    UpdateOptions.KeyFields = 'car_ncodigo'
    UpdateOptions.AutoIncFields = 'car_ncodigo'
    SQL.Strings = (
      
        'SELECT aud_cusuario, aud_cestado, aud_ffecha, car_ncodigo, car_n' +
        'codmaster, '
      
        '       ord_ncodigo, car_ntipo, car_ccampo1, car_ccampo2, car_cca' +
        'mpo3, '
      
        '       car_ccampo4, car_ccampo5, car_ccampo6, car_ccampo7, car_c' +
        'campo8, '
      
        '       car_ccampo9, car_ccampo10, car_ccampo11, car_ccampo12, ca' +
        'r_ccampo13, '
      
        '       car_ccampo14, car_ccampo15, car_ccampo16, car_ccampo17, c' +
        'ar_ccampo18, '
      
        '       car_ccampo19, car_ccampo20, car_ccampo21, car_ccampo22, c' +
        'ar_ccampo23, '
      
        '       car_ccampo24, car_ccampo25, car_ccampo26, car_ccampo27, c' +
        'ar_ccampo28, '
      
        '       car_ccampo29, car_ccampo30, car_ccampo31, car_ccampo32, c' +
        'ar_ccampo33, '
      
        '       car_ccampo34, car_ccampo35, car_ccampo36, car_ccampo37, c' +
        'ar_ccampo38, '
      
        '       car_ccampo39, car_ccampo40, car_ccampo41, car_ccampo42, c' +
        'ar_ccampo43, '
      
        '       car_ccampo44, car_ccampo45, car_ccampo46, car_ccampo47, c' +
        'ar_ccampo48, '
      
        '       car_ccampo49, car_ccampo50, car_ccampo51, car_ccampo52, c' +
        'ar_ccampo53, '
      
        '       car_ccampo54, car_ccampo55, car_ccampo56, car_ccampo57, c' +
        'ar_ccampo58, '
      
        '       car_ccampo59, car_ccampo60, car_ccampo61, car_ccampo62, c' +
        'ar_ccampo63, '
      
        '       car_ccampo64, car_ccampo65, car_ccampo66, car_ccampo67, c' +
        'ar_ccampo68, '
      
        '       car_ccampo69, car_ccampo70, car_ccampo71, car_ccampo72, c' +
        'ar_ccampo73, '
      
        '       car_ccampo74, car_ccampo75, car_ccampo76, car_ccampo77, c' +
        'ar_ccampo78, '
      
        '       car_ccampo79, car_ccampo80, car_ccampo81, car_ccampo82, c' +
        'ar_ccampo83, '
      
        '       car_ccampo84, car_ccampo85, car_ccampo86, car_ccampo87, c' +
        'ar_ccampo88, '
      
        '       car_ccampo89, car_ccampo90, car_ccampo91, car_ccampo92, c' +
        'ar_ccampo93, '
      
        '       car_ccampo94, car_ccampo95, car_ccampo96, car_ccampo97, c' +
        'ar_ccampo98, '
      
        '       car_ccampo99, car_ccampo100, car_ccampo101, car_ccampo102' +
        ', car_ccampo103, '
      
        '       car_ccampo104, car_ccampo105, car_ccampo106, car_ccampo10' +
        '7, car_ccampo108, '
      
        '       car_ccampo109, car_ccampo110, car_ccampo111, car_ccampo11' +
        '2, car_ccampo113, '
      
        '       car_ccampo114, car_ccampo115, car_ccampo116, car_ccampo11' +
        '7, car_ccampo118, '
      
        '       car_ccampo119, car_ccampo120, car_ccampo121, car_ccampo12' +
        '2, car_ccampo123, '
      
        '       car_ccampo124, car_ccampo125, car_ccampo126, car_ccampo12' +
        '7, car_ccampo128, '
      
        '       car_ccampo129, car_ccampo130, car_ccampo131, car_ccampo13' +
        '2, car_ccampo133, '
      
        '       car_ccampo134, car_ccampo135, car_ccampo136, car_ccampo13' +
        '7, car_ccampo138, '
      
        '       car_ccampo139, car_ccampo140, car_ccampo141, car_ccampo14' +
        '2, car_ccampo143, '
      
        '       car_ccampo144, car_ccampo145, car_ccampo146, car_ccampo14' +
        '7, car_ccampo148, '
      
        '       car_ccampo149, car_ccampo150, car_ccampo151, car_ccampo15' +
        '2, car_ccampo153, '
      
        '       car_ccampo154, car_ccampo155, car_ccampo156, car_ccampo15' +
        '7, car_ccampo158, '
      
        '       car_ccampo159, car_ccampo160, car_ccampo161, car_ccampo16' +
        '2, car_ccampo163, '
      
        '       car_ccampo164, car_ccampo165, car_ccampo166, car_ccampo16' +
        '7, car_ccampo168, '
      
        '       car_ccampo169, car_ccampo170, car_ccampo171, car_ccampo17' +
        '2, car_ccampo173, '
      
        '       car_ccampo174, car_ccampo175, car_ccampo176, car_ccampo17' +
        '7, car_ccampo178, '
      
        '       car_ccampo179, car_ccampo180, car_ccampo181, car_ccampo18' +
        '2, car_ccampo183, '
      
        '       car_ccampo184, car_ccampo185, car_ccampo186, car_ccampo18' +
        '7, car_ccampo188, '
      
        '       car_ccampo189, car_ccampo190, car_ccampo191, car_ccampo19' +
        '2, car_ccampo193, '
      
        '       car_ccampo194, car_ccampo195, car_ccampo196, car_ccampo19' +
        '7, car_ccampo198, '
      
        '       car_ccampo199, car_ccampo200, car_ccampo201, car_ccampo20' +
        '2, car_ccampo203, '
      
        '       car_ccampo204, car_ccampo205, car_ccampo206, car_ccampo20' +
        '7, car_ccampo208, '
      
        '       car_ccampo209, car_ccampo210, car_ccampo211, car_ccampo21' +
        '2, car_ccampo213, '
      
        '       car_ccampo214, car_ccampo215, car_ccampo216, car_ccampo21' +
        '7, car_ccampo218, '
      
        '       car_ccampo219, car_ccampo220, car_ccampo221, car_ccampo22' +
        '2, car_ccampo223, '
      
        '       car_ccampo224, car_ccampo225, car_ccampo226, car_ccampo22' +
        '7, car_ccampo228, '
      
        '       car_ccampo229, car_ccampo230, car_ccampo231, car_ccampo23' +
        '2, car_ccampo233, '
      
        '       car_ccampo234, car_ccampo235, car_ccampo236, car_ccampo23' +
        '7, car_ccampo238, '
      
        '       car_ccampo239, car_ccampo240, car_ccampo241, car_ccampo24' +
        '2, car_ccampo243, '
      
        '       car_ccampo244, car_ccampo245, car_ccampo246, car_ccampo24' +
        '7, car_ccampo248, '
      
        '       car_ccampo249, car_ccampo250, car_ccampo251, car_ccampo25' +
        '2, car_ccampo253, '
      
        '       car_ccampo254, car_ccampo255, car_ccampo256, car_ccampo25' +
        '7, car_ccampo258, '
      
        '       car_ccampo259, car_ccampo260, car_ccampo261, car_ccampo26' +
        '2, car_ccampo263, '
      
        '       car_ccampo264, car_ccampo265, car_ccampo266, car_ccampo26' +
        '7, car_ccampo268, '
      
        '       car_ccampo269, car_ccampo270, car_ccampo271, car_ccampo27' +
        '2, car_ccampo273, '
      
        '       car_ccampo274, car_ccampo275, car_ccampo276, car_ccampo27' +
        '7, car_ccampo278, '
      
        '       car_ccampo279, car_ccampo280, car_ccampo281, car_ccampo28' +
        '2, car_ccampo283, '
      
        '       car_ccampo284, car_ccampo285, car_ccampo286, car_ccampo28' +
        '7, car_ccampo288, '
      
        '       car_ccampo289, car_ccampo290, car_ccampo291, car_ccampo29' +
        '2, car_ccampo293, '
      
        '       car_ccampo294, car_ccampo295, car_ccampo296, car_ccampo29' +
        '7, car_ccampo298, '
      
        '       car_ccampo299, car_ccampo300, car_ccampo301, car_ccampo30' +
        '2, car_ccampo303, '
      
        '       car_ccampo304, car_ccampo305, car_ccampo306, car_ccampo30' +
        '7, car_ccampo308, '
      
        '       car_ccampo309, car_ccampo310, car_ccampo311, car_ccampo31' +
        '2, car_ccampo313, '
      
        '       car_ccampo314, car_ccampo315, car_ccampo316, car_ccampo31' +
        '7, car_ccampo318, '
      
        '       car_ccampo319, car_ccampo320, car_ccampo321, car_ccampo32' +
        '2, car_ccampo323, '
      
        '       car_ccampo324, car_ccampo325, car_ccampo326, car_ccampo32' +
        '7, car_ccampo328, '
      
        '       car_ccampo329, car_ccampo330, car_ccampo331, car_ccampo33' +
        '2, car_ccampo333, '
      
        '       car_ccampo334, car_ccampo335, car_ccampo336, car_ccampo33' +
        '7, car_ccampo338, '
      
        '       car_ccampo339, car_ccampo340, car_ccampo341, car_ccampo34' +
        '2, car_ccampo343, '
      
        '       car_ccampo344, car_ccampo345, car_ccampo346, car_ccampo34' +
        '7, car_ccampo348, '
      
        '       car_ccampo349, car_ccampo350, car_ccampo351, car_ccampo35' +
        '2, car_ccampo353, '
      
        '       car_ccampo354, car_ccampo355, car_ccampo356, car_ccampo35' +
        '7, car_ccampo358, '
      
        '       car_ccampo359, car_ccampo360, car_ccampo361, car_ccampo36' +
        '2, car_ccampo363, '
      
        '       car_ccampo364, car_ccampo365, car_ccampo366, car_ccampo36' +
        '7'
      '  FROM mes.tcargue_fisico'
      'where ord_ncodigo=:ord_ncodigo')
    Left = 56
    Top = 296
    ParamData = <
      item
        Name = 'ORD_NCODIGO'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = Null
      end>
  end
  object FDQrytparb_detalle: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'SELECT aud_cusuario, aud_cestado, aud_ffecha, pbd_ncodigo, pdd_n' +
        'codigo, '
      '       pdd_nlongitud'
      '  FROM mes.tparb_detalle'
      '  where pbd_ncodigo = :ppbd_ncodigo'
      '  order by pdd_ncodigo')
    Left = 320
    Top = 104
    ParamData = <
      item
        Name = 'ppbd_ncodigo'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = '0'
      end>
    object FDQrytparb_detalleaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQrytparb_detalleaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      FixedChar = True
      Size = 1
    end
    object FDQrytparb_detalleaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQrytparb_detallepbd_ncodigo: TFMTBCDField
      FieldName = 'pbd_ncodigo'
      Origin = 'pbd_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQrytparb_detallepdd_ncodigo: TFMTBCDField
      FieldName = 'pdd_ncodigo'
      Origin = 'pdd_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQrytparb_detallepdd_nlongitud: TFMTBCDField
      FieldName = 'pdd_nlongitud'
      Origin = 'pdd_nlongitud'
      Precision = 32
      Size = 0
    end
  end
  object FDStoredProcCargue: TFDStoredProc
    Connection = DtmMain.FDConnSimes
    StoredProcName = 'mes.pr_simes0001'
    Left = 330
    Top = 38
    ParamData = <
      item
        Position = 1
        Name = 'p_nordcodigo'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'p_cusucodigo'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'result'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptResult
      end>
  end
  object FDSProcSeqOrden: TFDStoredProc
    Connection = DtmMain.FDConnSimes
    StoredProcName = 'mes.next_seq'
    Left = 154
    Top = 31
    ParamData = <
      item
        Position = 1
        Name = 'seqname'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
        Value = 'mes.seq_orden'
      end
      item
        Position = 2
        Name = 'result'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptResult
      end>
  end
end
