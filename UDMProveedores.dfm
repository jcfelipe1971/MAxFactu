object DMProveedores: TDMProveedores
  OnCreate = DataModuleCreate
  Height = 342
  Width = 459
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
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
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
      'SELECT * FROM VER_PROVEEDORES_CUENTAS')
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
    object QCabeceraPROVEEDOR: TIntegerField
      DisplayLabel = 'Proveedor'
      FieldName = 'PROVEEDOR'
      Origin = 'PROVEEDOR'
    end
    object QCabeceraTERCERO: TIntegerField
      DisplayLabel = 'Tercero'
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      OnChange = QCabeceraTERCEROChange
    end
    object QCabeceraDESCUENTO: TCurrencyField
      DisplayLabel = 'Desc.'
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
    end
    object QCabeceraFORMA_PAGO: TStringField
      DisplayLabel = 'Forma Pago'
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
      DisplayLabel = 'Titulo'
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
    object QCabeceraTIPO: TSmallintField
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Origin = 'TIPO'
    end
    object QCabeceraPORTES: TSmallintField
      DisplayLabel = 'Portes'
      FieldName = 'PORTES'
      Origin = 'PORTES'
    end
    object QCabeceraNOMBRE_R_SOCIAL: TStringField
      DisplayLabel = 'Nombre R. Social'
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
    end
    object QCabeceraMONEDA: TStringField
      DisplayLabel = 'Moneda'
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object QCabeceraUSAR_ANTICIPOS: TSmallintField
      DisplayLabel = 'Usar Ant.'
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
    object QCabeceraISO9000: TSmallintField
      DisplayLabel = 'ISO 9000'
      FieldName = 'ISO9000'
      Origin = 'ISO9000'
    end
    object QCabeceraFECHA_ISO9000: TSQLTimeStampField
      DisplayLabel = 'Fecha ISO9000'
      FieldName = 'FECHA_ISO9000'
      Origin = 'FECHA_ISO9000'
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
    object QCabeceraFACTURAR_SERIE: TSmallintField
      DisplayLabel = 'Fact. Serie'
      FieldName = 'FACTURAR_SERIE'
      Origin = 'FACTURAR_SERIE'
    end
    object QCabeceraSERIE_A_FACTURAR: TStringField
      DisplayLabel = 'Serie a Fact.'
      FieldName = 'SERIE_A_FACTURAR'
      Origin = 'SERIE_A_FACTURAR'
      Size = 10
    end
    object QCabeceraFACTURAR_ALMACEN: TSmallintField
      DisplayLabel = 'Fact. Alm.'
      FieldName = 'FACTURAR_ALMACEN'
      Origin = 'FACTURAR_ALMACEN'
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
    object QCabeceraDIAS_ENTREGA: TIntegerField
      DisplayLabel = 'Dias Entrega'
      FieldName = 'DIAS_ENTREGA'
      Origin = 'DIAS_ENTREGA'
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
    object QCabeceraTRANSPORTISTA: TIntegerField
      DisplayLabel = 'Transportista'
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object QCabeceraTRANSPORTISTA_RAPIDO: TIntegerField
      DisplayLabel = 'Transp. Rapido'
      FieldName = 'TRANSPORTISTA_RAPIDO'
      Origin = 'TRANSPORTISTA_RAPIDO'
    end
    object QCabeceraDIAS_TRANSPORTE: TIntegerField
      DisplayLabel = 'Dias Transp.'
      FieldName = 'DIAS_TRANSPORTE'
      Origin = 'DIAS_TRANSPORTE'
    end
    object QCabeceraDIAS_TRANSPORTE_RAPIDO: TIntegerField
      DisplayLabel = 'Dias Transp. Rap.'
      FieldName = 'DIAS_TRANSPORTE_RAPIDO'
      Origin = 'DIAS_TRANSPORTE_RAPIDO'
    end
    object QCabeceraDIAS_CONFIRM_TRANSPORTE: TIntegerField
      DisplayLabel = 'Dias Conf. Transp.'
      FieldName = 'DIAS_CONFIRM_TRANSPORTE'
      Origin = 'DIAS_CONFIRM_TRANSPORTE'
    end
    object QCabeceraTIPO_PORTES: TSmallintField
      DisplayLabel = 'Tipo Portes'
      FieldName = 'TIPO_PORTES'
      Origin = 'TIPO_PORTES'
    end
    object QCabeceraPOR_PORTES: TFloatField
      DisplayLabel = '% Portes'
      FieldName = 'POR_PORTES'
      Origin = 'POR_PORTES'
    end
    object QCabeceraI_PORTES: TFloatField
      DisplayLabel = 'Imp. Portes'
      FieldName = 'I_PORTES'
      Origin = 'I_PORTES'
    end
    object QCabeceraDISTINGUE_REFERENCIA: TSmallintField
      DisplayLabel = 'Distingue Ref.'
      FieldName = 'DISTINGUE_REFERENCIA'
      Origin = 'DISTINGUE_REFERENCIA'
    end
    object QCabeceraBLOQUEO: TSmallintField
      DisplayLabel = 'Bloqueo'
      FieldName = 'BLOQUEO'
      Origin = 'BLOQUEO'
    end
    object QCabeceraMOTIVO_BLOQUEO: TStringField
      DisplayLabel = 'Motivo Bloq.'
      FieldName = 'MOTIVO_BLOQUEO'
      Origin = 'MOTIVO_BLOQUEO'
      Size = 40
    end
    object QCabeceraCODIGO_INCOTERM: TStringField
      DisplayLabel = 'Cod. INCOTERM'
      FieldName = 'CODIGO_INCOTERM'
      Origin = 'CODIGO_INCOTERM'
      Size = 3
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
    object QCabeceraPEDIDO_VALORADO: TSmallintField
      DisplayLabel = 'Valorar Ped.'
      FieldName = 'PEDIDO_VALORADO'
      Origin = 'PEDIDO_VALORADO'
    end
    object QCabeceraALBARAN_VALORADO: TSmallintField
      DisplayLabel = 'Valorar Alb.'
      FieldName = 'ALBARAN_VALORADO'
      Origin = 'ALBARAN_VALORADO'
    end
    object QCabeceraGRUPO_CUENTAS: TIntegerField
      DisplayLabel = 'Grupo Cuentas'
      FieldName = 'GRUPO_CUENTAS'
      Origin = 'GRUPO_CUENTAS'
    end
    object QCabeceraNIF: TStringField
      DisplayLabel = 'Imp. Min. Porte'
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object QCabeceraIMPORTE_MINIMO_PORTE: TFloatField
      DisplayLabel = 'Imp. Min. Porte'
      FieldName = 'IMPORTE_MINIMO_PORTE'
      Origin = 'IMPORTE_MINIMO_PORTE'
    end
    object QCabeceraID_PROVEEDOR: TIntegerField
      DisplayLabel = 'Id Prov.'
      FieldName = 'ID_PROVEEDOR'
      Origin = 'ID_PROVEEDOR'
    end
    object QCabeceraFECHA_ALTA: TSQLTimeStampField
      DisplayLabel = 'Fec. Alta'
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
    end
    object QCabeceraCUENTA_GASTOS: TStringField
      FieldName = 'CUENTA_GASTOS'
      Origin = 'CUENTA_GASTOS'
      Size = 15
    end
    object QCabeceraALFA_1: TStringField
      FieldName = 'ALFA_1'
      Origin = 'ALFA_1'
      Size = 40
    end
    object QCabeceraALFA_2: TStringField
      FieldName = 'ALFA_2'
      Origin = 'ALFA_2'
      Size = 40
    end
    object QCabeceraALFA_3: TStringField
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
    object QCabeceraPROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QCabeceraFACTORING: TSmallintField
      FieldName = 'FACTORING'
      Origin = 'FACTORING'
    end
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 56
    Top = 97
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
  object QTerceros: TFDQuery
    IndexFieldNames = 'TERCERO'
    MasterSource = DSQCabecera
    MasterFields = 'TERCERO'
    DetailFields = 'TERCERO'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VER_TERCEROS_EDICION'
      '  WHERE TERCERO = :TERCERO')
    Left = 168
    Top = 144
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = -1
      end>
    object QTercerosTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QTercerosNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QTercerosNOMBRE_R_SOCIAL: TStringField
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
    end
    object QTercerosTIPO_RAZON: TStringField
      FieldName = 'TIPO_RAZON'
      Origin = 'TIPO_RAZON'
      Size = 4
    end
    object QTercerosNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object QTercerosDIR_CLASE: TSmallintField
      FieldName = 'DIR_CLASE'
      Origin = 'DIR_CLASE'
    end
    object QTercerosDIR_TIPO: TStringField
      FieldName = 'DIR_TIPO'
      Origin = 'DIR_TIPO'
      FixedChar = True
      Size = 3
    end
    object QTercerosDIR_NOMBRE: TStringField
      FieldName = 'DIR_NOMBRE'
      Origin = 'DIR_NOMBRE'
      Size = 40
    end
    object QTercerosDIR_NOMBRE_2: TStringField
      FieldName = 'DIR_NOMBRE_2'
      Origin = 'DIR_NOMBRE_2'
      Size = 40
    end
    object QTercerosDIR_NOMBRE_3: TStringField
      FieldName = 'DIR_NOMBRE_3'
      Origin = 'DIR_NOMBRE_3'
      Size = 40
    end
    object QTercerosDIR_NUMERO: TStringField
      FieldName = 'DIR_NUMERO'
      Origin = 'DIR_NUMERO'
      Size = 15
    end
    object QTercerosDIR_BLOQUE_ESCALERA: TStringField
      FieldName = 'DIR_BLOQUE_ESCALERA'
      Origin = 'DIR_BLOQUE_ESCALERA'
      Size = 4
    end
    object QTercerosDIR_PISO: TStringField
      FieldName = 'DIR_PISO'
      Origin = 'DIR_PISO'
      Size = 2
    end
    object QTercerosDIR_PUERTA: TStringField
      FieldName = 'DIR_PUERTA'
      Origin = 'DIR_PUERTA'
      Size = 6
    end
    object QTercerosDIR_LOCALIDAD: TStringField
      FieldName = 'DIR_LOCALIDAD'
      Origin = 'DIR_LOCALIDAD'
      FixedChar = True
      Size = 8
    end
    object QTercerosCOLONIA: TStringField
      FieldName = 'COLONIA'
      Origin = 'COLONIA'
      Size = 40
    end
    object QTercerosDIR_DEFECTO: TSmallintField
      FieldName = 'DIR_DEFECTO'
      Origin = 'DIR_DEFECTO'
    end
    object QTercerosFECHA_ALTA: TSQLTimeStampField
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
    end
    object QTercerosNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QTercerosTELEFONO01: TStringField
      FieldName = 'TELEFONO01'
      Origin = 'TELEFONO01'
    end
    object QTercerosTELEFONO02: TStringField
      FieldName = 'TELEFONO02'
      Origin = 'TELEFONO02'
    end
    object QTercerosTELEFAX: TStringField
      FieldName = 'TELEFAX'
      Origin = 'TELEFAX'
    end
    object QTercerosEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 100
    end
    object QTercerosWEB: TStringField
      FieldName = 'WEB'
      Origin = 'WEB'
      Size = 60
    end
    object QTercerosIMAGEN: TIntegerField
      FieldName = 'IMAGEN'
      Origin = 'IMAGEN'
    end
    object QTercerosCLIENTE_POTENCIAL: TSmallintField
      FieldName = 'CLIENTE_POTENCIAL'
      Origin = 'CLIENTE_POTENCIAL'
    end
    object QTercerosCODIGO_EDI: TStringField
      FieldName = 'CODIGO_EDI'
      Origin = 'CODIGO_EDI'
      Size = 25
    end
    object QTercerosREGISTRO_MERCANTIL: TStringField
      FieldName = 'REGISTRO_MERCANTIL'
      Origin = 'REGISTRO_MERCANTIL'
      Size = 100
    end
    object QTercerosTIT_LOCALIDAD: TStringField
      FieldName = 'TIT_LOCALIDAD'
      Origin = 'TIT_LOCALIDAD'
      Size = 40
    end
    object QTercerosCODIGO_POSTAL: TStringField
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
    end
    object QTercerosID_LOCAL: TIntegerField
      FieldName = 'ID_LOCAL'
      Origin = 'ID_LOCAL'
    end
    object QTercerosFECHA_NACIMIENTO: TSQLTimeStampField
      FieldName = 'FECHA_NACIMIENTO'
      Origin = 'FECHA_NACIMIENTO'
    end
    object QTercerosCARNET_APLICADOR: TStringField
      FieldName = 'CARNET_APLICADOR'
      Origin = 'CARNET_APLICADOR'
    end
    object QTercerosFECHA_VALIDEZ_CARNET_APLICADOR: TSQLTimeStampField
      FieldName = 'FECHA_VALIDEZ_CARNET_APLICADOR'
      Origin = 'FECHA_VALIDEZ_CARNET_APLICADOR'
    end
    object QTercerosLATITUD: TFloatField
      FieldName = 'LATITUD'
      Origin = 'LATITUD'
    end
    object QTercerosLONGITUD: TFloatField
      FieldName = 'LONGITUD'
      Origin = 'LONGITUD'
    end
    object QTercerosPAIS_TERCERO: TStringField
      FieldName = 'PAIS_TERCERO'
      Origin = 'PAIS_TERCERO'
      FixedChar = True
      Size = 3
    end
    object QTercerosTIPO_DOC_IDENT: TStringField
      FieldName = 'TIPO_DOC_IDENT'
      Origin = 'TIPO_DOC_IDENT'
      Size = 3
    end
    object QTercerosPAIS_DIRECCION: TStringField
      FieldName = 'PAIS_DIRECCION'
      Origin = 'PAIS_DIRECCION'
      FixedChar = True
      Size = 3
    end
    object QTercerosPROVINCIA_DIRECCION: TStringField
      FieldName = 'PROVINCIA_DIRECCION'
      Origin = 'PROVINCIA_DIRECCION'
      FixedChar = True
      Size = 2
    end
    object QTercerosREGION_DIRECCION: TStringField
      FieldName = 'REGION_DIRECCION'
      Origin = 'REGION_DIRECCION'
      Size = 15
    end
    object QTercerosPOBLACION_DIRECCION: TStringField
      FieldName = 'POBLACION_DIRECCION'
      Origin = 'POBLACION_DIRECCION'
      Size = 15
    end
    object QTercerosDIRECCION: TSmallintField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
    end
    object QTercerosDIR_TRANSPORTISTA: TIntegerField
      FieldName = 'DIR_TRANSPORTISTA'
      Origin = 'DIR_TRANSPORTISTA'
    end
    object QTercerosDIRECCION_LITERAL: TMemoField
      FieldName = 'DIRECCION_LITERAL'
      Origin = 'DIRECCION_LITERAL'
      BlobType = ftMemo
    end
    object QTercerosDIRECCION_CODIGO_POSTAL: TStringField
      FieldName = 'DIRECCION_CODIGO_POSTAL'
      Origin = 'DIRECCION_CODIGO_POSTAL'
      Size = 10
    end
    object QTercerosTITULO_REGION: TStringField
      FieldName = 'TITULO_REGION'
      Origin = 'TITULO_REGION'
      Size = 40
    end
    object QTercerosTITULO_PROVINCIA: TStringField
      FieldName = 'TITULO_PROVINCIA'
      Origin = 'TITULO_PROVINCIA'
      Size = 40
    end
    object QTercerosTITULO_POBLACION: TStringField
      FieldName = 'TITULO_POBLACION'
      Origin = 'TITULO_POBLACION'
      Size = 40
    end
    object QTercerosTITULO_CODIGO_POSTAL: TStringField
      FieldName = 'TITULO_CODIGO_POSTAL'
      Origin = 'TITULO_CODIGO_POSTAL'
      Size = 40
    end
    object QTercerosTITULO_PROVINCIA_LOC: TStringField
      FieldName = 'TITULO_PROVINCIA_LOC'
      Origin = 'TITULO_PROVINCIA_LOC'
      Size = 40
    end
    object QTercerosCOMO_NOS_CONOCIERON: TIntegerField
      FieldName = 'COMO_NOS_CONOCIERON'
      Origin = 'COMO_NOS_CONOCIERON'
    end
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_PROVEEDORES_CUENTAS'
      
        '  (NOTAS,FECHA_ISO9000,SERIE_A_FACTURAR,CODIGO_POSTAL,POR_PORTES' +
        ',I_PORTES,FECHA_BAJA,IMPORTE_MINIMO_PORTE,FECHA_ALTA,PROVEEDOR,T' +
        'ERCERO,DESCUENTO,DESCUENTO_PP,POR_FINANCIACION,DIAS_ENTREGA,TRAN' +
        'SPORTISTA,TRANSPORTISTA_RAPIDO,DIAS_TRANSPORTE,DIAS_TRANSPORTE_R' +
        'APIDO,DIAS_CONFIRM_TRANSPORTE,BANCO_PAGOS,GRUPO_CUENTAS,ID_PROVE' +
        'EDOR,EMPRESA,EJERCICIO,CANAL,DIA_PAGO_1,DIA_PAGO_2,MODO_IVA,TITU' +
        'LO,TIPO_IRPF,TIPO,PORTES,NOMBRE_R_SOCIAL,USAR_ANTICIPOS,EVAL_FEB' +
        ',EVAL_FEB_SI,ISO9000,FINANCIACION,FACTURAR_SERIE,FACTURAR_ALMACE' +
        'N,INTRA,INTRA_TRANS,PAIS_C2,TIT_LOCALIDAD,TIPO_PORTES,DISTINGUE_' +
        'REFERENCIA,BLOQUEO,MOTIVO_BLOQUEO,BAJA,MOTIVO_BAJA,TIPO_NCF,RECC' +
        ',PEDIDO_VALORADO,ALBARAN_VALORADO,NIF,DIA_PAGO_3,FORMA_PAGO,CUEN' +
        'TA,PAIS,MONEDA,CUENTA_DTOPP,CUENTA_IRPF,CODIGO_INCOTERM,IDIOMA,C' +
        'UENTA_GASTOS,ALFA_1,ALFA_2,ALFA_3,ALFA_4,ALFA_5,ALFA_6,ALFA_7,AL' +
        'FA_8, PROYECTO, FACTORING)'
      'VALUES'
      
        '  (:NOTAS,:FECHA_ISO9000,:SERIE_A_FACTURAR,:CODIGO_POSTAL,:POR_P' +
        'ORTES,:I_PORTES,:FECHA_BAJA,:IMPORTE_MINIMO_PORTE,:FECHA_ALTA,:P' +
        'ROVEEDOR,:TERCERO,:DESCUENTO,:DESCUENTO_PP,:POR_FINANCIACION,:DI' +
        'AS_ENTREGA,:TRANSPORTISTA,:TRANSPORTISTA_RAPIDO,:DIAS_TRANSPORTE' +
        ',:DIAS_TRANSPORTE_RAPIDO,:DIAS_CONFIRM_TRANSPORTE,:BANCO_PAGOS,:' +
        'GRUPO_CUENTAS,:ID_PROVEEDOR,:EMPRESA,:EJERCICIO,:CANAL,:DIA_PAGO' +
        '_1,:DIA_PAGO_2,:MODO_IVA,:TITULO,:TIPO_IRPF,:TIPO,:PORTES,:NOMBR' +
        'E_R_SOCIAL,:USAR_ANTICIPOS,:EVAL_FEB,:EVAL_FEB_SI,:ISO9000,:FINA' +
        'NCIACION,:FACTURAR_SERIE,:FACTURAR_ALMACEN,:INTRA,:INTRA_TRANS,:' +
        'PAIS_C2,:TIT_LOCALIDAD,:TIPO_PORTES,:DISTINGUE_REFERENCIA,:BLOQU' +
        'EO,:MOTIVO_BLOQUEO,:BAJA,:MOTIVO_BAJA,:TIPO_NCF,:RECC,:PEDIDO_VA' +
        'LORADO,:ALBARAN_VALORADO,:NIF,:DIA_PAGO_3,:FORMA_PAGO,:CUENTA,:P' +
        'AIS,:MONEDA,:CUENTA_DTOPP,:CUENTA_IRPF,:CODIGO_INCOTERM,:IDIOMA,' +
        ':CUENTA_GASTOS,:ALFA_1,:ALFA_2,:ALFA_3,:ALFA_4,:ALFA_5,:ALFA_6,:' +
        'ALFA_7,:ALFA_8, :PROYECTO, :FACTORING)')
    ModifySQL.Strings = (
      'UPDATE VER_PROVEEDORES_CUENTAS'
      'SET'
      '  NOTAS=:NOTAS '
      '  ,FECHA_ISO9000=:FECHA_ISO9000 '
      '  ,SERIE_A_FACTURAR=:SERIE_A_FACTURAR '
      '  ,CODIGO_POSTAL=:CODIGO_POSTAL '
      '  ,POR_PORTES=:POR_PORTES '
      '  ,I_PORTES=:I_PORTES '
      '  ,FECHA_BAJA=:FECHA_BAJA '
      '  ,IMPORTE_MINIMO_PORTE=:IMPORTE_MINIMO_PORTE '
      '  ,FECHA_ALTA=:FECHA_ALTA '
      '  ,TERCERO=:TERCERO '
      '  ,DESCUENTO=:DESCUENTO '
      '  ,DESCUENTO_PP=:DESCUENTO_PP '
      '  ,POR_FINANCIACION=:POR_FINANCIACION '
      '  ,DIAS_ENTREGA=:DIAS_ENTREGA '
      '  ,TRANSPORTISTA=:TRANSPORTISTA '
      '  ,TRANSPORTISTA_RAPIDO=:TRANSPORTISTA_RAPIDO '
      '  ,DIAS_TRANSPORTE=:DIAS_TRANSPORTE '
      '  ,DIAS_TRANSPORTE_RAPIDO=:DIAS_TRANSPORTE_RAPIDO '
      '  ,DIAS_CONFIRM_TRANSPORTE=:DIAS_CONFIRM_TRANSPORTE '
      '  ,BANCO_PAGOS=:BANCO_PAGOS '
      '  ,GRUPO_CUENTAS=:GRUPO_CUENTAS '
      '  ,ID_PROVEEDOR=:ID_PROVEEDOR '
      '  ,DIA_PAGO_1=:DIA_PAGO_1 '
      '  ,DIA_PAGO_2=:DIA_PAGO_2 '
      '  ,MODO_IVA=:MODO_IVA '
      '  ,TITULO=:TITULO '
      '  ,TIPO_IRPF=:TIPO_IRPF '
      '  ,TIPO=:TIPO '
      '  ,PORTES=:PORTES '
      '  ,NOMBRE_R_SOCIAL=:NOMBRE_R_SOCIAL '
      '  ,USAR_ANTICIPOS=:USAR_ANTICIPOS '
      '  ,EVAL_FEB=:EVAL_FEB '
      '  ,EVAL_FEB_SI=:EVAL_FEB_SI '
      '  ,ISO9000=:ISO9000 '
      '  ,FINANCIACION=:FINANCIACION '
      '  ,FACTURAR_SERIE=:FACTURAR_SERIE '
      '  ,FACTURAR_ALMACEN=:FACTURAR_ALMACEN '
      '  ,INTRA=:INTRA '
      '  ,INTRA_TRANS=:INTRA_TRANS '
      '  ,PAIS_C2=:PAIS_C2 '
      '  ,TIT_LOCALIDAD=:TIT_LOCALIDAD '
      '  ,TIPO_PORTES=:TIPO_PORTES '
      '  ,DISTINGUE_REFERENCIA=:DISTINGUE_REFERENCIA '
      '  ,BLOQUEO=:BLOQUEO '
      '  ,MOTIVO_BLOQUEO=:MOTIVO_BLOQUEO '
      '  ,BAJA=:BAJA '
      '  ,MOTIVO_BAJA=:MOTIVO_BAJA '
      '  ,TIPO_NCF=:TIPO_NCF '
      '  ,RECC=:RECC '
      '  ,PEDIDO_VALORADO=:PEDIDO_VALORADO '
      '  ,ALBARAN_VALORADO=:ALBARAN_VALORADO '
      '  ,NIF=:NIF '
      '  ,DIA_PAGO_3=:DIA_PAGO_3 '
      '  ,FORMA_PAGO=:FORMA_PAGO '
      '  ,CUENTA=:CUENTA '
      '  ,PAIS=:PAIS '
      '  ,MONEDA=:MONEDA '
      '  ,CUENTA_DTOPP=:CUENTA_DTOPP '
      '  ,CUENTA_IRPF=:CUENTA_IRPF '
      '  ,CODIGO_INCOTERM=:CODIGO_INCOTERM '
      '  ,IDIOMA=:IDIOMA '
      '  ,CUENTA_GASTOS=:CUENTA_GASTOS'
      '  ,ALFA_1=:ALFA_1  '
      '  ,ALFA_2=:ALFA_2'
      '  ,ALFA_3=:ALFA_3  '
      '  ,ALFA_4=:ALFA_4  '
      '  ,ALFA_5=:ALFA_5  '
      '  ,ALFA_6=:ALFA_6  '
      '  ,ALFA_7=:ALFA_7  '
      '  ,ALFA_8=:ALFA_8  '
      '  ,PROYECTO=:PROYECTO'
      '  , FACTORING=:FACTORING'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  PROVEEDOR=:PROVEEDOR ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_PROVEEDORES_CUENTAS'
      'WHERE'
      '  EMPRESA=:old_EMPRESA AND '
      '  EJERCICIO=:old_EJERCICIO AND '
      '  CANAL=:old_CANAL AND '
      '  PROVEEDOR=:old_PROVEEDOR ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_PROVEEDORES_CUENTAS'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  PROVEEDOR=:PROVEEDOR ')
    Left = 152
    Top = 32
  end
end
