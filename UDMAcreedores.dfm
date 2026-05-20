object DMAcreedores: TDMAcreedores
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object DSQCabecera: TDataSource
    Left = 56
    Top = 97
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 390
    Top = 83
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 390
    Top = 19
  end
  object QFormaPago: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'SELECT FORMA, TITULO FROM VER_FORMAS_PAGO_EMP'
      'WHERE'
      'EMPRESA=1 AND'
      'EJERCICIO=2024 AND'
      'CANAL=1 '
      'ORDER BY FORMA')
    Left = 48
    Top = 190
  end
  object QModoIVA: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'SELECT MODO, TITULO FROM SYS_MODO_IVA'
      'ORDER BY MODO')
    Left = 48
    Top = 272
  end
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforeEdit = QCabeceraBeforeEdit
    BeforePost = QCabeceraBeforePost
    BeforeDelete = QCabeceraBeforeDelete
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_ACREEDORES_CUENTAS')
    Left = 56
    Top = 35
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
    object QCabeceraACREEDOR: TIntegerField
      DisplayLabel = 'Acreedor'
      FieldName = 'ACREEDOR'
      Origin = 'ACREEDOR'
    end
    object QCabeceraTIPO: TSmallintField
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Origin = 'TIPO'
    end
    object QCabeceraTERCERO: TIntegerField
      DisplayLabel = 'Tercero'
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QCabeceraFORMA_PAGO: TStringField
      DisplayLabel = 'F. Pago'
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object QCabeceraDIA_PAGO_1: TSmallintField
      DisplayLabel = 'Dia Pago 1'
      FieldName = 'DIA_PAGO_1'
      Origin = 'DIA_PAGO_1'
    end
    object QCabeceraDIA_PAGO_2: TSmallintField
      DisplayLabel = 'Dia Pago 2'
      FieldName = 'DIA_PAGO_2'
      Origin = 'DIA_PAGO_2'
    end
    object QCabeceraDIA_PAGO_3: TSmallintField
      DisplayLabel = 'Dia Pago 3'
      FieldName = 'DIA_PAGO_3'
      Origin = 'DIA_PAGO_3'
    end
    object QCabeceraDESCUENTO_PP: TCurrencyField
      DisplayLabel = 'Dto. P.P.'
      FieldName = 'DESCUENTO_PP'
      Origin = 'DESCUENTO_PP'
    end
    object QCabeceraNOTAS: TMemoField
      DisplayLabel = 'Notas'
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QCabeceraMODO_IVA: TSmallintField
      DisplayLabel = 'Modo IVA'
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
    end
    object QCabeceraCUENTA: TStringField
      DisplayLabel = 'Cuenta'
      FieldName = 'CUENTA'
      Origin = 'CUENTA'
      Size = 15
    end
    object QCabeceraTITULO: TStringField
      DisplayLabel = 'Descripcion'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QCabeceraTIPO_IRPF: TSmallintField
      DisplayLabel = 'Tipo IRPF'
      FieldName = 'TIPO_IRPF'
      Origin = 'TIPO_IRPF'
    end
    object QCabeceraPAIS: TStringField
      DisplayLabel = 'Pais'
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
    end
    object QCabeceraNOMBRE_R_SOCIAL: TStringField
      DisplayLabel = 'Nombre R. Social'
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
    end
    object QCabeceraUSAR_ANTICIPOS: TSmallintField
      DisplayLabel = 'Usar Antic.'
      FieldName = 'USAR_ANTICIPOS'
      Origin = 'USAR_ANTICIPOS'
    end
    object QCabeceraEVAL_FEB: TSmallintField
      DisplayLabel = 'Eval. Feb.'
      FieldName = 'EVAL_FEB'
      Origin = 'EVAL_FEB'
    end
    object QCabeceraEVAL_FEB_SI: TSmallintField
      DisplayLabel = 'Eval. Feb. Si'
      FieldName = 'EVAL_FEB_SI'
      Origin = 'EVAL_FEB_SI'
    end
    object QCabeceraMONEDA: TStringField
      DisplayLabel = 'Moneda'
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object QCabeceraCUENTA_GASTOS: TStringField
      DisplayLabel = 'Cta. Gastos'
      FieldName = 'CUENTA_GASTOS'
      Origin = 'CUENTA_GASTOS'
      Size = 15
    end
    object QCabeceraFINANCIACION: TSmallintField
      DisplayLabel = 'Financ.'
      FieldName = 'FINANCIACION'
      Origin = 'FINANCIACION'
    end
    object QCabeceraPOR_FINANCIACION: TCurrencyField
      DisplayLabel = '% Financ.'
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object QCabeceraTIT_LOCALIDAD: TStringField
      DisplayLabel = 'Descripcion'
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
    object QCabeceraCUENTA_DTOPP: TStringField
      DisplayLabel = 'Cta. Dto. P.P.'
      FieldName = 'CUENTA_DTOPP'
      Origin = 'CUENTA_DTOPP'
      Size = 15
    end
    object QCabeceraCUENTA_IRPF: TStringField
      DisplayLabel = 'Cuenta IRPF'
      FieldName = 'CUENTA_IRPF'
      Origin = 'CUENTA_IRPF'
      Size = 15
    end
    object QCabeceraTRANSPORTE_RAPIDO_KRI: TSmallintField
      DisplayLabel = 'Transp. Rapido'
      FieldName = 'TRANSPORTE_RAPIDO_KRI'
      Origin = 'TRANSPORTE_RAPIDO_KRI'
    end
    object QCabeceraGENERA_TALONES: TSmallintField
      DisplayLabel = 'Genera Talones'
      FieldName = 'GENERA_TALONES'
      Origin = 'GENERA_TALONES'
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
    object QCabeceraTIPO_NCF: TSmallintField
      DisplayLabel = 'Tipo NCF'
      FieldName = 'TIPO_NCF'
      Origin = 'TIPO_NCF'
    end
    object QCabeceraIDIOMA: TStringField
      DisplayLabel = 'Idioma'
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
    object QCabeceraRECC: TSmallintField
      DisplayLabel = 'Reg. Esp. Critero de Caja'
      FieldName = 'RECC'
      Origin = 'RECC'
    end
    object QCabeceraBANCO_PAGOS: TIntegerField
      DisplayLabel = 'Banco Pagos'
      FieldName = 'BANCO_PAGOS'
      Origin = 'BANCO_PAGOS'
    end
    object QCabeceraINTRA: TSmallintField
      DisplayLabel = 'Intra.'
      FieldName = 'INTRA'
      Origin = 'INTRA'
    end
    object QCabeceraINTRA_TRANS: TSmallintField
      DisplayLabel = 'Intra. Trans.'
      FieldName = 'INTRA_TRANS'
      Origin = 'INTRA_TRANS'
    end
    object QCabeceraPAIS_C2: TStringField
      DisplayLabel = 'Pais C2'
      FieldName = 'PAIS_C2'
      Origin = 'PAIS_C2'
      FixedChar = True
      Size = 2
    end
    object QCabeceraTRANSPORTISTA_CREA_RUTA: TSmallintField
      DisplayLabel = 'Crea ruta'
      FieldName = 'TRANSPORTISTA_CREA_RUTA'
      Origin = 'TRANSPORTISTA_CREA_RUTA'
    end
    object QCabeceraBLOQUEO: TSmallintField
      DisplayLabel = 'Bloqueo'
      FieldName = 'BLOQUEO'
      Origin = 'BLOQUEO'
    end
    object QCabeceraMOTIVO_BLOQUEO: TStringField
      DisplayLabel = 'Motivo Bloqueo'
      FieldName = 'MOTIVO_BLOQUEO'
      Origin = 'MOTIVO_BLOQUEO'
      Size = 40
    end
    object QCabeceraGENERA_ENVIO: TSmallintField
      DisplayLabel = 'Gen. Env'#237'o Aut.'
      FieldName = 'GENERA_ENVIO'
      Origin = 'GENERA_ENVIO'
    end
    object QCabeceraNIF: TStringField
      DisplayLabel = 'Id Acr.'
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object QCabeceraID_ACREEDOR: TIntegerField
      DisplayLabel = 'Id Acr.'
      FieldName = 'ID_ACREEDOR'
      Origin = 'ID_ACREEDOR'
    end
    object QCabeceraFECHA_ALTA: TSQLTimeStampField
      DisplayLabel = 'Fec. Alta'
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
    end
    object QCabeceraALFA_1: TStringField
      DisplayLabel = 'Alfa 1'
      FieldName = 'ALFA_1'
      Origin = 'ALFA_1'
      Size = 40
    end
    object QCabeceraALFA_2: TStringField
      DisplayLabel = 'Alfa 2'
      FieldName = 'ALFA_2'
      Origin = 'ALFA_2'
      Size = 40
    end
    object QCabeceraALFA_3: TStringField
      DisplayLabel = 'Alfa 3'
      FieldName = 'ALFA_3'
      Origin = 'ALFA_3'
      Size = 40
    end
    object QCabeceraALFA_4: TStringField
      FieldName = 'ALFA_4'
      Origin = 'ALFA_4'
      Size = 40
    end
    object QCabeceraALFA_5: TStringField
      FieldName = 'ALFA_5'
      Origin = 'ALFA_5'
      Size = 40
    end
    object QCabeceraALFA_6: TStringField
      FieldName = 'ALFA_6'
      Origin = 'ALFA_6'
      Size = 40
    end
    object QCabeceraALFA_7: TStringField
      FieldName = 'ALFA_7'
      Origin = 'ALFA_7'
      Size = 40
    end
    object QCabeceraALFA_8: TStringField
      FieldName = 'ALFA_8'
      Origin = 'ALFA_8'
      Size = 40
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
    object QCabeceraTituloModoIVA: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloModoIVA'
      Calculated = True
    end
    object QCabeceraTituloFormaPago: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloFormaPago'
      Calculated = True
    end
    object QCabeceraPROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_ACREEDORES_CUENTAS'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,ACREEDOR,TIPO,TERCERO,FORMA_PAGO,DIA_PAGO_1,DIA_' +
        'PAGO_2,DIA_PAGO_3,DESCUENTO_PP,'
      
        'NOTAS,MODO_IVA,CUENTA,TITULO,TIPO_IRPF,PAIS,NOMBRE_R_SOCIAL,USAR' +
        '_ANTICIPOS,EVAL_FEB,EVAL_FEB_SI,'
      
        'MONEDA,CUENTA_GASTOS,FINANCIACION,POR_FINANCIACION,TIT_LOCALIDAD' +
        ',CODIGO_POSTAL,CUENTA_DTOPP,CUENTA_IRPF,TRANSPORTE_RAPIDO_KRI,GE' +
        'NERA_TALONES,'
      
        'BAJA,FECHA_BAJA,MOTIVO_BAJA,TIPO_NCF,IDIOMA,RECC,BANCO_PAGOS,INT' +
        'RA,INTRA_TRANS,PAIS_C2,'
      
        'TRANSPORTISTA_CREA_RUTA,BLOQUEO,MOTIVO_BLOQUEO,GENERA_ENVIO,NIF,' +
        'ID_ACREEDOR,FECHA_ALTA,ALFA_1,ALFA_2,ALFA_3,'
      
        'ALFA_4,ALFA_5,ALFA_6,ALFA_7,ALFA_8,TITULO_REGION,TITULO_PROVINCI' +
        'A,TITULO_POBLACION,TITULO_CODIGO_POSTAL,PROYECTO)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:ACREEDOR,:TIPO,:TERCERO,:FORMA_PAGO,:DIA_PAGO' +
        '_1,:DIA_PAGO_2,:DIA_PAGO_3,:DESCUENTO_PP,'
      
        ':NOTAS,:MODO_IVA,:CUENTA,:TITULO,:TIPO_IRPF,:PAIS,:NOMBRE_R_SOCI' +
        'AL,:USAR_ANTICIPOS,:EVAL_FEB,:EVAL_FEB_SI,'
      
        ':MONEDA,:CUENTA_GASTOS,:FINANCIACION,:POR_FINANCIACION,:TIT_LOCA' +
        'LIDAD,:CODIGO_POSTAL,:CUENTA_DTOPP,:CUENTA_IRPF,:TRANSPORTE_RAPI' +
        'DO_KRI,:GENERA_TALONES,'
      
        ':BAJA,:FECHA_BAJA,:MOTIVO_BAJA,:TIPO_NCF,:IDIOMA,:RECC,:BANCO_PA' +
        'GOS,:INTRA,:INTRA_TRANS,:PAIS_C2,'
      
        ':TRANSPORTISTA_CREA_RUTA,:BLOQUEO,:MOTIVO_BLOQUEO,:GENERA_ENVIO,' +
        ':NIF,:ID_ACREEDOR,:FECHA_ALTA,:ALFA_1,:ALFA_2,:ALFA_3,'
      
        ':ALFA_4,:ALFA_5,:ALFA_6,:ALFA_7,:ALFA_8,:TITULO_REGION,:TITULO_P' +
        'ROVINCIA,:TITULO_POBLACION,:TITULO_CODIGO_POSTAL,:PROYECTO)')
    ModifySQL.Strings = (
      'UPDATE VER_ACREEDORES_CUENTAS'
      'SET'
      '  TIPO=:TIPO '
      '  ,TERCERO=:TERCERO '
      '  ,FORMA_PAGO=:FORMA_PAGO '
      '  ,DIA_PAGO_1=:DIA_PAGO_1 '
      '  ,DIA_PAGO_2=:DIA_PAGO_2 '
      '  ,DIA_PAGO_3=:DIA_PAGO_3 '
      '  ,DESCUENTO_PP=:DESCUENTO_PP '
      '  ,NOTAS=:NOTAS '
      '  ,MODO_IVA=:MODO_IVA '
      '  ,CUENTA=:CUENTA '
      '  ,TITULO=:TITULO '
      '  ,TIPO_IRPF=:TIPO_IRPF '
      '  ,PAIS=:PAIS '
      '  ,NOMBRE_R_SOCIAL=:NOMBRE_R_SOCIAL '
      '  ,USAR_ANTICIPOS=:USAR_ANTICIPOS '
      '  ,EVAL_FEB=:EVAL_FEB '
      '  ,EVAL_FEB_SI=:EVAL_FEB_SI '
      '  ,MONEDA=:MONEDA '
      '  ,CUENTA_GASTOS=:CUENTA_GASTOS '
      '  ,FINANCIACION=:FINANCIACION '
      '  ,POR_FINANCIACION=:POR_FINANCIACION '
      '  ,TIT_LOCALIDAD=:TIT_LOCALIDAD '
      '  ,CODIGO_POSTAL=:CODIGO_POSTAL '
      '  ,CUENTA_DTOPP=:CUENTA_DTOPP '
      '  ,CUENTA_IRPF=:CUENTA_IRPF '
      '  ,TRANSPORTE_RAPIDO_KRI=:TRANSPORTE_RAPIDO_KRI '
      '  ,GENERA_TALONES=:GENERA_TALONES '
      '  ,BAJA=:BAJA '
      '  ,FECHA_BAJA=:FECHA_BAJA '
      '  ,MOTIVO_BAJA=:MOTIVO_BAJA '
      '  ,TIPO_NCF=:TIPO_NCF '
      '  ,IDIOMA=:IDIOMA '
      '  ,RECC=:RECC '
      '  ,BANCO_PAGOS=:BANCO_PAGOS '
      '  ,INTRA=:INTRA '
      '  ,INTRA_TRANS=:INTRA_TRANS '
      '  ,PAIS_C2=:PAIS_C2 '
      '  ,TRANSPORTISTA_CREA_RUTA=:TRANSPORTISTA_CREA_RUTA '
      '  ,BLOQUEO=:BLOQUEO '
      '  ,MOTIVO_BLOQUEO=:MOTIVO_BLOQUEO '
      '  ,GENERA_ENVIO=:GENERA_ENVIO '
      '  ,NIF=:NIF '
      '  ,ID_ACREEDOR=:ID_ACREEDOR '
      '  ,FECHA_ALTA=:FECHA_ALTA '
      '  ,ALFA_1=:ALFA_1 '
      '  ,ALFA_2=:ALFA_2 '
      '  ,ALFA_3=:ALFA_3 '
      '  ,ALFA_4=:ALFA_4 '
      '  ,ALFA_5=:ALFA_5 '
      '  ,ALFA_6=:ALFA_6 '
      '  ,ALFA_7=:ALFA_7 '
      '  ,ALFA_8=:ALFA_8 '
      '  ,TITULO_REGION=:TITULO_REGION '
      '  ,TITULO_PROVINCIA=:TITULO_PROVINCIA '
      '  ,TITULO_POBLACION=:TITULO_POBLACION '
      '  ,TITULO_CODIGO_POSTAL=:TITULO_CODIGO_POSTAL '
      '  ,PROYECTO=:PROYECTO '
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  ACREEDOR=:ACREEDOR ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_ACREEDORES_CUENTAS'
      'WHERE'
      '  EMPRESA=:old_EMPRESA AND '
      '  EJERCICIO=:old_EJERCICIO AND '
      '  CANAL=:old_CANAL AND '
      '  ACREEDOR=:old_ACREEDOR ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_ACREEDORES_CUENTAS'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL '
      'ORDER BY ACREEDOR')
    Left = 152
    Top = 32
  end
end
