object dmEOffice: TdmEOffice
  OldCreateOrder = False
  Height = 465
  Width = 633
  object ZConnSimes: TZConnection
    ControlsCodePage = cGET_ACP
    Catalog = 'simes'
    Properties.Strings = (
      'controls_cp=GET_ACP')
    HostName = 'localhost'
    Port = 0
    Database = 'simes'
    User = 'postgres'
    Password = 'root'
    Protocol = 'postgresql-9'
    LibraryLocation = 'C:\pgsqldrv\bin\libpq.dll'
    Left = 29
    Top = 24
  end
  object ZQueryTest: TZQuery
    Connection = ZConnSimes
    SQL.Strings = (
      'select * from mes.avveotpespdoc2')
    Params = <>
    Left = 24
    Top = 184
  end
  object RvReportesWebTest: TRvDataSetConnection
    RuntimeVisibility = rtDeveloper
    DataSet = ZQueryTest
    Left = 120
    Top = 184
  end
  object RvSystem: TRvSystem
    TitleSetup = 'Output Options'
    TitleStatus = 'Report Status'
    TitlePreview = 'Report Preview'
    SystemFiler.StatusFormat = 'Generando pagina %p'
    SystemPreview.ZoomFactor = 100.000000000000000000
    SystemPrinter.ScaleX = 100.000000000000000000
    SystemPrinter.ScaleY = 100.000000000000000000
    SystemPrinter.StatusFormat = 'Printing page %p'
    SystemPrinter.Title = 'Rave Report'
    SystemPrinter.UnitsFactor = 1.000000000000000000
    OnPrint = RvSystemPrint
    OnPreviewShow = RvSystemPreviewShow
    Left = 226
    Top = 26
  end
  object ZqryFormatoSolicitud: TZQuery
    Connection = ZConnSimes
    SQL.Strings = (
      
        'select  car.car_ncodigo,crd.crd_cvista,crd.crd_creporte,crd.crd_' +
        'norden,1 as PPF_NTIPO_CAIDA'
      'from mes.torden ord '
      'inner join mes.tcargue car on (car.ord_ncodigo=ord.ord_ncodigo)'
      
        'inner join mes.rcargue_documentos crd on (crd.car_ncodigo=car.ca' +
        'r_ncodigo)'
      
        'inner join mes.tdocumentos doc on (doc.doc_ncodigo=crd.doc_ncodi' +
        'go)'
      'where  car.car_ncodigo = :Pcar_ncodigo and doc.doc_ctipo ='#39'F'#39
      'order by crd.crd_norden')
    Params = <
      item
        DataType = ftUnknown
        Name = 'Pcar_ncodigo'
        ParamType = ptUnknown
      end>
    Left = 128
    Top = 24
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Pcar_ncodigo'
        ParamType = ptUnknown
      end>
  end
  object rvpReportes: TRvProject
    Engine = RvSystem
    LoadDesigner = True
    Left = 32
    Top = 104
  end
  object RvReportesWeb: TRvDataSetConnection
    RuntimeVisibility = rtEndUser
    Left = 130
    Top = 102
  end
  object ZqryReporte: TZQuery
    Connection = ZConnSimes
    SQL.Strings = (
      
        'select ord.ord_ncodigo,car.car_ncodigo,car.car_cidentificacion,c' +
        'ar.car_cnombre'
      'from mes.torden ord '
      'inner join mes.tcargue car on (car.ord_ncodigo=ord.ord_ncodigo)'
      'where ord.ord_ncodigo = :pord_ncodigo')
    Params = <
      item
        DataType = ftString
        Name = 'pord_ncodigo'
        ParamType = ptUnknown
        Value = '25'
      end>
    Left = 227
    Top = 99
    ParamData = <
      item
        DataType = ftString
        Name = 'pord_ncodigo'
        ParamType = ptUnknown
        Value = '25'
      end>
  end
  object IdDecoderMIME1: TIdDecoderMIME
    FillChar = '='
    Left = 24
    Top = 248
  end
  object DsRemisionD: TRvDataSetConnection
    RuntimeVisibility = rtEndUser
    DataSet = ZQryRemisionD
    Left = 506
    Top = 96
  end
  object DsRemisionM: TRvDataSetConnection
    RuntimeVisibility = rtEndUser
    DataSet = ZQryRemisionM
    Left = 506
    Top = 30
  end
  object ZQryRemisionM: TZQuery
    Connection = ZConnSimes
    SQL.Strings = (
      'SELECT O.sed_cnombre ORIGEN, D.sed_cnombre DESTINO, '
      '       cast((case when rem_cestado = '#39'A'#39' then '#39'Abierto'#39' '
      
        '         when rem_cestado = '#39'C'#39' then '#39'Cerrado'#39' else '#39'N/A'#39' end) a' +
        's varchar(10)) as ESTADO, M.* '
      '  FROM MES.TREMISION M, mes.tsede O, mes.tsede D'
      ' WHERE M.sed_norigen  = O.sed_ncodigo'
      '   AND M.sed_ndestino = D.sed_ncodigo'
      '   AND M.AUD_CESTADO  = '#39'A'#39
      '   AND O.AUD_CESTADO  = '#39'A'#39
      '   AND D.AUD_CESTADO  = '#39'A'#39
      '   AND M.REM_NCODIGO = :P_REM_NCODIGO')
    Params = <
      item
        DataType = ftString
        Name = 'P_REM_NCODIGO'
        ParamType = ptUnknown
        Value = '11'
      end>
    Left = 432
    Top = 30
    ParamData = <
      item
        DataType = ftString
        Name = 'P_REM_NCODIGO'
        ParamType = ptUnknown
        Value = '11'
      end>
  end
  object ZQryRemisionD: TZQuery
    Connection = ZConnSimes
    SQL.Strings = (
      'SELECT * from mes.vi_remision_detalle'
      'WHERE REM_NCODIGO = :P_REM_NCODIGO'
      'ORDER BY cli_crazon_social,pro_cguia')
    Params = <
      item
        DataType = ftString
        Name = 'P_REM_NCODIGO'
        ParamType = ptUnknown
        Value = '11'
      end>
    Left = 432
    Top = 96
    ParamData = <
      item
        DataType = ftString
        Name = 'P_REM_NCODIGO'
        ParamType = ptUnknown
        Value = '11'
      end>
  end
  object RvpRemision: TRvProject
    Engine = RvSystem
    LoadDesigner = True
    Left = 576
    Top = 72
  end
end
