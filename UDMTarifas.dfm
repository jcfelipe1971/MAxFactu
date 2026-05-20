object DMTarifas: TDMTarifas
  OnCreate = DataModuleCreate
  Height = 361
  Width = 329
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforeDelete = QCabeceraBeforeDelete
    AfterScroll = QCabeceraAfterScroll
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM ART_TARIFAS_C'
      'where(EMPRESA=:EMPRESA) order by tarifa')
    Left = 48
    Top = 40
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object QCabeceraEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraTARIFA: TStringField
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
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
    object QCabeceraMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Required = True
      Size = 3
    end
    object QCabeceraACTIVA: TSmallintField
      FieldName = 'ACTIVA'
      Origin = 'ACTIVA'
      Required = True
    end
    object QCabeceraIVA_INCLUIDO: TSmallintField
      FieldName = 'IVA_INCLUIDO'
      Origin = 'IVA_INCLUIDO'
      Required = True
    end
    object QCabeceraBIENES_USADOS_KRI: TSmallintField
      FieldName = 'BIENES_USADOS_KRI'
      Origin = 'BIENES_USADOS_KRI'
      Required = True
    end
    object QCabeceraULT_MODIFICACION: TSQLTimeStampField
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
      Required = True
    end
    object QCabeceraTituloMoneda: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloMoneda'
      Calculated = True
    end
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 262
    Top = 91
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 262
    Top = 27
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 48
    Top = 120
  end
  object QDetalle: TFDQuery
    AfterPost = QDetalleAfterPost
    OnNewRecord = QDetalleNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUDetalle
    SQL.Strings = (
      'SELECT * FROM VER_ART_TARIFAS_D'
      'WHERE EMPRESA=:EMPRESA AND TARIFA=:TARIFA'
      'order by UNID_MINIMAS')
    Left = 48
    Top = 224
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TARIFA'
        DataType = ftString
        ParamType = ptInput
        Size = 3
        Value = Null
      end>
    object QDetalleEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QDetalleTARIFA: TStringField
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object QDetalleLINEA: TIntegerField
      FieldName = 'LINEA'
      Origin = 'LINEA'
    end
    object QDetalleCALCULO: TSmallintField
      FieldName = 'CALCULO'
      Origin = 'CALCULO'
    end
    object QDetalleTIT_CALCULO: TStringField
      FieldName = 'TIT_CALCULO'
      Origin = 'TIT_CALCULO'
      Size = 60
    end
    object QDetalleUNID_MINIMAS: TFloatField
      FieldName = 'UNID_MINIMAS'
      Origin = 'UNID_MINIMAS'
    end
    object QDetalleUNID_MAXIMAS: TFloatField
      FieldName = 'UNID_MAXIMAS'
      Origin = 'UNID_MAXIMAS'
    end
  end
  object QMonedas: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT MONEDA,TITULO FROM SYS_MONEDAS'
      '')
    Left = 48
    Top = 280
    object QMonedasMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object QMonedasTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 40
    end
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO ART_TARIFAS_C'
      '  (EMPRESA,TITULO,ACTIVA,TARIFA,MONEDA,IVA_INCLUIDO)'
      'VALUES'
      '  (:EMPRESA,:TITULO,:ACTIVA,:TARIFA,:MONEDA,:IVA_INCLUIDO)')
    ModifySQL.Strings = (
      'UPDATE ART_TARIFAS_C'
      'SET'
      '  TITULO=:TITULO '
      '  ,ACTIVA=:ACTIVA '
      '  ,MONEDA=:MONEDA '
      '  ,IVA_INCLUIDO=:IVA_INCLUIDO '
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  TARIFA=:TARIFA ')
    DeleteSQL.Strings = (
      'DELETE FROM ART_TARIFAS_C'
      'WHERE'
      '  EMPRESA=:old_EMPRESA AND '
      '  TARIFA=:old_TARIFA ')
    FetchRowSQL.Strings = (
      'SELECT * FROM ART_TARIFAS_C'
      'where(empresa=:empresa) order by tarifa')
    Left = 128
    Top = 40
  end
  object FDUDetalle: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_ART_TARIFAS_D'
      
        '  (EMPRESA,TARIFA,LINEA,CALCULO,TIT_CALCULO,UNID_MINIMAS,UNID_MA' +
        'XIMAS)'
      'VALUES'
      
        '  (:EMPRESA,:TARIFA,:LINEA,:CALCULO,:TIT_CALCULO,:UNID_MINIMAS,:' +
        'UNID_MAXIMAS)')
    ModifySQL.Strings = (
      'UPDATE VER_ART_TARIFAS_D'
      'SET'
      '  CALCULO=:CALCULO '
      '  ,TIT_CALCULO=:TIT_CALCULO '
      '  ,UNID_MINIMAS=:UNID_MINIMAS '
      '  ,UNID_MAXIMAS=:UNID_MAXIMAS '
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  TARIFA=:TARIFA AND '
      '  LINEA=:LINEA ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_ART_TARIFAS_D'
      'WHERE'
      '  EMPRESA=:old_EMPRESA AND '
      '  TARIFA=:old_TARIFA AND '
      '  LINEA=:old_LINEA ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_ART_TARIFAS_D'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  TARIFA=:TARIFA AND '
      '  LINEA=:LINEA ')
    Left = 128
    Top = 240
  end
end
