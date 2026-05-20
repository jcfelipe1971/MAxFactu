object DMFormasPago: TDMFormasPago
  OnCreate = DataModuleCreate
  Height = 430
  Width = 509
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    AggregatesActive = True
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'select * from SYS_FORMAS_PAGO')
    Left = 64
    Top = 24
    object QCabeceraFORMA: TStringField
      FieldName = 'FORMA'
      Origin = 'FORMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object QCabeceraTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 40
    end
    object QCabeceraPLAZOS: TSmallintField
      FieldName = 'PLAZOS'
      Origin = 'PLAZOS'
      Required = True
    end
    object QCabeceraDIAS_1_PLAZO: TSmallintField
      FieldName = 'DIAS_1_PLAZO'
      Origin = 'DIAS_1_PLAZO'
      Required = True
    end
    object QCabeceraDIAS_E_PLAZOS: TSmallintField
      FieldName = 'DIAS_E_PLAZOS'
      Origin = 'DIAS_E_PLAZOS'
      Required = True
    end
    object QCabeceraTIPO_EFECTO: TStringField
      FieldName = 'TIPO_EFECTO'
      Origin = 'TIPO_EFECTO'
      Required = True
      Size = 3
    end
    object QCabeceraREMESAR: TSmallintField
      FieldName = 'REMESAR'
      Origin = 'REMESAR'
      Required = True
    end
    object QCabeceraPRONTO_PAGO: TSmallintField
      FieldName = 'PRONTO_PAGO'
      Origin = 'PRONTO_PAGO'
      Required = True
    end
    object QCabeceraPAGO_AUTOMATICO: TSmallintField
      FieldName = 'PAGO_AUTOMATICO'
      Origin = 'PAGO_AUTOMATICO'
      Required = True
    end
    object QCabeceraACEPTAR: TSmallintField
      FieldName = 'ACEPTAR'
      Origin = 'ACEPTAR'
      Required = True
    end
    object QCabeceraDATOS_BANCARIOS: TStringField
      FieldName = 'DATOS_BANCARIOS'
      Origin = 'DATOS_BANCARIOS'
      Required = True
      FixedChar = True
      Size = 1
    end
    object QCabeceraHEREDA_FINANCIACION: TSmallintField
      FieldName = 'HEREDA_FINANCIACION'
      Origin = 'HEREDA_FINANCIACION'
      Required = True
    end
    object QCabeceraORDENAR_PAGO: TSmallintField
      FieldName = 'ORDENAR_PAGO'
      Origin = 'ORDENAR_PAGO'
      Required = True
    end
    object QCabeceraMES_NATURAL: TSmallintField
      FieldName = 'MES_NATURAL'
      Origin = 'MES_NATURAL'
      Required = True
    end
    object QCabeceraID_REGISTRO: TIntegerField
      FieldName = 'ID_REGISTRO'
      Origin = 'ID_REGISTRO'
      Required = True
    end
    object QCabeceraPEDIR_DETALLE_PAGO: TSmallintField
      FieldName = 'PEDIR_DETALLE_PAGO'
      Origin = 'PEDIR_DETALLE_PAGO'
      Required = True
    end
    object QCabeceraTITULO_LARGO: TStringField
      FieldName = 'TITULO_LARGO'
      Origin = 'TITULO_LARGO'
      Required = True
      Size = 100
    end
    object QCabeceraSIN_RECIBOS: TSmallintField
      FieldName = 'SIN_RECIBOS'
      Origin = 'SIN_RECIBOS'
      Required = True
    end
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 80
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
  object QTipoEfecto: TFDQuery
    IndexFieldNames = 'TIPO'
    AggregatesActive = True
    MasterSource = DSQCabecera
    MasterFields = 'TIPO_EFECTO'
    DetailFields = 'TIPO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_TIPO_EFECTO'
      '')
    Left = 64
    Top = 160
    object QTipoEfectoTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object QTipoEfectoTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 15
    end
    object QTipoEfectoTIPO_EFECTO_FACTURAE: TSmallintField
      FieldName = 'TIPO_EFECTO_FACTURAE'
      Origin = 'TIPO_EFECTO_FACTURAE'
      Required = True
    end
    object QTipoEfectoMEDIO_PAGO_FACTURAE_CL: TStringField
      FieldName = 'MEDIO_PAGO_FACTURAE_CL'
      Origin = 'MEDIO_PAGO_FACTURAE_CL'
      Required = True
      Size = 2
    end
  end
  object QTipoEfectoMostrar: TFDQuery
    AggregatesActive = True
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_TIPO_EFECTO'
      '')
    Left = 176
    Top = 192
    object StringField1: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object StringField2: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 15
    end
    object SmallintField1: TSmallintField
      FieldName = 'TIPO_EFECTO_FACTURAE'
      Origin = 'TIPO_EFECTO_FACTURAE'
      Required = True
    end
    object StringField3: TStringField
      FieldName = 'MEDIO_PAGO_FACTURAE_CL'
      Origin = 'MEDIO_PAGO_FACTURAE_CL'
      Required = True
      Size = 2
    end
  end
  object QFormasPagoIdioma: TFDQuery
    IndexFieldNames = 'FORMA_PAGO'
    MasterSource = DSQCabecera
    MasterFields = 'FORMA'
    DetailFields = 'FORMA_PAGO'
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_FORMAS_PAGO_IDIOMAS')
    Left = 320
    Top = 187
  end
  object QIdiomas: TFDQuery
    IndexFieldNames = 'IDIOMA'
    MasterSource = DSQFormasPagoIdioma
    MasterFields = 'IDIOMA'
    DetailFields = 'IDIOMA'
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_IDIOMAS')
    Left = 320
    Top = 323
    object QIdiomasIDIOMA: TStringField
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      FixedChar = True
      Size = 3
    end
    object QIdiomasTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 40
    end
    object QIdiomasDEFECTO: TSmallintField
      FieldName = 'DEFECTO'
      Origin = 'DEFECTO'
      Required = True
    end
    object QIdiomasNOTAS_KRI: TMemoField
      FieldName = 'NOTAS_KRI'
      Origin = 'NOTAS_KRI'
      BlobType = ftMemo
    end
    object QIdiomasNOTAS_INTERNAS_KRI: TMemoField
      FieldName = 'NOTAS_INTERNAS_KRI'
      Origin = 'NOTAS_INTERNAS_KRI'
      BlobType = ftMemo
    end
    object QIdiomasCOD_IDI_IPAD: TStringField
      FieldName = 'COD_IDI_IPAD'
      Origin = 'COD_IDI_IPAD'
      Required = True
      Size = 4
    end
  end
  object DSQFormasPagoIdioma: TDataSource
    DataSet = QFormasPagoIdioma
    Left = 320
    Top = 251
  end
end
