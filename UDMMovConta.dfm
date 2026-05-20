object DMMovConta: TDMMovConta
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object DSCabecera: TDataSource
    Left = 144
    Top = 40
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 390
    Top = 19
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 390
    Top = 83
  end
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    AfterScroll = QCabeceraAfterScroll
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    SQL.Strings = (
      'SELECT *'
      'FROM CON_CUENTAS_ASIENTOS'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL'
      'ORDER BY ASIENTO'
      '')
    Left = 48
    Top = 35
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
    object QCabeceraEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraRIC: TIntegerField
      FieldName = 'RIC'
      Origin = 'RIC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Required = True
      Size = 3
    end
    object QCabeceraFECHA: TSQLTimeStampField
      FieldName = 'FECHA'
      Origin = 'FECHA'
      Required = True
    end
    object QCabeceraDEBE: TFloatField
      FieldName = 'DEBE'
      Origin = 'DEBE'
      Required = True
    end
    object QCabeceraHABER: TFloatField
      FieldName = 'HABER'
      Origin = 'HABER'
      Required = True
    end
    object QCabeceraTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 100
    end
    object QCabeceraFIRME: TSmallintField
      FieldName = 'FIRME'
      Origin = 'FIRME'
      Required = True
    end
    object QCabeceraLINEAS: TIntegerField
      FieldName = 'LINEAS'
      Origin = 'LINEAS'
      Required = True
    end
    object QCabeceraENTRADA: TIntegerField
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
      Required = True
    end
    object QCabeceraASIENTO: TIntegerField
      FieldName = 'ASIENTO'
      Origin = 'ASIENTO'
      Required = True
    end
    object QCabeceraTIPO_ASIENTO_KRI: TStringField
      FieldName = 'TIPO_ASIENTO_KRI'
      Origin = 'TIPO_ASIENTO_KRI'
      Required = True
      Size = 3
    end
    object QCabeceraAGRUPACION_GENERAL: TIntegerField
      FieldName = 'AGRUPACION_GENERAL'
      Origin = 'AGRUPACION_GENERAL'
      Required = True
    end
    object QCabeceraSALDO: TFloatField
      FieldName = 'SALDO'
      Origin = 'SALDO'
    end
    object QCabeceraID_ASIENTO: TIntegerField
      FieldName = 'ID_ASIENTO'
      Origin = 'ID_ASIENTO'
      Required = True
    end
    object QCabeceraTipoAsiento: TStringField
      FieldKind = fkCalculated
      FieldName = 'TipoAsiento'
      OnGetText = QCabeceraTipoAsientoGetText
      Calculated = True
    end
  end
  object QDetalle: TFDQuery
    IndexFieldNames = 'RIC'
    MasterFields = 'RIC'
    DetailFields = 'RIC'
    Connection = DMMain.DB
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    SQL.Strings = (
      'SELECT *'
      'FROM CON_CUENTAS_APUNTES'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL AND'
      'RIC = :RIC'
      'ORDER BY LINEA')
    Left = 48
    Top = 139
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
        Name = 'RIC'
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
    object QDetalleRIC: TIntegerField
      FieldName = 'RIC'
      Origin = 'RIC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDetalleLINEA: TIntegerField
      FieldName = 'LINEA'
      Origin = 'LINEA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDetalleCUENTA: TStringField
      FieldName = 'CUENTA'
      Origin = 'CUENTA'
      Required = True
      Size = 15
    end
    object QDetalleSIGNO: TStringField
      FieldName = 'SIGNO'
      Origin = 'SIGNO'
      Required = True
      FixedChar = True
      Size = 1
    end
    object QDetalleTEXTO: TStringField
      FieldName = 'TEXTO'
      Origin = 'TEXTO'
      Required = True
      Size = 100
    end
    object QDetalleIMPORTE: TFloatField
      FieldName = 'IMPORTE'
      Origin = 'IMPORTE'
      Required = True
    end
    object QDetalleENTRADA: TIntegerField
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
      Required = True
    end
    object QDetalleDOC_NUMERO: TIntegerField
      FieldName = 'DOC_NUMERO'
      Origin = 'DOC_NUMERO'
      Required = True
    end
    object QDetalleDOC_SERIE: TStringField
      FieldName = 'DOC_SERIE'
      Origin = 'DOC_SERIE'
      Required = True
      Size = 10
    end
    object QDetalleDOC_FECHA: TSQLTimeStampField
      FieldName = 'DOC_FECHA'
      Origin = 'DOC_FECHA'
    end
    object QDetallePUNTEO: TSmallintField
      FieldName = 'PUNTEO'
      Origin = 'PUNTEO'
      Required = True
    end
    object QDetalleTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Required = True
      Size = 5
    end
    object QDetalleCENTRO_COSTE: TSmallintField
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
      Required = True
    end
    object QDetallePROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QDetalleCUENTA_PGC: TIntegerField
      FieldName = 'CUENTA_PGC'
      Origin = 'CUENTA_PGC'
      Required = True
    end
    object QDetalleFECHA_PUNTEO: TSQLTimeStampField
      FieldName = 'FECHA_PUNTEO'
      Origin = 'FECHA_PUNTEO'
      Required = True
    end
    object QDetalleTituloCuenta: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloCuenta'
      OnGetText = QDetalleTituloCuentaGetText
      Calculated = True
    end
  end
end
