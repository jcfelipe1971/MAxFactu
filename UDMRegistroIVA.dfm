object DMRegistroIVA: TDMRegistroIVA
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    AggregatesActive = True
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM VER_EMP_REGISTRO_IVA'
      'WHERE '
      'EMPRESA = :EMPRESA AND '
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL AND '
      'SIGNO = :SIGNO'
      'ORDER BY RIG_VISIBLE')
    Left = 56
    Top = 32
    ParamData = <
      item
        Position = 1
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Position = 2
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 3
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 4
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end>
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
    object QCabeceraFECHA_REGISTRO: TSQLTimeStampField
      FieldName = 'FECHA_REGISTRO'
      Origin = 'FECHA_REGISTRO'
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
    object QCabeceraMODO: TSmallintField
      FieldName = 'MODO'
      Origin = 'MODO'
    end
    object QCabeceraDESCRIPCION_CTA: TStringField
      FieldName = 'DESCRIPCION_CTA'
      Origin = 'DESCRIPCION_CTA'
      Size = 150
    end
    object QCabeceraACTIVO: TSmallintField
      FieldName = 'ACTIVO'
      Origin = 'ACTIVO'
    end
    object QCabeceraENLACE_ASIENTO: TIntegerField
      FieldName = 'ENLACE_ASIENTO'
      Origin = 'ENLACE_ASIENTO'
    end
    object QCabeceraLIQUIDO: TFloatField
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QCabeceraS_RECARGOS: TFloatField
      FieldName = 'S_RECARGOS'
      Origin = 'S_RECARGOS'
    end
    object QCabeceraS_BASES: TFloatField
      FieldName = 'S_BASES'
      Origin = 'S_BASES'
    end
    object QCabeceraS_IVAS: TFloatField
      FieldName = 'S_IVAS'
      Origin = 'S_IVAS'
    end
    object QCabeceraRIG_VISIBLE: TIntegerField
      FieldName = 'RIG_VISIBLE'
      Origin = 'RIG_VISIBLE'
    end
    object QCabeceraANYO_NATURAL: TIntegerField
      FieldName = 'ANYO_NATURAL'
      Origin = 'ANYO_NATURAL'
    end
    object QCabeceraTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QCabeceraRETENCION: TFloatField
      FieldName = 'RETENCION'
      Origin = 'RETENCION'
    end
    object QCabeceraLIQUIDO_TOTAL: TFloatField
      FieldName = 'LIQUIDO_TOTAL'
      Origin = 'LIQUIDO_TOTAL'
    end
    object QCabeceraNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object QCabeceraADQUISICION: TSmallintField
      FieldName = 'ADQUISICION'
      Origin = 'ADQUISICION'
    end
    object QCabeceraID_I: TIntegerField
      FieldName = 'ID_I'
      Origin = 'ID_I'
    end
    object QCabeceraNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 60
    end
    object QCabeceraDIRECCION: TStringField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
      Size = 100
    end
    object QCabeceraC_POSTAL: TStringField
      FieldName = 'C_POSTAL'
      Origin = 'C_POSTAL'
      Size = 10
    end
    object QCabeceraPROVINCIA: TStringField
      FieldName = 'PROVINCIA'
      Origin = 'PROVINCIA'
      Size = 40
    end
    object QCabeceraPAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
    end
    object QCabeceraCUENTA_PGC: TIntegerField
      FieldName = 'CUENTA_PGC'
      Origin = 'CUENTA_PGC'
    end
    object QCabeceraRECC: TSmallintField
      FieldName = 'RECC'
      Origin = 'RECC'
    end
    object QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object QCabeceraNIF_347: TStringField
      FieldName = 'NIF_347'
      Origin = 'NIF_347'
    end
    object QCabeceraS_IMPUESTO_ADICIONAL: TFloatField
      FieldName = 'S_IMPUESTO_ADICIONAL'
      Origin = 'S_IMPUESTO_ADICIONAL'
    end
    object QCabeceraEMITIDA_POR_TERCEROS: TSmallintField
      FieldName = 'EMITIDA_POR_TERCEROS'
      Origin = 'EMITIDA_POR_TERCEROS'
    end
    object QCabeceraNUM_FACTURA: TStringField
      FieldName = 'NUM_FACTURA'
      Origin = 'NUM_FACTURA'
      Size = 40
    end
    object QCabeceraDOC_TIPO_TITULO: TStringField
      FieldKind = fkCalculated
      FieldName = 'DOC_TIPO_TITULO'
      OnGetText = QCabeceraDOC_TIPO_TITULOGetText
      Calculated = True
    end
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 152
    Top = 32
  end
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
  object QDetalle: TFDQuery
    IndexFieldNames = 'ID_I'
    MasterSource = DSQCabecera
    MasterFields = 'ID_I'
    DetailFields = 'ID_I'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT'
      '  *'
      'FROM EMP_REGISTRO_IVA_DETALLE'
      'WHERE'
      '  ID_I = :ID_I'
      'ORDER BY LINEA')
    Left = 56
    Top = 112
    ParamData = <
      item
        Name = 'ID_I'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object QDetalleEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDetalleEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDetalleCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDetalleSIGNO: TStringField
      FieldName = 'SIGNO'
      Origin = 'SIGNO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      FixedChar = True
      Size = 1
    end
    object QDetalleREGISTRO: TIntegerField
      FieldName = 'REGISTRO'
      Origin = 'REGISTRO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDetalleLINEA: TIntegerField
      FieldName = 'LINEA'
      Origin = 'LINEA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDetalleTIPO_IVA: TSmallintField
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
      Required = True
    end
    object QDetalleDEDUCIBLE: TSmallintField
      FieldName = 'DEDUCIBLE'
      Origin = 'DEDUCIBLE'
      Required = True
    end
    object QDetalleB_IMPONIBLE: TFloatField
      FieldName = 'B_IMPONIBLE'
      Origin = 'B_IMPONIBLE'
      Required = True
    end
    object QDetalleP_IVA: TCurrencyField
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
      Required = True
    end
    object QDetalleP_REC: TCurrencyField
      FieldName = 'P_REC'
      Origin = 'P_REC'
      Required = True
    end
    object QDetalleI_IVA: TFloatField
      FieldName = 'I_IVA'
      Origin = 'I_IVA'
      Required = True
    end
    object QDetalleI_REC: TFloatField
      FieldName = 'I_REC'
      Origin = 'I_REC'
      Required = True
    end
    object QDetalleID_I: TIntegerField
      FieldName = 'ID_I'
      Origin = 'ID_I'
      Required = True
    end
    object QDetalleID_DETALLES_I: TIntegerField
      FieldName = 'ID_DETALLES_I'
      Origin = 'ID_DETALLES_I'
      Required = True
    end
    object QDetalleINVERSION_SUJETO_PASIVO: TSmallintField
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
      Required = True
    end
    object QDetalleTIPO_IMPUESTO_ADICIONAL: TSmallintField
      FieldName = 'TIPO_IMPUESTO_ADICIONAL'
      Origin = 'TIPO_IMPUESTO_ADICIONAL'
      Required = True
    end
    object QDetalleP_IMPUESTO_ADICIONAL: TCurrencyField
      FieldName = 'P_IMPUESTO_ADICIONAL'
      Origin = 'P_IMPUESTO_ADICIONAL'
      Required = True
    end
    object QDetalleI_IMPUESTO_ADICIONAL: TFloatField
      FieldName = 'I_IMPUESTO_ADICIONAL'
      Origin = 'I_IMPUESTO_ADICIONAL'
      Required = True
    end
    object QDetalleTIPO_IVA_TITULO: TStringField
      FieldKind = fkCalculated
      FieldName = 'TIPO_IVA_TITULO'
      OnGetText = QDetalleTIPO_IVA_TITULOGetText
      Calculated = True
    end
  end
  object QModosIVA: TFDQuery
    IndexFieldNames = 'MODO'
    AggregatesActive = True
    MasterSource = DSQCabecera
    MasterFields = 'MODO'
    DetailFields = 'MODO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_MODO_IVA'
      ' ORDER BY MODO')
    Left = 56
    Top = 192
    object SmallintField1: TSmallintField
      FieldName = 'MODO'
      Origin = 'MODO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 40
    end
    object QCabeceraIVA: TSmallintField
      FieldName = 'IVA'
      Origin = 'IVA'
      Required = True
    end
    object QCabeceraRECARGO: TSmallintField
      FieldName = 'RECARGO'
      Origin = 'RECARGO'
      Required = True
    end
    object QCabeceraDEDUCIBLE: TSmallintField
      FieldName = 'DEDUCIBLE'
      Origin = 'DEDUCIBLE'
      Required = True
    end
    object QCabeceraTIPO_TRANSACCION: TSmallintField
      FieldName = 'TIPO_TRANSACCION'
      Origin = 'TIPO_TRANSACCION'
      Required = True
    end
    object QCabeceraULT_MODIFICACION: TSQLTimeStampField
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
      Required = True
    end
  end
  object QTipoIVA: TFDQuery
    IndexFieldNames = 'TIPO'
    MasterSource = DSQDetalle
    MasterFields = 'TIPO_IVA'
    DetailFields = 'TIPO'
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'SELECT TIPO, TITULO, P_IVA, P_RECARGO FROM SYS_TIPO_IVA'
      'WHERE'
      'PAIS='#39'ESP'#39' AND'
      'ACTIVO=1'
      'ORDER BY DEFECTO DESC, TIPO')
    Left = 152
    Top = 197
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
  object DSQDetalle: TDataSource
    DataSet = QDetalle
    Left = 144
    Top = 112
  end
end
