object DMCartera: TDMCartera
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 322
  Width = 430
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 176
    Top = 16
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 318
    Top = 67
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 318
    Top = 131
  end
  object QDetalle: TFDQuery
    IndexFieldNames = 'ID_CARTERA'
    MasterSource = DSCabecera
    MasterFields = 'ID_CARTERA'
    DetailFields = 'ID_CARTERA'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      '  SELECT * FROM VER_EMP_CARTERA_DETALLE'
      'WHERE'
      'ID_CARTERA = :ID_CARTERA'
      'ORDER BY VENCIMIENTO')
    Left = 64
    Top = 96
    ParamData = <
      item
        Name = 'ID_CARTERA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object QDetalleEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QDetalleEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QDetalleCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QDetalleSIGNO: TStringField
      FieldName = 'SIGNO'
      Origin = 'SIGNO'
      FixedChar = True
      Size = 1
    end
    object QDetalleREGISTRO: TIntegerField
      FieldName = 'REGISTRO'
      Origin = 'REGISTRO'
    end
    object QDetalleLINEA: TIntegerField
      FieldName = 'LINEA'
      Origin = 'LINEA'
    end
    object QDetalleVENCIMIENTO: TSQLTimeStampField
      FieldName = 'VENCIMIENTO'
      Origin = 'VENCIMIENTO'
    end
    object QDetalleCTA_PAGO: TStringField
      FieldName = 'CTA_PAGO'
      Origin = 'CTA_PAGO'
      Size = 15
    end
    object QDetalleLIQUIDO: TFloatField
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QDetallePAGADO: TSmallintField
      FieldName = 'PAGADO'
      Origin = 'PAGADO'
    end
    object QDetalleTIPO_EFECTO: TStringField
      FieldName = 'TIPO_EFECTO'
      Origin = 'TIPO_EFECTO'
      Size = 3
    end
    object QDetalleREMESAR: TSmallintField
      FieldName = 'REMESAR'
      Origin = 'REMESAR'
    end
    object QDetalleREMESA: TIntegerField
      FieldName = 'REMESA'
      Origin = 'REMESA'
    end
    object QDetalleRECIBIDO: TSmallintField
      FieldName = 'RECIBIDO'
      Origin = 'RECIBIDO'
    end
    object QDetalleANTICIPADO: TFloatField
      FieldName = 'ANTICIPADO'
      Origin = 'ANTICIPADO'
    end
    object QDetalleDOCUMENTO: TStringField
      FieldName = 'DOCUMENTO'
      Origin = 'DOCUMENTO'
      Size = 15
    end
    object QDetalleMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object QDetalleMONEDA_CANAL: TStringField
      FieldName = 'MONEDA_CANAL'
      Origin = 'MONEDA_CANAL'
      Size = 3
    end
    object QDetalleLIQUIDO_CANAL: TFloatField
      FieldName = 'LIQUIDO_CANAL'
      Origin = 'LIQUIDO_CANAL'
    end
    object QDetalleFECHA_RECIBIDO: TSQLTimeStampField
      FieldName = 'FECHA_RECIBIDO'
      Origin = 'FECHA_RECIBIDO'
    end
    object QDetalleFECHA_VALOR: TSQLTimeStampField
      FieldName = 'FECHA_VALOR'
      Origin = 'FECHA_VALOR'
    end
    object QDetalleID_CARTERA: TIntegerField
      FieldName = 'ID_CARTERA'
      Origin = 'ID_CARTERA'
    end
    object QDetalleID_CARTERA_DETALLE: TIntegerField
      FieldName = 'ID_CARTERA_DETALLE'
      Origin = 'ID_CARTERA_DETALLE'
    end
    object QDetalleID_REMESAS: TIntegerField
      FieldName = 'ID_REMESAS'
      Origin = 'ID_REMESAS'
    end
    object QDetalleEJERCICIO_CONFIRMING: TSmallintField
      FieldName = 'EJERCICIO_CONFIRMING'
      Origin = 'EJERCICIO_CONFIRMING'
    end
    object QDetalleCONFIRMING: TIntegerField
      FieldName = 'CONFIRMING'
      Origin = 'CONFIRMING'
    end
    object QDetalleEJERCICIO_ORD_PAGO: TSmallintField
      FieldName = 'EJERCICIO_ORD_PAGO'
      Origin = 'EJERCICIO_ORD_PAGO'
    end
    object QDetalleORD_PAGO: TIntegerField
      FieldName = 'ORD_PAGO'
      Origin = 'ORD_PAGO'
    end
    object QDetalleDOC_AUTOMATICO: TIntegerField
      FieldName = 'DOC_AUTOMATICO'
      Origin = 'DOC_AUTOMATICO'
    end
    object QDetalleRETENCION: TSmallintField
      FieldName = 'RETENCION'
      Origin = 'RETENCION'
    end
    object QDetalleTIPO_RETENCION: TSmallintField
      FieldName = 'TIPO_RETENCION'
      Origin = 'TIPO_RETENCION'
    end
    object QDetalleOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Origin = 'OBSERVACIONES'
      Size = 100
    end
    object QDetalleFORMA_PAGO: TStringField
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object QDetalleBANCO_CLIPRO: TSmallintField
      FieldName = 'BANCO_CLIPRO'
      Origin = 'BANCO_CLIPRO'
    end
    object QDetalleRIC: TIntegerField
      FieldName = 'RIC'
      Origin = 'RIC'
    end
    object QDetalleFECHA_CIERRE: TSQLTimeStampField
      FieldName = 'FECHA_CIERRE'
      Origin = 'FECHA_CIERRE'
    end
    object QDetalleRESPONSABLE: TIntegerField
      FieldName = 'RESPONSABLE'
      Origin = 'RESPONSABLE'
    end
    object QDetalleCARTA1: TSmallintField
      FieldName = 'CARTA1'
      Origin = 'CARTA1'
    end
    object QDetalleCARTA2: TSmallintField
      FieldName = 'CARTA2'
      Origin = 'CARTA2'
    end
    object QDetalleCARTA3: TSmallintField
      FieldName = 'CARTA3'
      Origin = 'CARTA3'
    end
    object QDetalleCARTA4: TSmallintField
      FieldName = 'CARTA4'
      Origin = 'CARTA4'
    end
    object QDetalleCARTA5: TSmallintField
      FieldName = 'CARTA5'
      Origin = 'CARTA5'
    end
  end
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    IndexFieldNames = 'EMPRESA;EJERCICIO;CANAL;'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    SQL.Strings = (
      'SELECT'
      '*'
      'FROM VER_CARTERA'
      ''
      'ORDER BY EJERCICIO, REGISTRO')
    Left = 64
    Top = 27
    object QCabeceraEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QCabeceraEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QCabeceraCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QCabeceraSIGNO: TStringField
      FieldName = 'SIGNO'
      Origin = 'SIGNO'
      FixedChar = True
      Size = 1
    end
    object QCabeceraREGISTRO: TIntegerField
      FieldName = 'REGISTRO'
      Origin = 'REGISTRO'
    end
    object QCabeceraNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 150
    end
    object QCabeceraFECHA_REGISTRO: TSQLTimeStampField
      FieldName = 'FECHA_REGISTRO'
      Origin = 'FECHA_REGISTRO'
    end
    object QCabeceraLINEAS: TIntegerField
      FieldName = 'LINEAS'
      Origin = 'LINEAS'
    end
    object QCabeceraCUENTA: TStringField
      FieldName = 'CUENTA'
      Origin = 'CUENTA'
      Size = 15
    end
    object QCabeceraDOC_NUMERO: TIntegerField
      FieldName = 'DOC_NUMERO'
      Origin = 'DOC_NUMERO'
    end
    object QCabeceraDOC_SERIE: TStringField
      FieldName = 'DOC_SERIE'
      Origin = 'DOC_SERIE'
      Size = 10
    end
    object QCabeceraDOC_FECHA: TSQLTimeStampField
      FieldName = 'DOC_FECHA'
      Origin = 'DOC_FECHA'
    end
    object QCabeceraDOC_TIPO: TStringField
      FieldName = 'DOC_TIPO'
      Origin = 'DOC_TIPO'
      Size = 3
    end
    object QCabeceraVALOR: TSQLTimeStampField
      FieldName = 'VALOR'
      Origin = 'VALOR'
    end
    object QCabeceraFORMA_PAGO: TStringField
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object QCabeceraBASES: TFloatField
      FieldName = 'BASES'
      Origin = 'BASES'
    end
    object QCabeceraLIQUIDO: TFloatField
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QCabeceraPAGADO: TSmallintField
      FieldName = 'PAGADO'
      Origin = 'PAGADO'
    end
    object QCabeceraRIC: TIntegerField
      FieldName = 'RIC'
      Origin = 'RIC'
    end
    object QCabeceraRIVA: TIntegerField
      FieldName = 'RIVA'
      Origin = 'RIVA'
    end
    object QCabeceraREG_IVA: TIntegerField
      FieldName = 'REG_IVA'
      Origin = 'REG_IVA'
    end
    object QCabeceraESTADO: TSmallintField
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
    end
    object QCabeceraDIA_PAGO_1: TSmallintField
      FieldName = 'DIA_PAGO_1'
      Origin = 'DIA_PAGO_1'
    end
    object QCabeceraDIA_PAGO_2: TSmallintField
      FieldName = 'DIA_PAGO_2'
      Origin = 'DIA_PAGO_2'
    end
    object QCabeceraDIA_PAGO_3: TSmallintField
      FieldName = 'DIA_PAGO_3'
      Origin = 'DIA_PAGO_3'
    end
    object QCabeceraDIA_SEMANA_PAGO: TStringField
      FieldName = 'DIA_SEMANA_PAGO'
      Origin = 'DIA_SEMANA_PAGO'
      Size = 1
    end
    object QCabeceraCOD_CLI_PRO: TIntegerField
      FieldName = 'COD_CLI_PRO'
      Origin = 'COD_CLI_PRO'
    end
    object QCabeceraORIGEN_IMPAGADO: TSmallintField
      FieldName = 'ORIGEN_IMPAGADO'
      Origin = 'ORIGEN_IMPAGADO'
    end
    object QCabeceraASIENTO: TIntegerField
      FieldName = 'ASIENTO'
      Origin = 'ASIENTO'
    end
    object QCabeceraEJERCICIO_FINAL: TSmallintField
      FieldName = 'EJERCICIO_FINAL'
      Origin = 'EJERCICIO_FINAL'
    end
    object QCabeceraMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object QCabeceraCAMBIO: TFloatField
      FieldName = 'CAMBIO'
      Origin = 'CAMBIO'
    end
    object QCabeceraC_PAGADA: TFloatField
      FieldName = 'C_PAGADA'
      Origin = 'C_PAGADA'
    end
    object QCabeceraID_DOC: TIntegerField
      FieldName = 'ID_DOC'
      Origin = 'ID_DOC'
    end
    object QCabeceraID_CARTERA: TIntegerField
      FieldName = 'ID_CARTERA'
      Origin = 'ID_CARTERA'
    end
    object QCabeceraTIPO_ASIENTO_KRI: TStringField
      FieldName = 'TIPO_ASIENTO_KRI'
      Origin = 'TIPO_ASIENTO_KRI'
      Size = 3
    end
    object QCabeceraTEXTO: TStringField
      FieldName = 'TEXTO'
      Origin = 'TEXTO'
      Size = 60
    end
    object QCabeceraOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Origin = 'OBSERVACIONES'
      Size = 100
    end
    object QCabeceraPGC: TIntegerField
      FieldName = 'PGC'
      Origin = 'PGC'
    end
    object QCabeceraTIPO_FACTURA: TStringField
      FieldKind = fkCalculated
      FieldName = 'TIPO_FACTURA'
      OnGetText = QCabeceraTIPO_FACTURAGetText
      Calculated = True
    end
  end
  object QCuentas: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from VER_SUBCUENTAS_GESTION  '
      'where EMPRESA=:EMPRESA AND'
      'EJERCICIO=:EJERCICIO AND'
      'CANAL=:CANAL       ')
    Left = 72
    Top = 200
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end>
    object QCuentasEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QCuentasEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QCuentasCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QCuentasCUENTA: TStringField
      FieldName = 'CUENTA'
      Origin = 'CUENTA'
      Size = 15
    end
    object QCuentasTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 150
    end
    object QCuentasGESTION: TSmallintField
      FieldName = 'GESTION'
      Origin = 'GESTION'
    end
    object QCuentasCENTRO_COSTE: TSmallintField
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
    end
    object QCuentasPGC: TIntegerField
      FieldName = 'PGC'
      Origin = 'PGC'
    end
  end
  object QFormaPago: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from CON_CUENTAS_GES_FP'
      'where EMPRESA=:EMPRESA AND'
      'EJERCICIO=:EJERCICIO AND'
      'CANAL=:CANAL       ')
    Left = 200
    Top = 201
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end>
    object QFormaPagoEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QFormaPagoEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QFormaPagoCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QFormaPagoFORMA_PAGO: TStringField
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object QFormaPagoCUENTA_PAGO: TStringField
      FieldName = 'CUENTA_PAGO'
      Origin = 'CUENTA_PAGO'
      Required = True
      Size = 15
    end
    object QFormaPagoTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 40
    end
    object QFormaPagoPLAZOS: TSmallintField
      FieldName = 'PLAZOS'
      Origin = 'PLAZOS'
      Required = True
    end
    object QFormaPagoDIAS_1_PLAZO: TSmallintField
      FieldName = 'DIAS_1_PLAZO'
      Origin = 'DIAS_1_PLAZO'
      Required = True
    end
    object QFormaPagoDIAS_E_PLAZOS: TSmallintField
      FieldName = 'DIAS_E_PLAZOS'
      Origin = 'DIAS_E_PLAZOS'
      Required = True
    end
    object QFormaPagoTIPO_EFECTO: TStringField
      FieldName = 'TIPO_EFECTO'
      Origin = 'TIPO_EFECTO'
      Required = True
      Size = 3
    end
    object QFormaPagoREMESAR: TSmallintField
      FieldName = 'REMESAR'
      Origin = 'REMESAR'
      Required = True
    end
    object QFormaPagoPRONTO_PAGO: TSmallintField
      FieldName = 'PRONTO_PAGO'
      Origin = 'PRONTO_PAGO'
      Required = True
    end
    object QFormaPagoPAGO_AUTOMATICO: TSmallintField
      FieldName = 'PAGO_AUTOMATICO'
      Origin = 'PAGO_AUTOMATICO'
      Required = True
    end
    object QFormaPagoACEPTAR: TSmallintField
      FieldName = 'ACEPTAR'
      Origin = 'ACEPTAR'
      Required = True
    end
    object QFormaPagoTIPO_PAGO: TStringField
      FieldName = 'TIPO_PAGO'
      Origin = 'TIPO_PAGO'
      FixedChar = True
      Size = 1
    end
    object QFormaPagoDATOS_BANCARIOS: TStringField
      FieldName = 'DATOS_BANCARIOS'
      Origin = 'DATOS_BANCARIOS'
      Required = True
      FixedChar = True
      Size = 1
    end
    object QFormaPagoHEREDA_FINANCIACION: TSmallintField
      FieldName = 'HEREDA_FINANCIACION'
      Origin = 'HEREDA_FINANCIACION'
      Required = True
    end
    object QFormaPagoSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'SERIE'
      Required = True
      Size = 10
    end
    object QFormaPagoORDENAR_PAGO: TSmallintField
      FieldName = 'ORDENAR_PAGO'
      Origin = 'ORDENAR_PAGO'
      Required = True
    end
    object QFormaPagoMES_NATURAL: TSmallintField
      FieldName = 'MES_NATURAL'
      Origin = 'MES_NATURAL'
      Required = True
    end
    object QFormaPagoCUENTA_PAGO_PGC: TIntegerField
      FieldName = 'CUENTA_PAGO_PGC'
      Origin = 'CUENTA_PAGO_PGC'
      Required = True
    end
    object QFormaPagoIMPORTE_MINIMO: TFloatField
      FieldName = 'IMPORTE_MINIMO'
      Origin = 'IMPORTE_MINIMO'
      Required = True
    end
    object QFormaPagoFORMA_ALTERNATIVA: TStringField
      FieldName = 'FORMA_ALTERNATIVA'
      Origin = 'FORMA_ALTERNATIVA'
      Required = True
      Size = 3
    end
    object QFormaPagoID_REGISTRO: TIntegerField
      FieldName = 'ID_REGISTRO'
      Origin = 'ID_REGISTRO'
      Required = True
    end
    object QFormaPagoPEDIR_DETALLE_PAGO: TSmallintField
      FieldName = 'PEDIR_DETALLE_PAGO'
      Origin = 'PEDIR_DETALLE_PAGO'
      Required = True
    end
    object QFormaPagoTITULO_LARGO: TStringField
      FieldName = 'TITULO_LARGO'
      Origin = 'TITULO_LARGO'
      Required = True
      Size = 100
    end
    object QFormaPagoACTIVO: TSmallintField
      FieldName = 'ACTIVO'
      Origin = 'ACTIVO'
      Required = True
    end
    object QFormaPagoDIVIDE_ASIENTO_COMISION_TARJETA: TSmallintField
      FieldName = 'DIVIDE_ASIENTO_COMISION_TARJETA'
      Origin = 'DIVIDE_ASIENTO_COMISION_TARJETA'
      Required = True
    end
    object QFormaPagoCUENTA_PAGO_COMISION_TARJETA: TStringField
      FieldName = 'CUENTA_PAGO_COMISION_TARJETA'
      Origin = 'CUENTA_PAGO_COMISION_TARJETA'
      Required = True
      Size = 15
    end
    object QFormaPagoCOMISION_TARJETA: TCurrencyField
      FieldName = 'COMISION_TARJETA'
      Origin = 'COMISION_TARJETA'
      Required = True
    end
    object QFormaPagoSIN_RECIBOS: TSmallintField
      FieldName = 'SIN_RECIBOS'
      Origin = 'SIN_RECIBOS'
      Required = True
    end
  end
end
