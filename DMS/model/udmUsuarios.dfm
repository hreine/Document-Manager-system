object dmUsuarios: TdmUsuarios
  OldCreateOrder = False
  Height = 587
  Width = 693
  object FDQryUsuarioByCodigo: TFDQuery
    Connection = DtmMain.FDConnSimes
    UpdateOptions.KeyFields = 'usu_ccodigo'
    SQL.Strings = (
      
        'SELECT aud_cusuario, aud_cestado, aud_ffecha, usu_ccodigo, sed_n' +
        'codigo,       '
      
        '       usu_ccedula, usu_cnombre, usu_capellido, usu_cemail, usu_' +
        'cclave,       '
      
        '        usu_cobliga, usu_csadmin, usu_ntimeout, usu_creexpedicio' +
        'n'
      
        '        ,cast( mes.sha512(cast(:pclave  as bytea)) as varchar(20' +
        '0)) as dclave'
      '        FROM mes.tusuario'
      '      where usu_ccodigo = :pusu_ccodigo')
    Left = 88
    Top = 48
    ParamData = <
      item
        Name = 'PCLAVE'
        DataType = ftString
        ParamType = ptInput
        Value = '0'
      end
      item
        Name = 'PUSU_CCODIGO'
        DataType = ftString
        ParamType = ptInput
        Value = 'ADMIN'
      end>
    object FDQryUsuarioByCodigoaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryUsuarioByCodigoaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      Size = 1
    end
    object FDQryUsuarioByCodigoaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQryUsuarioByCodigousu_ccodigo: TWideStringField
      FieldName = 'usu_ccodigo'
      Origin = 'usu_ccodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 16
    end
    object FDQryUsuarioByCodigosed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryUsuarioByCodigousu_ccedula: TWideStringField
      FieldName = 'usu_ccedula'
      Origin = 'usu_ccedula'
      Size = 12
    end
    object FDQryUsuarioByCodigousu_cnombre: TWideStringField
      FieldName = 'usu_cnombre'
      Origin = 'usu_cnombre'
      Size = 32
    end
    object FDQryUsuarioByCodigousu_capellido: TWideStringField
      FieldName = 'usu_capellido'
      Origin = 'usu_capellido'
      Size = 32
    end
    object FDQryUsuarioByCodigousu_cemail: TWideStringField
      FieldName = 'usu_cemail'
      Origin = 'usu_cemail'
      Size = 100
    end
    object FDQryUsuarioByCodigousu_cclave: TWideStringField
      FieldName = 'usu_cclave'
      Origin = 'usu_cclave'
      Size = 200
    end
    object FDQryUsuarioByCodigousu_cobliga: TWideStringField
      FieldName = 'usu_cobliga'
      Origin = 'usu_cobliga'
      Size = 1
    end
    object FDQryUsuarioByCodigousu_csadmin: TWideStringField
      FieldName = 'usu_csadmin'
      Origin = 'usu_csadmin'
      Size = 1
    end
    object FDQryUsuarioByCodigousu_ntimeout: TFMTBCDField
      FieldName = 'usu_ntimeout'
      Origin = 'usu_ntimeout'
      Precision = 32
      Size = 0
    end
    object FDQryUsuarioByCodigousu_creexpedicion: TWideStringField
      FieldName = 'usu_creexpedicion'
      Origin = 'usu_creexpedicion'
      Size = 1
    end
    object FDQryUsuarioByCodigodclave: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'dclave'
      Origin = 'dclave'
      ReadOnly = True
      Size = 200
    end
  end
  object FDQryMenubyUsuario: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT distinct'
      '        pmenu.men_ncodigo, '
      '        pmenu.men_cnombre, '
      '        pmenu.men_cdescripcion, '
      '        pmenu.men_ctxtayuda, '
      '        pmenu.men_ccategoria, '
      '        tusuario.usu_ccodigo'
      '      FROM '
      '        mes.pmenu, '
      '        mes.tusuario, '
      '        mes.tusugrupo, '
      '        mes.rusuario_grupo, '
      '        mes.rgrupo_menu'
      '      WHERE '
      '        tusuario.usu_ccodigo = rusuario_grupo.usu_ccodigo AND'
      '        tusugrupo.gru_ncodigo = rgrupo_menu.gru_ncodigo AND'
      '        rusuario_grupo.gru_ncodigo = tusugrupo.gru_ncodigo AND'
      '        rgrupo_menu.men_ncodigo = pmenu.men_ncodigo AND'
      '        mes.pmenu.men_ctipo  ='#39'CS'#39' and '
      '        tusuario.usu_ccodigo = :pusu_ccodigo')
    Left = 88
    Top = 136
    ParamData = <
      item
        Name = 'PUSU_CCODIGO'
        DataType = ftString
        ParamType = ptInput
        Value = '0'
      end>
    object FDQryMenubyUsuariomen_ncodigo: TFMTBCDField
      FieldName = 'men_ncodigo'
      Origin = 'men_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryMenubyUsuariomen_cnombre: TWideStringField
      FieldName = 'men_cnombre'
      Origin = 'men_cnombre'
      Size = 50
    end
    object FDQryMenubyUsuariomen_cdescripcion: TWideStringField
      FieldName = 'men_cdescripcion'
      Origin = 'men_cdescripcion'
      Size = 50
    end
    object FDQryMenubyUsuariomen_ctxtayuda: TWideStringField
      FieldName = 'men_ctxtayuda'
      Origin = 'men_ctxtayuda'
      Size = 200
    end
    object FDQryMenubyUsuariomen_ccategoria: TWideStringField
      FieldName = 'men_ccategoria'
      Origin = 'men_ccategoria'
      Size = 50
    end
    object FDQryMenubyUsuariousu_ccodigo: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'usu_ccodigo'
      Origin = 'usu_ccodigo'
      Size = 16
    end
  end
end
