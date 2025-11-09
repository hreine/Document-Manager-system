object DtmMaestros: TDtmMaestros
  OldCreateOrder = False
  Height = 444
  Width = 686
  object FDQryCiudades: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'select ciu.ciu_ncodigo,ciu.ciu_cnombre,ciu.ciu_csigla,dep.dep_cn' +
        'ombre,ciu.ciu_cnombre||'#39'-'#39'||dep.dep_cnombre as nombrecompleto  '
      'from mes.pciudad ciu'
      
        'inner join mes.pdepartamento dep on (dep.dep_ncodigo = ciu.dep_n' +
        'codigo)'
      'where ciu.aud_cestado='#39'A'#39
      'order by ciu.ciu_cnombre')
    Left = 40
    Top = 24
    object FDQryCiudadesciu_ncodigo: TFMTBCDField
      FieldName = 'ciu_ncodigo'
      Origin = 'ciu_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryCiudadesciu_cnombre: TWideStringField
      FieldName = 'ciu_cnombre'
      Origin = 'ciu_cnombre'
      Size = 200
    end
    object FDQryCiudadesciu_csigla: TWideStringField
      FieldName = 'ciu_csigla'
      Origin = 'ciu_csigla'
      Size = 10
    end
    object FDQryCiudadesdep_cnombre: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'dep_cnombre'
      Origin = 'dep_cnombre'
      Size = 100
    end
    object FDQryCiudadesnombrecompleto: TWideMemoField
      AutoGenerateValue = arDefault
      FieldName = 'nombrecompleto'
      Origin = 'nombrecompleto'
      ReadOnly = True
      BlobType = ftWideMemo
    end
  end
  object FDQryUsuarios: TFDQuery
    Connection = DtmMain.FDConnSimes
    UpdateObject = FDUpdateSQL
    SQL.Strings = (
      'SELECT usu.*,sed.sed_cnombre '
      '  FROM mes.tusuario usu '
      
        '       inner join mes.tsede sed on (sed.sed_ncodigo =usu.sed_nco' +
        'digo)')
    Left = 40
    Top = 88
    object FDQryUsuariosaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryUsuariosaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      Size = 1
    end
    object FDQryUsuariosaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQryUsuariosusu_ccodigo: TWideStringField
      FieldName = 'usu_ccodigo'
      Origin = 'usu_ccodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 16
    end
    object FDQryUsuariossed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryUsuariosusu_ccedula: TWideStringField
      FieldName = 'usu_ccedula'
      Origin = 'usu_ccedula'
      Size = 12
    end
    object FDQryUsuariosusu_cnombre: TWideStringField
      FieldName = 'usu_cnombre'
      Origin = 'usu_cnombre'
      Size = 32
    end
    object FDQryUsuariosusu_capellido: TWideStringField
      FieldName = 'usu_capellido'
      Origin = 'usu_capellido'
      Size = 32
    end
    object FDQryUsuariosusu_cemail: TWideStringField
      FieldName = 'usu_cemail'
      Origin = 'usu_cemail'
      Size = 100
    end
    object FDQryUsuariosusu_cclave: TWideStringField
      FieldName = 'usu_cclave'
      Origin = 'usu_cclave'
      Size = 200
    end
    object FDQryUsuariosusu_cobliga: TWideStringField
      FieldName = 'usu_cobliga'
      Origin = 'usu_cobliga'
      Size = 1
    end
    object FDQryUsuariosusu_csadmin: TWideStringField
      FieldName = 'usu_csadmin'
      Origin = 'usu_csadmin'
      Size = 1
    end
    object FDQryUsuariosusu_ntimeout: TFMTBCDField
      FieldName = 'usu_ntimeout'
      Origin = 'usu_ntimeout'
      Precision = 32
      Size = 0
    end
    object FDQryUsuariosusu_creexpedicion: TWideStringField
      FieldName = 'usu_creexpedicion'
      Origin = 'usu_creexpedicion'
      Size = 1
    end
    object FDQryUsuariossed_cnombre: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'sed_cnombre'
      Origin = 'sed_cnombre'
      Size = 64
    end
  end
  object FDQryOficinas: TFDQuery
    Connection = DtmMain.FDConnSimes
    UpdateOptions.AssignedValues = [uvGeneratorName]
    UpdateOptions.GeneratorName = 'mes.seq_sedes'
    UpdateOptions.KeyFields = 'sed_ncodigo'
    UpdateObject = FDUpdSQLOficinas
    SQL.Strings = (
      
        'SELECT sed.aud_cusuario, sed.aud_ffecha, sed.aud_cestado, sed.se' +
        'd_ncodigo, sed.sed_cnombre, '
      
        '       sed.sed_cdireccion, sed.cli_ncodigo, sed.ciu_ncodigo, sed' +
        '.sed_ctelefono, sed.ofi_ccod_oficina, '
      
        '       sed.sed_cprincipal, sed.cre_cusuario, sed.cre_ffecha, sed' +
        '.cre_nconsecutivo, sed.sed_cpiso, '
      '       sed.sed_coficina, sed.sed_ncodpadre,'
      '       sed.sed_ncapacidad, '
      
        '       cli.cli_crazon_social, ciu.ciu_cnombre, ciu.ciu_cnombre||' +
        #39'-'#39'||dep.dep_cnombre as ciudaddepto  '
      '  FROM mes.tsede sed '
      
        '  inner join mes.tcliente cli on (cli.cli_ncodigo = sed.cli_ncod' +
        'igo)'
      
        '  inner join mes.pciudad ciu on (ciu.ciu_ncodigo = sed.ciu_ncodi' +
        'go)'
      
        '  inner join mes.pdepartamento dep on (dep.dep_ncodigo = ciu.dep' +
        '_ncodigo)'
      '  where sed.aud_cestado = '#39'A'#39
      '  ORDER BY cli.cli_crazon_social,ciu.ciu_cnombre')
    Left = 36
    Top = 224
    object FDQryOficinasaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryOficinasaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQryOficinasaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      Size = 1
    end
    object FDQryOficinassed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryOficinassed_cnombre: TWideStringField
      FieldName = 'sed_cnombre'
      Origin = 'sed_cnombre'
      Size = 64
    end
    object FDQryOficinassed_cdireccion: TWideStringField
      FieldName = 'sed_cdireccion'
      Origin = 'sed_cdireccion'
      Size = 200
    end
    object FDQryOficinascli_ncodigo: TFMTBCDField
      FieldName = 'cli_ncodigo'
      Origin = 'cli_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryOficinasciu_ncodigo: TFMTBCDField
      FieldName = 'ciu_ncodigo'
      Origin = 'ciu_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryOficinassed_ctelefono: TWideStringField
      FieldName = 'sed_ctelefono'
      Origin = 'sed_ctelefono'
      Size = 200
    end
    object FDQryOficinasofi_ccod_oficina: TWideStringField
      FieldName = 'ofi_ccod_oficina'
      Origin = 'ofi_ccod_oficina'
      Size = 12
    end
    object FDQryOficinassed_cprincipal: TWideStringField
      FieldName = 'sed_cprincipal'
      Origin = 'sed_cprincipal'
      Size = 1
    end
    object FDQryOficinascre_cusuario: TWideStringField
      FieldName = 'cre_cusuario'
      Origin = 'cre_cusuario'
      Size = 16
    end
    object FDQryOficinascre_ffecha: TSQLTimeStampField
      FieldName = 'cre_ffecha'
      Origin = 'cre_ffecha'
    end
    object FDQryOficinascre_nconsecutivo: TFMTBCDField
      FieldName = 'cre_nconsecutivo'
      Origin = 'cre_nconsecutivo'
      Precision = 32
      Size = 0
    end
    object FDQryOficinassed_cpiso: TWideStringField
      FieldName = 'sed_cpiso'
      Origin = 'sed_cpiso'
      Size = 30
    end
    object FDQryOficinassed_coficina: TWideStringField
      FieldName = 'sed_coficina'
      Origin = 'sed_coficina'
      Size = 30
    end
    object FDQryOficinassed_ncodpadre: TFMTBCDField
      FieldName = 'sed_ncodpadre'
      Origin = 'sed_ncodpadre'
      Precision = 32
      Size = 0
    end
    object FDQryOficinascli_crazon_social: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'cli_crazon_social'
      Origin = 'cli_crazon_social'
      Size = 100
    end
    object FDQryOficinasciu_cnombre: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'ciu_cnombre'
      Origin = 'ciu_cnombre'
      Size = 200
    end
    object FDQryOficinasciudaddepto: TWideMemoField
      AutoGenerateValue = arDefault
      FieldName = 'ciudaddepto'
      Origin = 'ciudaddepto'
      ReadOnly = True
      BlobType = ftWideMemo
    end
    object FDQryOficinassed_ncapacidad: TFMTBCDField
      FieldName = 'sed_ncapacidad'
      Origin = 'sed_ncapacidad'
      Precision = 32
      Size = 0
    end
  end
  object FDQryClientes: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'Select * from mes.tcliente')
    Left = 40
    Top = 160
    object FDQryClientesaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryClientesaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      FixedChar = True
      Size = 1
    end
    object FDQryClientesaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQryClientescli_ncodigo: TFMTBCDField
      FieldName = 'cli_ncodigo'
      Origin = 'cli_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryClientescli_crazon_social: TWideStringField
      FieldName = 'cli_crazon_social'
      Origin = 'cli_crazon_social'
      Size = 100
    end
    object FDQryClientescli_cidentificacion: TBCDField
      FieldName = 'cli_cidentificacion'
      Origin = 'cli_cidentificacion'
      Precision = 15
      Size = 0
    end
    object FDQryClientescli_ndigito_verificacion: TFMTBCDField
      FieldName = 'cli_ndigito_verificacion'
      Origin = 'cli_ndigito_verificacion'
      Precision = 32
      Size = 0
    end
    object FDQryClientescli_csigla: TWideStringField
      FieldName = 'cli_csigla'
      Origin = 'cli_csigla'
      Size = 64
    end
    object FDQryClientescli_cdireccion: TWideStringField
      FieldName = 'cli_cdireccion'
      Origin = 'cli_cdireccion'
      Size = 128
    end
    object FDQryClientescli_ctelefono: TFMTBCDField
      FieldName = 'cli_ctelefono'
      Origin = 'cli_ctelefono'
      Precision = 32
      Size = 0
    end
    object FDQryClientesciu_ncodigo: TFMTBCDField
      FieldName = 'ciu_ncodigo'
      Origin = 'ciu_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryClientescli_csecuencia: TWideStringField
      FieldName = 'cli_csecuencia'
      Origin = 'cli_csecuencia'
      Size = 100
    end
  end
  object FDQryNegocios: TFDQuery
    Connection = DtmMain.FDConnSimes
    Left = 37
    Top = 280
  end
  object FDUpdateSQL: TFDUpdateSQL
    Connection = DtmMain.FDConnSimes
    InsertSQL.Strings = (
      'INSERT INTO mes.tusuario'
      '(aud_cusuario, aud_cestado, aud_ffecha, usu_ccodigo, '
      '  sed_ncodigo, usu_ccedula, usu_cnombre, usu_capellido, '
      '  usu_cemail, usu_cclave, usu_cobliga, usu_csadmin, '
      '  usu_ntimeout, usu_creexpedicion)'
      
        'VALUES (:new_aud_cusuario, :new_aud_cestado, :new_aud_ffecha, :n' +
        'ew_usu_ccodigo, '
      
        '  :new_sed_ncodigo, :new_usu_ccedula, :new_usu_cnombre, :new_usu' +
        '_capellido, '
      
        '  :new_usu_cemail, mes.sha512(cast(:new_usu_cclave  as bytea)), ' +
        ':new_usu_cobliga, :new_usu_csadmin, '
      '  :new_usu_ntimeout, :new_usu_creexpedicion)'
      
        'RETURNING aud_cestado, aud_ffecha, sed_ncodigo, usu_cobliga, usu' +
        '_csadmin, usu_ntimeout, usu_creexpedicion')
    ModifySQL.Strings = (
      'UPDATE mes.tusuario'
      
        'SET aud_cusuario = :new_aud_cusuario, aud_cestado = :new_aud_ces' +
        'tado, '
      '  aud_ffecha = :new_aud_ffecha, usu_ccodigo = :new_usu_ccodigo, '
      
        '  sed_ncodigo = :new_sed_ncodigo, usu_ccedula = :new_usu_ccedula' +
        ', '
      
        '  usu_cnombre = :new_usu_cnombre, usu_capellido = :new_usu_capel' +
        'lido, '
      '  usu_cemail = :new_usu_cemail,'
      
        '  usu_cclave = (case when length(:new_usu_cclave) > 16 then :new' +
        '_usu_cclave else mes.sha512(cast(:new_usu_cclave  as bytea)) end' +
        '),'
      
        '  usu_cobliga = :new_usu_cobliga, usu_csadmin = :new_usu_csadmin' +
        ','
      
        '  usu_ntimeout = :new_usu_ntimeout, usu_creexpedicion = :new_usu' +
        '_creexpedicion'
      'WHERE usu_ccodigo = :old_usu_ccodigo'
      
        'RETURNING aud_cestado, aud_ffecha, sed_ncodigo, usu_cobliga, usu' +
        '_csadmin, usu_ntimeout, usu_creexpedicion')
    DeleteSQL.Strings = (
      'DELETE FROM mes.tusuario'
      'WHERE usu_ccodigo = :old_usu_ccodigo')
    FetchRowSQL.Strings = (
      
        'SELECT aud_cusuario, aud_cestado, aud_ffecha, usu_ccodigo, sed_n' +
        'codigo, '
      
        '  usu_ccedula, usu_cnombre, usu_capellido, usu_cemail, usu_cclav' +
        'e, '
      '  usu_cobliga, usu_csadmin, usu_ntimeout, usu_creexpedicion'
      'FROM mes.tusuario'
      'WHERE usu_ccodigo = :usu_ccodigo')
    Left = 130
    Top = 90
  end
  object FDUpdSQLOficinas: TFDUpdateSQL
    Connection = DtmMain.FDConnSimes
    InsertSQL.Strings = (
      'INSERT INTO mes.tsede'
      '(aud_cusuario, aud_ffecha, aud_cestado, sed_ncodigo, '
      '  sed_cnombre, sed_cdireccion, cli_ncodigo, '
      '  ciu_ncodigo, sed_ctelefono, ofi_ccod_oficina, '
      '  sed_cprincipal, cre_cusuario, cre_ffecha, '
      '  cre_nconsecutivo, sed_cpiso, sed_coficina, '
      '  sed_ncodpadre,sed_ncapacidad)'
      
        'VALUES (:new_aud_cusuario, now(), '#39'A'#39', nextval('#39'mes.seq_sedes'#39'),' +
        ' '
      '  :new_sed_cnombre, :new_sed_cdireccion, :new_cli_ncodigo, '
      '  :new_ciu_ncodigo, :new_sed_ctelefono, :new_ofi_ccod_oficina, '
      '  :new_sed_cprincipal, :new_aud_cusuario, now(), '
      '  :new_cre_nconsecutivo, :new_sed_cpiso, :new_sed_coficina, '
      '  :new_sed_ncodpadre,:new_sed_ncapacidad)'
      'RETURNING sed_ncodigo')
    ModifySQL.Strings = (
      'UPDATE mes.tsede'
      'SET aud_cusuario = :new_aud_cusuario, aud_ffecha = now(), '
      '  aud_cestado = '#39'A'#39', '
      
        '  sed_cnombre = :new_sed_cnombre, sed_cdireccion = :new_sed_cdir' +
        'eccion, '
      
        '  cli_ncodigo = :new_cli_ncodigo, ciu_ncodigo = :new_ciu_ncodigo' +
        ', '
      
        '  sed_ctelefono = :new_sed_ctelefono, ofi_ccod_oficina = :new_of' +
        'i_ccod_oficina, '
      
        '  sed_cprincipal = :new_sed_cprincipal, cre_cusuario = :new_cre_' +
        'cusuario, '
      
        '  cre_ffecha = :new_cre_ffecha, cre_nconsecutivo = :new_cre_ncon' +
        'secutivo, '
      '  sed_cpiso = :new_sed_cpiso, sed_coficina = :new_sed_coficina, '
      '  sed_ncodpadre = :new_sed_ncodpadre,'
      '  sed_ncapacidad=:new_sed_ncapacidad'
      'WHERE sed_ncodigo = :old_sed_ncodigo'
      'RETURNING sed_ncodigo')
    DeleteSQL.Strings = (
      'UPDATE mes.tsede'
      'SET aud_cusuario = :new_aud_cusuario, aud_ffecha = now(), '
      '  aud_cestado = '#39'I'#39', '
      'WHERE sed_ncodigo = :old_sed_ncodigo')
    FetchRowSQL.Strings = (
      
        'SELECT sed.aud_cusuario, sed.aud_ffecha, sed.aud_cestado, sed.se' +
        'd_ncodigo, sed.sed_cnombre, '
      
        '       sed.sed_cdireccion, sed.cli_ncodigo, sed.ciu_ncodigo, sed' +
        '.sed_ctelefono, sed.ofi_ccod_oficina, '
      
        '       sed.sed_cprincipal, sed.cre_cusuario, sed.cre_ffecha, sed' +
        '.cre_nconsecutivo, sed.sed_cpiso, '
      
        '       sed.sed_coficina, sed.sed_ncodpadre,cli.cli_crazon_social' +
        ', ciu.ciu_cnombre, ciu.ciu_cnombre||'#39'-'#39'||dep.dep_cnombre as ciud' +
        'addepto '
      '  FROM mes.tsede sed '
      
        '  inner join mes.tcliente cli on (cli.cli_ncodigo = sed.cli_ncod' +
        'igo)'
      
        '  inner join mes.pciudad ciu on (ciu.ciu_ncodigo = sed.ciu_ncodi' +
        'go)'
      
        '  inner join mes.pdepartamento dep on (dep.dep_ncodigo = ciu.dep' +
        '_ncodigo)'
      '  WHERE sed.sed_ncodigo = :sed_ncodigo and sed.aud_cestado = '#39'A'#39
      '  ORDER BY cli.cli_crazon_social,ciu.ciu_cnombre')
    Left = 130
    Top = 226
  end
  object FDQryRed_mensajeria: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT '
      '  rdm_ncodigo,'
      '  rdm_cnombre,'
      '  rdm_sigla'
      'FROM '
      '  mes.pred_mensajeria;')
    Left = 253
    Top = 32
    object FDQryRed_mensajeriardm_ncodigo: TFMTBCDField
      FieldName = 'rdm_ncodigo'
      Origin = 'rdm_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryRed_mensajeriardm_cnombre: TWideStringField
      FieldName = 'rdm_cnombre'
      Origin = 'rdm_cnombre'
      Size = 50
    end
    object FDQryRed_mensajeriardm_sigla: TWideStringField
      FieldName = 'rdm_sigla'
      Origin = 'rdm_sigla'
      Size = 10
    end
  end
  object FDQryRed_mens_detalle: TFDQuery
    Connection = DtmMain.FDConnSimes
    UpdateObject = FDUpdRed_mens_detalle
    SQL.Strings = (
      'SELECT '
      '  rmd.aud_ffecha,'
      '  rmd.aud_cusuario,'
      '  rmd.aud_cestado,'
      '  rmd.ciu_ncodigo,'
      '  rmd.sed_ncodigo,'
      '  rmd.rdm_ncodigo,'
      '  rmd.rcc_clun,'
      '  rmd.rcc_cmar,'
      '  rmd.rcc_cmie,'
      '  rmd.rcc_cjue,'
      '  rmd.rcc_cvie,'
      '  rmd.rcc_csab,'
      '  rmd.rcc_cdom,'
      '  rmd.rcc_ncap,'
      '  ciu.ciu_cnombre||'#39'-'#39'||depto.dep_cnombre as ciudad'
      'FROM '
      '  mes.rred_mens_detalle rmd '
      
        '  inner join mes.pciudad ciu on (ciu.ciu_ncodigo = rmd.ciu_ncodi' +
        'go)'
      
        '  inner join mes.pdepartamento depto on (depto.dep_ncodigo= ciu.' +
        'dep_ncodigo)'
      '  where rmd.aud_cestado='#39'A'#39' and rmd.sed_ncodigo=:sed_ncodigo;')
    Left = 253
    Top = 92
    ParamData = <
      item
        Name = 'SED_NCODIGO'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = '0'
      end>
    object FDQryRed_mens_detalleaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQryRed_mens_detalleaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryRed_mens_detalleaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      Size = 1
    end
    object FDQryRed_mens_detalleciu_ncodigo: TFMTBCDField
      FieldName = 'ciu_ncodigo'
      Origin = 'ciu_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryRed_mens_detallesed_ncodigo: TFMTBCDField
      FieldName = 'sed_ncodigo'
      Origin = 'sed_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryRed_mens_detallerdm_ncodigo: TFMTBCDField
      FieldName = 'rdm_ncodigo'
      Origin = 'rdm_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryRed_mens_detallercc_clun: TWideStringField
      FieldName = 'rcc_clun'
      Origin = 'rcc_clun'
      Size = 50
    end
    object FDQryRed_mens_detallercc_cmar: TWideStringField
      FieldName = 'rcc_cmar'
      Origin = 'rcc_cmar'
      Size = 50
    end
    object FDQryRed_mens_detallercc_cmie: TWideStringField
      FieldName = 'rcc_cmie'
      Origin = 'rcc_cmie'
      Size = 50
    end
    object FDQryRed_mens_detallercc_cjue: TWideStringField
      FieldName = 'rcc_cjue'
      Origin = 'rcc_cjue'
      Size = 50
    end
    object FDQryRed_mens_detallercc_cvie: TWideStringField
      FieldName = 'rcc_cvie'
      Origin = 'rcc_cvie'
      Size = 50
    end
    object FDQryRed_mens_detallercc_csab: TWideStringField
      FieldName = 'rcc_csab'
      Origin = 'rcc_csab'
      Size = 50
    end
    object FDQryRed_mens_detallercc_cdom: TWideStringField
      FieldName = 'rcc_cdom'
      Origin = 'rcc_cdom'
      Size = 50
    end
    object FDQryRed_mens_detallercc_ncap: TFMTBCDField
      FieldName = 'rcc_ncap'
      Origin = 'rcc_ncap'
      Precision = 32
      Size = 0
    end
    object FDQryRed_mens_detalleciudad: TWideMemoField
      AutoGenerateValue = arDefault
      FieldName = 'ciudad'
      Origin = 'ciudad'
      ReadOnly = True
      BlobType = ftWideMemo
    end
  end
  object FDQryCiudades_red: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'select ciu.ciu_ncodigo,ciu.ciu_cnombre,ciu.ciu_csigla,dep.dep_cn' +
        'ombre,ciu.ciu_cnombre||'#39'-'#39'||dep.dep_cnombre as nombrecompleto  '
      'from mes.pciudad ciu'
      
        'inner join mes.pdepartamento dep on (dep.dep_ncodigo = ciu.dep_n' +
        'codigo)'
      'where ciu.aud_cestado='#39'A'#39
      'order by ciu.ciu_cnombre')
    Left = 253
    Top = 154
    object FDQryCiudades_redciu_ncodigo: TFMTBCDField
      FieldName = 'ciu_ncodigo'
      Origin = 'ciu_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryCiudades_redciu_cnombre: TWideStringField
      FieldName = 'ciu_cnombre'
      Origin = 'ciu_cnombre'
      Size = 200
    end
    object FDQryCiudades_redciu_csigla: TWideStringField
      FieldName = 'ciu_csigla'
      Origin = 'ciu_csigla'
      Size = 10
    end
    object FDQryCiudades_reddep_cnombre: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'dep_cnombre'
      Origin = 'dep_cnombre'
      Size = 100
    end
    object FDQryCiudades_rednombrecompleto: TWideMemoField
      AutoGenerateValue = arDefault
      FieldName = 'nombrecompleto'
      Origin = 'nombrecompleto'
      ReadOnly = True
      BlobType = ftWideMemo
    end
  end
  object FDUpdRed_mens_detalle: TFDUpdateSQL
    Connection = DtmMain.FDConnSimes
    InsertSQL.Strings = (
      'INSERT INTO mes.rred_mens_detalle'
      '(aud_ffecha, aud_cusuario, aud_cestado, ciu_ncodigo, '
      '  sed_ncodigo, rdm_ncodigo, rcc_clun, rcc_cmar, '
      '  rcc_cmie, rcc_cjue, rcc_cvie, rcc_csab, '
      '  rcc_cdom, rcc_ncap)'
      'VALUES (now(), :new_aud_cusuario, '#39'A'#39', :new_ciu_ncodigo, '
      
        '  :new_sed_ncodigo, :new_rdm_ncodigo, :new_rcc_clun, :new_rcc_cm' +
        'ar, '
      '  :new_rcc_cmie, :new_rcc_cjue, :new_rcc_cvie, :new_rcc_csab, '
      '  :new_rcc_cdom, 0)')
    ModifySQL.Strings = (
      'UPDATE mes.rred_mens_detalle'
      'SET aud_ffecha = now(), aud_cusuario = :new_aud_cusuario, '
      '  aud_cestado = '#39'A'#39', ciu_ncodigo = :new_ciu_ncodigo, '
      
        '  sed_ncodigo = :new_sed_ncodigo, rdm_ncodigo = :new_rdm_ncodigo' +
        ', '
      
        '  rcc_clun = :new_rcc_clun, rcc_cmar = :new_rcc_cmar, rcc_cmie =' +
        ' :new_rcc_cmie, '
      
        '  rcc_cjue = :new_rcc_cjue, rcc_cvie = :new_rcc_cvie, rcc_csab =' +
        ' :new_rcc_csab, '
      '  rcc_cdom = :new_rcc_cdom, rcc_ncap = :new_rcc_ncap'
      
        'WHERE ciu_ncodigo = :old_ciu_ncodigo AND sed_ncodigo = :old_sed_' +
        'ncodigo AND '
      '  rdm_ncodigo = :old_rdm_ncodigo')
    DeleteSQL.Strings = (
      'DELETE FROM mes.rred_mens_detalle'
      
        'WHERE ciu_ncodigo = :old_ciu_ncodigo AND sed_ncodigo = :old_sed_' +
        'ncodigo AND '
      '  rdm_ncodigo = :old_rdm_ncodigo')
    FetchRowSQL.Strings = (
      
        'SELECT aud_ffecha, aud_cusuario, aud_cestado, ciu_ncodigo, sed_n' +
        'codigo, '
      
        '  rdm_ncodigo, rcc_clun, rcc_cmar, rcc_cmie, rcc_cjue, rcc_cvie,' +
        ' '
      '  rcc_csab, rcc_cdom, rcc_ncap'
      'FROM mes.rred_mens_detalle'
      
        'WHERE ciu_ncodigo = :ciu_ncodigo AND sed_ncodigo = :sed_ncodigo ' +
        'AND '
      '  rdm_ncodigo = :rdm_ncodigo')
    Left = 381
    Top = 93
  end
  object FDQryPrivilegios: TFDQuery
    Connection = DtmMain.FDConnSimes
    UpdateObject = FDUpdSQLPrivilegios
    SQL.Strings = (
      'SELECT '
      '  usg.cli_ncodigo,'
      '  usg.gru_ncodigo,'
      '  usg.gru_cnombre,'
      '  usg.aud_cestado,'
      '  usg.aud_cusuario,'
      '  usg.aud_ffecha,'
      '  cli.cli_crazon_social'
      'FROM '
      
        '  mes.tusugrupo usg inner join mes.tcliente cli on (cli.cli_ncod' +
        'igo=usg.cli_ncodigo)'
      '  where usg.aud_cestado='#39'A'#39)
    Left = 32
    Top = 344
    object FDQryPrivilegioscli_ncodigo: TFMTBCDField
      FieldName = 'cli_ncodigo'
      Origin = 'cli_ncodigo'
      Precision = 32
      Size = 0
    end
    object FDQryPrivilegiosgru_ncodigo: TFMTBCDField
      FieldName = 'gru_ncodigo'
      Origin = 'gru_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryPrivilegiosgru_cnombre: TWideStringField
      FieldName = 'gru_cnombre'
      Origin = 'gru_cnombre'
      Size = 50
    end
    object FDQryPrivilegiosaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      Size = 1
    end
    object FDQryPrivilegiosaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryPrivilegiosaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
    object FDQryPrivilegioscli_crazon_social: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'cli_crazon_social'
      Origin = 'cli_crazon_social'
      Size = 100
    end
  end
  object FDQryMenuPermitido: TFDQuery
    Connection = DtmMain.FDConnSimes
    UpdateObject = FDUpdSQLMenuPermitido
    SQL.Strings = (
      'SELECT '
      '  gmen.gru_ncodigo,'
      '  men.men_ncodigo,'
      '  men.men_cnombre,'
      '  men.men_cdescripcion,'
      '  men.men_ccategoria,'
      '  men.men_ctxtayuda'
      'FROM '
      
        '  mes.rgrupo_menu gmen inner join mes.pmenu men on (men.men_ncod' +
        'igo = gmen.men_ncodigo)'
      '  where gmen.gru_ncodigo = :gru_ncodigo'
      'order by  men.men_ccategoria;')
    Left = 584
    Top = 320
    ParamData = <
      item
        Name = 'GRU_NCODIGO'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = '0'
      end>
    object FDQryMenuPermitidogru_ncodigo: TFMTBCDField
      FieldName = 'gru_ncodigo'
      Origin = 'gru_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryMenuPermitidomen_ncodigo: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'men_ncodigo'
      Origin = 'men_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryMenuPermitidomen_cnombre: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'men_cnombre'
      Origin = 'men_cnombre'
      Size = 50
    end
    object FDQryMenuPermitidomen_cdescripcion: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'men_cdescripcion'
      Origin = 'men_cdescripcion'
      Size = 50
    end
    object FDQryMenuPermitidomen_ccategoria: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'men_ccategoria'
      Origin = 'men_ccategoria'
      Size = 50
    end
    object FDQryMenuPermitidomen_ctxtayuda: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'men_ctxtayuda'
      Origin = 'men_ctxtayuda'
      Size = 200
    end
  end
  object FDQryMenuDisponible: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'select men_ncodigo,'
      '  men_cnombre,'
      '  men_cdescripcion,'
      '  men_ccategoria,'
      '  men_ctxtayuda from mes.pmenu'
      'where men_ncodigo not in (SELECT '
      '  men.men_ncodigo'
      'FROM '
      
        '  mes.rgrupo_menu gmen inner join mes.pmenu men on (men.men_ncod' +
        'igo = gmen.men_ncodigo)'
      '  where gmen.gru_ncodigo =:gru_ncodigo)')
    Left = 472
    Top = 320
    ParamData = <
      item
        Name = 'GRU_NCODIGO'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = '0'
      end>
    object FDQryMenuDisponiblemen_ncodigo: TFMTBCDField
      FieldName = 'men_ncodigo'
      Origin = 'men_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryMenuDisponiblemen_cnombre: TWideStringField
      FieldName = 'men_cnombre'
      Origin = 'men_cnombre'
      Size = 50
    end
    object FDQryMenuDisponiblemen_cdescripcion: TWideStringField
      FieldName = 'men_cdescripcion'
      Origin = 'men_cdescripcion'
      Size = 50
    end
    object FDQryMenuDisponiblemen_ccategoria: TWideStringField
      FieldName = 'men_ccategoria'
      Origin = 'men_ccategoria'
      Size = 50
    end
    object FDQryMenuDisponiblemen_ctxtayuda: TWideStringField
      FieldName = 'men_ctxtayuda'
      Origin = 'men_ctxtayuda'
      Size = 200
    end
  end
  object FDUpdSQLMenuPermitido: TFDUpdateSQL
    Connection = DtmMain.FDConnSimes
    InsertSQL.Strings = (
      'INSERT INTO mes.rgrupo_menu'
      '(gru_ncodigo, men_ncodigo)'
      'VALUES (:new_gru_ncodigo, :new_men_ncodigo)'
      'RETURNING men_ncodigo')
    ModifySQL.Strings = (
      'UPDATE mes.rgrupo_menu'
      
        'SET gru_ncodigo = :new_gru_ncodigo, men_ncodigo = :new_men_ncodi' +
        'go'
      
        'WHERE gru_ncodigo = :old_gru_ncodigo AND men_ncodigo = :old_men_' +
        'ncodigo'
      'RETURNING men_ncodigo')
    DeleteSQL.Strings = (
      'DELETE FROM mes.rgrupo_menu'
      
        'WHERE gru_ncodigo = :old_gru_ncodigo AND men_ncodigo = :old_men_' +
        'ncodigo')
    FetchRowSQL.Strings = (
      'SELECT gru_ncodigo, men_ncodigo'
      'FROM mes.rgrupo_menu'
      'WHERE gru_ncodigo = :gru_ncodigo AND men_ncodigo = :men_ncodigo')
    Left = 585
    Top = 377
  end
  object FDUpdSQLPrivilegios: TFDUpdateSQL
    Connection = DtmMain.FDConnSimes
    InsertSQL.Strings = (
      'INSERT INTO mes.tusugrupo'
      '(cli_ncodigo, gru_ncodigo, gru_cnombre, aud_cestado, '
      '  aud_cusuario, aud_ffecha)'
      
        'VALUES (:new_cli_ncodigo, nextval('#39'mes.seq_grupo'#39'), :new_gru_cno' +
        'mbre, '#39'A'#39', '
      '  :new_aud_cusuario, now())'
      'RETURNING gru_ncodigo, gru_cnombre')
    ModifySQL.Strings = (
      'UPDATE mes.tusugrupo'
      
        'SET cli_ncodigo = :new_cli_ncodigo, gru_ncodigo = :new_gru_ncodi' +
        'go, '
      
        '  gru_cnombre = :new_gru_cnombre, aud_cestado = :new_aud_cestado' +
        ', '
      '  aud_cusuario = :new_aud_cusuario, aud_ffecha = now()'
      'WHERE gru_ncodigo = :old_gru_ncodigo'
      'RETURNING gru_ncodigo, gru_cnombre')
    DeleteSQL.Strings = (
      'UPDATE mes.tusugrupo'
      'SET  aud_cestado = '#39'I'#39', '
      '     aud_cusuario = :new_aud_cusuario, '
      '     aud_ffecha = now()'
      'WHERE gru_ncodigo = :old_gru_ncodigo')
    FetchRowSQL.Strings = (
      
        'SELECT cli_ncodigo, gru_ncodigo, gru_cnombre, aud_cestado, aud_c' +
        'usuario, '
      '  aud_ffecha'
      'FROM mes.tusugrupo'
      'WHERE gru_ncodigo = :gru_ncodigo')
    Left = 144
    Top = 344
  end
  object FDQryGrupoPermitido: TFDQuery
    Connection = DtmMain.FDConnSimes
    UpdateObject = FDUpdSQLGrupoPermitido
    SQL.Strings = (
      'SELECT '
      '  rusuario_grupo.usu_ccodigo, '
      '  rusuario_grupo.gru_ncodigo,  '
      '  rusuario_grupo.aud_cusuario,'
      '  rusuario_grupo.aud_cestado,  '
      '  rusuario_grupo.aud_ffecha,'
      '  tusugrupo.gru_cnombre'
      'FROM '
      '  mes.rusuario_grupo, '
      '  mes.tusugrupo'
      'WHERE '
      '  tusugrupo.gru_ncodigo = rusuario_grupo.gru_ncodigo and'
      '  rusuario_grupo.usu_ccodigo = :usuccodigo')
    Left = 576
    Top = 192
    ParamData = <
      item
        Name = 'USUCCODIGO'
        DataType = ftString
        ParamType = ptInput
        Value = 'ADMIN'
      end>
    object FDQryGrupoPermitidousu_ccodigo: TWideStringField
      FieldName = 'usu_ccodigo'
      Origin = 'usu_ccodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 16
    end
    object FDQryGrupoPermitidoaud_cestado: TWideStringField
      FieldName = 'aud_cestado'
      Origin = 'aud_cestado'
      Size = 1
    end
    object FDQryGrupoPermitidogru_ncodigo: TFMTBCDField
      FieldName = 'gru_ncodigo'
      Origin = 'gru_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryGrupoPermitidogru_cnombre: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'gru_cnombre'
      Origin = 'gru_cnombre'
      Size = 50
    end
    object FDQryGrupoPermitidoaud_cusuario: TWideStringField
      FieldName = 'aud_cusuario'
      Origin = 'aud_cusuario'
      Size = 16
    end
    object FDQryGrupoPermitidoaud_ffecha: TSQLTimeStampField
      FieldName = 'aud_ffecha'
      Origin = 'aud_ffecha'
    end
  end
  object FDQryGrupoDisponible: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      'SELECT'
      '  tusugrupo.gru_ncodigo, '
      '  tusugrupo.gru_cnombre   '
      'FROM '
      '  mes.tusugrupo,'
      '  mes.tsede'
      'WHERE '
      ' tsede.cli_ncodigo = tusugrupo.cli_ncodigo and'
      
        ' gru_ncodigo not in (select gru_ncodigo from  mes.rusuario_grupo' +
        ' where usu_ccodigo =:usuccodigo )'
      ' and tsede.sed_ncodigo = :sedncodigo')
    Left = 464
    Top = 192
    ParamData = <
      item
        Name = 'USUCCODIGO'
        DataType = ftString
        ParamType = ptInput
        Value = 'ADMIN'
      end
      item
        Name = 'SEDNCODIGO'
        DataType = ftFMTBcd
        ParamType = ptInput
        Value = '0'
      end>
    object FDQryGrupoDisponiblegru_ncodigo: TFMTBCDField
      FieldName = 'gru_ncodigo'
      Origin = 'gru_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
      Size = 0
    end
    object FDQryGrupoDisponiblegru_cnombre: TWideStringField
      FieldName = 'gru_cnombre'
      Origin = 'gru_cnombre'
      Size = 50
    end
  end
  object FDUpdSQLGrupoPermitido: TFDUpdateSQL
    Connection = DtmMain.FDConnSimes
    InsertSQL.Strings = (
      'INSERT INTO mes.rusuario_grupo'
      '(usu_ccodigo, gru_ncodigo, aud_cestado, aud_cusuario, '
      '  aud_ffecha)'
      
        'VALUES (:new_usu_ccodigo, :new_gru_ncodigo, :new_aud_cestado, :n' +
        'ew_aud_cusuario, '
      '  now())'
      'RETURNING aud_ffecha')
    ModifySQL.Strings = (
      'UPDATE mes.rusuario_grupo'
      
        'SET usu_ccodigo = :new_usu_ccodigo, gru_ncodigo = :new_gru_ncodi' +
        'go, '
      
        '  aud_cestado = :new_aud_cestado, aud_cusuario = :new_aud_cusuar' +
        'io, '
      '  aud_ffecha = now()'
      
        'WHERE usu_ccodigo = :old_usu_ccodigo AND gru_ncodigo = :old_gru_' +
        'ncodigo'
      'RETURNING aud_ffecha')
    DeleteSQL.Strings = (
      'DELETE FROM mes.rusuario_grupo'
      
        'WHERE usu_ccodigo = :old_usu_ccodigo AND gru_ncodigo = :old_gru_' +
        'ncodigo')
    FetchRowSQL.Strings = (
      
        'SELECT usu_ccodigo, gru_ncodigo, aud_cestado, aud_cusuario, aud_' +
        'ffecha'
      'FROM mes.rusuario_grupo'
      'WHERE usu_ccodigo = :usu_ccodigo AND gru_ncodigo = :gru_ncodigo')
    Left = 578
    Top = 251
  end
end
