object DMTiposCalculo: TDMTiposCalculo
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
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
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 48
    Top = 120
  end
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforePost = QCabeceraBeforePost
    BeforeDelete = QCabeceraBeforeDelete
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM ART_TARIFAS_CALCULOS'
      '')
    Left = 48
    Top = 40
    object QCabeceraEMPRESA: TSmallintField
      DisplayLabel = 'Empresa'
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraCALCULO: TSmallintField
      DisplayLabel = 'C'#225'lculo'
      FieldName = 'CALCULO'
      Origin = 'CALCULO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraTITULO: TStringField
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 60
    end
    object QCabeceraTIPO_REDONDEO: TSmallintField
      DisplayLabel = 'Tipo Redondeo'
      FieldName = 'TIPO_REDONDEO'
      Origin = 'TIPO_REDONDEO'
      Required = True
    end
    object QCabeceraCOMISION: TCurrencyField
      DisplayLabel = 'Comisi'#243'n'
      FieldName = 'COMISION'
      Origin = 'COMISION'
      Required = True
      DisplayFormat = '0.00%'
      currency = False
    end
    object QCabeceraCARGO_PORCENTUAL: TCurrencyField
      DisplayLabel = 'Cargo Porcentual'
      FieldName = 'CARGO_PORCENTUAL'
      Origin = 'CARGO_PORCENTUAL'
      Required = True
      DisplayFormat = '0.00%'
      EditFormat = '0.00'
      currency = False
    end
    object QCabeceraCARGO_LINEAL: TFloatField
      DisplayLabel = 'Cargo Lineal'
      FieldName = 'CARGO_LINEAL'
      Origin = 'CARGO_LINEAL'
      Required = True
      DisplayFormat = '0.00%'
      EditFormat = '0.00'
    end
    object QCabeceraDESCUENTO: TCurrencyField
      DisplayLabel = 'Descuento'
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
      Required = True
      DisplayFormat = '0.00%'
      EditFormat = '0.00'
      currency = False
    end
    object QCabeceraCARGO_COMERCIAL: TCurrencyField
      DisplayLabel = 'Cargo Comercial'
      FieldName = 'CARGO_COMERCIAL'
      Origin = 'CARGO_COMERCIAL'
      Required = True
      DisplayFormat = '0.00%'
      EditFormat = '0.00'
      currency = False
    end
    object QCabeceraPRECIO_PUNTOS: TFloatField
      DisplayLabel = 'Precio Puntos'
      FieldName = 'PRECIO_PUNTOS'
      Origin = 'PRECIO_PUNTOS'
      Required = True
    end
    object QCabeceraRE_INCLUIDO: TSmallintField
      DisplayLabel = 'RE Incluido'
      FieldName = 'RE_INCLUIDO'
      Origin = 'RE_INCLUIDO'
      Required = True
    end
    object QCabeceraTIPO_PRECIO_BASE: TSmallintField
      DisplayLabel = 'Tipo Precio Base'
      FieldName = 'TIPO_PRECIO_BASE'
      Origin = 'TIPO_PRECIO_BASE'
      Required = True
    end
    object QCabeceraULT_MODIFICACION: TSQLTimeStampField
      DisplayLabel = 'Modificado'
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
      Required = True
    end
    object QCabeceraFACTOR: TFloatField
      DisplayLabel = 'Factor'
      FieldName = 'FACTOR'
      Origin = 'FACTOR'
      Required = True
    end
    object QCabeceraTituloPrecioBase: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloPrecioBase'
      Calculated = True
    end
    object QCabeceraTituloTipoRedondeo: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloTipoRedondeo'
      Calculated = True
    end
  end
  object QPrecioBase: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM SYS_TIPO_PRECIO_BASE'
      '')
    Left = 48
    Top = 224
    object SmallintField1: TSmallintField
      FieldName = 'TIPO_PRECIO_BASE'
      Origin = 'TIPO_PRECIO_BASE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object StringField1: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 25
    end
  end
  object QTipoRedondeo: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM SYS_TIPO_REDONDEOS'
      '')
    Left = 48
    Top = 304
    object SmallintField2: TSmallintField
      FieldName = 'TIPO_REDONDEO'
      Origin = 'TIPO_REDONDEO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object StringField2: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 25
    end
    object QCabeceraSISTEMA: TSmallintField
      FieldName = 'SISTEMA'
      Origin = 'SISTEMA'
      Required = True
    end
    object QCabeceraUSO_TRUNCA: TSmallintField
      FieldName = 'USO_TRUNCA'
      Origin = 'USO_TRUNCA'
      Required = True
    end
    object QCabeceraUSO_MULT: TSmallintField
      FieldName = 'USO_MULT'
      Origin = 'USO_MULT'
      Required = True
    end
    object QCabeceraVALOR: TFloatField
      FieldName = 'VALOR'
      Origin = 'VALOR'
      Required = True
    end
    object QCabeceraDECIMALES: TIntegerField
      FieldName = 'DECIMALES'
      Origin = 'DECIMALES'
      Required = True
    end
    object QCabeceraALZA_BAJA_TERMINACION: TSmallintField
      FieldName = 'ALZA_BAJA_TERMINACION'
      Origin = 'ALZA_BAJA_TERMINACION'
      Required = True
    end
    object QCabeceraTIPO_TERMINACION: TSmallintField
      FieldName = 'TIPO_TERMINACION'
      Origin = 'TIPO_TERMINACION'
      Required = True
    end
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO ART_TARIFAS_CALCULOS'
      '  (EMPRESA,'
      
        'CALCULO,TITULO,TIPO_REDONDEO,COMISION,CARGO_PORCENTUAL,CARGO_LIN' +
        'EAL,DESCUENTO,CARGO_COMERCIAL,PRECIO_PUNTOS,RE_INCLUIDO,'
      'TIPO_PRECIO_BASE,ULT_MODIFICACION,FACTOR)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':CALCULO,:TITULO,:TIPO_REDONDEO,:COMISION,:CARGO_PORCENTUAL,:CAR' +
        'GO_LINEAL,:DESCUENTO,:CARGO_COMERCIAL,:PRECIO_PUNTOS,:RE_INCLUID' +
        'O,'
      ':TIPO_PRECIO_BASE,:ULT_MODIFICACION,:FACTOR)')
    ModifySQL.Strings = (
      'UPDATE ART_TARIFAS_CALCULOS'
      'SET'
      '  TITULO=:TITULO '
      '  ,TIPO_REDONDEO=:TIPO_REDONDEO '
      '  ,COMISION=:COMISION '
      '  ,CARGO_PORCENTUAL=:CARGO_PORCENTUAL '
      '  ,CARGO_LINEAL=:CARGO_LINEAL '
      '  ,DESCUENTO=:DESCUENTO '
      '  ,CARGO_COMERCIAL=:CARGO_COMERCIAL '
      '  ,PRECIO_PUNTOS=:PRECIO_PUNTOS '
      '  ,RE_INCLUIDO=:RE_INCLUIDO '
      '  ,TIPO_PRECIO_BASE=:TIPO_PRECIO_BASE '
      '  ,ULT_MODIFICACION=:ULT_MODIFICACION '
      '  ,FACTOR=:FACTOR '
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  CALCULO=:CALCULO ')
    DeleteSQL.Strings = (
      'DELETE FROM ART_TARIFAS_CALCULOS'
      'WHERE'
      '  EMPRESA=:old_EMPRESA AND '
      '  CALCULO=:old_CALCULO ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM ART_TARIFAS_CALCULOS'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  CALCULO=:CALCULO ')
    Left = 128
    Top = 56
  end
end
