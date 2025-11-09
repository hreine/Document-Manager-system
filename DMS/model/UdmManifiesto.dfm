object DtmManifiesto: TDtmManifiesto
  OldCreateOrder = False
  Height = 436
  Width = 640
  object FDqryRemisionM: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT O.sed_cnombre ORIGEN, D.sed_cnombre DESTINO, '
      '       cast((case when rem_cestado = '#39'A'#39' then '#39'Abierto'#39' '
      '         when rem_cestado = '#39'C'#39' then '#39'Cerrado'#39' '
      '         when rem_cestado = '#39'I'#39' then '#39'Cerrado e Impreso'#39' '
      
        '         when rem_cestado = '#39'R'#39' then '#39'Recibido'#39' else '#39'N/A'#39' end) ' +
        'as varchar(10)) as ESTADO, M.* '
      '  FROM MES.TREMISION M, mes.tsede O, mes.tsede D'
      ' WHERE M.sed_norigen  = O.sed_ncodigo'
      '   AND M.sed_ndestino = D.sed_ncodigo'
      '   AND M.AUD_CESTADO  = '#39'A'#39
      '   AND O.AUD_CESTADO  = '#39'A'#39
      '   AND D.AUD_CESTADO  = '#39'A'#39
      '   AND M.REM_CNUMERO  = :P_REM_CNUMERO')
    Left = 40
    Top = 24
    ParamData = <
      item
        Name = 'P_REM_CNUMERO'
        DataType = ftString
        ParamType = ptInput
        Value = '0'
      end>
    object FDqryRemisionMorigen: TWideStringField
      FieldName = 'origen'
      Origin = 'origen'
      Size = 64
    end
    object FDqryRemisionMdestino: TWideStringField
      FieldName = 'destino'
      Origin = 'destino'
      Size = 64
    end
    object FDqryRemisionMaud_cusuario: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDqryRemisionMaud_cestado: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      FixedChar = True
      Size = 1
    end
    object FDqryRemisionMaud_ffecha: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDqryRemisionMrem_ncodigo: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'rem_ncodigo'
      Origin = 'rem_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDqryRemisionMrem_cnumero: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'rem_cnumero'
      Origin = 'rem_cnumero'
      Size = 14
    end
    object FDqryRemisionMusu_corigen: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'usu_corigen'
      Origin = 'usu_corigen'
      Size = 16
    end
    object FDqryRemisionMrem_forigen: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'rem_forigen'
      Origin = 'rem_forigen'
    end
    object FDqryRemisionMsed_norigen: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'sed_norigen'
      Origin = 'sed_norigen'
      Precision = 32
      Size = 0
    end
    object FDqryRemisionMrem_cobservacion_origen: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'rem_cobservacion_origen'
      Origin = 'rem_cobservacion_origen'
      Size = 255
    end
    object FDqryRemisionMusu_cdestino: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'usu_cdestino'
      Origin = 'usu_cdestino'
      Size = 16
    end
    object FDqryRemisionMrem_fdestino: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'rem_fdestino'
      Origin = 'rem_fdestino'
    end
    object FDqryRemisionMsed_ndestino: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'sed_ndestino'
      Origin = 'sed_ndestino'
      Precision = 32
      Size = 0
    end
    object FDqryRemisionMrem_cobservacion_destino: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'rem_cobservacion_destino'
      Origin = 'rem_cobservacion_destino'
      Size = 255
    end
    object FDqryRemisionMrem_cestado: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'rem_cestado'
      Origin = 'rem_cestado'
      Size = 1
    end
    object FDqryRemisionMestado: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'estado'
      Origin = 'estado'
      ReadOnly = True
      Size = 10
    end
  end
  object FDQrySedeOrigen: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT   '
      '  sed.sed_ncodigo,'
      '  sed.sed_cnombre,'
      '  ciu.ciu_cnombre'
      'FROM '
      
        '  mes.tsede sed inner join mes.pciudad ciu on (ciu.ciu_ncodigo =' +
        ' sed.ciu_ncodigo)'
      
        '  inner join mes.tusuario usu on (usu.sed_ncodigo=sed.sed_ncodig' +
        'o)'
      
        '  where sed.cli_ncodigo = 0 and sed.aud_cestado= '#39'A'#39' and ciu.aud' +
        '_cestado = '#39'A'#39' and usu.usu_ccodigo=:usu_ccodigo')
    Left = 40
    Top = 104
    ParamData = <
      item
        Name = 'USU_CCODIGO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    object FDQrySedeOrigensed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQrySedeOrigensed_cnombre: TWideStringField
      FieldName = 'sed_cnombre'
      Origin = 'sed_cnombre'
      Size = 64
    end
    object FDQrySedeOrigenciu_cnombre: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'ciu_cnombre'
      Origin = 'ciu_cnombre'
      Size = 200
    end
  end
  object FDQrySedeDestino: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT   '
      '  sed.sed_ncodigo,'
      '  sed.sed_cnombre,'
      '  ciu.ciu_cnombre'
      'FROM '
      
        '  mes.tsede sed inner join mes.pciudad ciu on (ciu.ciu_ncodigo =' +
        ' sed.ciu_ncodigo)'
      
        '  inner join mes.tusuario usu on (usu.sed_ncodigo<>sed.sed_ncodi' +
        'go)'
      
        '  where sed.cli_ncodigo = 0 and sed.aud_cestado= '#39'A'#39' and ciu.aud' +
        '_cestado = '#39'A'#39' and usu.usu_ccodigo = :usu_ccodigo')
    Left = 40
    Top = 176
    ParamData = <
      item
        Name = 'USU_CCODIGO'
        DataType = ftString
        ParamType = ptInput
        Value = '0'
      end>
    object FDQrySedeDestinosed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQrySedeDestinosed_cnombre: TWideStringField
      FieldName = 'sed_cnombre'
      Origin = 'sed_cnombre'
      Size = 64
    end
    object FDQrySedeDestinociu_cnombre: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'ciu_cnombre'
      Origin = 'ciu_cnombre'
      Size = 200
    end
  end
  object FDqryRemisionD: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT * from mes.vi_remision_detalle'
      'WHERE REM_NCODIGO = :P_REM_NCODIGO'
      'ORDER BY cli_crazon_social,pro_cguia')
    Left = 140
    Top = 24
    ParamData = <
      item
        Name = 'P_REM_NCODIGO'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = '0'
      end>
    object FDqryRemisionDestado: TWideStringField
      FieldName = 'estado'
      Origin = 'estado'
      Size = 30
    end
    object FDqryRemisionDcli_crazon_social: TWideStringField
      FieldName = 'cli_crazon_social'
      Origin = 'cli_crazon_social'
      Size = 100
    end
    object FDqryRemisionDpro_cguia: TWideStringField
      FieldName = 'pro_cguia'
      Origin = 'pro_cguia'
    end
    object FDqryRemisionDaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDqryRemisionDaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      FixedChar = True
      Size = 1
    end
    object FDqryRemisionDaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDqryRemisionDrem_ncodigo: TFMTBCDField
      FieldName = 'rem_ncodigo'
      Origin = 'rem_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDqryRemisionDcar_ncodigo: TFMTBCDField
      FieldName = 'car_ncodigo'
      Origin = 'car_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDqryRemisionDusu_corigen: TWideStringField
      FieldName = 'usu_corigen'
      Origin = 'usu_corigen'
      Size = 16
    end
    object FDqryRemisionDusu_cdestino: TWideStringField
      FieldName = 'usu_cdestino'
      Origin = 'usu_cdestino'
      Size = 16
    end
    object FDqryRemisionDdrm_cestado: TWideStringField
      FieldName = 'drm_cestado'
      Origin = 'drm_cestado'
      Size = 1
    end
    object FDqryRemisionDimagen: TWideStringField
      FieldName = 'imagen'
      Origin = 'imagen'
      Size = 1
    end
  end
  object FDStrPrCrearRemision: TFDStoredProc
    Connection = DtmMain.FDConnSimes
    StoredProcName = 'mes.man_crearremision'
    Left = 240
    Top = 24
    ParamData = <
      item
        Position = 1
        Name = 'p_cusuario'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'p_norigen'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'p_ndestino'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'p_cobservacion_origen'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 5
        Name = 'result'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptResult
      end>
  end
  object FDStrPrCerrarRemision: TFDStoredProc
    Connection = DtmMain.FDConnSimes
    StoredProcName = 'mes.man_cerrarremision'
    Left = 240
    Top = 88
    ParamData = <
      item
        Position = 1
        Name = 'p_cusuario'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'p_cnumero'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'p_cobservacion_origen'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'result'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptResult
      end>
  end
  object FDStrPrIngresoItemRemision: TFDStoredProc
    Connection = DtmMain.FDConnSimes
    StoredProcName = 'mes.man_ingresoitemremision'
    Left = 240
    Top = 152
    ParamData = <
      item
        Position = 1
        Name = 'p_cusuario'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'p_ccodproducto'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'p_ncodremision'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'result'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptResult
      end>
  end
  object FDStrPrEliminarItemRemision: TFDStoredProc
    Connection = DtmMain.FDConnSimes
    StoredProcName = 'mes.man_eliminaritemremision'
    Left = 240
    Top = 208
    ParamData = <
      item
        Position = 1
        Name = 'p_cusuario'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'p_ccodproducto'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'p_ncodremision'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'result'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptResult
      end>
  end
  object FDStrPrRecibirItemRemision: TFDStoredProc
    Connection = DtmMain.FDConnSimes
    StoredProcName = 'mes.man_recepcionitemremision'
    Left = 376
    Top = 88
    ParamData = <
      item
        Position = 1
        Name = 'p_cusuario'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'p_ccodproducto'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'p_ncodremision'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'result'
        DataType = ftFMTBcd
        FDDataType = dtFmtBCD
        ParamType = ptResult
      end>
  end
  object FDqryRemisionDS: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT * from mes.vi_remision_sob_detalle'
      'WHERE REM_NCODIGO = :P_REM_NCODIGO'
      'ORDER BY cli_crazon_social,pro_cguia')
    Left = 132
    Top = 104
    ParamData = <
      item
        Name = 'P_REM_NCODIGO'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = '0'
      end>
    object WideStringField1: TWideStringField
      FieldName = 'estado'
      Origin = 'estado'
      Size = 30
    end
    object WideStringField2: TWideStringField
      FieldName = 'cli_crazon_social'
      Origin = 'cli_crazon_social'
      Size = 100
    end
    object WideStringField3: TWideStringField
      FieldName = 'pro_cguia'
      Origin = 'pro_cguia'
    end
    object WideStringField4: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object WideStringField5: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      FixedChar = True
      Size = 1
    end
    object SQLTimeStampField1: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FMTBCDField1: TFMTBCDField
      FieldName = 'rem_ncodigo'
      Origin = 'rem_ncodigo'
      Precision = 32
      Size = 0
    end
    object FMTBCDField2: TFMTBCDField
      FieldName = 'car_ncodigo'
      Origin = 'car_ncodigo'
      Precision = 32
      Size = 0
    end
    object WideStringField6: TWideStringField
      FieldName = 'usu_corigen'
      Origin = 'usu_corigen'
      Size = 16
    end
    object WideStringField7: TWideStringField
      FieldName = 'usu_cdestino'
      Origin = 'usu_cdestino'
      Size = 16
    end
    object WideStringField8: TWideStringField
      FieldName = 'drm_cestado'
      Origin = 'drm_cestado'
      Size = 1
    end
    object WideStringField9: TWideStringField
      FieldName = 'imagen'
      Origin = 'imagen'
      Size = 1
    end
  end
  object FDStrPrRecibirRemision: TFDStoredProc
    Connection = DtmMain.FDConnSimes
    StoredProcName = 'mes.man_recepcionremision'
    Left = 376
    Top = 24
    ParamData = <
      item
        Position = 1
        Name = 'p_cusuario'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'p_cnumero'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'p_cobservacion_destino'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'result'
        DataType = ftWideString
        FDDataType = dtWideString
        ParamType = ptResult
      end>
  end
  object FDQryMensajero: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'SELECT mns_ccodigo, mns_cnombre, mns_capellido, mns_cnombrecmp,s' +
        'ed_ncodigo'
      '  FROM mes.tmensajero'
      'where sed_ncodigo = :sedncodigo')
    Left = 40
    Top = 240
    ParamData = <
      item
        Name = 'SEDNCODIGO'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = '0'
      end>
    object FDQryMensajeromns_ccodigo: TWideStringField
      FieldName = 'mns_ccodigo'
      Origin = 'mns_ccodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object FDQryMensajeromns_cnombre: TWideStringField
      FieldName = 'mns_cnombre'
      Origin = 'mns_cnombre'
      Size = 50
    end
    object FDQryMensajeromns_capellido: TWideStringField
      FieldName = 'mns_capellido'
      Origin = 'mns_capellido'
      Size = 50
    end
    object FDQryMensajeromns_cnombrecmp: TWideStringField
      FieldName = 'mns_cnombrecmp'
      Origin = 'mns_cnombrecmp'
      Size = 100
    end
    object FDQryMensajerosed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      Precision = 32
      Size = 0
    end
  end
  object FDQryManifiestoM: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'SELECT aud_cusuario, aud_cestado, aud_ffecha, man_ncodigo, man_c' +
        'numero, '
      
        '       man_ffecha, mns_ccodigo, tci_ncodigo, ema_ncodigo, sed_nc' +
        'odigo, '
      
        '       man_cobservacion, man_cusucrea, man_feccrea, man_cusuleg,' +
        ' usu_ffecleg, '
      
        '       man_nmaster, man_fecsalida, man_fecllegada, man_creexpedi' +
        'cion'
      '  FROM mes.tmanifiesto')
    Left = 40
    Top = 308
    object FDQryManifiestoMaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryManifiestoMaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      Size = 1
    end
    object FDQryManifiestoMaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQryManifiestoMman_ncodigo: TFMTBCDField
      FieldName = 'man_ncodigo'
      Origin = 'man_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryManifiestoMman_cnumero: TWideStringField
      FieldName = 'man_cnumero'
      Origin = 'man_cnumero'
      Size = 15
    end
    object FDQryManifiestoMman_ffecha: TSQLTimeStampField
      FieldName = 'man_ffecha'
      Origin = 'man_ffecha'
    end
    object FDQryManifiestoMmns_ccodigo: TWideStringField
      FieldName = 'mns_ccodigo'
      Origin = 'mns_ccodigo'
      Size = 16
    end
    object FDQryManifiestoMtci_ncodigo: TFMTBCDField
      FieldName = 'tci_ncodigo'
      Origin = 'tci_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryManifiestoMema_ncodigo: TFMTBCDField
      FieldName = 'ema_ncodigo'
      Origin = 'ema_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryManifiestoMsed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryManifiestoMman_cobservacion: TWideStringField
      FieldName = 'man_cobservacion'
      Origin = 'man_cobservacion'
      Size = 255
    end
    object FDQryManifiestoMman_cusucrea: TWideStringField
      FieldName = 'man_cusucrea'
      Origin = 'man_cusucrea'
      Size = 16
    end
    object FDQryManifiestoMman_feccrea: TSQLTimeStampField
      FieldName = 'man_feccrea'
      Origin = 'man_feccrea'
    end
    object FDQryManifiestoMman_cusuleg: TWideStringField
      FieldName = 'man_cusuleg'
      Origin = 'man_cusuleg'
      Size = 16
    end
    object FDQryManifiestoMusu_ffecleg: TSQLTimeStampField
      FieldName = 'usu_ffecleg'
      Origin = 'usu_ffecleg'
    end
    object FDQryManifiestoMman_nmaster: TWideStringField
      FieldName = 'man_nmaster'
      Origin = 'man_nmaster'
      Size = 15
    end
    object FDQryManifiestoMman_fecsalida: TSQLTimeStampField
      FieldName = 'man_fecsalida'
      Origin = 'man_fecsalida'
    end
    object FDQryManifiestoMman_fecllegada: TSQLTimeStampField
      FieldName = 'man_fecllegada'
      Origin = 'man_fecllegada'
    end
    object FDQryManifiestoMman_creexpedicion: TWideStringField
      FieldName = 'man_creexpedicion'
      Origin = 'man_creexpedicion'
      Size = 1
    end
  end
  object FDQryTipoManifiesto: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT tci_ncodigo, tci_cnombre,tci_ctipo'
      '  FROM mes.ptipo_cita'
      'where tci_ncodigo = 1')
    Left = 152
    Top = 312
    object FDQryTipoManifiestotci_ncodigo: TFMTBCDField
      FieldName = 'tci_ncodigo'
      Origin = 'tci_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryTipoManifiestotci_cnombre: TWideStringField
      FieldName = 'tci_cnombre'
      Origin = 'tci_cnombre'
    end
    object FDQryTipoManifiestotci_ctipo: TWideStringField
      FieldName = 'tci_ctipo'
      Origin = 'tci_ctipo'
      Size = 1
    end
  end
  object FDQrySucursal: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'SELECT sed.aud_cusuario, sed.aud_ffecha, sed.aud_cestado, sed.se' +
        'd_ncodigo, sed.sed_cnombre, '
      
        '       sed.sed_cdireccion, sed.cli_ncodigo, sed.ciu_ncodigo, sed' +
        '.sed_ctelefono, sed.ofi_ccod_oficina, '
      
        '       sed.sed_cprincipal, sed.cre_cusuario, sed.cre_ffecha, sed' +
        '.cre_nconsecutivo, sed.sed_cpiso, '
      '       sed.sed_coficina, sed.sed_ncodpadre, sed.sed_ncapacidad'
      '  FROM mes.tsede sed'
      
        '    inner join mes.tusuario usu on (sed.sed_ncodigo=usu.sed_ncod' +
        'igo)'
      '  where sed.cli_ncodigo =0 and usu.usu_ccodigo = :P_USU_CCODIGO')
    Left = 40
    Top = 376
    ParamData = <
      item
        Name = 'P_USU_CCODIGO'
        DataType = ftString
        ParamType = ptInput
        Value = 'xx'
      end>
    object FDQrySucursalaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQrySucursalaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQrySucursalaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      Size = 1
    end
    object FDQrySucursalsed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQrySucursalsed_cnombre: TWideStringField
      FieldName = 'sed_cnombre'
      Origin = 'sed_cnombre'
      Size = 64
    end
    object FDQrySucursalsed_cdireccion: TWideStringField
      FieldName = 'sed_cdireccion'
      Origin = 'sed_cdireccion'
      Size = 200
    end
    object FDQrySucursalcli_ncodigo: TFMTBCDField
      FieldName = 'cli_ncodigo'
      Origin = 'cli_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQrySucursalciu_ncodigo: TFMTBCDField
      FieldName = 'ciu_ncodigo'
      Origin = 'ciu_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQrySucursalsed_ctelefono: TWideStringField
      FieldName = 'sed_ctelefono'
      Origin = 'sed_ctelefono'
      Size = 200
    end
    object FDQrySucursalofi_ccod_oficina: TWideStringField
      FieldName = 'ofi_ccod_oficina'
      Origin = 'ofi_ccod_oficina'
      Size = 12
    end
    object FDQrySucursalsed_cprincipal: TWideStringField
      FieldName = 'sed_cprincipal'
      Origin = 'sed_cprincipal'
      Size = 1
    end
    object FDQrySucursalcre_cusuario: TWideStringField
      FieldName = 'cre_cusuario'
      Origin = 'cre_cusuario'
      Size = 16
    end
    object FDQrySucursalcre_ffecha: TSQLTimeStampField
      FieldName = 'cre_ffecha'
      Origin = 'cre_ffecha'
    end
    object FDQrySucursalcre_nconsecutivo: TFMTBCDField
      FieldName = 'cre_nconsecutivo'
      Origin = 'cre_nconsecutivo'
      Precision = 32
      Size = 0
    end
    object FDQrySucursalsed_cpiso: TWideStringField
      FieldName = 'sed_cpiso'
      Origin = 'sed_cpiso'
      Size = 30
    end
    object FDQrySucursalsed_coficina: TWideStringField
      FieldName = 'sed_coficina'
      Origin = 'sed_coficina'
      Size = 30
    end
    object FDQrySucursalsed_ncodpadre: TFMTBCDField
      FieldName = 'sed_ncodpadre'
      Origin = 'sed_ncodpadre'
      Precision = 32
      Size = 0
    end
    object FDQrySucursalsed_ncapacidad: TFMTBCDField
      FieldName = 'sed_ncapacidad'
      Origin = 'sed_ncapacidad'
      Precision = 32
      Size = 0
    end
  end
end
