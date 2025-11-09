object DtmImpresion: TDtmImpresion
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 465
  Width = 633
  object FDQrySolicitudes: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'select ord.ord_ncodigo,car.car_ncodigo,car.car_cidentificacion,c' +
        'ar.car_cnombre'
      'from mes.torden ord '
      'inner join mes.tcargue car on (car.ord_ncodigo=ord.ord_ncodigo)'
      'JOIN MES.TPRODUCTO PRO on (pro.car_ncodigo=car.car_ncodigo)'
      'where ord.ord_ncodigo = :pord_ncodigo')
    Left = 56
    Top = 16
    ParamData = <
      item
        Name = 'pord_ncodigo'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end>
    object FDQrySolicitudesord_ncodigo: TFMTBCDField
      FieldName = 'ord_ncodigo'
      Origin = 'ord_ncodigo'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 64
      Size = 0
    end
    object FDQrySolicitudescar_ncodigo: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'car_ncodigo'
      Origin = 'car_ncodigo'
      Precision = 64
      Size = 0
    end
    object FDQrySolicitudescar_cidentificacion: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'car_cidentificacion'
      Origin = 'car_cidentificacion'
    end
    object FDQrySolicitudescar_cnombre: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'car_cnombre'
      Origin = 'car_cnombre'
      Size = 240
    end
  end
  object FDqryFormatoSolicitud: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'select  car.car_ncodigo,crd.crd_cvista,crd.crd_creporte,crd.crd_' +
        'norden,1 as PPF_NTIPO_CAIDA'
      'from mes.torden ord '
      'inner join mes.tcargue car on (car.ord_ncodigo=ord.ord_ncodigo)'
      
        'inner join mes.rcargue_documentos crd on (crd.car_ncodigo=car.ca' +
        'r_ncodigo)'
      
        'inner join mes.tdocumentos doc on (doc.doc_ncodigo=crd.doc_ncodi' +
        'go)'
      
        'where ord.ord_ncodigo = :Pord_ncodigo and car.car_ncodigo = :Pca' +
        'r_ncodigo and doc.doc_ctipo ='#39'F'#39
      'order by rdg.dgd_norden')
    Left = 56
    Top = 80
    ParamData = <
      item
        Name = 'pord_ncodigo'
        DataType = ftInteger
        ParamType = ptInput
        Value = 25
      end
      item
        Name = 'Pcar_ncodigo'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end>
    object FDqryFormatoSolicitudcar_ncodigo: TFMTBCDField
      FieldName = 'car_ncodigo'
      Origin = 'car_ncodigo'
      Precision = 64
      Size = 0
    end
    object FDqryFormatoSolicitudcrd_cvista: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'crd_cvista'
      Origin = 'crd_cvista'
      Size = 30
    end
    object FDqryFormatoSolicitudcrd_creporte: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'crd_creporte'
      Origin = 'crd_creporte'
      Size = 30
    end
    object FDqryFormatoSolicitudcrd_norden: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'crd_norden'
      Origin = 'crd_norden'
    end
    object FDqryFormatoSolicitudppf_ntipo_caida: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ppf_ntipo_caida'
      Origin = 'ppf_ntipo_caida'
      ReadOnly = True
    end
  end
  object FDqryReporte: TFDQuery
    Connection = DtmMain.FDConnSimes
    SQL.Strings = (
      
        'select ord.ord_ncodigo,car.car_ncodigo,car.car_cidentificacion,c' +
        'ar.car_cnombre'
      'from mes.torden ord '
      'inner join mes.tcargue car on (car.ord_ncodigo=ord.ord_ncodigo)'
      'where ord.ord_ncodigo = :pord_ncodigo')
    Left = 51
    Top = 147
    ParamData = <
      item
        Name = 'pord_ncodigo'
        DataType = ftInteger
        ParamType = ptInput
        Value = 25
      end>
  end
end
