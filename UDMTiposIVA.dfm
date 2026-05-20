object DMTiposIVA: TDMTiposIVA
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 365
  Width = 470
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
  object QTipoRegimen: TFDQuery
    IndexFieldNames = 'TIPO'
    AggregatesActive = True
    MasterSource = DSQCabecera
    MasterFields = 'REGIMEN'
    DetailFields = 'TIPO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_TIPO_REGIMEN'
      '')
    Left = 64
    Top = 160
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 80
  end
  object QTipoRegimenMostrar: TFDQuery
    AggregatesActive = True
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_TIPO_REGIMEN'
      '')
    Left = 184
    Top = 200
  end
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    AggregatesActive = True
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'select * from SYS_TIPO_IVA')
    Left = 64
    Top = 24
    object QCabeceraPAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      FixedChar = True
      Size = 3
    end
    object QCabeceraTIPO: TSmallintField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 15
    end
    object QCabeceraP_IVA: TCurrencyField
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
      Required = True
    end
    object QCabeceraP_RECARGO: TCurrencyField
      FieldName = 'P_RECARGO'
      Origin = 'P_RECARGO'
      Required = True
    end
    object QCabeceraACTIVO: TSmallintField
      FieldName = 'ACTIVO'
      Origin = 'ACTIVO'
      Required = True
    end
    object QCabeceraDEFECTO: TSmallintField
      FieldName = 'DEFECTO'
      Origin = 'DEFECTO'
      Required = True
    end
    object QCabeceraREGIMEN: TSmallintField
      FieldName = 'REGIMEN'
      Origin = 'REGIMEN'
      Required = True
    end
    object QCabeceraTIPO_IVA_KRI: TSmallintField
      FieldName = 'TIPO_IVA_KRI'
      Origin = 'TIPO_IVA_KRI'
    end
  end
end
