object DMParamModelosHacienda: TDMParamModelosHacienda
  OnCreate = DataModuleCreate
  Height = 450
  Width = 570
  object QModelos: TFDQuery
    AfterPost = QModelosAfterPost
    OnNewRecord = QModelosNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUModelos
    SQL.Strings = (
      'SELECT *'
      'FROM EMP_MODELOS_HACIENDA'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL')
    Left = 64
    Top = 16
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
    object QModelosEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QModelosEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QModelosCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QModelosDELEGACION: TStringField
      FieldName = 'DELEGACION'
      Origin = 'DELEGACION'
      Required = True
      Size = 40
    end
    object QModelosADMINISTRACION: TStringField
      FieldName = 'ADMINISTRACION'
      Origin = 'ADMINISTRACION'
      Required = True
      Size = 40
    end
    object QModelosCOD_ADMINISTRACION: TIntegerField
      FieldName = 'COD_ADMINISTRACION'
      Origin = 'COD_ADMINISTRACION'
      Required = True
    end
    object QModelosDECLARANTE_NIF: TStringField
      FieldName = 'DECLARANTE_NIF'
      Origin = 'DECLARANTE_NIF'
      Required = True
      Size = 15
    end
    object QModelosDECLARANTE_NOMBRE: TStringField
      FieldName = 'DECLARANTE_NOMBRE'
      Origin = 'DECLARANTE_NOMBRE'
      Required = True
      Size = 60
    end
    object QModelosDECLARANTE_TIPO_CALLE: TStringField
      FieldName = 'DECLARANTE_TIPO_CALLE'
      Origin = 'DECLARANTE_TIPO_CALLE'
      Required = True
      Size = 15
    end
    object QModelosDECLARANTE_CALLE: TStringField
      FieldName = 'DECLARANTE_CALLE'
      Origin = 'DECLARANTE_CALLE'
      Required = True
      Size = 60
    end
    object QModelosDECLARANTE_NUMERO: TStringField
      FieldName = 'DECLARANTE_NUMERO'
      Origin = 'DECLARANTE_NUMERO'
      Required = True
      Size = 15
    end
    object QModelosDECLARANTE_ESCALERA: TStringField
      FieldName = 'DECLARANTE_ESCALERA'
      Origin = 'DECLARANTE_ESCALERA'
      Required = True
      Size = 15
    end
    object QModelosDECLARANTE_PISO: TStringField
      FieldName = 'DECLARANTE_PISO'
      Origin = 'DECLARANTE_PISO'
      Required = True
      Size = 15
    end
    object QModelosDECLARANTE_PUERTA: TStringField
      FieldName = 'DECLARANTE_PUERTA'
      Origin = 'DECLARANTE_PUERTA'
      Required = True
      Size = 15
    end
    object QModelosDECLARANTE_CODIGO_POSTAL: TStringField
      FieldName = 'DECLARANTE_CODIGO_POSTAL'
      Origin = 'DECLARANTE_CODIGO_POSTAL'
      Required = True
      Size = 15
    end
    object QModelosDECLARANTE_MUNICIPIO: TStringField
      FieldName = 'DECLARANTE_MUNICIPIO'
      Origin = 'DECLARANTE_MUNICIPIO'
      Required = True
      Size = 40
    end
    object QModelosDECLARANTE_PROVINCIA: TStringField
      FieldName = 'DECLARANTE_PROVINCIA'
      Origin = 'DECLARANTE_PROVINCIA'
      Required = True
      Size = 40
    end
    object QModelosDECLARANTE_TELEFONO: TStringField
      FieldName = 'DECLARANTE_TELEFONO'
      Origin = 'DECLARANTE_TELEFONO'
      Required = True
    end
    object QModelosDECLARANTE_ENTIDAD: TStringField
      FieldName = 'DECLARANTE_ENTIDAD'
      Origin = 'DECLARANTE_ENTIDAD'
      Required = True
      FixedChar = True
      Size = 4
    end
    object QModelosDECLARANTE_SUCURSAL: TStringField
      FieldName = 'DECLARANTE_SUCURSAL'
      Origin = 'DECLARANTE_SUCURSAL'
      Required = True
      FixedChar = True
      Size = 4
    end
    object QModelosDECLARANTE_DC: TStringField
      FieldName = 'DECLARANTE_DC'
      Origin = 'DECLARANTE_DC'
      Required = True
      FixedChar = True
      Size = 2
    end
    object QModelosDECLARANTE_CUENTA: TStringField
      FieldName = 'DECLARANTE_CUENTA'
      Origin = 'DECLARANTE_CUENTA'
      Required = True
      FixedChar = True
    end
    object QModelosM_110_EFECTIVO: TSmallintField
      FieldName = 'M_110_EFECTIVO'
      Origin = 'M_110_EFECTIVO'
      Required = True
    end
    object QModelosM_115_EFECTIVO: TSmallintField
      FieldName = 'M_115_EFECTIVO'
      Origin = 'M_115_EFECTIVO'
      Required = True
    end
    object QModelosM_300_EFECTIVO: TSmallintField
      FieldName = 'M_300_EFECTIVO'
      Origin = 'M_300_EFECTIVO'
      Required = True
    end
    object QModelosPRESENTADOR_NIF: TStringField
      FieldName = 'PRESENTADOR_NIF'
      Origin = 'PRESENTADOR_NIF'
      Required = True
      Size = 15
    end
    object QModelosPRESENTADOR_NOMBRE: TStringField
      FieldName = 'PRESENTADOR_NOMBRE'
      Origin = 'PRESENTADOR_NOMBRE'
      Required = True
      Size = 60
    end
    object QModelosPRESENTADOR_TIPO_CALLE: TStringField
      FieldName = 'PRESENTADOR_TIPO_CALLE'
      Origin = 'PRESENTADOR_TIPO_CALLE'
      Required = True
      Size = 15
    end
    object QModelosPRESENTADOR_CALLE: TStringField
      FieldName = 'PRESENTADOR_CALLE'
      Origin = 'PRESENTADOR_CALLE'
      Required = True
      Size = 60
    end
    object QModelosPRESENTADOR_NUMERO: TStringField
      FieldName = 'PRESENTADOR_NUMERO'
      Origin = 'PRESENTADOR_NUMERO'
      Required = True
      Size = 15
    end
    object QModelosPRESENTADOR_ESCALERA: TStringField
      FieldName = 'PRESENTADOR_ESCALERA'
      Origin = 'PRESENTADOR_ESCALERA'
      Required = True
      Size = 15
    end
    object QModelosPRESENTADOR_PISO: TStringField
      FieldName = 'PRESENTADOR_PISO'
      Origin = 'PRESENTADOR_PISO'
      Required = True
      Size = 15
    end
    object QModelosPRESENTADOR_PUERTA: TStringField
      FieldName = 'PRESENTADOR_PUERTA'
      Origin = 'PRESENTADOR_PUERTA'
      Required = True
      Size = 15
    end
    object QModelosPRESENTADOR_CODIGO_POSTAL: TStringField
      FieldName = 'PRESENTADOR_CODIGO_POSTAL'
      Origin = 'PRESENTADOR_CODIGO_POSTAL'
      Required = True
      Size = 15
    end
    object QModelosPRESENTADOR_MUNICIPIO: TStringField
      FieldName = 'PRESENTADOR_MUNICIPIO'
      Origin = 'PRESENTADOR_MUNICIPIO'
      Required = True
      Size = 40
    end
    object QModelosPRESENTADOR_PROVINCIA: TStringField
      FieldName = 'PRESENTADOR_PROVINCIA'
      Origin = 'PRESENTADOR_PROVINCIA'
      Required = True
      Size = 40
    end
    object QModelosPRESENTADOR_TELEFONO: TStringField
      FieldName = 'PRESENTADOR_TELEFONO'
      Origin = 'PRESENTADOR_TELEFONO'
      Required = True
    end
    object QModelosDECLARANTE_IBAN: TStringField
      FieldName = 'DECLARANTE_IBAN'
      Origin = 'DECLARANTE_IBAN'
      Required = True
      Size = 34
    end
    object QModelosDECLARANTE_BIC: TStringField
      FieldName = 'DECLARANTE_BIC'
      Origin = 'DECLARANTE_BIC'
      Required = True
      Size = 30
    end
    object QModelosM_303_EFECTIVO: TSmallintField
      FieldName = 'M_303_EFECTIVO'
      Origin = 'M_303_EFECTIVO'
      Required = True
    end
    object QModelosDEVOLUCION_MENSUAL_M303: TSmallintField
      FieldName = 'DEVOLUCION_MENSUAL_M303'
      Origin = 'DEVOLUCION_MENSUAL_M303'
      Required = True
    end
    object QModelosDEVOLUCION_MENSUAL_M349: TSmallintField
      FieldName = 'DEVOLUCION_MENSUAL_M349'
      Origin = 'DEVOLUCION_MENSUAL_M349'
      Required = True
    end
    object QModelosCERTIFICADO: TStringField
      FieldName = 'CERTIFICADO'
      Origin = 'CERTIFICADO'
      Required = True
      Size = 60
    end
    object QModelosCERTIFICADO_LROE_FICHERO: TStringField
      FieldName = 'CERTIFICADO_LROE_FICHERO'
      Origin = 'CERTIFICADO_LROE_FICHERO'
      Required = True
      Size = 256
    end
    object QModelosCERTIFICADO_LROE_CLAVE: TStringField
      FieldName = 'CERTIFICADO_LROE_CLAVE'
      Origin = 'CERTIFICADO_LROE_CLAVE'
      Required = True
      Size = 256
    end
    object QModelosDEVOLUCION_MENSUAL_M592: TSmallintField
      FieldName = 'DEVOLUCION_MENSUAL_M592'
      Origin = 'DEVOLUCION_MENSUAL_M592'
      Required = True
    end
    object QModelosUTILIZA_SII: TSmallintField
      FieldName = 'UTILIZA_SII'
      Origin = 'UTILIZA_SII'
      Required = True
    end
    object QModelosUTILIZA_TICKETBAI: TSmallintField
      FieldName = 'UTILIZA_TICKETBAI'
      Origin = 'UTILIZA_TICKETBAI'
      Required = True
    end
    object QModelosUTILIZA_VERIFACTU: TSmallintField
      FieldName = 'UTILIZA_VERIFACTU'
      Origin = 'UTILIZA_VERIFACTU'
      Required = True
    end
    object QModelosVERIFACTU_MODO_PRUEBAS: TSmallintField
      FieldName = 'VERIFACTU_MODO_PRUEBAS'
      Origin = 'VERIFACTU_MODO_PRUEBAS'
      Required = True
    end
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 344
    Top = 75
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 344
    Top = 11
  end
  object FDUModelos: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO EMP_MODELOS_HACIENDA'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,DELEGACION,ADMINISTRACION,COD_ADMINISTRACION,DEC' +
        'LARANTE_NIF,DECLARANTE_NOMBRE,DECLARANTE_TIPO_CALLE,DECLARANTE_C' +
        'ALLE,DECLARANTE_NUMERO,'
      
        'DECLARANTE_ESCALERA,DECLARANTE_PISO,DECLARANTE_PUERTA,DECLARANTE' +
        '_CODIGO_POSTAL,DECLARANTE_MUNICIPIO,DECLARANTE_PROVINCIA,DECLARA' +
        'NTE_TELEFONO,DECLARANTE_ENTIDAD,DECLARANTE_SUCURSAL,DECLARANTE_D' +
        'C,'
      
        'DECLARANTE_CUENTA,M_110_EFECTIVO,M_115_EFECTIVO,M_300_EFECTIVO,P' +
        'RESENTADOR_NIF,PRESENTADOR_NOMBRE,PRESENTADOR_TIPO_CALLE,PRESENT' +
        'ADOR_CALLE,PRESENTADOR_NUMERO,PRESENTADOR_ESCALERA,'
      
        'PRESENTADOR_PISO,PRESENTADOR_PUERTA,PRESENTADOR_CODIGO_POSTAL,PR' +
        'ESENTADOR_MUNICIPIO,PRESENTADOR_PROVINCIA,PRESENTADOR_TELEFONO,D' +
        'ECLARANTE_IBAN,DECLARANTE_BIC,M_303_EFECTIVO,DEVOLUCION_MENSUAL_' +
        'M303,'
      
        'DEVOLUCION_MENSUAL_M349,CERTIFICADO,CERTIFICADO_LROE_FICHERO,CER' +
        'TIFICADO_LROE_CLAVE,DEVOLUCION_MENSUAL_M592,UTILIZA_SII,UTILIZA_' +
        'TICKETBAI,UTILIZA_VERIFACTU,VERIFACTU_MODO_PRUEBAS)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:DELEGACION,:ADMINISTRACION,:COD_ADMINISTRACIO' +
        'N,:DECLARANTE_NIF,:DECLARANTE_NOMBRE,:DECLARANTE_TIPO_CALLE,:DEC' +
        'LARANTE_CALLE,:DECLARANTE_NUMERO,'
      
        ':DECLARANTE_ESCALERA,:DECLARANTE_PISO,:DECLARANTE_PUERTA,:DECLAR' +
        'ANTE_CODIGO_POSTAL,:DECLARANTE_MUNICIPIO,:DECLARANTE_PROVINCIA,:' +
        'DECLARANTE_TELEFONO,:DECLARANTE_ENTIDAD,:DECLARANTE_SUCURSAL,:DE' +
        'CLARANTE_DC,'
      
        ':DECLARANTE_CUENTA,:M_110_EFECTIVO,:M_115_EFECTIVO,:M_300_EFECTI' +
        'VO,:PRESENTADOR_NIF,:PRESENTADOR_NOMBRE,:PRESENTADOR_TIPO_CALLE,' +
        ':PRESENTADOR_CALLE,:PRESENTADOR_NUMERO,:PRESENTADOR_ESCALERA,'
      
        ':PRESENTADOR_PISO,:PRESENTADOR_PUERTA,:PRESENTADOR_CODIGO_POSTAL' +
        ',:PRESENTADOR_MUNICIPIO,:PRESENTADOR_PROVINCIA,:PRESENTADOR_TELE' +
        'FONO,:DECLARANTE_IBAN,:DECLARANTE_BIC,:M_303_EFECTIVO,:DEVOLUCIO' +
        'N_MENSUAL_M303,'
      
        ':DEVOLUCION_MENSUAL_M349,:CERTIFICADO,:CERTIFICADO_LROE_FICHERO,' +
        ':CERTIFICADO_LROE_CLAVE,:DEVOLUCION_MENSUAL_M592,:UTILIZA_SII,:U' +
        'TILIZA_TICKETBAI,:UTILIZA_VERIFACTU,:VERIFACTU_MODO_PRUEBAS)')
    ModifySQL.Strings = (
      'UPDATE EMP_MODELOS_HACIENDA'
      'SET'
      '  DELEGACION=:DELEGACION '
      '  ,ADMINISTRACION=:ADMINISTRACION '
      '  ,COD_ADMINISTRACION=:COD_ADMINISTRACION '
      '  ,DECLARANTE_NIF=:DECLARANTE_NIF '
      '  ,DECLARANTE_NOMBRE=:DECLARANTE_NOMBRE '
      '  ,DECLARANTE_TIPO_CALLE=:DECLARANTE_TIPO_CALLE '
      '  ,DECLARANTE_CALLE=:DECLARANTE_CALLE '
      '  ,DECLARANTE_NUMERO=:DECLARANTE_NUMERO '
      '  ,DECLARANTE_ESCALERA=:DECLARANTE_ESCALERA '
      '  ,DECLARANTE_PISO=:DECLARANTE_PISO '
      '  ,DECLARANTE_PUERTA=:DECLARANTE_PUERTA '
      '  ,DECLARANTE_CODIGO_POSTAL=:DECLARANTE_CODIGO_POSTAL '
      '  ,DECLARANTE_MUNICIPIO=:DECLARANTE_MUNICIPIO '
      '  ,DECLARANTE_PROVINCIA=:DECLARANTE_PROVINCIA '
      '  ,DECLARANTE_TELEFONO=:DECLARANTE_TELEFONO '
      '  ,DECLARANTE_ENTIDAD=:DECLARANTE_ENTIDAD '
      '  ,DECLARANTE_SUCURSAL=:DECLARANTE_SUCURSAL '
      '  ,DECLARANTE_DC=:DECLARANTE_DC '
      '  ,DECLARANTE_CUENTA=:DECLARANTE_CUENTA '
      '  ,M_110_EFECTIVO=:M_110_EFECTIVO '
      '  ,M_115_EFECTIVO=:M_115_EFECTIVO '
      '  ,M_300_EFECTIVO=:M_300_EFECTIVO '
      '  ,PRESENTADOR_NIF=:PRESENTADOR_NIF '
      '  ,PRESENTADOR_NOMBRE=:PRESENTADOR_NOMBRE '
      '  ,PRESENTADOR_TIPO_CALLE=:PRESENTADOR_TIPO_CALLE '
      '  ,PRESENTADOR_CALLE=:PRESENTADOR_CALLE '
      '  ,PRESENTADOR_NUMERO=:PRESENTADOR_NUMERO '
      '  ,PRESENTADOR_ESCALERA=:PRESENTADOR_ESCALERA '
      '  ,PRESENTADOR_PISO=:PRESENTADOR_PISO '
      '  ,PRESENTADOR_PUERTA=:PRESENTADOR_PUERTA '
      '  ,PRESENTADOR_CODIGO_POSTAL=:PRESENTADOR_CODIGO_POSTAL '
      '  ,PRESENTADOR_MUNICIPIO=:PRESENTADOR_MUNICIPIO '
      '  ,PRESENTADOR_PROVINCIA=:PRESENTADOR_PROVINCIA '
      '  ,PRESENTADOR_TELEFONO=:PRESENTADOR_TELEFONO '
      '  ,DECLARANTE_IBAN=:DECLARANTE_IBAN '
      '  ,DECLARANTE_BIC=:DECLARANTE_BIC '
      '  ,M_303_EFECTIVO=:M_303_EFECTIVO '
      '  ,DEVOLUCION_MENSUAL_M303=:DEVOLUCION_MENSUAL_M303 '
      '  ,DEVOLUCION_MENSUAL_M349=:DEVOLUCION_MENSUAL_M349 '
      '  ,CERTIFICADO=:CERTIFICADO '
      '  ,CERTIFICADO_LROE_FICHERO=:CERTIFICADO_LROE_FICHERO '
      '  ,CERTIFICADO_LROE_CLAVE=:CERTIFICADO_LROE_CLAVE '
      '  ,DEVOLUCION_MENSUAL_M592=:DEVOLUCION_MENSUAL_M592 '
      '  ,UTILIZA_SII=:UTILIZA_SII '
      '  ,UTILIZA_TICKETBAI=:UTILIZA_TICKETBAI '
      '  ,UTILIZA_VERIFACTU=:UTILIZA_VERIFACTU '
      '  ,VERIFACTU_MODO_PRUEBAS=:VERIFACTU_MODO_PRUEBAS '
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL ')
    DeleteSQL.Strings = (
      'DELETE FROM EMP_MODELOS_HACIENDA'
      'WHERE'
      '  EMPRESA=:old_EMPRESA AND '
      '  EJERCICIO=:old_EJERCICIO AND '
      '  CANAL=:old_CANAL ')
    FetchRowSQL.Strings = (
      'SELECT *'
      'FROM EMP_MODELOS_HACIENDA'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL')
    Left = 144
    Top = 16
  end
end
