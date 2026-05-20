object DMAgentes: TDMAgentes
  OnCreate = DataModuleCreate
  Height = 438
  Width = 557
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 56
    Top = 97
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 294
    Top = 107
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 294
    Top = 43
  end
  object QCabecera: TFDQuery
    BeforeEdit = QCabeceraBeforeEdit
    BeforePost = QCabeceraBeforePost
    AfterPost = QCabeceraAfterPost
    BeforeDelete = QCabeceraBeforeDelete
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_AGENTES_CUENTAS')
    Left = 56
    Top = 43
    object QCabeceraEMPRESA: TSmallintField
      DisplayLabel = 'Empresa'
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QCabeceraEJERCICIO: TSmallintField
      DisplayLabel = 'Ejercicio'
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QCabeceraCANAL: TSmallintField
      DisplayLabel = 'Canal'
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QCabeceraAGENTE: TIntegerField
      DisplayLabel = 'Agente'
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
    end
    object QCabeceraP_COMISION: TCurrencyField
      DisplayLabel = '% Comisi'#243'n'
      FieldName = 'P_COMISION'
      Origin = 'P_COMISION'
    end
    object QCabeceraTERCERO: TIntegerField
      DisplayLabel = 'Tercero'
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QCabeceraNOTAS: TMemoField
      DisplayLabel = 'Notas'
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QCabeceraCUENTA: TStringField
      DisplayLabel = 'Cuenta'
      FieldName = 'CUENTA'
      Origin = 'CUENTA'
      Size = 15
    end
    object QCabeceraCUENTA_PAGO: TStringField
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'CUENTA_PAGO'
      Origin = 'CUENTA_PAGO'
      Size = 15
    end
    object QCabeceraCUENTA_PGC: TIntegerField
      FieldName = 'CUENTA_PGC'
      Origin = 'CUENTA_PGC'
    end
    object QCabeceraTITULO: TStringField
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QCabeceraTIT_LOCALIDAD: TStringField
      DisplayLabel = 'Localidad'
      FieldName = 'TIT_LOCALIDAD'
      Origin = 'TIT_LOCALIDAD'
      Size = 40
    end
    object QCabeceraCODIGO_POSTAL: TStringField
      DisplayLabel = 'Cod. Postal'
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
    end
    object QCabeceraBAJA: TSmallintField
      DisplayLabel = 'Baja'
      FieldName = 'BAJA'
      Origin = 'BAJA'
    end
    object QCabeceraFECHA_BAJA: TSQLTimeStampField
      DisplayLabel = 'Fecha Baja'
      FieldName = 'FECHA_BAJA'
      Origin = 'FECHA_BAJA'
    end
    object QCabeceraMOTIVO_BAJA: TStringField
      DisplayLabel = 'Motivo Baja'
      FieldName = 'MOTIVO_BAJA'
      Origin = 'MOTIVO_BAJA'
      Size = 60
    end
    object QCabeceraWEB_LOGIN: TStringField
      FieldName = 'WEB_LOGIN'
      Origin = 'WEB_LOGIN'
      Size = 8
    end
    object QCabeceraWEB_PASS: TStringField
      FieldName = 'WEB_PASS'
      Origin = 'WEB_PASS'
    end
    object QCabeceraENTRADA_WEB: TSmallintField
      FieldName = 'ENTRADA_WEB'
      Origin = 'ENTRADA_WEB'
    end
    object QCabeceraENVIAR_COPIA_OFC: TSmallintField
      DisplayLabel = 'Recibir copia Oferta'
      FieldName = 'ENVIAR_COPIA_OFC'
      Origin = 'ENVIAR_COPIA_OFC'
    end
    object QCabeceraENVIAR_COPIA_PEC: TSmallintField
      DisplayLabel = 'Recibir copia Pedido'
      FieldName = 'ENVIAR_COPIA_PEC'
      Origin = 'ENVIAR_COPIA_PEC'
    end
    object QCabeceraENVIAR_COPIA_ALB: TSmallintField
      DisplayLabel = 'Recibir copia Albaran'
      FieldName = 'ENVIAR_COPIA_ALB'
      Origin = 'ENVIAR_COPIA_ALB'
    end
    object QCabeceraENVIAR_COPIA_FAC: TSmallintField
      DisplayLabel = 'Enviar Copia Fac.'
      FieldName = 'ENVIAR_COPIA_FAC'
      Origin = 'ENVIAR_COPIA_FAC'
    end
    object QCabeceraFECHA_ALTA: TSQLTimeStampField
      DisplayLabel = 'Fec. Alta'
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
    end
    object QCabeceraCODIGO_NTV: TStringField
      DisplayLabel = 'Codigo NTV'
      FieldName = 'CODIGO_NTV'
      Origin = 'CODIGO_NTV'
    end
    object QCabeceraTITULO_REGION: TStringField
      FieldName = 'TITULO_REGION'
      Origin = 'TITULO_REGION'
      Size = 40
    end
    object QCabeceraTITULO_PROVINCIA: TStringField
      FieldName = 'TITULO_PROVINCIA'
      Origin = 'TITULO_PROVINCIA'
      Size = 40
    end
    object QCabeceraTITULO_POBLACION: TStringField
      FieldName = 'TITULO_POBLACION'
      Origin = 'TITULO_POBLACION'
      Size = 40
    end
    object QCabeceraTITULO_CODIGO_POSTAL: TStringField
      FieldName = 'TITULO_CODIGO_POSTAL'
      Origin = 'TITULO_CODIGO_POSTAL'
      Size = 40
    end
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_AGENTES_CUENTAS'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,AGENTE,P_COMISION,TERCERO,NOTAS,CUENTA,CUENTA_PA' +
        'GO,CUENTA_PGC,TITULO,'
      
        'TIT_LOCALIDAD,CODIGO_POSTAL,BAJA,FECHA_BAJA,MOTIVO_BAJA,WEB_LOGI' +
        'N,WEB_PASS,ENTRADA_WEB,ENVIAR_COPIA_OFC,ENVIAR_COPIA_ALB,'
      
        'ENVIAR_COPIA_PEC,ENVIAR_COPIA_FAC,FECHA_ALTA,CODIGO_NTV,TITULO_R' +
        'EGION,TITULO_PROVINCIA,TITULO_POBLACION,TITULO_CODIGO_POSTAL)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:AGENTE,:P_COMISION,:TERCERO,:NOTAS,:CUENTA,:C' +
        'UENTA_PAGO,:CUENTA_PGC,:TITULO,'
      
        ':TIT_LOCALIDAD,:CODIGO_POSTAL,:BAJA,:FECHA_BAJA,:MOTIVO_BAJA,:WE' +
        'B_LOGIN,:WEB_PASS,:ENTRADA_WEB,:ENVIAR_COPIA_OFC,:ENVIAR_COPIA_A' +
        'LB,'
      
        ':ENVIAR_COPIA_PEC,:ENVIAR_COPIA_FAC,:FECHA_ALTA,:CODIGO_NTV,:TIT' +
        'ULO_REGION,:TITULO_PROVINCIA,:TITULO_POBLACION,:TITULO_CODIGO_PO' +
        'STAL)')
    ModifySQL.Strings = (
      'UPDATE VER_AGENTES_CUENTAS'
      'SET'
      '  P_COMISION=:P_COMISION '
      '  ,TERCERO=:TERCERO '
      '  ,NOTAS=:NOTAS '
      '  ,CUENTA=:CUENTA '
      '  ,CUENTA_PAGO=:CUENTA_PAGO '
      '  ,CUENTA_PGC=:CUENTA_PGC '
      '  ,TITULO=:TITULO '
      '  ,TIT_LOCALIDAD=:TIT_LOCALIDAD '
      '  ,CODIGO_POSTAL=:CODIGO_POSTAL '
      '  ,BAJA=:BAJA '
      '  ,FECHA_BAJA=:FECHA_BAJA '
      '  ,MOTIVO_BAJA=:MOTIVO_BAJA '
      '  ,WEB_LOGIN=:WEB_LOGIN '
      '  ,WEB_PASS=:WEB_PASS '
      '  ,ENTRADA_WEB=:ENTRADA_WEB '
      '  ,ENVIAR_COPIA_OFC=:ENVIAR_COPIA_OFC '
      '  ,ENVIAR_COPIA_ALB=:ENVIAR_COPIA_ALB '
      '  ,ENVIAR_COPIA_PEC=:ENVIAR_COPIA_PEC '
      '  ,ENVIAR_COPIA_FAC=:ENVIAR_COPIA_FAC '
      '  ,FECHA_ALTA=:FECHA_ALTA '
      '  ,CODIGO_NTV=:CODIGO_NTV '
      '  ,TITULO_REGION=:TITULO_REGION '
      '  ,TITULO_PROVINCIA=:TITULO_PROVINCIA '
      '  ,TITULO_POBLACION=:TITULO_POBLACION '
      '  ,TITULO_CODIGO_POSTAL=:TITULO_CODIGO_POSTAL '
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  AGENTE=:AGENTE ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_AGENTES_CUENTAS'
      'WHERE'
      '  EMPRESA=:old_EMPRESA AND '
      '  EJERCICIO=:old_EJERCICIO AND '
      '  CANAL=:old_CANAL AND '
      '  AGENTE=:old_AGENTE ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_AGENTES_CUENTAS'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  AGENTE=:AGENTE ')
    Left = 144
    Top = 16
  end
end
