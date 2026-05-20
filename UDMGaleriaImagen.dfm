object DMGaleriaImagen: TDMGaleriaImagen
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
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
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO SYS_GALERIA'
      '  (ID,TITULO)'
      'VALUES'
      '  (:ID,:TITULO)')
    ModifySQL.Strings = (
      'UPDATE SYS_GALERIA'
      'SET'
      '  TITULO=:TITULO '
      'WHERE'
      '  ID=:ID ')
    DeleteSQL.Strings = (
      'DELETE FROM SYS_GALERIA'
      'WHERE'
      '  ID=:old_ID ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM SYS_GALERIA'
      'WHERE'
      '  ID=:ID ')
    Left = 152
    Top = 24
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 88
  end
  object QGaleriaImagen: TFDQuery
    IndexFieldNames = 'ID_GALERIA'
    MasterSource = DSQCabecera
    MasterFields = 'ID'
    DetailFields = 'ID_GALERIA'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TLocal
    UpdateObject = FDUQGaleriaImagen
    SQL.Strings = (
      'SELECT * FROM VER_GALERIA_IMAGEN'
      'WHERE ID_GALERIA = :ID'
      'ORDER BY ORDEN')
    Left = 64
    Top = 192
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object QGaleriaImagenID: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object QGaleriaImagenID_GALERIA: TIntegerField
      FieldName = 'ID_GALERIA'
      Origin = 'ID_GALERIA'
    end
    object QGaleriaImagenCODIGO: TIntegerField
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
    end
    object QGaleriaImagenIMAGEN: TBlobField
      FieldName = 'IMAGEN'
      Origin = 'IMAGEN'
    end
    object QGaleriaImagenNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 35
    end
    object QGaleriaImagenFORMATO: TStringField
      FieldName = 'FORMATO'
      Origin = 'FORMATO'
      Size = 5
    end
    object QGaleriaImagenREPOSITORIO: TSmallintField
      FieldName = 'REPOSITORIO'
      Origin = 'REPOSITORIO'
    end
    object QGaleriaImagenRUTA: TStringField
      FieldName = 'RUTA'
      Origin = 'RUTA'
      Size = 200
    end
    object QGaleriaImagenORDEN: TIntegerField
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
    end
  end
  object FDUQGaleriaImagen: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_GALERIA_IMAGEN'
      '  (ID,ID_GALERIA,CODIGO,IMAGEN,NOMBRE,FORMATO,REPOSITORIO,RUTA)'
      'VALUES'
      
        '  (:ID,:ID_GALERIA,:CODIGO,:IMAGEN,:NOMBRE,:FORMATO,:REPOSITORIO' +
        ',:RUTA)')
    ModifySQL.Strings = (
      'UPDATE VER_GALERIA_IMAGEN'
      'SET'
      '  ID_GALERIA=:ID_GALERIA '
      '  ,CODIGO=:CODIGO '
      '  ,IMAGEN=:IMAGEN '
      '  ,NOMBRE=:NOMBRE '
      '  ,FORMATO=:FORMATO '
      '  ,REPOSITORIO=:REPOSITORIO '
      '  ,RUTA=:RUTA '
      'WHERE'
      '  ID=:ID ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_GALERIA_IMAGEN'
      'WHERE'
      '  ID=:old_ID ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_GALERIA_IMAGEN'
      'WHERE'
      '  ID=:ID ')
    Left = 176
    Top = 192
  end
  object QCabecera: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM SYS_GALERIA'
      'WHERE ID <> 0'
      'ORDER BY ID')
    Left = 64
    Top = 24
    object QCabeceraID: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 35
    end
    object QCabeceraSINC_TIPO: TStringField
      FieldName = 'SINC_TIPO'
      Origin = 'SINC_TIPO'
      Required = True
      Size = 3
    end
    object QCabeceraSINC_REFERENCIA: TStringField
      FieldName = 'SINC_REFERENCIA'
      Origin = 'SINC_REFERENCIA'
      Required = True
      Size = 15
    end
  end
  object ILGaleria: TImageList
    Left = 416
    Top = 256
  end
end
