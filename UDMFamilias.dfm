object DMFamilias: TDMFamilias
  OnCreate = DataModuleCreate
  Height = 370
  Width = 399
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 318
    Top = 27
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 318
    Top = 91
  end
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    AfterPost = QCabeceraAfterPost
    BeforeDelete = QCabeceraBeforeDelete
    AfterScroll = QCabeceraAfterScroll
    OnNewRecord = QCabeceraNewRecord
    OnPostError = QCabeceraPostError
    AggregatesActive = True
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_FAMILIAS_CUENTAS'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  FAMILIA<>:FAMILIA'
      'ORDER BY FAMILIA'
      ''
      '')
    Left = 64
    Top = 24
    ParamData = <
      item
        Name = 'EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'EJERCICIO'
        ParamType = ptInput
      end
      item
        Name = 'CANAL'
        ParamType = ptInput
      end
      item
        Name = 'FAMILIA'
        ParamType = ptInput
      end>
    object QCabeceraEMPRESA: TSmallintField
      DisplayLabel = 'Empresa'
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QCabeceraEJERCICIO: TSmallintField
      DisplayLabel = 'Ejercicio'
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QCabeceraCANAL: TSmallintField
      DisplayLabel = 'Canal'
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QCabeceraFAMILIA: TStringField
      DisplayLabel = 'Familia'
      FieldName = 'FAMILIA'
      Origin = 'FAMILIA'
      Size = 5
    end
    object QCabeceraTITULO: TStringField
      DisplayLabel = 'Descripcion'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 40
    end
    object QCabeceraPAIS: TStringField
      DisplayLabel = 'Pais'
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
    end
    object QCabeceraTIPO_IVA: TSmallintField
      DisplayLabel = 'Tipo IVA'
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
    end
    object QCabeceraCTA_COMPRAS: TStringField
      DisplayLabel = 'Cta. Comrpas'
      FieldName = 'CTA_COMPRAS'
      Origin = 'CTA_COMPRAS'
      Size = 15
    end
    object QCabeceraCTA_VENTAS: TStringField
      DisplayLabel = 'Cta. Ventas'
      FieldName = 'CTA_VENTAS'
      Origin = 'CTA_VENTAS'
      Size = 15
    end
    object QCabeceraCTA_DEVOLUCION_COMPRAS: TStringField
      DisplayLabel = 'Cta. Dev. Compras'
      FieldName = 'CTA_DEVOLUCION_COMPRAS'
      Origin = 'CTA_DEVOLUCION_COMPRAS'
      Size = 15
    end
    object QCabeceraCTA_DEVOLUCION_VENTAS: TStringField
      DisplayLabel = 'Cta. Dev. Ventas'
      FieldName = 'CTA_DEVOLUCION_VENTAS'
      Origin = 'CTA_DEVOLUCION_VENTAS'
      Size = 15
    end
    object QCabeceraCTA_ABONO_COMPRAS: TStringField
      DisplayLabel = 'Cta. Abono Compras'
      FieldName = 'CTA_ABONO_COMPRAS'
      Origin = 'CTA_ABONO_COMPRAS'
      Size = 15
    end
    object QCabeceraCTA_ABONO_VENTAS: TStringField
      DisplayLabel = 'Cta. Abono Ventas'
      FieldName = 'CTA_ABONO_VENTAS'
      Origin = 'CTA_ABONO_VENTAS'
      Size = 15
    end
    object QCabeceraVENTA: TSmallintField
      DisplayLabel = 'Venta'
      FieldName = 'VENTA'
      Origin = 'VENTA'
    end
    object QCabeceraPTO_VERDE: TFloatField
      DisplayLabel = 'Pto. Verde'
      FieldName = 'PTO_VERDE'
      Origin = 'PTO_VERDE'
    end
    object QCabeceraMARGEN: TCurrencyField
      DisplayLabel = 'Margen'
      FieldName = 'MARGEN'
      Origin = 'MARGEN'
    end
    object QCabeceraTIPO_REDONDEO: TSmallintField
      DisplayLabel = 'Tipo Redondeo'
      FieldName = 'TIPO_REDONDEO'
      Origin = 'TIPO_REDONDEO'
    end
    object QCabeceraACT_TAR_AUTOM: TSmallintField
      DisplayLabel = 'Act. Tar. Aut.'
      FieldName = 'ACT_TAR_AUTOM'
      Origin = 'ACT_TAR_AUTOM'
    end
    object QCabeceraTITULO_WEB: TStringField
      DisplayLabel = 'Descripcion Web'
      FieldName = 'TITULO_WEB'
      Origin = 'TITULO_WEB'
      Size = 15
    end
    object QCabeceraWEB: TSmallintField
      DisplayLabel = 'Web'
      FieldName = 'WEB'
      Origin = 'WEB'
    end
    object QCabeceraID_FAMILIA: TIntegerField
      DisplayLabel = 'ID Familia'
      FieldName = 'ID_FAMILIA'
      Origin = 'ID_FAMILIA'
    end
    object QCabeceraORDEN: TSmallintField
      DisplayLabel = 'Orden'
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
    end
    object QCabeceraTIPO_PRECIO_BASE: TSmallintField
      DisplayLabel = 'T. Precio Base'
      FieldName = 'TIPO_PRECIO_BASE'
      Origin = 'TIPO_PRECIO_BASE'
    end
    object QCabeceraTIPO_REGISTRO_FITOSANITARIO: TStringField
      DisplayLabel = 'Tipo Reg. Fitosanitario'
      FieldName = 'TIPO_REGISTRO_FITOSANITARIO'
      Origin = 'TIPO_REGISTRO_FITOSANITARIO'
      FixedChar = True
      Size = 1
    end
    object QCabeceraDISPONIBILIDAD: TSmallintField
      DisplayLabel = 'Disponibilidad'
      FieldName = 'DISPONIBILIDAD'
      Origin = 'DISPONIBILIDAD'
    end
    object QCabeceraACTUALIZA_VENTA: TSmallintField
      DisplayLabel = 'Act. Venta'
      FieldName = 'ACTUALIZA_VENTA'
      Origin = 'ACTUALIZA_VENTA'
    end
    object QCabeceraSECCION: TStringField
      DisplayLabel = 'Seccion'
      FieldName = 'SECCION'
      Origin = 'SECCION'
      FixedChar = True
      Size = 3
    end
    object QCabeceraID_IMAGEN: TIntegerField
      DisplayLabel = 'Id Imagen'
      FieldName = 'ID_IMAGEN'
      Origin = 'ID_IMAGEN'
    end
    object QCabeceraULT_MODIFICACION: TSQLTimeStampField
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
    end
    object QCabeceraPCOSTE_CERO_EN_VENTAS: TSmallintField
      DisplayLabel = 'P. Coste cero en Ventas'
      FieldName = 'PCOSTE_CERO_EN_VENTAS'
      Origin = 'PCOSTE_CERO_EN_VENTAS'
    end
    object QCabeceraIMAGEN: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'IMAGEN'
      Origin = 'IMAGEN'
      ProviderFlags = []
      ReadOnly = True
    end
    object QCabeceraTITULO_EMPRESA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TITULO_EMPRESA'
      Origin = 'TITULO'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object QCabeceraP_IVA: TCurrencyField
      AutoGenerateValue = arDefault
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
      ProviderFlags = []
      ReadOnly = True
    end
    object QCabeceraP_RECARGO: TCurrencyField
      AutoGenerateValue = arDefault
      FieldName = 'P_RECARGO'
      Origin = 'P_RECARGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object QCabeceraTITULO_IVA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TITULO_IVA'
      Origin = 'TITULO'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 88
  end
  object DSSyS_Imagenes: TDataSource
    DataSet = SyS_Imagenes
    Left = 64
    Top = 288
  end
  object QCtasCompraVenta: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      
        'execute procedure dame_cuentas_compra_venta (:EMPRESA,:EJERCICIO' +
        ',:CANAL)')
    Left = 200
    Top = 264
    ParamData = <
      item
        Name = 'EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'EJERCICIO'
        ParamType = ptInput
      end
      item
        Name = 'CANAL'
        ParamType = ptInput
      end>
  end
  object QTipoIVA: TFDQuery
    MasterSource = DSQCabecera
    MasterFields = 'PAIS;TIPO_IVA'
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'SELECT TIPO, TITULO, P_IVA, P_RECARGO FROM SYS_TIPO_IVA'
      'WHERE'
      'PAIS=:PAIS AND TIPO=:TIPO_IVA'
      '')
    Left = 192
    Top = 157
    ParamData = <
      item
        Name = 'PAIS'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 3
        Value = Null
      end
      item
        Name = 'TIPO_IVA'
        DataType = ftSmallint
        ParamType = ptInput
      end>
    object QTipoIVATIPO: TSmallintField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QTipoIVATITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 15
    end
    object QTipoIVAP_IVA: TCurrencyField
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
      Required = True
    end
    object QTipoIVAP_RECARGO: TCurrencyField
      FieldName = 'P_RECARGO'
      Origin = 'P_RECARGO'
      Required = True
    end
  end
  object SyS_Imagenes: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_IMAGENES'
      'WHERE CODIGO=:CODIGO')
    Left = 65
    Top = 223
    ParamData = <
      item
        Name = 'CODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_FAMILIAS_CUENTAS'
      
        '  (PTO_VERDE,MARGEN,ID_FAMILIA,ID_IMAGEN,EMPRESA,EJERCICIO,CANAL' +
        ',TITULO,TIPO_IVA,VENTA,TIPO_REDONDEO,ACT_TAR_AUTOM,WEB,ORDEN,TIP' +
        'O_PRECIO_BASE,DISPONIBILIDAD,FAMILIA,PAIS,CTA_COMPRAS,CTA_VENTAS' +
        ',CTA_DEVOLUCION_COMPRAS,CTA_DEVOLUCION_VENTAS,CTA_ABONO_COMPRAS,' +
        'CTA_ABONO_VENTAS,TITULO_WEB,TIPO_REGISTRO_FITOSANITARIO,SECCION,' +
        'ACTUALIZA_VENTA,PCOSTE_CERO_EN_VENTAS)'
      'VALUES'
      
        '  (:PTO_VERDE,:MARGEN,:ID_FAMILIA,:ID_IMAGEN,:EMPRESA,:EJERCICIO' +
        ',:CANAL,:TITULO,:TIPO_IVA,:VENTA,:TIPO_REDONDEO,:ACT_TAR_AUTOM,:' +
        'WEB,:ORDEN,:TIPO_PRECIO_BASE,:DISPONIBILIDAD,:FAMILIA,:PAIS,:CTA' +
        '_COMPRAS,:CTA_VENTAS,:CTA_DEVOLUCION_COMPRAS,:CTA_DEVOLUCION_VEN' +
        'TAS,:CTA_ABONO_COMPRAS,:CTA_ABONO_VENTAS,:TITULO_WEB,:TIPO_REGIS' +
        'TRO_FITOSANITARIO,:SECCION,:ACTUALIZA_VENTA,:PCOSTE_CERO_EN_VENT' +
        'AS)')
    ModifySQL.Strings = (
      'UPDATE VER_FAMILIAS_CUENTAS'
      'SET'
      '  PTO_VERDE=:PTO_VERDE '
      '  ,MARGEN=:MARGEN '
      '  ,ID_FAMILIA=:ID_FAMILIA '
      '  ,ID_IMAGEN=:ID_IMAGEN '
      '  ,TITULO=:TITULO '
      '  ,TIPO_IVA=:TIPO_IVA '
      '  ,VENTA=:VENTA '
      '  ,TIPO_REDONDEO=:TIPO_REDONDEO '
      '  ,ACT_TAR_AUTOM=:ACT_TAR_AUTOM '
      '  ,WEB=:WEB '
      '  ,ORDEN=:ORDEN '
      '  ,TIPO_PRECIO_BASE=:TIPO_PRECIO_BASE '
      '  ,DISPONIBILIDAD=:DISPONIBILIDAD '
      '  ,PAIS=:PAIS '
      '  ,CTA_COMPRAS=:CTA_COMPRAS '
      '  ,CTA_VENTAS=:CTA_VENTAS '
      '  ,CTA_DEVOLUCION_COMPRAS=:CTA_DEVOLUCION_COMPRAS '
      '  ,CTA_DEVOLUCION_VENTAS=:CTA_DEVOLUCION_VENTAS '
      '  ,CTA_ABONO_COMPRAS=:CTA_ABONO_COMPRAS '
      '  ,CTA_ABONO_VENTAS=:CTA_ABONO_VENTAS '
      '  ,TITULO_WEB=:TITULO_WEB '
      '  ,TIPO_REGISTRO_FITOSANITARIO=:TIPO_REGISTRO_FITOSANITARIO '
      '  ,SECCION=:SECCION '
      '  ,ACTUALIZA_VENTA=:ACTUALIZA_VENTA '
      '  ,PCOSTE_CERO_EN_VENTAS=:PCOSTE_CERO_EN_VENTAS'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  FAMILIA=:FAMILIA ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_FAMILIAS_CUENTAS'
      'WHERE'
      '  EMPRESA=:old_EMPRESA AND '
      '  EJERCICIO=:old_EJERCICIO AND '
      '  CANAL=:old_CANAL AND '
      '  FAMILIA=:old_FAMILIA ')
    FetchRowSQL.Strings = (
      'SELECT * FROM VER_FAMILIAS_CUENTAS'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  FAMILIA<>:FAMILIA'
      'ORDER BY FAMILIA')
    Left = 144
    Top = 16
  end
end
