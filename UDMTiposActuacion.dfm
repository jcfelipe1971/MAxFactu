object DMTiposActuacion: TDMTiposActuacion
  OnCreate = DataModuleCreate
  Height = 256
  Width = 384
  object QCabecera: TFDQuery
    AggregatesActive = True
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_TIPO_ACTUACION'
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
    object QCabeceraDESCRIPCION: TMemoField
      FieldName = 'DESCRIPCION'
      Origin = 'DESCRIPCION'
      BlobType = ftMemo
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
