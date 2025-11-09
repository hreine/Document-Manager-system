object DtmReportes: TDtmReportes
  OldCreateOrder = False
  Height = 341
  Width = 680
  object FDQryProducto: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'select * from mes.consguia'
      'WHERE'
      'pro_cguia =:ppro_cguia')
    Left = 56
    Top = 32
    ParamData = <
      item
        Name = 'ppro_cguia'
      end>
  end
  object FDQryReporte: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'select * from mes.treporte')
    Left = 53
    Top = 96
    object FDQryReporteaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryReporteaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      Size = 1
    end
    object FDQryReporteaud_cfecha: TSQLTimeStampField
      FieldName = 'aud_cfecha'
      Origin = 'aud_cfecha'
    end
    object FDQryReporterep_ncodigo: TFMTBCDField
      FieldName = 'rep_ncodigo'
      Origin = 'rep_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryReporterep_cnombre: TWideStringField
      FieldName = 'rep_cnombre'
      Origin = 'rep_cnombre'
      Size = 128
    end
    object FDQryReporterep_cvista: TWideStringField
      FieldName = 'rep_cvista'
      Origin = 'rep_cvista'
      Size = 100
    end
    object FDQryReporteusu_ccodigo: TWideStringField
      FieldName = 'usu_ccodigo'
      Origin = 'usu_ccodigo'
      Size = 16
    end
    object FDQryReporterep_cdescripcion: TWideStringField
      FieldName = 'rep_cdescripcion'
      Origin = 'rep_cdescripcion'
      Size = 255
    end
    object FDQryReporterep_cclasifica: TWideStringField
      FieldName = 'rep_cclasifica'
      Origin = 'rep_cclasifica'
      Size = 1
    end
  end
  object FDQryCamposReporte: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT UPPER(column_name) as CAMPO , upper(data_type) as TIPO'
      'FROM information_schema.columns'
      'WHERE table_schema = '#39'mes'#39
      '  AND table_name   = :NOMBRE')
    Left = 53
    Top = 168
    ParamData = <
      item
        Name = 'NOMBRE'
        DataType = ftString
        ParamType = ptInput
        Value = '0'
      end>
    object FDQryCamposReportecampo: TWideMemoField
      AutoGenerateValue = arDefault
      FieldName = 'campo'
      Origin = 'campo'
      ReadOnly = True
      BlobType = ftWideMemo
    end
    object FDQryCamposReportetipo: TWideMemoField
      AutoGenerateValue = arDefault
      FieldName = 'tipo'
      Origin = 'tipo'
      ReadOnly = True
      BlobType = ftWideMemo
    end
  end
  object FDQryExecReporte: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'select * from mes.treporte')
    Left = 61
    Top = 232
  end
  object FDQryGestion: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'select * from mes.consg_detgestion'
      'WHERE'
      'pro_cguia =:ppro_cguia')
    Left = 184
    Top = 32
    ParamData = <
      item
        Name = 'ppro_cguia'
        DataType = ftString
        ParamType = ptInput
        Value = '0'
      end>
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
      
        '    cast((case when med.med_cencript='#39'S'#39' then pgp_pub_decrypt(cm' +
        'ed.rcm_basociacion,dearmor('#39'-----BEGIN PGP PRIVATE KEY BLOCK----' +
        '-'
      'Version: GnuPG v2'
      ''
      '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'
      'Z5fs4QS+FtvuulCvl7DVoUiZwxk='
      '=HtTR'
      
        '-----END PGP PRIVATE KEY BLOCK-----'#39'),'#39'Andrea27*'#39') else cmed.rcm' +
        '_casociacion end) as character varying(30))  as '
      '    rcm_casociacion,'
      '    cmed.rcm_casociacion as rcm_casociacionmsk,'
      '    cmed.rcm_cestado,'
      '    med.med_casignacion,'
      '    med.med_cregex'
      'from mes.rcargue_medios cmed '
      'join mes.tmedios med on (med.med_ncodigo = cmed.med_ncodigo)'
      'where cmed.car_ncodigo =:car_ncodigo'
      'order by rcm_ncodigo ')
    Left = 183
    Top = 97
    ParamData = <
      item
        Name = 'car_ncodigo'
        DataType = ftLargeint
        ParamType = ptInput
        Value = 3613
      end>
  end
  object FDQryDocumentosbyCargue: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT ord.ord_ncodigo,'
      '    car.car_cidentificacion,'
      '    car.car_cnombre,'
      '    cfi.car_ccampo146,'
      '    cfi.car_ccampo120,'
      '    cfi.car_ccampo29,'
      '    car.car_ncodigo,'
      '        cast(CASE'
      '            WHEN doc.doc_ctipo = '#39'D'#39' THEN '#39'DEC'#39
      '            ELSE '#39'DDC'#39
      '        END as varchar(3))  AS doc_ctipo,'
      '    doc.doc_cnombre,'
      '    doc.doc_cobservacion,'
      '        CASE'
      '            WHEN doc.doc_npaginas = 0 THEN NULL'
      '            ELSE doc.doc_npaginas'
      '        END AS doc_npaginas,'
      '    pro.pro_cguia'
      '   FROM mes.torden ord'
      '     JOIN mes.tcargue car ON car.ord_ncodigo = ord.ord_ncodigo'
      '     JOIN mes.tproducto pro ON pro.car_ncodigo = car.car_ncodigo'
      
        '     JOIN mes.tcargue_fisico cfi ON cfi.car_ncodigo = car.car_nc' +
        'odigo'
      
        '     JOIN mes.rcargue_documentos crd ON crd.car_ncodigo = car.ca' +
        'r_ncodigo'
      
        '     JOIN mes.tdocumentos doc ON doc.doc_ncodigo = crd.doc_ncodi' +
        'go'
      
        '  WHERE cfi.car_ntipo = 1 AND doc.doc_bvisenctr = true  and car.' +
        'car_ncodigo =:car_ncodigo               '
      '  ORDER BY'
      '        CASE'
      '            WHEN doc.doc_ctipo = '#39'D'#39' THEN '#39'DEC'#39
      '            ELSE '#39'DDC'#39
      '        END DESC, crd.crd_norden')
    Left = 183
    Top = 169
    ParamData = <
      item
        Name = 'car_ncodigo'
        DataType = ftLargeint
        ParamType = ptInput
        Value = 3613
      end>
  end
end
