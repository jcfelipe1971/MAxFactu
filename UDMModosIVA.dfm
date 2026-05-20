object DMModosIVA: TDMModosIVA
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 446
  Width = 689
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    AggregatesActive = True
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_MODO_IVA'
      ' ORDER BY MODO')
    Left = 64
    Top = 24
    object QCabeceraMODO: TSmallintField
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
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 80
  end
  object QTipoTransaccion: TFDQuery
    IndexFieldNames = 'TIPO'
    AggregatesActive = True
    MasterSource = DSQCabecera
    MasterFields = 'TIPO_TRANSACCION'
    DetailFields = 'TIPO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_TIPOS_TRANSACCION'
      '')
    Left = 64
    Top = 160
  end
  object QTipoTransaccionMostrar: TFDQuery
    AggregatesActive = True
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_TIPOS_TRANSACCION'
      '')
    Left = 184
    Top = 200
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 318
    Top = 91
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 318
    Top = 27
  end
end
