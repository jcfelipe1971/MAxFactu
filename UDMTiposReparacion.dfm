object DMTiposReparacion: TDMTiposReparacion
  OnCreate = DataModuleCreate
  Height = 304
  Width = 364
  object QCabecera: TFDQuery
    OnNewRecord = QCabeceraNewRecord
    AggregatesActive = True
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_TIPO_REPARACION'
      'ORDER BY TIPO'
      '')
    Left = 64
    Top = 24
    object QCabeceraTIPO: TIntegerField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 25
    end
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 80
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 254
    Top = 83
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 246
    Top = 19
  end
end
