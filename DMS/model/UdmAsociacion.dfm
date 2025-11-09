object DtmAsociacion: TDtmAsociacion
  OldCreateOrder = False
  Height = 343
  Width = 469
  object frxReportBarras: TfrxReport
    Version = '5.1.5'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'PrimoPDF'
    PrintOptions.PrintOnSheet = 256
    ReportOptions.CreateDate = 42158.683213449100000000
    ReportOptions.LastChange = 42166.847884074100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 393
    Top = 216
    Datasets = <
      item
        DataSet = frxDBDatasetBarras
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 110.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 132.283550000000000000
        Top = 18.897650000000000000
        Width = 415.748300000000000000
        DataSet = frxDBDatasetBarras
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object BarCode1: TfrxBarCodeView
          Left = 8.338590000000000000
          Top = 4.559060000000000000
          Width = 123.000000000000000000
          Height = 34.015770000000000000
          BarType = bcCode128
          DataField = 'campo1'
          DataSet = frxDBDatasetBarras
          DataSetName = 'frxDBDataset1'
          Expression = '12345678'
          Rotation = 0
          Text = 'ME1234567890'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
        end
        object Memo1: TfrxMemoView
          Left = 5.338590000000000000
          Top = 56.409477500000000000
          Width = 393.071120000000000000
          Height = 18.897650000000000000
          DataField = 'campo5'
          DataSet = frxDBDatasetBarras
          DataSetName = 'frxDBDataset1'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."campo5"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 5.338590000000000000
          Top = 74.141775000000000000
          Width = 393.071120000000000000
          Height = 18.897650000000000000
          DataField = 'campo6'
          DataSet = frxDBDatasetBarras
          DataSetName = 'frxDBDataset1'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."campo6"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 5.338590000000000000
          Top = 91.874072500000000000
          Width = 393.071120000000000000
          Height = 18.897650000000000000
          DataField = 'campo7'
          DataSet = frxDBDatasetBarras
          DataSetName = 'frxDBDataset1'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."campo7"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 5.338590000000000000
          Top = 109.606370000000000000
          Width = 393.071120000000000000
          Height = 18.897650000000000000
          DataField = 'campo8'
          DataSet = frxDBDatasetBarras
          DataSetName = 'frxDBDataset1'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."campo8"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 5.338590000000000000
          Top = 38.677180000000000000
          Width = 393.071120000000000000
          Height = 18.897650000000000000
          DataField = 'campo4'
          DataSet = frxDBDatasetBarras
          DataSetName = 'frxDBDataset1'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."campo4"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo6: TfrxMemoView
          Left = 144.960730000000000000
          Top = 3.559060000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          DataField = 'campo2'
          DataSet = frxDBDatasetBarras
          DataSetName = 'frxDBDataset1'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."campo2"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDatasetBarras: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'campo1=campo1'
      'campo2=campo2'
      'campo3=campo3'
      'campo4=campo4'
      'campo5=campo5'
      'campo6=campo6'
      'campo7=campo7'
      'campo9=campo9'
      'campo10=campo10'
      'campo11=campo11'
      'car_ncodigo=car_ncodigo'
      'campo8=campo8')
    DataSet = FDQryAsociadosBarras
    BCDToCurrency = False
    Left = 396
    Top = 276
  end
  object FDQryOrdenesbyCodigo: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'SELECT ord.ord_ncodigo,cli.cli_crazon_social,neg.neg_cnombre,   ' +
        '  '
      
        '          sum(case when  car.car_cestado ='#39'F'#39' then 1 else 0 end)' +
        ' as no_asociados,       '
      
        '         sum(case when  car.car_cestado ='#39'A'#39' then 1 else 0 end) ' +
        'as si_asociados'
      '      FROM mes.torden ord '
      
        '      join mes.tnegocio neg on (neg.neg_ncodigo = ord.neg_ncodig' +
        'o)'
      
        '      join mes.tcliente cli on (cli.cli_ncodigo =neg.neg_ncodigo' +
        ')  '
      
        '      join mes.tcargue car on (car.ord_ncodigo = ord.ord_ncodigo' +
        ')'
      '      where ord.ord_ncodigo=:p_ord_ncodigo'
      
        '      group by ord.ord_ncodigo,cli.cli_crazon_social,neg.neg_cno' +
        'mbre')
    Left = 56
    Top = 32
    ParamData = <
      item
        Name = 'P_ORD_NCODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 162
      end>
  end
  object FDQryCarguebyord: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'select * from mes.tcargue'
      '      where'
      '      ord_ncodigo=:ord_ncodigo and'
      '      car_casociacion = :car_casociacion and'
      '      car_cestado='#39'F'#39' and aud_cestado='#39'A'#39'   ')
    Left = 56
    Top = 97
    ParamData = <
      item
        Name = 'ORD_NCODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'CAR_CASOCIACION'
        DataType = ftString
        ParamType = ptInput
        Value = 's'
      end>
    object FDQryCarguebyordaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryCarguebyordaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      Size = 1
    end
    object FDQryCarguebyordaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQryCarguebyordord_ncodigo: TFMTBCDField
      FieldName = 'ord_ncodigo'
      Origin = 'ord_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_ncodigo: TFMTBCDField
      FieldName = 'car_ncodigo'
      Origin = 'car_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_nconsecutivo: TFMTBCDField
      FieldName = 'car_nconsecutivo'
      Origin = 'car_nconsecutivo'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_fenvio: TDateField
      FieldName = 'car_fenvio'
      Origin = 'car_fenvio'
    end
    object FDQryCarguebyordcar_cidentificacion: TWideStringField
      FieldName = 'car_cidentificacion'
      Origin = 'car_cidentificacion'
    end
    object FDQryCarguebyordpar_ntipoid: TFMTBCDField
      FieldName = 'par_ntipoid'
      Origin = 'par_ntipoid'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cnombre1: TWideStringField
      FieldName = 'car_cnombre1'
      Origin = 'car_cnombre1'
      Size = 60
    end
    object FDQryCarguebyordcar_cnombre2: TWideStringField
      FieldName = 'car_cnombre2'
      Origin = 'car_cnombre2'
      Size = 60
    end
    object FDQryCarguebyordcar_capellido1: TWideStringField
      FieldName = 'car_capellido1'
      Origin = 'car_capellido1'
      Size = 60
    end
    object FDQryCarguebyordcar_capellido2: TWideStringField
      FieldName = 'car_capellido2'
      Origin = 'car_capellido2'
      Size = 60
    end
    object FDQryCarguebyordcar_cnombre: TWideStringField
      FieldName = 'car_cnombre'
      Origin = 'car_cnombre'
      Size = 240
    end
    object FDQryCarguebyordcar_ctelefono1: TWideStringField
      FieldName = 'car_ctelefono1'
      Origin = 'car_ctelefono1'
      Size = 30
    end
    object FDQryCarguebyordcar_ctelefono2: TWideStringField
      FieldName = 'car_ctelefono2'
      Origin = 'car_ctelefono2'
    end
    object FDQryCarguebyordcar_ctelefono3: TWideStringField
      FieldName = 'car_ctelefono3'
      Origin = 'car_ctelefono3'
    end
    object FDQryCarguebyordcar_ctelefono4: TWideStringField
      FieldName = 'car_ctelefono4'
      Origin = 'car_ctelefono4'
    end
    object FDQryCarguebyordcar_ctelefono5: TWideStringField
      FieldName = 'car_ctelefono5'
      Origin = 'car_ctelefono5'
    end
    object FDQryCarguebyordcar_ctelefono6: TWideStringField
      FieldName = 'car_ctelefono6'
      Origin = 'car_ctelefono6'
    end
    object FDQryCarguebyordcar_ctelefono7: TWideStringField
      FieldName = 'car_ctelefono7'
      Origin = 'car_ctelefono7'
    end
    object FDQryCarguebyordcar_ctelefono8: TWideStringField
      FieldName = 'car_ctelefono8'
      Origin = 'car_ctelefono8'
    end
    object FDQryCarguebyordcar_ctelefono9: TWideStringField
      FieldName = 'car_ctelefono9'
      Origin = 'car_ctelefono9'
    end
    object FDQryCarguebyordcar_ctelefono10: TWideStringField
      FieldName = 'car_ctelefono10'
      Origin = 'car_ctelefono10'
    end
    object FDQryCarguebyordcar_cdireccion1: TWideStringField
      FieldName = 'car_cdireccion1'
      Origin = 'car_cdireccion1'
      Size = 128
    end
    object FDQryCarguebyordcar_cdireccion2: TWideStringField
      FieldName = 'car_cdireccion2'
      Origin = 'car_cdireccion2'
      Size = 128
    end
    object FDQryCarguebyordcar_cdireccion3: TWideStringField
      FieldName = 'car_cdireccion3'
      Origin = 'car_cdireccion3'
      Size = 128
    end
    object FDQryCarguebyordcar_cdireccion4: TWideStringField
      FieldName = 'car_cdireccion4'
      Origin = 'car_cdireccion4'
      Size = 128
    end
    object FDQryCarguebyordcar_cdireccion5: TWideStringField
      FieldName = 'car_cdireccion5'
      Origin = 'car_cdireccion5'
      Size = 128
    end
    object FDQryCarguebyordcar_cdireccion6: TWideStringField
      FieldName = 'car_cdireccion6'
      Origin = 'car_cdireccion6'
      Size = 128
    end
    object FDQryCarguebyordcar_cdireccion7: TWideStringField
      FieldName = 'car_cdireccion7'
      Origin = 'car_cdireccion7'
      Size = 128
    end
    object FDQryCarguebyordcar_cdireccion8: TWideStringField
      FieldName = 'car_cdireccion8'
      Origin = 'car_cdireccion8'
      Size = 128
    end
    object FDQryCarguebyordcar_cdireccion9: TWideStringField
      FieldName = 'car_cdireccion9'
      Origin = 'car_cdireccion9'
      Size = 128
    end
    object FDQryCarguebyordcar_cdireccion10: TWideStringField
      FieldName = 'car_cdireccion10'
      Origin = 'car_cdireccion10'
      Size = 128
    end
    object FDQryCarguebyordcar_cciudad1: TFMTBCDField
      FieldName = 'car_cciudad1'
      Origin = 'car_cciudad1'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cciudad2: TFMTBCDField
      FieldName = 'car_cciudad2'
      Origin = 'car_cciudad2'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cciudad3: TFMTBCDField
      FieldName = 'car_cciudad3'
      Origin = 'car_cciudad3'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cciudad4: TFMTBCDField
      FieldName = 'car_cciudad4'
      Origin = 'car_cciudad4'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cciudad5: TFMTBCDField
      FieldName = 'car_cciudad5'
      Origin = 'car_cciudad5'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cciudad6: TFMTBCDField
      FieldName = 'car_cciudad6'
      Origin = 'car_cciudad6'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cciudad7: TFMTBCDField
      FieldName = 'car_cciudad7'
      Origin = 'car_cciudad7'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cciudad8: TFMTBCDField
      FieldName = 'car_cciudad8'
      Origin = 'car_cciudad8'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cciudad9: TFMTBCDField
      FieldName = 'car_cciudad9'
      Origin = 'car_cciudad9'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cciudad10: TFMTBCDField
      FieldName = 'car_cciudad10'
      Origin = 'car_cciudad10'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_cnom_ciudad1: TWideStringField
      FieldName = 'car_cnom_ciudad1'
      Origin = 'car_cnom_ciudad1'
      Size = 40
    end
    object FDQryCarguebyordcar_cnom_ciudad2: TWideStringField
      FieldName = 'car_cnom_ciudad2'
      Origin = 'car_cnom_ciudad2'
      Size = 40
    end
    object FDQryCarguebyordcar_cnom_ciudad3: TWideStringField
      FieldName = 'car_cnom_ciudad3'
      Origin = 'car_cnom_ciudad3'
      Size = 40
    end
    object FDQryCarguebyordcar_cnom_ciudad4: TWideStringField
      FieldName = 'car_cnom_ciudad4'
      Origin = 'car_cnom_ciudad4'
      Size = 40
    end
    object FDQryCarguebyordcar_cnom_ciudad5: TWideStringField
      FieldName = 'car_cnom_ciudad5'
      Origin = 'car_cnom_ciudad5'
      Size = 40
    end
    object FDQryCarguebyordcar_cnom_ciudad6: TWideStringField
      FieldName = 'car_cnom_ciudad6'
      Origin = 'car_cnom_ciudad6'
      Size = 40
    end
    object FDQryCarguebyordcar_cnom_ciudad7: TWideStringField
      FieldName = 'car_cnom_ciudad7'
      Origin = 'car_cnom_ciudad7'
      Size = 40
    end
    object FDQryCarguebyordcar_cnom_ciudad8: TWideStringField
      FieldName = 'car_cnom_ciudad8'
      Origin = 'car_cnom_ciudad8'
      Size = 40
    end
    object FDQryCarguebyordcar_cnom_ciudad9: TWideStringField
      FieldName = 'car_cnom_ciudad9'
      Origin = 'car_cnom_ciudad9'
      Size = 40
    end
    object FDQryCarguebyordcar_cnom_ciudad10: TWideStringField
      FieldName = 'car_cnom_ciudad10'
      Origin = 'car_cnom_ciudad10'
      Size = 40
    end
    object FDQryCarguebyordcar_ccod_sucursal: TWideStringField
      FieldName = 'car_ccod_sucursal'
      Origin = 'car_ccod_sucursal'
    end
    object FDQryCarguebyordcar_cnom_sucursal: TWideStringField
      FieldName = 'car_cnom_sucursal'
      Origin = 'car_cnom_sucursal'
    end
    object FDQryCarguebyordcar_cestado: TWideStringField
      FieldName = 'car_cestado'
      Origin = 'car_cestado'
      Size = 1
    end
    object FDQryCarguebyordusu_casociacion: TWideStringField
      FieldName = 'usu_casociacion'
      Origin = 'usu_casociacion'
      Size = 12
    end
    object FDQryCarguebyordcar_fasociacion: TDateField
      FieldName = 'car_fasociacion'
      Origin = 'car_fasociacion'
    end
    object FDQryCarguebyordcar_casociacion: TWideStringField
      FieldName = 'car_casociacion'
      Origin = 'car_casociacion'
      Size = 30
    end
    object FDQryCarguebyordciu_ncodigo: TFMTBCDField
      FieldName = 'ciu_ncodigo'
      Origin = 'ciu_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryCarguebyordcar_ctelext1: TWideStringField
      FieldName = 'car_ctelext1'
      Origin = 'car_ctelext1'
      Size = 10
    end
    object FDQryCarguebyordcar_ctelext2: TWideStringField
      FieldName = 'car_ctelext2'
      Origin = 'car_ctelext2'
      Size = 10
    end
    object FDQryCarguebyordcar_ctelext3: TWideStringField
      FieldName = 'car_ctelext3'
      Origin = 'car_ctelext3'
      Size = 10
    end
    object FDQryCarguebyordcar_ctelext4: TWideStringField
      FieldName = 'car_ctelext4'
      Origin = 'car_ctelext4'
      Size = 10
    end
    object FDQryCarguebyordcar_ctelext5: TWideStringField
      FieldName = 'car_ctelext5'
      Origin = 'car_ctelext5'
      Size = 10
    end
    object FDQryCarguebyordcar_ctelext6: TWideStringField
      FieldName = 'car_ctelext6'
      Origin = 'car_ctelext6'
      Size = 10
    end
    object FDQryCarguebyordcar_ctelext7: TWideStringField
      FieldName = 'car_ctelext7'
      Origin = 'car_ctelext7'
      Size = 10
    end
    object FDQryCarguebyordcar_ctelext8: TWideStringField
      FieldName = 'car_ctelext8'
      Origin = 'car_ctelext8'
      Size = 10
    end
    object FDQryCarguebyordcar_ctelext9: TWideStringField
      FieldName = 'car_ctelext9'
      Origin = 'car_ctelext9'
      Size = 10
    end
    object FDQryCarguebyordcar_ctelext10: TWideStringField
      FieldName = 'car_ctelext10'
      Origin = 'car_ctelext10'
      Size = 10
    end
    object FDQryCarguebyordcar_cperfil_doc: TWideStringField
      FieldName = 'car_cperfil_doc'
      Origin = 'car_cperfil_doc'
      Size = 50
    end
  end
  object FDQryMediosByCargue: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'select '
      '    cmed.car_ncodigo,'
      '    cmed.aud_cusuario,'
      '    cmed.aud_ffecha,'
      '    cmed.aud_cestado,'
      '    cmed.rcm_ncodigo,'
      '    med.med_ncodigo,'
      '    med.med_cnombre,'
      '    cmed.rcm_casociacion,'
      '    cmed.rcm_casociacion as rcm_casociacionmsk,'
      '    cmed.rcm_cestado,'
      '    med.med_casignacion,'
      '    med.med_cregex'
      'from mes.rcargue_medios cmed '
      'join mes.tmedios med on (med.med_ncodigo = cmed.med_ncodigo)'
      'where cmed.car_ncodigo =:car_ncodigo'
      'order by rcm_ncodigo ')
    Left = 56
    Top = 161
    ParamData = <
      item
        Name = 'CAR_NCODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3613
      end>
  end
  object FDQryDocsByCargue: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      ' select med.med_cnombre, cmed.rcm_casociacion,cmed.rcm_cestado '
      '      from mes.rcargue_medios cmed '
      
        '      join mes.tmedios med on (med.med_ncodigo = cmed.med_ncodig' +
        'o)'
      '      where cmed.car_ncodigo =:car_ncodigo'
      '      order by rcm_ncodigo')
    Left = 53
    Top = 284
    ParamData = <
      item
        Name = 'CAR_NCODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end>
  end
  object FDQryInventarioByItem: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'SELECT aud_cusuario, aud_ffecha, aud_cestado, med_ncodigo, inv_c' +
        'codigo'
      '        FROM mes.tinventario_medios      '
      
        '        where inv_ccodigo=:pinv_ccodigo and med_ncodigo=:pmed_nc' +
        'odigo and aud_cestado = '#39'A'#39)
    Left = 184
    Top = 96
    ParamData = <
      item
        Name = 'PINV_CCODIGO'
        DataType = ftString
        ParamType = ptInput
        Value = '0'
      end
      item
        Name = 'PMED_NCODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end>
  end
  object FDUpdZMedios: TFDUpdateSQL
    Connection = DtmMain.FDConnSimes
    ModifySQL.Strings = (
      #39'UPDATE mes.rcargue_medios SET'#39
      '      '#39'  rcm_casociacion = :rcm_casociacion,'#39
      '      '#39'  rcm_cestado = :rcm_cestado,'#39
      '      '#39'  aud_cusuario=:aud_cusuario, '#39
      '      '#39'  aud_ffecha=now()'#39
      '      '#39'WHERE'#39
      '      '#39' rcargue_medios.rcm_ncodigo = :rcm_ncodigo'#39')')
    Left = 184
    Top = 32
  end
  object FDStoredProcAsociacion: TFDStoredProc
    Connection = DtmMain.FDConnSimes
    StoredProcName = 'mes.pr_simes0000'
    Left = 184
    Top = 285
    ParamData = <
      item
        Position = 1
        Name = 'p_ncarcodigo'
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
  object FDQryAsociados: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'select pro.pro_cguia,car.car_cidentificacion,car.car_casociacion' +
        ',car.car_cnombre,car.car_cdireccion1,car.car_cnom_ciudad1,car.ca' +
        'r_cnom_sucursal'
      'from mes.tcargue car'
      
        'inner join mes.tproducto pro on (car.car_ncodigo=pro.car_ncodigo' +
        ')'
      
        'left join mes.tusuario usu on (usu.usu_ccodigo =car.usu_casociac' +
        'ion)'
      'where '
      'ord_ncodigo=:ord_ncodigo  and '
      'car.car_cestado='#39'A'#39' and '
      'car.aud_cestado='#39'A'#39
      'order by car.car_fasociacion desc limit 20')
    Left = 184
    Top = 160
    ParamData = <
      item
        Name = 'ORD_NCODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end>
  end
  object FDQryAsociadosBarras: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'select pro.pro_cguia AS CAMPO1,'
      #39'No. Orden: '#39' || car.ord_ncodigo AS CAMPO2,'
      #39'Ent: '#39'  AS CAMPO3,'
      
        #39'Fecha: '#39' || TO_CHAR(car.car_fenvio, '#39'DD/MM/YYYY'#39') || '#39' - Ciudad' +
        ' Destino: '#39' || pro.ciu_nentrega || '#39' - '#39' || ciu_ent.ciu_csigla |' +
        '| '#39' - Ciudad Ppal: '#39' || ciu_ent.ciu_csigla as CAMPO4,'
      
        #39'Destinatario: '#39' || car.car_cidentificacion || '#39' - '#39' || car.car_' +
        'cnombre AS CAMPO5,         '
      
        #39'Cliente: '#39' || cli.cli_ncodigo || '#39' - '#39' || cli.cli_crazon_social' +
        ' AS CAMPO6,       '
      
        #39'Proceso: '#39' || neg.neg_ncodigo || '#39' - '#39' || neg.neg_cnombre AS CA' +
        'MPO7,'
      #39'-'#39' as CAMPO8,'
      #39'-'#39' AS CAMPO9,'
      
        #39'DIR: '#39' || car.car_cdireccion1 || '#39' - TEL: '#39' || car.car_ctelefon' +
        'o1 AS CAMPO10,'
      #39'-'#39' AS CAMPO11,'
      'car.car_ncodigo'
      'from mes.tcargue car'
      
        'inner join mes.tproducto pro on (car.car_ncodigo=pro.car_ncodigo' +
        ')'
      
        'inner join mes.pciudad ciu_ent on (ciu_ent.ciu_ncodigo=pro.ciu_n' +
        'entrega)'
      
        'left join mes.tusuario usu on (usu.usu_ccodigo =car.usu_casociac' +
        'ion)'
      'inner join mes.torden ord on (ord.ord_ncodigo=car.ord_ncodigo)'
      
        'inner join mes.tnegocio neg on (neg.neg_ncodigo= ord.neg_ncodigo' +
        ')'
      'inner join mes.tcliente cli on (cli.cli_ncodigo=neg.cli_ncodigo)'
      'where '
      'car.car_cestado='#39'A'#39' and '
      'car.aud_cestado='#39'A'#39' and '
      'car.car_ncodigo = :car_ncodigo;')
    Left = 184
    Top = 224
    ParamData = <
      item
        Name = 'CAR_NCODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end>
  end
  object FDQryZMedios: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      ' UPDATE mes.rcargue_medios SET'
      '        rcm_casociacion = :rcm_casociacion,'
      '        rcm_cestado = :rcm_cestado,'
      '        aud_cusuario=:aud_cusuario, '
      '        aud_ffecha=now()'
      '      WHERE'
      '       rcargue_medios.rcm_ncodigo = :rcm_ncodigo')
    Left = 56
    Top = 225
    ParamData = <
      item
        Name = 'RCM_CASOCIACION'
        ParamType = ptInput
      end
      item
        Name = 'RCM_CESTADO'
        ParamType = ptInput
      end
      item
        Name = 'AUD_CUSUARIO'
        ParamType = ptInput
      end
      item
        Name = 'RCM_NCODIGO'
        ParamType = ptInput
      end>
  end
end
