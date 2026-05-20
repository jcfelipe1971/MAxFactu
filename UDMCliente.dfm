object DMCliente: TDMCliente
  OnCreate = DataModuleCreate
  Height = 464
  Width = 498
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
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_CLIENTES_CUENTAS')
    Left = 64
    Top = 19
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
    object QCabeceraCLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object QCabeceraTERCERO: TIntegerField
      DisplayLabel = 'Tercero'
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      OnChange = QCabeceraTERCEROChange
    end
    object QCabeceraTARIFA: TStringField
      DisplayLabel = 'Tarifa'
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object QCabeceraFORMA_PAGO: TStringField
      DisplayLabel = 'F. Pago'
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object QCabeceraRIESGO_EMP: TFloatField
      DisplayLabel = 'Riesgo Emp.'
      FieldName = 'RIESGO_EMP'
      Origin = 'RIESGO_EMP'
    end
    object QCabeceraRIESGO_CYC: TFloatField
      DisplayLabel = 'Riesgo Cred. y Caucion'
      FieldName = 'RIESGO_CYC'
      Origin = 'RIESGO_CYC'
    end
    object QCabeceraRIESGO_FACTOR: TFloatField
      DisplayLabel = 'Riesgo Factor'
      FieldName = 'RIESGO_FACTOR'
      Origin = 'RIESGO_FACTOR'
    end
    object QCabeceraRIESGO_AUT: TFloatField
      DisplayLabel = 'Riesgo Autorizado'
      FieldName = 'RIESGO_AUT'
      Origin = 'RIESGO_AUT'
    end
    object QCabeceraRIESGO_ACT: TFloatField
      DisplayLabel = 'Riesgo Actual'
      FieldName = 'RIESGO_ACT'
      Origin = 'RIESGO_ACT'
    end
    object QCabeceraMODO_IVA: TSmallintField
      DisplayLabel = 'Modo IVA'
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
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
    object QCabeceraDESCUENTO_CIAL: TCurrencyField
      DisplayLabel = 'Dto. Cial.'
      FieldName = 'DESCUENTO_CIAL'
      Origin = 'DESCUENTO_CIAL'
    end
    object QCabeceraAGENTE: TIntegerField
      DisplayLabel = 'Agente'
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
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
    object QCabeceraTITULO: TStringField
      DisplayLabel = 'Descripcion'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QCabeceraPERFIL: TStringField
      DisplayLabel = 'Perfil'
      FieldName = 'PERFIL'
      Origin = 'PERFIL'
      Size = 4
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
      OnChange = QCabeceraTIPOChange
    end
    object QCabeceraPORTES: TSmallintField
      DisplayLabel = 'Portes'
      FieldName = 'PORTES'
      Origin = 'PORTES'
    end
    object QCabeceraNOMBRE_COMERCIAL: TStringField
      DisplayLabel = 'Nomb. Comercial'
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QCabeceraUSAR_ANTICIPOS: TSmallintField
      DisplayLabel = 'Usar Antic.'
      FieldName = 'USAR_ANTICIPOS'
      Origin = 'USAR_ANTICIPOS'
    end
    object QCabeceraSU_PROVEEDOR: TStringField
      DisplayLabel = 'Su Prov.'
      FieldName = 'SU_PROVEEDOR'
      Origin = 'SU_PROVEEDOR'
      Size = 40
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
    object QCabeceraFINANCIACION: TSmallintField
      DisplayLabel = 'Financ.'
      FieldName = 'FINANCIACION'
      Origin = 'FINANCIACION'
    end
    object QCabeceraFACTURAR_AGENTE: TSmallintField
      DisplayLabel = 'Fact. Agente'
      FieldName = 'FACTURAR_AGENTE'
      Origin = 'FACTURAR_AGENTE'
    end
    object QCabeceraFACTURAR_TRANSPORTISTA: TSmallintField
      DisplayLabel = 'Fact. Transp.'
      FieldName = 'FACTURAR_TRANSPORTISTA'
      Origin = 'FACTURAR_TRANSPORTISTA'
    end
    object QCabeceraFACTURAR_REFERENCIA: TSmallintField
      DisplayLabel = 'Fact. Ref.'
      FieldName = 'FACTURAR_REFERENCIA'
      Origin = 'FACTURAR_REFERENCIA'
    end
    object QCabeceraFACTURAR_DIRECCION: TSmallintField
      DisplayLabel = 'Fact. Dir.'
      FieldName = 'FACTURAR_DIRECCION'
      Origin = 'FACTURAR_DIRECCION'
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
    object QCabeceraALBARANAR_SERIE: TSmallintField
      DisplayLabel = 'Albaranar Serie'
      FieldName = 'ALBARANAR_SERIE'
      Origin = 'ALBARANAR_SERIE'
    end
    object QCabeceraSERIE_A_ALBARANAR: TStringField
      DisplayLabel = 'Serie a Albaranar'
      FieldName = 'SERIE_A_ALBARANAR'
      Origin = 'SERIE_A_ALBARANAR'
      Size = 10
    end
    object QCabeceraFACTURAR_ALMACEN: TSmallintField
      DisplayLabel = 'Fact. Alm.'
      FieldName = 'FACTURAR_ALMACEN'
      Origin = 'FACTURAR_ALMACEN'
    end
    object QCabeceraTRANSPORTISTA: TIntegerField
      DisplayLabel = 'Transportista'
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object QCabeceraFACTURA_DIRECCION_ADMTVA: TSmallintField
      DisplayLabel = 'Fact. Dir. Admtiva.'
      FieldName = 'FACTURA_DIRECCION_ADMTVA'
      Origin = 'FACTURA_DIRECCION_ADMTVA'
    end
    object QCabeceraALBARAN_DIRECCION_ENVIO: TSmallintField
      DisplayLabel = 'Alb. Direccion de Envio'
      FieldName = 'ALBARAN_DIRECCION_ENVIO'
      Origin = 'ALBARAN_DIRECCION_ENVIO'
    end
    object QCabeceraPOR_FINANCIACION: TCurrencyField
      DisplayLabel = '% Financ.'
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object QCabeceraNO_ALB_FAC: TSmallintField
      DisplayLabel = 'No Alb. Fac.'
      FieldName = 'NO_ALB_FAC'
      Origin = 'NO_ALB_FAC'
    end
    object QCabeceraNO_VENTA_RIESGO: TSmallintField
      DisplayLabel = 'No venta bajo riesgo'
      FieldName = 'NO_VENTA_RIESGO'
      Origin = 'NO_VENTA_RIESGO'
    end
    object QCabeceraSU_REFERENCIA: TStringField
      DisplayLabel = 'Su Referencia'
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object QCabeceraRIESGO_FAC: TFloatField
      DisplayLabel = 'Riesgo Fac.'
      FieldName = 'RIESGO_FAC'
      Origin = 'RIESGO_FAC'
    end
    object QCabeceraRIESGO_ALB: TFloatField
      DisplayLabel = 'Riesgo Alb.'
      FieldName = 'RIESGO_ALB'
      Origin = 'RIESGO_ALB'
    end
    object QCabeceraRIESGO_CAR: TFloatField
      DisplayLabel = 'Riesgo Cartera'
      FieldName = 'RIESGO_CAR'
      Origin = 'RIESGO_CAR'
    end
    object QCabeceraRIESGO_REM: TFloatField
      DisplayLabel = 'Riesgo Rem.'
      FieldName = 'RIESGO_REM'
      Origin = 'RIESGO_REM'
    end
    object QCabeceraMOROSO: TSmallintField
      DisplayLabel = 'Moroso'
      FieldName = 'MOROSO'
      Origin = 'MOROSO'
    end
    object QCabeceraCREDITO_Y_CAUCION: TSmallintField
      DisplayLabel = 'Cred. y Caucion'
      FieldName = 'CREDITO_Y_CAUCION'
      Origin = 'CREDITO_Y_CAUCION'
    end
    object QCabeceraNRO_EMPLEADOS: TIntegerField
      DisplayLabel = 'Nro. Empleados'
      FieldName = 'NRO_EMPLEADOS'
      Origin = 'NRO_EMPLEADOS'
    end
    object QCabeceraFACTURACION_TOTAL: TFloatField
      DisplayLabel = 'Fact. Total'
      FieldName = 'FACTURACION_TOTAL'
      Origin = 'FACTURACION_TOTAL'
    end
    object QCabeceraCONSUMO_MATERIAL: TFloatField
      DisplayLabel = 'Consumo Mat.'
      FieldName = 'CONSUMO_MATERIAL'
      Origin = 'CONSUMO_MATERIAL'
    end
    object QCabeceraPROVEEDORES_HABITUALES: TStringField
      DisplayLabel = 'Proveedores Habituales'
      FieldName = 'PROVEEDORES_HABITUALES'
      Origin = 'PROVEEDORES_HABITUALES'
      Size = 100
    end
    object QCabeceraRUTA: TIntegerField
      DisplayLabel = 'Ruta'
      FieldName = 'RUTA'
      Origin = 'RUTA'
    end
    object QCabeceraRUTA_ORDEN: TIntegerField
      DisplayLabel = 'Orden de Ruta'
      FieldName = 'RUTA_ORDEN'
      Origin = 'RUTA_ORDEN'
    end
    object QCabeceraCLIENTE_POTENCIAL: TSmallintField
      DisplayLabel = 'Cliente Potencial'
      FieldName = 'CLIENTE_POTENCIAL'
      Origin = 'CLIENTE_POTENCIAL'
    end
    object QCabeceraTIPO_CLIENTE: TStringField
      DisplayLabel = 'Tipo Cli.'
      FieldName = 'TIPO_CLIENTE'
      Origin = 'TIPO_CLIENTE'
      Size = 25
    end
    object QCabeceraNO_CALC_DESC_KRI: TSmallintField
      DisplayLabel = 'No Agrup. Ped.'
      FieldName = 'NO_CALC_DESC_KRI'
      Origin = 'NO_CALC_DESC_KRI'
    end
    object QCabeceraNO_AGRUPAR_PED_KRI: TSmallintField
      DisplayLabel = 'No Agrup. Ped.'
      FieldName = 'NO_AGRUPAR_PED_KRI'
      Origin = 'NO_AGRUPAR_PED_KRI'
    end
    object QCabeceraPOTENCIAL_DE_COMPRA: TFloatField
      DisplayLabel = 'Pot. de Compra'
      FieldName = 'POTENCIAL_DE_COMPRA'
      Origin = 'POTENCIAL_DE_COMPRA'
    end
    object QCabeceraNOTAS_FACTURACION_KRI: TMemoField
      DisplayLabel = 'Notas Fac.'
      FieldName = 'NOTAS_FACTURACION_KRI'
      Origin = 'NOTAS_FACTURACION_KRI'
      BlobType = ftMemo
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
    object QCabeceraFACTURAR_TARIFA: TSmallintField
      DisplayLabel = 'Fact. Tarifa'
      FieldName = 'FACTURAR_TARIFA'
      Origin = 'FACTURAR_TARIFA'
    end
    object QCabeceraPAIS_C2: TStringField
      DisplayLabel = 'Pais C2'
      FieldName = 'PAIS_C2'
      Origin = 'PAIS_C2'
      FixedChar = True
      Size = 2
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
    object QCabeceraCUENTA_DTOCIAL: TStringField
      DisplayLabel = 'Cta. Dto. Cial.'
      FieldName = 'CUENTA_DTOCIAL'
      Origin = 'CUENTA_DTOCIAL'
      Size = 15
    end
    object QCabeceraCUENTA_IRPF: TStringField
      DisplayLabel = 'Cuenta IRPF'
      FieldName = 'CUENTA_IRPF'
      Origin = 'CUENTA_IRPF'
      Size = 15
    end
    object QCabeceraDIAS_ENTREGA: TIntegerField
      DisplayLabel = 'Dias Entrega'
      FieldName = 'DIAS_ENTREGA'
      Origin = 'DIAS_ENTREGA'
    end
    object QCabeceraIDIOMA: TStringField
      DisplayLabel = 'Idioma'
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
    object QCabeceraAPLICAR_PTO_VERDE: TSmallintField
      DisplayLabel = 'Aplic. Pto. Verde'
      FieldName = 'APLICAR_PTO_VERDE'
      Origin = 'APLICAR_PTO_VERDE'
    end
    object QCabeceraCOD_CREDITO_Y_CAUCION: TIntegerField
      DisplayLabel = 'Cod. Cred./Caucion'
      FieldName = 'COD_CREDITO_Y_CAUCION'
      Origin = 'COD_CREDITO_Y_CAUCION'
    end
    object QCabeceraFACTURAS_POR_EMAIL_KRI: TSmallintField
      DisplayLabel = 'Fact. x email'
      FieldName = 'FACTURAS_POR_EMAIL_KRI'
      Origin = 'FACTURAS_POR_EMAIL_KRI'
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
    object QCabeceraRANGO: TIntegerField
      DisplayLabel = 'Rango'
      FieldName = 'RANGO'
      Origin = 'RANGO'
    end
    object QCabeceraINDICE: TIntegerField
      DisplayLabel = 'Indice'
      FieldName = 'INDICE'
      Origin = 'INDICE'
    end
    object QCabeceraFRECUENCIA: TIntegerField
      DisplayLabel = 'Frecuencia'
      FieldName = 'FRECUENCIA'
      Origin = 'FRECUENCIA'
    end
    object QCabeceraZONA: TStringField
      DisplayLabel = 'Zona'
      FieldName = 'ZONA'
      Origin = 'ZONA'
      Size = 15
    end
    object QCabeceraTITULO_ZONA: TStringField
      DisplayLabel = 'Zona'
      FieldName = 'TITULO_ZONA'
      Origin = 'TITULO_ZONA'
      Size = 60
    end
    object QCabeceraPROTOCOLO: TStringField
      DisplayLabel = 'Protocolo'
      FieldName = 'PROTOCOLO'
      Origin = 'PROTOCOLO'
      Size = 5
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
    object QCabeceraDIR_DEFECTO_VENTAS: TSmallintField
      DisplayLabel = 'Direccion por defecto en ventas'
      FieldName = 'DIR_DEFECTO_VENTAS'
      Origin = 'DIR_DEFECTO_VENTAS'
    end
    object QCabeceraDIRECCION_DEFECTO: TSmallintField
      DisplayLabel = 'Dir. Defecto en Ventas'
      FieldName = 'DIRECCION_DEFECTO'
      Origin = 'DIRECCION_DEFECTO'
    end
    object QCabeceraDIR_COMPLETA_N: TStringField
      DisplayLabel = 'Dir. Completa'
      FieldName = 'DIR_COMPLETA_N'
      Origin = 'DIR_COMPLETA_N'
      Size = 76
    end
    object QCabeceraFECHA_ENTREGA_X_STOCK: TSmallintField
      DisplayLabel = 'Calc. Fecha entrega por stock'
      FieldName = 'FECHA_ENTREGA_X_STOCK'
      Origin = 'FECHA_ENTREGA_X_STOCK'
    end
    object QCabeceraSIN_DESCUENTOS: TSmallintField
      DisplayLabel = 'Sin Dtos.'
      FieldName = 'SIN_DESCUENTOS'
      Origin = 'SIN_DESCUENTOS'
    end
    object QCabeceraUTILIZA_F_PAGO_ALTERNATIVA: TSmallintField
      DisplayLabel = 'Utiliza F. Pago Alternativa'
      FieldName = 'UTILIZA_F_PAGO_ALTERNATIVA'
      Origin = 'UTILIZA_F_PAGO_ALTERNATIVA'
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
    object QCabeceraTELEFONO: TStringField
      DisplayLabel = 'Tel'#233'fono'
      FieldName = 'TELEFONO'
      Origin = 'TELEFONO'
    end
    object QCabeceraTELEFONO02: TStringField
      DisplayLabel = 'Telefono 2'
      FieldName = 'TELEFONO02'
      Origin = 'TELEFONO02'
    end
    object QCabeceraTELEFAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'TELEFAX'
      Origin = 'TELEFAX'
    end
    object QCabeceraTIPO_NCF: TSmallintField
      DisplayLabel = 'Tipo NCF'
      FieldName = 'TIPO_NCF'
      Origin = 'TIPO_NCF'
    end
    object QCabeceraCUENTA_COMPRA: TStringField
      DisplayLabel = 'Cuenta Compras'
      FieldName = 'CUENTA_COMPRA'
      Origin = 'CUENTA_COMPRA'
      Size = 15
    end
    object QCabeceraCUENTA_VENTA: TStringField
      DisplayLabel = 'Cuenta Ventas'
      FieldName = 'CUENTA_VENTA'
      Origin = 'CUENTA_VENTA'
      Size = 15
    end
    object QCabeceraDTO_CIAL_LINEA: TCurrencyField
      DisplayLabel = 'Dto. Cial./Linea'
      FieldName = 'DTO_CIAL_LINEA'
      Origin = 'DTO_CIAL_LINEA'
    end
    object QCabeceraDTO_CIAL_LINEA_2: TCurrencyField
      DisplayLabel = 'Dto. Cial./Linea 2'
      FieldName = 'DTO_CIAL_LINEA_2'
      Origin = 'DTO_CIAL_LINEA_2'
    end
    object QCabeceraDTO_CIAL_LINEA_3: TCurrencyField
      DisplayLabel = 'Dto. Cial./Linea 3'
      FieldName = 'DTO_CIAL_LINEA_3'
      Origin = 'DTO_CIAL_LINEA_3'
    end
    object QCabeceraFEC_PROP_CREDITO_Y_CAUCION: TSQLTimeStampField
      DisplayLabel = 'F. propuesta'
      FieldName = 'FEC_PROP_CREDITO_Y_CAUCION'
      Origin = 'FEC_PROP_CREDITO_Y_CAUCION'
    end
    object QCabeceraRECC: TSmallintField
      DisplayLabel = 'Reg. Esp. Critero de Caja'
      FieldName = 'RECC'
      Origin = 'RECC'
    end
    object QCabeceraEXPORTAR: TSmallintField
      DisplayLabel = 'Exportar'
      FieldName = 'EXPORTAR'
      Origin = 'EXPORTAR'
    end
    object QCabeceraBANCO_PAGOS: TIntegerField
      DisplayLabel = 'Banco cobros'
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
    object QCabeceraPERIODO_FACTURACION: TStringField
      DisplayLabel = 'Periodo Facturacion'
      FieldName = 'PERIODO_FACTURACION'
      Origin = 'PERIODO_FACTURACION'
      FixedChar = True
      Size = 2
    end
    object QCabeceraCLIENTE_PADRE: TIntegerField
      DisplayLabel = 'Cliente Padre'
      FieldName = 'CLIENTE_PADRE'
      Origin = 'CLIENTE_PADRE'
    end
    object QCabeceraGRUPO_CUENTAS: TIntegerField
      FieldName = 'GRUPO_CUENTAS'
      Origin = 'GRUPO_CUENTAS'
    end
    object QCabeceraTIPO_DOC_IDENT: TStringField
      FieldName = 'TIPO_DOC_IDENT'
      Origin = 'TIPO_DOC_IDENT'
      Size = 3
    end
    object QCabeceraNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object QCabeceraSEPARAR_DTO_CIAL: TSmallintField
      FieldName = 'SEPARAR_DTO_CIAL'
      Origin = 'SEPARAR_DTO_CIAL'
    end
    object QCabeceraID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'ID_CLIENTE'
    end
    object QCabeceraDIA_SEMANA_PAGO: TStringField
      FieldName = 'DIA_SEMANA_PAGO'
      Origin = 'DIA_SEMANA_PAGO'
      Size = 1
    end
    object QCabeceraCATEGORIA: TStringField
      FieldName = 'CATEGORIA'
      Origin = 'CATEGORIA'
      Size = 3
    end
    object QCabeceraCANAL_DST_PEC: TSmallintField
      FieldName = 'CANAL_DST_PEC'
      Origin = 'CANAL_DST_PEC'
    end
    object QCabeceraSERIE_DST_PEC: TStringField
      FieldName = 'SERIE_DST_PEC'
      Origin = 'SERIE_DST_PEC'
      Size = 10
    end
    object QCabeceraTIPO_DST_PEC: TStringField
      FieldName = 'TIPO_DST_PEC'
      Origin = 'TIPO_DST_PEC'
      Size = 3
    end
    object QCabeceraIMPORTE_MINIMO_PORTE: TFloatField
      FieldName = 'IMPORTE_MINIMO_PORTE'
      Origin = 'IMPORTE_MINIMO_PORTE'
    end
    object QCabeceraFECHA_ALTA: TSQLTimeStampField
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
    end
    object QCabeceraNO_AGRUPAR_ALBARANES: TSmallintField
      FieldName = 'NO_AGRUPAR_ALBARANES'
      Origin = 'NO_AGRUPAR_ALBARANES'
    end
    object QCabeceraEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 100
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
    object QCabeceraPAIS_TERCERO: TStringField
      FieldName = 'PAIS_TERCERO'
      Origin = 'PAIS_TERCERO'
      FixedChar = True
      Size = 3
    end
    object QCabeceraPROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QCabeceraGIRO_CLIENTE: TStringField
      FieldName = 'GIRO_CLIENTE'
      Origin = 'GIRO_CLIENTE'
      Size = 150
    end
    object QCabeceraENTRADA: TIntegerField
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QCabeceraTituloAgente: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloAgente'
      Calculated = True
    end
  end
  object QTarifa: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'SELECT TARIFA, TITULO FROM ART_TARIFAS_C'
      'WHERE'
      'EMPRESA=1 AND'
      'ACTIVA=1'
      'ORDER BY TARIFA')
    Left = 64
    Top = 173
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
    Left = 64
    Top = 230
  end
  object QModoIVA: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'SELECT MODO, TITULO FROM SYS_MODO_IVA'
      'ORDER BY MODO')
    Left = 64
    Top = 288
  end
  object DSQAgentes: TDataSource
    DataSet = QAgentes
    Left = 216
    Top = 361
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 81
  end
  object QAgentesMostrar: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      '         select * from VER_AGENTES                    ')
    Left = 328
    Top = 304
    object SmallintField1: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object IntegerField1: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
    end
    object IntegerField2: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object StringField1: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object CurrencyField1: TCurrencyField
      FieldName = 'COMISION'
      Origin = 'COMISION'
    end
    object IntegerField3: TIntegerField
      FieldName = 'ID_AGENTE'
      Origin = 'ID_AGENTE'
    end
  end
  object DSQAgentesMostrar: TDataSource
    DataSet = QAgentesMostrar
    Left = 328
    Top = 369
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_CLIENTES_CUENTAS'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,CLIENTE,TERCERO,TARIFA,FORMA_PAGO,RIESGO_EMP,RIE' +
        'SGO_CYC,RIESGO_FACTOR,RIESGO_AUT,'
      
        'RIESGO_ACT,MODO_IVA,DIA_PAGO_1,DIA_PAGO_2,DIA_PAGO_3,DESCUENTO_P' +
        'P,DESCUENTO_CIAL,AGENTE,NOTAS,CUENTA,'
      
        'TITULO,PERFIL,TIPO_IRPF,PAIS,TIPO,PORTES,NOMBRE_COMERCIAL,USAR_A' +
        'NTICIPOS,SU_PROVEEDOR,EVAL_FEB,'
      
        'EVAL_FEB_SI,MONEDA,FINANCIACION,FACTURAR_AGENTE,FACTURAR_TRANSPO' +
        'RTISTA,FACTURAR_REFERENCIA,FACTURAR_DIRECCION,FACTURAR_SERIE,SER' +
        'IE_A_FACTURAR,ALBARANAR_SERIE,'
      
        'SERIE_A_ALBARANAR,FACTURAR_ALMACEN,TRANSPORTISTA,FACTURA_DIRECCI' +
        'ON_ADMTVA,ALBARAN_DIRECCION_ENVIO,POR_FINANCIACION,NO_ALB_FAC,NO' +
        '_VENTA_RIESGO,SU_REFERENCIA,RIESGO_FAC,'
      
        'RIESGO_ALB,RIESGO_CAR,RIESGO_REM,MOROSO,CREDITO_Y_CAUCION,NRO_EM' +
        'PLEADOS,FACTURACION_TOTAL,CONSUMO_MATERIAL,PROVEEDORES_HABITUALE' +
        'S,RUTA,'
      
        'RUTA_ORDEN,CLIENTE_POTENCIAL,TIPO_CLIENTE,NO_CALC_DESC_KRI,NO_AG' +
        'RUPAR_PED_KRI,POTENCIAL_DE_COMPRA,NOTAS_FACTURACION_KRI,INTRA,IN' +
        'TRA_TRANS,FACTURAR_TARIFA,'
      
        'PAIS_C2,TIT_LOCALIDAD,CODIGO_POSTAL,CUENTA_DTOPP,CUENTA_DTOCIAL,' +
        'CUENTA_IRPF,DIAS_ENTREGA,IDIOMA,APLICAR_PTO_VERDE,COD_CREDITO_Y_' +
        'CAUCION,'
      
        'FACTURAS_POR_EMAIL_KRI,TIPO_PORTES,POR_PORTES,I_PORTES,RANGO,IND' +
        'ICE,FRECUENCIA,ZONA,TITULO_ZONA,PROTOCOLO,'
      
        'BLOQUEO,MOTIVO_BLOQUEO,CODIGO_INCOTERM,DIR_DEFECTO_VENTAS,DIRECC' +
        'ION_DEFECTO,FECHA_ENTREGA_X_STOCK,SIN_DESCUENTOS,UTILIZA_F_PAGO_' +
        'ALTERNATIVA,BAJA,'
      
        'FECHA_BAJA,MOTIVO_BAJA,TELEFONO,TELEFONO02,TELEFAX,TIPO_NCF,CUEN' +
        'TA_COMPRA,CUENTA_VENTA,DTO_CIAL_LINEA,DTO_CIAL_LINEA_2,'
      
        'DTO_CIAL_LINEA_3,FEC_PROP_CREDITO_Y_CAUCION,RECC,EXPORTAR,BANCO_' +
        'PAGOS,PEDIDO_VALORADO,ALBARAN_VALORADO,PERIODO_FACTURACION,CLIEN' +
        'TE_PADRE,GRUPO_CUENTAS,'
      
        'PAIS_TERCERO,TIPO_DOC_IDENT,NIF,SEPARAR_DTO_CIAL,ID_CLIENTE,DIA_' +
        'SEMANA_PAGO,CATEGORIA,CANAL_DST_PEC,SERIE_DST_PEC,TIPO_DST_PEC,'
      
        'IMPORTE_MINIMO_PORTE,FECHA_ALTA,NO_AGRUPAR_ALBARANES,EMAIL,ALFA_' +
        '1,ALFA_2,ALFA_3,ALFA_4,ALFA_5,ALFA_6,'
      
        'ALFA_7,ALFA_8,TITULO_REGION,TITULO_PROVINCIA,TITULO_POBLACION,TI' +
        'TULO_CODIGO_POSTAL,PROYECTO,GIRO_CLIENTE,ENTRADA)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:CLIENTE,:TERCERO,:TARIFA,:FORMA_PAGO,:RIESGO_' +
        'EMP,:RIESGO_CYC,:RIESGO_FACTOR,:RIESGO_AUT,'
      
        ':RIESGO_ACT,:MODO_IVA,:DIA_PAGO_1,:DIA_PAGO_2,:DIA_PAGO_3,:DESCU' +
        'ENTO_PP,:DESCUENTO_CIAL,:AGENTE,:NOTAS,:CUENTA,'
      
        ':TITULO,:PERFIL,:TIPO_IRPF,:PAIS,:TIPO,:PORTES,:NOMBRE_COMERCIAL' +
        ',:USAR_ANTICIPOS,:SU_PROVEEDOR,:EVAL_FEB,'
      
        ':EVAL_FEB_SI,:MONEDA,:FINANCIACION,:FACTURAR_AGENTE,:FACTURAR_TR' +
        'ANSPORTISTA,:FACTURAR_REFERENCIA,:FACTURAR_DIRECCION,:FACTURAR_S' +
        'ERIE,:SERIE_A_FACTURAR,:ALBARANAR_SERIE,'
      
        ':SERIE_A_ALBARANAR,:FACTURAR_ALMACEN,:TRANSPORTISTA,:FACTURA_DIR' +
        'ECCION_ADMTVA,:ALBARAN_DIRECCION_ENVIO,:POR_FINANCIACION,:NO_ALB' +
        '_FAC,:NO_VENTA_RIESGO,:SU_REFERENCIA,:RIESGO_FAC,'
      
        ':RIESGO_ALB,:RIESGO_CAR,:RIESGO_REM,:MOROSO,:CREDITO_Y_CAUCION,:' +
        'NRO_EMPLEADOS,:FACTURACION_TOTAL,:CONSUMO_MATERIAL,:PROVEEDORES_' +
        'HABITUALES,:RUTA,'
      
        ':RUTA_ORDEN,:CLIENTE_POTENCIAL,:TIPO_CLIENTE,:NO_CALC_DESC_KRI,:' +
        'NO_AGRUPAR_PED_KRI,:POTENCIAL_DE_COMPRA,:NOTAS_FACTURACION_KRI,:' +
        'INTRA,:INTRA_TRANS,:FACTURAR_TARIFA,'
      
        ':PAIS_C2,:TIT_LOCALIDAD,:CODIGO_POSTAL,:CUENTA_DTOPP,:CUENTA_DTO' +
        'CIAL,:CUENTA_IRPF,:DIAS_ENTREGA,:IDIOMA,:APLICAR_PTO_VERDE,:COD_' +
        'CREDITO_Y_CAUCION,'
      
        ':FACTURAS_POR_EMAIL_KRI,:TIPO_PORTES,:POR_PORTES,:I_PORTES,:RANG' +
        'O,:INDICE,:FRECUENCIA,:ZONA,:TITULO_ZONA,:PROTOCOLO,'
      
        ':BLOQUEO,:MOTIVO_BLOQUEO,:CODIGO_INCOTERM,:DIR_DEFECTO_VENTAS,:D' +
        'IRECCION_DEFECTO,:FECHA_ENTREGA_X_STOCK,:SIN_DESCUENTOS,:UTILIZA' +
        '_F_PAGO_ALTERNATIVA,:BAJA,'
      
        ':FECHA_BAJA,:MOTIVO_BAJA,:TELEFONO,:TELEFONO02,:TELEFAX,:TIPO_NC' +
        'F,:CUENTA_COMPRA,:CUENTA_VENTA,:DTO_CIAL_LINEA,:DTO_CIAL_LINEA_2' +
        ','
      
        ':DTO_CIAL_LINEA_3,:FEC_PROP_CREDITO_Y_CAUCION,:RECC,:EXPORTAR,:B' +
        'ANCO_PAGOS,:PEDIDO_VALORADO,:ALBARAN_VALORADO,:PERIODO_FACTURACI' +
        'ON,:CLIENTE_PADRE,:GRUPO_CUENTAS,'
      
        ':PAIS_TERCERO,:TIPO_DOC_IDENT,:NIF,:SEPARAR_DTO_CIAL,:ID_CLIENTE' +
        ',:DIA_SEMANA_PAGO,:CATEGORIA,:CANAL_DST_PEC,:SERIE_DST_PEC,:TIPO' +
        '_DST_PEC,'
      
        ':IMPORTE_MINIMO_PORTE,:FECHA_ALTA,:NO_AGRUPAR_ALBARANES,:EMAIL,:' +
        'ALFA_1,:ALFA_2,:ALFA_3,:ALFA_4,:ALFA_5,:ALFA_6,'
      
        ':ALFA_7,:ALFA_8,:TITULO_REGION,:TITULO_PROVINCIA,:TITULO_POBLACI' +
        'ON,:TITULO_CODIGO_POSTAL,:PROYECTO,:GIRO_CLIENTE,:ENTRADA)')
    ModifySQL.Strings = (
      'UPDATE VER_CLIENTES_CUENTAS'
      'SET'
      '  TERCERO=:TERCERO '
      '  ,TARIFA=:TARIFA '
      '  ,FORMA_PAGO=:FORMA_PAGO '
      '  ,RIESGO_EMP=:RIESGO_EMP '
      '  ,RIESGO_CYC=:RIESGO_CYC '
      '  ,RIESGO_FACTOR=:RIESGO_FACTOR '
      '  ,RIESGO_AUT=:RIESGO_AUT '
      '  ,RIESGO_ACT=:RIESGO_ACT '
      '  ,MODO_IVA=:MODO_IVA '
      '  ,DIA_PAGO_1=:DIA_PAGO_1 '
      '  ,DIA_PAGO_2=:DIA_PAGO_2 '
      '  ,DIA_PAGO_3=:DIA_PAGO_3 '
      '  ,DESCUENTO_PP=:DESCUENTO_PP '
      '  ,DESCUENTO_CIAL=:DESCUENTO_CIAL '
      '  ,AGENTE=:AGENTE '
      '  ,NOTAS=:NOTAS '
      '  ,CUENTA=:CUENTA '
      '  ,TITULO=:TITULO '
      '  ,PERFIL=:PERFIL '
      '  ,TIPO_IRPF=:TIPO_IRPF '
      '  ,PAIS=:PAIS '
      '  ,TIPO=:TIPO '
      '  ,PORTES=:PORTES '
      '  ,NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,USAR_ANTICIPOS=:USAR_ANTICIPOS '
      '  ,SU_PROVEEDOR=:SU_PROVEEDOR '
      '  ,EVAL_FEB=:EVAL_FEB '
      '  ,EVAL_FEB_SI=:EVAL_FEB_SI '
      '  ,MONEDA=:MONEDA '
      '  ,FINANCIACION=:FINANCIACION '
      '  ,FACTURAR_AGENTE=:FACTURAR_AGENTE '
      '  ,FACTURAR_TRANSPORTISTA=:FACTURAR_TRANSPORTISTA '
      '  ,FACTURAR_REFERENCIA=:FACTURAR_REFERENCIA '
      '  ,FACTURAR_DIRECCION=:FACTURAR_DIRECCION '
      '  ,FACTURAR_SERIE=:FACTURAR_SERIE '
      '  ,SERIE_A_FACTURAR=:SERIE_A_FACTURAR '
      '  ,ALBARANAR_SERIE=:ALBARANAR_SERIE '
      '  ,SERIE_A_ALBARANAR=:SERIE_A_ALBARANAR '
      '  ,FACTURAR_ALMACEN=:FACTURAR_ALMACEN '
      '  ,TRANSPORTISTA=:TRANSPORTISTA '
      '  ,FACTURA_DIRECCION_ADMTVA=:FACTURA_DIRECCION_ADMTVA '
      '  ,ALBARAN_DIRECCION_ENVIO=:ALBARAN_DIRECCION_ENVIO '
      '  ,POR_FINANCIACION=:POR_FINANCIACION '
      '  ,NO_ALB_FAC=:NO_ALB_FAC '
      '  ,NO_VENTA_RIESGO=:NO_VENTA_RIESGO '
      '  ,SU_REFERENCIA=:SU_REFERENCIA '
      '  ,RIESGO_FAC=:RIESGO_FAC '
      '  ,RIESGO_ALB=:RIESGO_ALB '
      '  ,RIESGO_CAR=:RIESGO_CAR '
      '  ,RIESGO_REM=:RIESGO_REM '
      '  ,MOROSO=:MOROSO '
      '  ,CREDITO_Y_CAUCION=:CREDITO_Y_CAUCION '
      '  ,NRO_EMPLEADOS=:NRO_EMPLEADOS '
      '  ,FACTURACION_TOTAL=:FACTURACION_TOTAL '
      '  ,CONSUMO_MATERIAL=:CONSUMO_MATERIAL '
      '  ,PROVEEDORES_HABITUALES=:PROVEEDORES_HABITUALES '
      '  ,RUTA=:RUTA '
      '  ,RUTA_ORDEN=:RUTA_ORDEN '
      '  ,CLIENTE_POTENCIAL=:CLIENTE_POTENCIAL '
      '  ,TIPO_CLIENTE=:TIPO_CLIENTE '
      '  ,NO_CALC_DESC_KRI=:NO_CALC_DESC_KRI '
      '  ,NO_AGRUPAR_PED_KRI=:NO_AGRUPAR_PED_KRI '
      '  ,POTENCIAL_DE_COMPRA=:POTENCIAL_DE_COMPRA '
      '  ,NOTAS_FACTURACION_KRI=:NOTAS_FACTURACION_KRI '
      '  ,INTRA=:INTRA '
      '  ,INTRA_TRANS=:INTRA_TRANS '
      '  ,FACTURAR_TARIFA=:FACTURAR_TARIFA '
      '  ,PAIS_C2=:PAIS_C2 '
      '  ,TIT_LOCALIDAD=:TIT_LOCALIDAD '
      '  ,CODIGO_POSTAL=:CODIGO_POSTAL '
      '  ,CUENTA_DTOPP=:CUENTA_DTOPP '
      '  ,CUENTA_DTOCIAL=:CUENTA_DTOCIAL '
      '  ,CUENTA_IRPF=:CUENTA_IRPF '
      '  ,DIAS_ENTREGA=:DIAS_ENTREGA '
      '  ,IDIOMA=:IDIOMA '
      '  ,APLICAR_PTO_VERDE=:APLICAR_PTO_VERDE '
      '  ,COD_CREDITO_Y_CAUCION=:COD_CREDITO_Y_CAUCION '
      '  ,FACTURAS_POR_EMAIL_KRI=:FACTURAS_POR_EMAIL_KRI '
      '  ,TIPO_PORTES=:TIPO_PORTES '
      '  ,POR_PORTES=:POR_PORTES '
      '  ,I_PORTES=:I_PORTES '
      '  ,RANGO=:RANGO '
      '  ,INDICE=:INDICE '
      '  ,FRECUENCIA=:FRECUENCIA '
      '  ,ZONA=:ZONA '
      '  ,TITULO_ZONA=:TITULO_ZONA '
      '  ,PROTOCOLO=:PROTOCOLO '
      '  ,BLOQUEO=:BLOQUEO '
      '  ,MOTIVO_BLOQUEO=:MOTIVO_BLOQUEO '
      '  ,CODIGO_INCOTERM=:CODIGO_INCOTERM '
      '  ,DIR_DEFECTO_VENTAS=:DIR_DEFECTO_VENTAS '
      '  ,DIRECCION_DEFECTO=:DIRECCION_DEFECTO '
      '  ,FECHA_ENTREGA_X_STOCK=:FECHA_ENTREGA_X_STOCK '
      '  ,SIN_DESCUENTOS=:SIN_DESCUENTOS '
      '  ,UTILIZA_F_PAGO_ALTERNATIVA=:UTILIZA_F_PAGO_ALTERNATIVA '
      '  ,BAJA=:BAJA '
      '  ,FECHA_BAJA=:FECHA_BAJA '
      '  ,MOTIVO_BAJA=:MOTIVO_BAJA '
      '  ,TELEFONO=:TELEFONO '
      '  ,TELEFONO02=:TELEFONO02 '
      '  ,TELEFAX=:TELEFAX '
      '  ,TIPO_NCF=:TIPO_NCF '
      '  ,CUENTA_COMPRA=:CUENTA_COMPRA '
      '  ,CUENTA_VENTA=:CUENTA_VENTA '
      '  ,DTO_CIAL_LINEA=:DTO_CIAL_LINEA '
      '  ,DTO_CIAL_LINEA_2=:DTO_CIAL_LINEA_2 '
      '  ,DTO_CIAL_LINEA_3=:DTO_CIAL_LINEA_3 '
      '  ,FEC_PROP_CREDITO_Y_CAUCION=:FEC_PROP_CREDITO_Y_CAUCION '
      '  ,RECC=:RECC '
      '  ,EXPORTAR=:EXPORTAR '
      '  ,BANCO_PAGOS=:BANCO_PAGOS '
      '  ,PEDIDO_VALORADO=:PEDIDO_VALORADO '
      '  ,ALBARAN_VALORADO=:ALBARAN_VALORADO '
      '  ,PERIODO_FACTURACION=:PERIODO_FACTURACION '
      '  ,CLIENTE_PADRE=:CLIENTE_PADRE '
      '  ,GRUPO_CUENTAS=:GRUPO_CUENTAS '
      '  ,PAIS_TERCERO=:PAIS_TERCERO '
      '  ,TIPO_DOC_IDENT=:TIPO_DOC_IDENT '
      '  ,NIF=:NIF '
      '  ,SEPARAR_DTO_CIAL=:SEPARAR_DTO_CIAL '
      '  ,ID_CLIENTE=:ID_CLIENTE '
      '  ,DIA_SEMANA_PAGO=:DIA_SEMANA_PAGO '
      '  ,CATEGORIA=:CATEGORIA '
      '  ,CANAL_DST_PEC=:CANAL_DST_PEC '
      '  ,SERIE_DST_PEC=:SERIE_DST_PEC '
      '  ,TIPO_DST_PEC=:TIPO_DST_PEC '
      '  ,IMPORTE_MINIMO_PORTE=:IMPORTE_MINIMO_PORTE '
      '  ,FECHA_ALTA=:FECHA_ALTA '
      '  ,NO_AGRUPAR_ALBARANES=:NO_AGRUPAR_ALBARANES '
      '  ,EMAIL=:EMAIL '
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
      '  ,GIRO_CLIENTE=:GIRO_CLIENTE '
      '  ,ENTRADA=:ENTRADA '
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  CLIENTE=:CLIENTE ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_CLIENTES_CUENTAS'
      'WHERE'
      '  EMPRESA=:old_EMPRESA AND '
      '  EJERCICIO=:old_EJERCICIO AND '
      '  CANAL=:old_CANAL AND '
      '  CLIENTE=:old_CLIENTE '
      '')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_CLIENTES_CUENTAS'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  CLIENTE=:CLIENTE ')
    Left = 160
    Top = 24
  end
  object QRedes: TFDQuery
    OnNewRecord = QRedesNewRecord
    MasterSource = DSQCabecera
    MasterFields = 'TERCERO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDURedes
    SQL.Strings = (
      'SELECT * FROM VER_TERCEROS_REDES_SOCIALES '
      'WHERE '
      'TERCERO = :TERCERO AND '
      'ROL = '#39'CLI'#39
      'ORDER BY NOMBRE'
      '')
    Left = 216
    Top = 208
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object QRedesTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QRedesROL: TStringField
      FieldName = 'ROL'
      Origin = 'ROL'
      Size = 3
    end
    object QRedesID_RED_SOCIAL: TIntegerField
      FieldName = 'ID_RED_SOCIAL'
      Origin = 'ID_RED_SOCIAL'
      OnChange = QRedesID_RED_SOCIALChange
    end
    object QRedesNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 40
    end
    object QRedesHANDLE: TStringField
      FieldName = 'HANDLE'
      Origin = 'HANDLE'
      Size = 256
    end
    object QRedesURL_BASE: TStringField
      FieldName = 'URL_BASE'
      Origin = 'URL_BASE'
      Size = 256
    end
    object QRedesRED_SOCIAL_ACTIVA: TSmallintField
      FieldName = 'RED_SOCIAL_ACTIVA'
      Origin = 'RED_SOCIAL_ACTIVA'
    end
    object QRedesURL: TStringField
      FieldName = 'URL'
      Origin = 'URL'
      Size = 256
    end
  end
  object QAgentes: TFDQuery
    IndexFieldNames = 'AGENTE'
    MasterSource = DSQCabecera
    MasterFields = 'AGENTE'
    DetailFields = 'AGENTE'
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from VER_AGENTES                    ')
    Left = 216
    Top = 288
    object QAgentesEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QAgentesAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
    end
    object QAgentesTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QAgentesTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QAgentesCOMISION: TCurrencyField
      FieldName = 'COMISION'
      Origin = 'COMISION'
    end
    object QAgentesID_AGENTE: TIntegerField
      FieldName = 'ID_AGENTE'
      Origin = 'ID_AGENTE'
    end
  end
  object FDURedes: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_TERCEROS_REDES_SOCIALES'
      '  (TERCERO,'
      'ROL,ID_RED_SOCIAL,NOMBRE,HANDLE,URL_BASE,RED_SOCIAL_ACTIVA,URL)'
      'VALUES'
      '  (:TERCERO,'
      
        ':ROL,:ID_RED_SOCIAL,:NOMBRE,:HANDLE,:URL_BASE,:RED_SOCIAL_ACTIVA' +
        ',:URL)')
    ModifySQL.Strings = (
      'UPDATE VER_TERCEROS_REDES_SOCIALES'
      'SET'
      '  NOMBRE=:NOMBRE '
      '  ,HANDLE=:HANDLE '
      '  ,URL_BASE=:URL_BASE '
      '  ,RED_SOCIAL_ACTIVA=:RED_SOCIAL_ACTIVA '
      '  ,URL=:URL '
      'WHERE'
      '  TERCERO=:TERCERO AND '
      '  ROL=:ROL AND '
      '  ID_RED_SOCIAL=:ID_RED_SOCIAL ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_TERCEROS_REDES_SOCIALES'
      'WHERE'
      '  TERCERO=:old_TERCERO AND '
      '  ROL=:old_ROL AND '
      '  ID_RED_SOCIAL=:old_ID_RED_SOCIAL ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_TERCEROS_REDES_SOCIALES'
      'WHERE'
      '  TERCERO=:TERCERO AND '
      '  ROL=:ROL AND '
      '  ID_RED_SOCIAL=:ID_RED_SOCIAL ')
    Left = 296
    Top = 216
  end
end
