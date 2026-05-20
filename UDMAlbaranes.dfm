object DMAlbaranes: TDMAlbaranes
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 387
  Width = 783
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforePost = QCabeceraBeforePost
    AfterPost = QCabeceraAfterPost
    BeforeDelete = QCabeceraBeforeDelete
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    OnPostError = QCabeceraPostError
    IndexFieldNames = 'EMPRESA;EJERCICIO;CANAL;SERIE;TIPO;RIG'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    UpdateObject = FDUCabecera
    SQL.Strings = (
      '/* Se establece en el OnCreate */'
      'SELECT * FROM VER_CABECERAS_ALBARAN'
      'WHERE'
      'EMPRESA=:EMPRESA AND'
      'CANAL=:CANAL AND'
      'SERIE=:SERIE AND'
      'TIPO='#39'ALB'#39
      
        'AND (EJERCICIO=:EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND ((EST' +
        'ADO = 0) OR (ESTADO = 3))))'
      'ORDER BY EJERCICIO, RIG')
    Left = 64
    Top = 40
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Name = 'SERIE'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
      end>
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
    object QCabeceraSERIE: TStringField
      DisplayLabel = 'Serie'
      FieldName = 'SERIE'
      Origin = 'SERIE'
      Size = 10
    end
    object QCabeceraTIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Size = 3
    end
    object QCabeceraRIG: TIntegerField
      DisplayLabel = 'Nro. Doc.'
      FieldName = 'RIG'
      Origin = 'RIG'
    end
    object QCabeceraALMACEN: TStringField
      DisplayLabel = 'Alm.'
      FieldName = 'ALMACEN'
      Origin = 'ALMACEN'
      FixedChar = True
      Size = 3
    end
    object QCabeceraMONEDA: TStringField
      DisplayLabel = 'Moneda'
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object QCabeceraFECHA: TSQLTimeStampField
      DisplayLabel = 'Fecha'
      FieldName = 'FECHA'
      Origin = 'FECHA'
    end
    object QCabeceraTERCERO: TIntegerField
      DisplayLabel = 'Tercero'
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QCabeceraTITULO: TStringField
      DisplayLabel = 'T'#39#237#39'tulo'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QCabeceraDIRECCION: TSmallintField
      DisplayLabel = 'Dir.'
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
    end
    object QCabeceraDIR_COMPLETA: TStringField
      DisplayLabel = 'Dir. Completa'
      FieldName = 'DIR_COMPLETA'
      Origin = 'DIR_COMPLETA'
      Size = 76
    end
    object QCabeceraCODIGO_POSTAL: TStringField
      DisplayLabel = 'Cod. Postal'
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
    end
    object QCabeceraLOCALIDAD: TStringField
      DisplayLabel = 'Localidad'
      FieldName = 'LOCALIDAD'
      Origin = 'LOCALIDAD'
      Size = 40
    end
    object QCabeceraCLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
      OnChange = QCabeceraCLIENTEChange
    end
    object QCabeceraCONTACTO: TIntegerField
      DisplayLabel = 'Contacto'
      FieldName = 'CONTACTO'
      Origin = 'CONTACTO'
      OnChange = QCabeceraCONTACTOChange
    end
    object QCabeceraSU_REFERENCIA: TStringField
      DisplayLabel = 'Su Referencia'
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object QCabeceraFORMA_PAGO: TStringField
      DisplayLabel = 'F. Pago'
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object QCabeceraBANCO: TSmallintField
      DisplayLabel = 'Banco'
      FieldName = 'BANCO'
      Origin = 'BANCO'
    end
    object QCabeceraCAMPANYA: TIntegerField
      DisplayLabel = 'Campa'#39#241#39'a'
      FieldName = 'CAMPANYA'
      Origin = 'CAMPANYA'
    end
    object QCabeceraNOTAS: TMemoField
      DisplayLabel = 'Notas'
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QCabeceraESTADO: TSmallintField
      DisplayLabel = 'Estado'
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
    end
    object QCabeceraBULTOS: TSmallintField
      DisplayLabel = 'Bultos'
      FieldName = 'BULTOS'
      Origin = 'BULTOS'
    end
    object QCabeceraLINEAS: TIntegerField
      DisplayLabel = 'L'#39#237#39'neas'
      FieldName = 'LINEAS'
      Origin = 'LINEAS'
    end
    object QCabeceraBRUTO: TFloatField
      DisplayLabel = 'Bruto'
      FieldName = 'BRUTO'
      Origin = 'BRUTO'
    end
    object QCabeceraI_DTO_LINEAS: TFloatField
      DisplayLabel = 'Imp. Dto. L'#39#237#39'neas'
      FieldName = 'I_DTO_LINEAS'
      Origin = 'I_DTO_LINEAS'
    end
    object QCabeceraS_BASES: TFloatField
      DisplayLabel = 'S. Bases'
      FieldName = 'S_BASES'
      Origin = 'S_BASES'
    end
    object QCabeceraM_BRUTO: TFloatField
      DisplayLabel = 'M. Bruto'
      FieldName = 'M_BRUTO'
      Origin = 'M_BRUTO'
    end
    object QCabeceraC_TOTAL: TFloatField
      DisplayLabel = 'C. Total'
      FieldName = 'C_TOTAL'
      Origin = 'C_TOTAL'
    end
    object QCabeceraAGENTE: TIntegerField
      DisplayLabel = 'Agente'
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
    end
    object QCabeceraS_CUOTA_IVA: TFloatField
      DisplayLabel = 'S. Cuota IVA'
      FieldName = 'S_CUOTA_IVA'
      Origin = 'S_CUOTA_IVA'
    end
    object QCabeceraS_CUOTA_RE: TFloatField
      DisplayLabel = 'S. Cuota RE'
      FieldName = 'S_CUOTA_RE'
      Origin = 'S_CUOTA_RE'
    end
    object QCabeceraB_DTO_LINEAS: TFloatField
      DisplayLabel = 'B. Dto. L'#39#237#39'neas'
      FieldName = 'B_DTO_LINEAS'
      Origin = 'B_DTO_LINEAS'
    end
    object QCabeceraDTO_PP: TCurrencyField
      DisplayLabel = 'Dto. PP'
      FieldName = 'DTO_PP'
      Origin = 'DTO_PP'
    end
    object QCabeceraDTO_CIAL: TCurrencyField
      DisplayLabel = 'Dto. Cial'
      FieldName = 'DTO_CIAL'
      Origin = 'DTO_CIAL'
    end
    object QCabeceraI_DTO_CIAL: TFloatField
      DisplayLabel = 'Imp. Dto. Cial.'
      FieldName = 'I_DTO_CIAL'
      Origin = 'I_DTO_CIAL'
    end
    object QCabeceraI_DTO_PP: TFloatField
      DisplayLabel = 'Imp. Dto. PP'
      FieldName = 'I_DTO_PP'
      Origin = 'I_DTO_PP'
    end
    object QCabeceraB_COMISION: TFloatField
      DisplayLabel = 'B. Comisi'#39#243#39'n'
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
    end
    object QCabeceraI_COMISION: TFloatField
      DisplayLabel = 'Imp. Comisi'#39#243#39'n'
      FieldName = 'I_COMISION'
      Origin = 'I_COMISION'
    end
    object QCabeceraPOR_FINANCIACION: TCurrencyField
      DisplayLabel = '% Financiacion'
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object QCabeceraI_FINANCIACION: TFloatField
      DisplayLabel = 'Imp. Financiacion'
      FieldName = 'I_FINANCIACION'
      Origin = 'I_FINANCIACION'
    end
    object QCabeceraLIQUIDO: TFloatField
      DisplayLabel = 'L'#39#237#39'quido'
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QCabeceraENTRADA: TIntegerField
      DisplayLabel = 'Entrada'
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QCabeceraTRANSPORTISTA: TIntegerField
      DisplayLabel = 'Transportista'
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object QCabeceraI_BASE_RETENCION: TFloatField
      DisplayLabel = 'Imp. Base Retenci'#39#243#39'n'
      FieldName = 'I_BASE_RETENCION'
      Origin = 'I_BASE_RETENCION'
    end
    object QCabeceraP_RETENCION: TCurrencyField
      DisplayLabel = '% Retenci'#39#243#39'n'
      FieldName = 'P_RETENCION'
      Origin = 'P_RETENCION'
    end
    object QCabeceraI_RETENCION: TFloatField
      DisplayLabel = 'Imp. Retenci'#39#243#39'n'
      FieldName = 'I_RETENCION'
      Origin = 'I_RETENCION'
    end
    object QCabeceraTIPO_IRPF: TSmallintField
      DisplayLabel = 'Tipo IRPF'
      FieldName = 'TIPO_IRPF'
      Origin = 'TIPO_IRPF'
    end
    object QCabeceraA_IRPF: TSmallintField
      DisplayLabel = 'A. IRPF'
      FieldName = 'A_IRPF'
      Origin = 'A_IRPF'
    end
    object QCabeceraTOTAL_A_COBRAR: TFloatField
      DisplayLabel = 'Total a Cobrar'
      FieldName = 'TOTAL_A_COBRAR'
      Origin = 'TOTAL_A_COBRAR'
    end
    object QCabeceraNOMBRE_COMERCIAL: TStringField
      DisplayLabel = 'Nombre Comercial'
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QCabeceraPORTES: TSmallintField
      FieldName = 'PORTES'
      Origin = 'PORTES'
    end
    object QCabeceraTARIFA: TStringField
      DisplayLabel = 'Tarifa'
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object QCabeceraID_S: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'ID_S'
      Origin = 'ID_S'
    end
    object QCabeceraBULTOS_KRI: TSmallintField
      DisplayLabel = 'Bultos'
      FieldName = 'BULTOS_KRI'
      Origin = 'BULTOS_KRI'
    end
    object QCabeceraGARANTIA: TIntegerField
      DisplayLabel = 'Garant'#39#237#39'a'
      FieldName = 'GARANTIA'
      Origin = 'GARANTIA'
    end
    object QCabeceraAGRUPACION_KRI: TIntegerField
      DisplayLabel = 'Agrupacion'
      FieldName = 'AGRUPACION_KRI'
      Origin = 'AGRUPACION_KRI'
    end
    object QCabeceraALMACEN_DEPOSITO: TStringField
      DisplayLabel = 'Alm. Dep'#39#243#39'sito'
      FieldName = 'ALMACEN_DEPOSITO'
      Origin = 'ALMACEN_DEPOSITO'
      FixedChar = True
      Size = 3
    end
    object QCabeceraNUM_MOV_DEPOSITO: TIntegerField
      DisplayLabel = 'Nro. Mov. Dep'#39#243#39'sito'
      FieldName = 'NUM_MOV_DEPOSITO'
      Origin = 'NUM_MOV_DEPOSITO'
    end
    object QCabeceraDEPOSITO: TSmallintField
      DisplayLabel = 'Dep'#39#243#39'sito'
      FieldName = 'DEPOSITO'
      Origin = 'DEPOSITO'
    end
    object QCabeceraDEVOLUCION_DEPOSITO: TSmallintField
      DisplayLabel = 'DEv. Dep'#39#243#39'sito'
      FieldName = 'DEVOLUCION_DEPOSITO'
      Origin = 'DEVOLUCION_DEPOSITO'
    end
    object QCabeceraIDIOMA: TStringField
      DisplayLabel = 'Idioma'
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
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
    object QCabeceraI_PORTES_CANAL: TFloatField
      DisplayLabel = 'Imp. Portes Canal'
      FieldName = 'I_PORTES_CANAL'
      Origin = 'I_PORTES_CANAL'
    end
    object QCabeceraRANGO: TIntegerField
      DisplayLabel = 'Rango'
      FieldName = 'RANGO'
      Origin = 'RANGO'
    end
    object QCabeceraINDICE: TIntegerField
      DisplayLabel = #205#39'ndice'#39
      FieldName = 'INDICE'
      Origin = 'INDICE'
    end
    object QCabeceraCAMBIO_FIJO: TSmallintField
      DisplayLabel = 'Cambio Fijo'
      FieldName = 'CAMBIO_FIJO'
      Origin = 'CAMBIO_FIJO'
    end
    object QCabeceraVALOR_CAMB_FIJO: TFloatField
      DisplayLabel = 'Valor Cambio Fijo'
      FieldName = 'VALOR_CAMB_FIJO'
      Origin = 'VALOR_CAMB_FIJO'
    end
    object QCabeceraVALOR_CAMB_FIJO_INV: TFloatField
      DisplayLabel = 'Val. Cambio Fijo Inv.'
      FieldName = 'VALOR_CAMB_FIJO_INV'
      Origin = 'VALOR_CAMB_FIJO_INV'
    end
    object QCabeceraPROYECTO: TIntegerField
      DisplayLabel = 'Proyecto'
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QCabeceraNOTAS_INTERNAS_KRI: TMemoField
      DisplayLabel = 'Notas Internas'
      FieldName = 'NOTAS_INTERNAS_KRI'
      Origin = 'NOTAS_INTERNAS_KRI'
      BlobType = ftMemo
    end
    object QCabeceraTIPO_LINEA_KRI: TIntegerField
      DisplayLabel = 'Tipo L'#39#237#39'nea'
      FieldName = 'TIPO_LINEA_KRI'
      Origin = 'TIPO_LINEA_KRI'
    end
    object QCabeceraTIT_CONTACTO: TStringField
      DisplayLabel = 'Tit. Contacto'
      FieldName = 'TIT_CONTACTO'
      Origin = 'TIT_CONTACTO'
      Size = 81
    end
    object QCabeceraMODIFICA_DOC: TIntegerField
      DisplayLabel = 'Listado'
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object QCabeceraALBARAN_VALORADO: TSmallintField
      DisplayLabel = 'Valorar Alb.'
      FieldName = 'ALBARAN_VALORADO'
      Origin = 'ALBARAN_VALORADO'
    end
    object QCabeceraFECHA_SERVIDO: TSQLTimeStampField
      DisplayLabel = 'Fecha Servido'
      FieldName = 'FECHA_SERVIDO'
      Origin = 'FECHA_SERVIDO'
    end
    object QCabeceraZ_REF_CLIENTE: TStringField
      DisplayLabel = 'Nro. Pedido'
      FieldName = 'Z_REF_CLIENTE'
      Origin = 'Z_REF_CLIENTE'
    end
    object QCabeceraEMPLEADO_RESPONSABLE: TIntegerField
      DisplayLabel = 'Empl. Responsable'
      FieldName = 'EMPLEADO_RESPONSABLE'
      Origin = 'EMPLEADO_RESPONSABLE'
    end
    object QCabeceraEMPLEADO_ATENCION: TIntegerField
      DisplayLabel = 'Empl Antencion'
      FieldName = 'EMPLEADO_ATENCION'
      Origin = 'EMPLEADO_ATENCION'
    end
    object QCabeceraDOCUMENTO_MUESTRAS: TSmallintField
      DisplayLabel = 'Muestras'
      FieldName = 'DOCUMENTO_MUESTRAS'
      Origin = 'DOCUMENTO_MUESTRAS'
    end
    object QCabeceraFACTURABLE: TSmallintField
      DisplayLabel = 'Facturable'
      FieldName = 'FACTURABLE'
      Origin = 'FACTURABLE'
    end
    object QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField
      DisplayLabel = 'Inv. Sujeto Pasivo'
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object QCabeceraENTRADA_FACTURACION: TIntegerField
      FieldName = 'ENTRADA_FACTURACION'
      Origin = 'ENTRADA_FACTURACION'
    end
    object QCabeceraCOMPRADOR_EDI: TStringField
      DisplayLabel = 'Comprador EDI'
      FieldName = 'COMPRADOR_EDI'
      Origin = 'COMPRADOR_EDI'
      Size = 17
    end
    object QCabeceraTOTAL_ANTICIPADO: TFloatField
      DisplayLabel = 'T. Anticipo'
      FieldName = 'TOTAL_ANTICIPADO'
      Origin = 'TOTAL_ANTICIPADO'
    end
    object QCabeceraUNIDADES: TFloatField
      DisplayLabel = 'Total Uds.'
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QCabeceraFOLIO: TIntegerField
      DisplayLabel = 'Folio'
      FieldName = 'FOLIO'
      Origin = 'FOLIO'
    end
    object QCabeceraTIPO_DOC_TRIBUTARIO: TStringField
      DisplayLabel = 'Tipo Doc. Tributario'
      FieldName = 'TIPO_DOC_TRIBUTARIO'
      Origin = 'TIPO_DOC_TRIBUTARIO'
      Size = 3
    end
    object QCabeceraSII_FMA_PAGO: TSmallintField
      DisplayLabel = 'F. Pago SII'
      FieldName = 'SII_FMA_PAGO'
      Origin = 'SII_FMA_PAGO'
    end
    object QCabeceraTIPO_VENTA: TIntegerField
      DisplayLabel = 'Tipo Venta SII'
      FieldName = 'TIPO_VENTA'
      Origin = 'TIPO_VENTA'
    end
    object QCabeceraID_TIPO_DESPACHO: TIntegerField
      DisplayLabel = 'Id Tipo Despacho'
      FieldName = 'ID_TIPO_DESPACHO'
      Origin = 'ID_TIPO_DESPACHO'
    end
    object QCabeceraFECHA_ENTREGA_REPARTO: TSQLTimeStampField
      DisplayLabel = 'Fecha Reparto'
      FieldName = 'FECHA_ENTREGA_REPARTO'
      Origin = 'FECHA_ENTREGA_REPARTO'
    end
    object QCabeceraZ_OBSERVACION: TStringField
      DisplayLabel = 'Observaciones'
      FieldName = 'Z_OBSERVACION'
      Origin = 'Z_OBSERVACION'
      Size = 40
    end
    object QCabeceraCOMPRADOR: TStringField
      DisplayLabel = 'Comprador'
      FieldName = 'COMPRADOR'
      Origin = 'COMPRADOR'
      Size = 17
    end
    object QCabeceraEMPAQUETADO_EMPRESA: TSmallintField
      DisplayLabel = 'Empaq. Empresa'
      FieldName = 'EMPAQUETADO_EMPRESA'
      Origin = 'EMPAQUETADO_EMPRESA'
    end
    object QCabeceraDIR_RECOGIDA_MANUAL: TMemoField
      DisplayLabel = 'Dir. Recogida Manual'
      FieldName = 'DIR_RECOGIDA_MANUAL'
      Origin = 'DIR_RECOGIDA_MANUAL'
      BlobType = ftMemo
    end
    object QCabeceraDIR_ENTREGA_MANUAL: TMemoField
      DisplayLabel = 'Dir. Entrega Manual'
      FieldName = 'DIR_ENTREGA_MANUAL'
      Origin = 'DIR_ENTREGA_MANUAL'
      BlobType = ftMemo
    end
    object QCabeceraEQUIPO_RECOGIDA: TStringField
      DisplayLabel = 'Equipo Recogida'
      FieldName = 'EQUIPO_RECOGIDA'
      Origin = 'EQUIPO_RECOGIDA'
      Size = 40
    end
    object QCabeceraEQUIPO_ENTREGA: TStringField
      DisplayLabel = 'Equipo Entrega'
      FieldName = 'EQUIPO_ENTREGA'
      Origin = 'EQUIPO_ENTREGA'
      Size = 40
    end
    object QCabeceraMATRICULA_RECOGIDA: TStringField
      DisplayLabel = 'Matr. Recogida'
      FieldName = 'MATRICULA_RECOGIDA'
      Origin = 'MATRICULA_RECOGIDA'
      Size = 40
    end
    object QCabeceraMATRICULA_ENTREGA: TStringField
      DisplayLabel = 'Mat. Entrega'
      FieldName = 'MATRICULA_ENTREGA'
      Origin = 'MATRICULA_ENTREGA'
      Size = 40
    end
    object QCabeceraFECHA_RECOGIDA_MANUAL: TSQLTimeStampField
      DisplayLabel = 'Fec. Recogida Manual'
      FieldName = 'FECHA_RECOGIDA_MANUAL'
      Origin = 'FECHA_RECOGIDA_MANUAL'
    end
    object QCabeceraFECHA_ENTREGA_MANUAL: TSQLTimeStampField
      FieldName = 'FECHA_ENTREGA_MANUAL'
      Origin = 'FECHA_ENTREGA_MANUAL'
    end
    object QCabeceraUSUARIO_CREACION: TSmallintField
      FieldName = 'USUARIO_CREACION'
      Origin = 'USUARIO_CREACION'
    end
    object QCabeceraID_TIPO_GIRO_CLIENTE: TIntegerField
      FieldName = 'ID_TIPO_GIRO_CLIENTE'
      Origin = 'ID_TIPO_GIRO_CLIENTE'
    end
    object QCabeceraCODIGO_GIRO_CLIENTE: TIntegerField
      FieldName = 'CODIGO_GIRO_CLIENTE'
      Origin = 'CODIGO_GIRO_CLIENTE'
    end
    object QCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField
      FieldName = 'ID_TIPO_GIRO_EMPRESA'
      Origin = 'ID_TIPO_GIRO_EMPRESA'
    end
    object QCabeceraCODIGO_GIRO_EMPRESA: TIntegerField
      FieldName = 'CODIGO_GIRO_EMPRESA'
      Origin = 'CODIGO_GIRO_EMPRESA'
    end
    object QCabeceraINDTRASLADO: TIntegerField
      FieldName = 'INDTRASLADO'
      Origin = 'INDTRASLADO'
    end
    object QCabeceraTPOIMPRESION: TStringField
      FieldName = 'TPOIMPRESION'
      Origin = 'TPOIMPRESION'
      Size = 10
    end
    object QCabeceraCARTA_PORTE_TRANSPORTISTA: TIntegerField
      FieldName = 'CARTA_PORTE_TRANSPORTISTA'
      Origin = 'CARTA_PORTE_TRANSPORTISTA'
    end
    object QCabeceraCOD_MOTIVO_ABONO: TIntegerField
      FieldName = 'COD_MOTIVO_ABONO'
      Origin = 'COD_MOTIVO_ABONO'
    end
    object QCabeceraMODO_IVA: TSmallintField
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
    end
    object QCabeceraID_FICHA_TECNICA: TIntegerField
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
    end
    object QCabeceraDIA_PAGO_1: TSmallintField
      FieldName = 'DIA_PAGO_1'
      Origin = 'DIA_PAGO_1'
    end
    object QCabeceraDIA_PAGO_2: TSmallintField
      FieldName = 'DIA_PAGO_2'
      Origin = 'DIA_PAGO_2'
    end
    object QCabeceraDIA_PAGO_3: TSmallintField
      FieldName = 'DIA_PAGO_3'
      Origin = 'DIA_PAGO_3'
    end
    object QCabeceraTituloMoneda: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloMoneda'
      Calculated = True
    end
    object QCabeceraTituloAgente: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloAgente'
      Calculated = True
    end
    object QCabeceraTituloTransportista: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloTransportista'
      Calculated = True
    end
    object QCabeceraTituloFormaPago: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloFormaPago'
      Calculated = True
    end
    object QCabeceraTituloTarifa: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloTarifa'
      Calculated = True
    end
    object QCabeceraTituloAlmacen: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloAlmacen'
      Calculated = True
    end
    object QCabeceraTituloRango: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloRango'
      Calculated = True
    end
    object QCabeceraTituloIndice: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloIndice'
      Calculated = True
    end
    object QCabeceraTituloPorte: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloPorte'
      Calculated = True
    end
  end
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 112
  end
  object QDetalle: TFDQuery
    AfterOpen = QDetalleAfterOpen
    BeforePost = QDetalleBeforePost
    AfterPost = QDetalleAfterPost
    AfterScroll = QDetalleAfterScroll
    OnCalcFields = QDetalleCalcFields
    OnNewRecord = QDetalleNewRecord
    IndexFieldNames = 'ID_S'
    MasterSource = DSCabecera
    MasterFields = 'ID_S'
    DetailFields = 'ID_S'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM VER_DETALLE_ALBARAN'
      'WHERE'
      'ID_S = :ID_S '
      'ORDER BY ORDEN')
    Left = 64
    Top = 200
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = 53
      end>
    object QDetalleEMPRESA: TSmallintField
      DisplayLabel = 'Empresa'
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QDetalleEJERCICIO: TSmallintField
      DisplayLabel = 'Ejercicio'
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QDetalleCANAL: TSmallintField
      DisplayLabel = 'Canal'
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QDetalleSERIE: TStringField
      DisplayLabel = 'Serie'
      FieldName = 'SERIE'
      Origin = 'SERIE'
      Size = 10
    end
    object QDetalleTIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Size = 3
    end
    object QDetalleRIG: TIntegerField
      DisplayLabel = 'Nro. Doc.'
      FieldName = 'RIG'
      Origin = 'RIG'
    end
    object QDetalleLINEA: TIntegerField
      DisplayLabel = 'L'#237'nea'
      FieldName = 'LINEA'
      Origin = 'LINEA'
    end
    object QDetalleALMACEN: TStringField
      DisplayLabel = 'Alm.'
      FieldName = 'ALMACEN'
      Origin = 'ALMACEN'
      FixedChar = True
      Size = 3
    end
    object QDetalleARTICULO: TStringField
      DisplayLabel = 'Art'#237'culo'
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Size = 15
    end
    object QDetalleTITULO: TStringField
      DisplayLabel = 'Desc. Art'#237'culo'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 256
    end
    object QDetalleUNIDADES: TFloatField
      DisplayLabel = 'Unidades'
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QDetallePRECIO: TFloatField
      DisplayLabel = 'Precio'
      FieldName = 'PRECIO'
      Origin = 'PRECIO'
    end
    object QDetallePIEZAS_X_BULTO: TSmallintField
      DisplayLabel = 'Piezas x Bulto'
      FieldName = 'PIEZAS_X_BULTO'
      Origin = 'PIEZAS_X_BULTO'
    end
    object QDetalleBULTOS: TSmallintField
      DisplayLabel = 'Bultos'
      FieldName = 'BULTOS'
      Origin = 'BULTOS'
    end
    object QDetalleDESCUENTO: TCurrencyField
      DisplayLabel = 'Desc.'
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
    end
    object QDetalleDESCUENTO_2: TCurrencyField
      DisplayLabel = 'Desc. 2'
      FieldName = 'DESCUENTO_2'
      Origin = 'DESCUENTO_2'
    end
    object QDetalleDESCUENTO_3: TCurrencyField
      DisplayLabel = 'Desc. 3'
      FieldName = 'DESCUENTO_3'
      Origin = 'DESCUENTO_3'
    end
    object QDetalleCOMISION: TCurrencyField
      DisplayLabel = 'Comisi'#243'n'
      FieldName = 'COMISION'
      Origin = 'COMISION'
    end
    object QDetalleP_COSTE: TFloatField
      DisplayLabel = 'P. Coste'
      FieldName = 'P_COSTE'
      Origin = 'P_COSTE'
    end
    object QDetalleM_MOV_STOCK: TIntegerField
      DisplayLabel = 'Nro. Mov. Stock'
      FieldName = 'M_MOV_STOCK'
      Origin = 'M_MOV_STOCK'
    end
    object QDetalleTIPO_IVA: TSmallintField
      DisplayLabel = 'Tipo IVA'
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
    end
    object QDetalleP_IVA: TCurrencyField
      DisplayLabel = '% IVA'
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
    end
    object QDetalleP_RECARGO: TCurrencyField
      DisplayLabel = '% Rec.'
      FieldName = 'P_RECARGO'
      Origin = 'P_RECARGO'
    end
    object QDetalleBRUTO: TFloatField
      DisplayLabel = 'Bruto'
      FieldName = 'BRUTO'
      Origin = 'BRUTO'
    end
    object QDetalleB_COMISION: TFloatField
      DisplayLabel = 'B. Comisi'#243'n'
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
    end
    object QDetalleB_IMPONIBLE: TFloatField
      DisplayLabel = 'B. Imponible'
      FieldName = 'B_IMPONIBLE'
      Origin = 'B_IMPONIBLE'
    end
    object QDetalleI_DESCUENTO: TFloatField
      DisplayLabel = 'Imp. Dto.'
      FieldName = 'I_DESCUENTO'
      Origin = 'I_DESCUENTO'
    end
    object QDetalleB_DTO_LINEA: TFloatField
      DisplayLabel = 'B. Dto. L'#237'nea'
      FieldName = 'B_DTO_LINEA'
      Origin = 'B_DTO_LINEA'
    end
    object QDetalleI_COMISION: TFloatField
      DisplayLabel = 'Imp. Comisi'#243'n'
      FieldName = 'I_COMISION'
      Origin = 'I_COMISION'
    end
    object QDetalleC_IVA: TFloatField
      DisplayLabel = 'C. IVA'
      FieldName = 'C_IVA'
      Origin = 'C_IVA'
    end
    object QDetalleC_RECARGO: TFloatField
      DisplayLabel = 'C. Recargo'
      FieldName = 'C_RECARGO'
      Origin = 'C_RECARGO'
    end
    object QDetalleT_COSTE: TFloatField
      DisplayLabel = 'T. Coste'
      FieldName = 'T_COSTE'
      Origin = 'T_COSTE'
    end
    object QDetalleM_BRUTO: TFloatField
      DisplayLabel = 'M. Bruto'
      FieldName = 'M_BRUTO'
      Origin = 'M_BRUTO'
    end
    object QDetalleLIQUIDO: TFloatField
      DisplayLabel = 'L'#237'quido'
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QDetalleENTRADA: TIntegerField
      DisplayLabel = 'Entrada'
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QDetalleNOTAS: TMemoField
      DisplayLabel = 'Notas'
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QDetalleNOTAS2: TMemoField
      DisplayLabel = 'Notas 2'
      FieldName = 'NOTAS2'
      Origin = 'NOTAS2'
      BlobType = ftMemo
    end
    object QDetalleUNIDADES_EXT: TFloatField
      DisplayLabel = 'Uds. Ext.'
      FieldName = 'UNIDADES_EXT'
      Origin = 'UNIDADES_EXT'
    end
    object QDetalleTOTAL_UNIDADES_EXT: TFloatField
      DisplayLabel = 'Tot. Uds. Ext.'
      FieldName = 'TOTAL_UNIDADES_EXT'
      Origin = 'TOTAL_UNIDADES_EXT'
    end
    object QDetalleNSERIE: TStringField
      DisplayLabel = 'Nro. Serie'
      FieldName = 'NSERIE'
      Origin = 'NSERIE'
      Size = 25
    end
    object QDetalleUNIDADES_SEC: TFloatField
      DisplayLabel = 'Uds. Sec.'
      FieldName = 'UNIDADES_SEC'
      Origin = 'UNIDADES_SEC'
    end
    object QDetalleID_DETALLES_S: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'ID_DETALLES_S'
      Origin = 'ID_DETALLES_S'
    end
    object QDetalleID_S: TIntegerField
      DisplayLabel = 'ID Cab'
      FieldName = 'ID_S'
      Origin = 'ID_S'
    end
    object QDetalleID_A: TIntegerField
      DisplayLabel = 'ID Art.'
      FieldName = 'ID_A'
      Origin = 'ID_A'
    end
    object QDetalleID_C_A: TIntegerField
      DisplayLabel = 'ID Art. Can.'
      FieldName = 'ID_C_A'
      Origin = 'ID_C_A'
    end
    object QDetalleNO_FABRICACION_KRI: TStringField
      DisplayLabel = 'No Fabricaci'#243'n'
      FieldName = 'NO_FABRICACION_KRI'
      Origin = 'NO_FABRICACION_KRI'
      Size = 15
    end
    object QDetalleUNIDADES_FACTURADAS: TFloatField
      DisplayLabel = 'Uds. Facturadas'
      FieldName = 'UNIDADES_FACTURADAS'
      Origin = 'UNIDADES_FACTURADAS'
    end
    object QDetalleLINEA_SERVIDA: TSmallintField
      DisplayLabel = 'L'#237'nea Serv.'
      FieldName = 'LINEA_SERVIDA'
      Origin = 'LINEA_SERVIDA'
    end
    object QDetalleCAJA_EDI: TIntegerField
      DisplayLabel = 'Caja EDI'
      FieldName = 'CAJA_EDI'
      Origin = 'CAJA_EDI'
    end
    object QDetalleTIPO_CAJA_EDI: TStringField
      DisplayLabel = 'Tipo Caja EDI'
      FieldName = 'TIPO_CAJA_EDI'
      Origin = 'TIPO_CAJA_EDI'
      Size = 5
    end
    object QDetalleCOMISION_LINEAL: TFloatField
      DisplayLabel = 'Com. Lineal'
      FieldName = 'COMISION_LINEAL'
      Origin = 'COMISION_LINEAL'
    end
    object QDetalleI_COMISION_LINEAL: TFloatField
      DisplayLabel = 'Imp. Com. Lineal'
      FieldName = 'I_COMISION_LINEAL'
      Origin = 'I_COMISION_LINEAL'
    end
    object QDetalleFECHA_PRE_DET: TSQLTimeStampField
      DisplayLabel = 'Fecha Prevista'
      FieldName = 'FECHA_PRE_DET'
      Origin = 'FECHA_PRE_DET'
    end
    object QDetalleFECHA_REC_DET: TSQLTimeStampField
      DisplayLabel = 'Fecha Recepci'#243'n'
      FieldName = 'FECHA_REC_DET'
      Origin = 'FECHA_REC_DET'
    end
    object QDetalleTITULO_IDIOMA: TStringField
      DisplayLabel = 'Desc. Idioma'
      FieldName = 'TITULO_IDIOMA'
      Origin = 'TITULO_IDIOMA'
      Size = 256
    end
    object QDetalleTIPO_LINEA_KRI: TIntegerField
      DisplayLabel = 'Tipo L'#237'nea'
      FieldName = 'TIPO_LINEA_KRI'
      Origin = 'TIPO_LINEA_KRI'
    end
    object QDetalleORDEN: TIntegerField
      DisplayLabel = 'Orden'
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
    end
    object QDetalleTIPO_LINEA: TStringField
      DisplayLabel = 'Tipo L'#237'nea'
      FieldName = 'TIPO_LINEA'
      Origin = 'TIPO_LINEA'
      FixedChar = True
      Size = 3
    end
    object QDetallePROC_PROMOCION: TSmallintField
      DisplayLabel = 'Proc. Prom.'
      FieldName = 'PROC_PROMOCION'
      Origin = 'PROC_PROMOCION'
    end
    object QDetalleORIGEN: TIntegerField
      DisplayLabel = 'Origen'
      FieldName = 'ORIGEN'
      Origin = 'ORIGEN'
    end
    object QDetalleID_P: TIntegerField
      DisplayLabel = 'ID P.'
      FieldName = 'ID_P'
      Origin = 'ID_P'
    end
    object QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField
      DisplayLabel = 'Aplica Uds Sec.'
      FieldName = 'APLICA_UNIDADES_SECUNDARIAS'
      Origin = 'APLICA_UNIDADES_SECUNDARIAS'
    end
    object QDetallePROYECTO: TIntegerField
      DisplayLabel = 'Proyecto'
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QDetalleLINEA_RELACION: TSmallintField
      DisplayLabel = 'L'#237'nea Rel.'
      FieldName = 'LINEA_RELACION'
      Origin = 'LINEA_RELACION'
    end
    object QDetalleCRC_NOTAS: TStringField
      DisplayLabel = 'CRC Notas'
      FieldName = 'CRC_NOTAS'
      Origin = 'CRC_NOTAS'
      Size = 15
    end
    object QDetalleCRC_NOTAS2: TStringField
      DisplayLabel = 'CRC Notas 2'
      FieldName = 'CRC_NOTAS2'
      Origin = 'CRC_NOTAS2'
      Size = 15
    end
    object QDetallePRO_NUM_PLANO: TStringField
      DisplayLabel = 'Nro. Plano'
      FieldName = 'PRO_NUM_PLANO'
      Origin = 'PRO_NUM_PLANO'
      Size = 35
    end
    object QDetalleTIPO_UNIDAD_LOGISTICA: TStringField
      DisplayLabel = 'Tipo UL'
      FieldName = 'TIPO_UNIDAD_LOGISTICA'
      Origin = 'TIPO_UNIDAD_LOGISTICA'
      Size = 5
    end
    object QDetalleTITULO_UNIDAD_LOGISTICA: TStringField
      DisplayLabel = 'T'#237'tulo UL'
      FieldName = 'TITULO_UNIDAD_LOGISTICA'
      Origin = 'TITULO_UNIDAD_LOGISTICA'
      Size = 35
    end
    object QDetalleU_POR_U_LOGISTICA: TFloatField
      DisplayLabel = 'Uds./U.Log.'
      FieldName = 'U_POR_U_LOGISTICA'
      Origin = 'U_POR_U_LOGISTICA'
    end
    object QDetalleRELACIONAR_U_LOGISTICA: TSmallintField
      DisplayLabel = 'Rel. U. Log.'
      FieldName = 'RELACIONAR_U_LOGISTICA'
      Origin = 'RELACIONAR_U_LOGISTICA'
    end
    object QDetalleUNIDADES_LOGISTICAS: TFloatField
      DisplayLabel = 'Unidades Log.'
      FieldName = 'UNIDADES_LOGISTICAS'
      Origin = 'UNIDADES_LOGISTICAS'
    end
    object QDetalleID_UBICACION: TIntegerField
      DisplayLabel = 'ID Ubic.'
      FieldName = 'ID_UBICACION'
      Origin = 'ID_UBICACION'
    end
    object QDetalleCOMPOSICION: TStringField
      DisplayLabel = 'Composicion'
      FieldName = 'COMPOSICION'
      Origin = 'COMPOSICION'
    end
    object QDetalleID_A_UBICACION: TIntegerField
      DisplayLabel = 'ID Ubic. Art.'
      FieldName = 'ID_A_UBICACION'
      Origin = 'ID_A_UBICACION'
    end
    object QDetalleUNIDADES_UB: TFloatField
      DisplayLabel = 'Uds. Ubic.'
      FieldName = 'UNIDADES_UB'
      Origin = 'UNIDADES_UB'
    end
    object QDetalleALMACEN_UB: TStringField
      DisplayLabel = 'Alm. Ubic.'
      FieldName = 'ALMACEN_UB'
      Origin = 'ALMACEN_UB'
      FixedChar = True
      Size = 3
    end
    object QDetalleCALLE: TStringField
      DisplayLabel = 'Calle'
      FieldName = 'CALLE'
      Origin = 'CALLE'
      FixedChar = True
      Size = 3
    end
    object QDetalleESTANTERIA: TStringField
      DisplayLabel = 'Estanteria'
      FieldName = 'ESTANTERIA'
      Origin = 'ESTANTERIA'
      FixedChar = True
      Size = 3
    end
    object QDetalleREPISA: TStringField
      DisplayLabel = 'Repisa'
      FieldName = 'REPISA'
      Origin = 'REPISA'
      FixedChar = True
      Size = 3
    end
    object QDetallePOSICION: TStringField
      DisplayLabel = 'Posicion'
      FieldName = 'POSICION'
      Origin = 'POSICION'
      FixedChar = True
      Size = 3
    end
    object QDetalleLOTE_SIMPLE: TStringField
      DisplayLabel = 'Lote'
      FieldName = 'LOTE_SIMPLE'
      Origin = 'LOTE_SIMPLE'
    end
    object QDetalleDIRECCION_ENTREGA: TSmallintField
      DisplayLabel = 'Dir. Entrega'
      FieldName = 'DIRECCION_ENTREGA'
      Origin = 'DIRECCION_ENTREGA'
    end
    object QDetallePAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
    end
    object QDetalleCOSTE_ADICIONAL: TFloatField
      DisplayLabel = 'Coste Adic.'
      FieldName = 'COSTE_ADICIONAL'
      Origin = 'COSTE_ADICIONAL'
    end
    object QDetalleID_IMAGEN: TIntegerField
      DisplayLabel = 'Id Imagen'
      FieldName = 'ID_IMAGEN'
      Origin = 'ID_IMAGEN'
    end
    object QDetalleCODIGO_CLIENTE: TStringField
      DisplayLabel = 'Cod. Cliente'
      FieldName = 'CODIGO_CLIENTE'
      Origin = 'CODIGO_CLIENTE'
      Size = 40
    end
    object QDetalleTITULO_CLIENTE: TStringField
      DisplayLabel = 'Titulo Segun Cli.'
      FieldName = 'TITULO_CLIENTE'
      Origin = 'TITULO_CLIENTE'
      Size = 256
    end
    object QDetalleMANIPULACION: TSmallintField
      DisplayLabel = 'Man.'
      FieldName = 'MANIPULACION'
      Origin = 'MANIPULACION'
    end
    object QDetalleALFA_1: TStringField
      DisplayLabel = 'Alfa 1'
      FieldName = 'ALFA_1'
      Origin = 'ALFA_1'
      Size = 40
    end
    object QDetalleALFA_2: TStringField
      DisplayLabel = 'Alfa 2'
      FieldName = 'ALFA_2'
      Origin = 'ALFA_2'
      Size = 40
    end
    object QDetalleALFA_3: TStringField
      FieldName = 'ALFA_3'
      Origin = 'ALFA_3'
      Size = 40
    end
    object QDetalleALFA_4: TStringField
      FieldName = 'ALFA_4'
      Origin = 'ALFA_4'
      Size = 40
    end
    object QDetalleALFA_5: TStringField
      FieldName = 'ALFA_5'
      Origin = 'ALFA_5'
      Size = 40
    end
    object QDetalleALFA_6: TStringField
      FieldName = 'ALFA_6'
      Origin = 'ALFA_6'
      Size = 40
    end
    object QDetalleALFA_7: TStringField
      FieldName = 'ALFA_7'
      Origin = 'ALFA_7'
      Size = 40
    end
    object QDetalleALFA_8: TStringField
      FieldName = 'ALFA_8'
      Origin = 'ALFA_8'
      Size = 40
    end
    object QDetalleINVERSION_SUJETO_PASIVO: TSmallintField
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object QDetalleDECIMALES_UNIDADES: TSmallintField
      FieldName = 'DECIMALES_UNIDADES'
      Origin = 'DECIMALES_UNIDADES'
    end
    object QDetalleSIGNO_UNIDADES: TStringField
      FieldName = 'SIGNO_UNIDADES'
      Origin = 'SIGNO_UNIDADES'
      Size = 3
    end
    object QDetalleTIPO_IMPUESTO_ADICIONAL: TSmallintField
      FieldName = 'TIPO_IMPUESTO_ADICIONAL'
      Origin = 'TIPO_IMPUESTO_ADICIONAL'
    end
    object QDetalleP_IMPUESTO_ADICIONAL: TCurrencyField
      FieldName = 'P_IMPUESTO_ADICIONAL'
      Origin = 'P_IMPUESTO_ADICIONAL'
    end
    object QDetalleLOTEABLE: TSmallintField
      FieldName = 'LOTEABLE'
      Origin = 'LOTEABLE'
    end
    object QDetalleCANT_LOTE: TFloatField
      FieldName = 'CANT_LOTE'
      Origin = 'CANT_LOTE'
    end
    object QDetalleID_LOTE: TIntegerField
      FieldName = 'ID_LOTE'
      Origin = 'ID_LOTE'
    end
    object QDetalleLOTE: TStringField
      FieldName = 'LOTE'
      Origin = 'LOTE'
    end
    object QDetallePESO: TFloatField
      FieldName = 'PESO'
      Origin = 'PESO'
    end
    object QDetallePESO_TOTAL: TFloatField
      FieldName = 'PESO_TOTAL'
      Origin = 'PESO_TOTAL'
    end
    object QDetallePESO_REAL: TFloatField
      FieldName = 'PESO_REAL'
      Origin = 'PESO_REAL'
    end
    object QDetalleECOTASA: TFloatField
      FieldName = 'ECOTASA'
      Origin = 'ECOTASA'
    end
    object QDetalleREQUIERE_LOTE_SIMPLE: TSmallintField
      FieldName = 'REQUIERE_LOTE_SIMPLE'
      Origin = 'REQUIERE_LOTE_SIMPLE'
    end
    object QDetalleCONTROL_STOCK: TSmallintField
      FieldName = 'CONTROL_STOCK'
      Origin = 'CONTROL_STOCK'
    end
    object QDetalleMARGEN: TFloatField
      FieldKind = fkCalculated
      FieldName = 'MARGEN'
      Calculated = True
    end
    object QDetalleSTOCK_ALM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCK_ALM'
      Calculated = True
    end
    object QDetalleSTOCK_ALM2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCK_ALM2'
      Calculated = True
    end
    object QDetalleSTOCK_ALM3: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCK_ALM3'
      Calculated = True
    end
    object QDetalleSTOCKV_ALM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCKV_ALM'
      Calculated = True
    end
    object QDetalleSTOCKV_ALM2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCKV_ALM2'
      Calculated = True
    end
    object QDetalleSTOCKV_ALM3: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCKV_ALM3'
      Calculated = True
    end
    object QDetalleSTOCKR_ALM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCKR_ALM'
      Calculated = True
    end
    object QDetalleSTOCKR_ALM2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCKR_ALM2'
      Calculated = True
    end
    object QDetalleSTOCKR_ALM3: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCKR_ALM3'
      Calculated = True
    end
    object QDetalleSTOCKM_ALM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCKM_ALM'
      Calculated = True
    end
    object QDetalleSTOCKM_ALM2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCKM_ALM2'
      Calculated = True
    end
    object QDetalleSTOCKM_ALM3: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCKM_ALM3'
      Calculated = True
    end
    object QDetalleSTOCK: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCK'
      Calculated = True
    end
    object QDetalleSTOCK_VIRTUAL: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCK_VIRTUAL'
      Calculated = True
    end
    object QDetalleSTOCK_MONTURAS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCK_MONTURAS'
      Calculated = True
    end
    object QDetalleSTOCK_REF_BASE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCK_REF_BASE'
      Calculated = True
    end
    object QDetalleSTOCK_REAL: TFloatField
      FieldKind = fkCalculated
      FieldName = 'STOCK_REAL'
      Calculated = True
    end
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_CABECERAS_ALBARAN '
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,ALMACEN,MONEDA,FECHA,TERCERO,TITU' +
        'LO,'
      
        'DIRECCION,CODIGO_POSTAL,LOCALIDAD,CLIENTE,CONTACTO,SU_REFERENCIA' +
        ',FORMA_PAGO,BANCO,CAMPANYA,'
      
        'NOTAS,ESTADO,BULTOS,LINEAS,BRUTO,I_DTO_LINEAS,S_BASES,M_BRUTO,C_' +
        'TOTAL,AGENTE,'
      
        'S_CUOTA_IVA,S_CUOTA_RE,B_DTO_LINEAS,DTO_PP,DTO_CIAL,I_DTO_CIAL,I' +
        '_DTO_PP,B_COMISION,I_COMISION,POR_FINANCIACION,'
      
        'I_FINANCIACION,ENTRADA,TRANSPORTISTA,I_BASE_RETENCION,P_RETENCIO' +
        'N,I_RETENCION,TIPO_IRPF,A_IRPF,TOTAL_A_COBRAR,'
      
        'NOMBRE_COMERCIAL,PORTES,TARIFA,ID_S,BULTOS_KRI,GARANTIA,AGRUPACI' +
        'ON_KRI,ALMACEN_DEPOSITO,NUM_MOV_DEPOSITO,DEPOSITO,'
      
        'DEVOLUCION_DEPOSITO,IDIOMA,TIPO_PORTES,POR_PORTES,I_PORTES,I_POR' +
        'TES_CANAL,RANGO,INDICE,CAMBIO_FIJO,VALOR_CAMB_FIJO,'
      
        'PROYECTO,NOTAS_INTERNAS_KRI,TIPO_LINEA_KRI,MODIFICA_DOC,ALBARAN_' +
        'VALORADO,FECHA_SERVIDO,Z_REF_CLIENTE,EMPLEADO_RESPONSABLE,'
      
        'EMPLEADO_ATENCION,DOCUMENTO_MUESTRAS,FACTURABLE,INVERSION_SUJETO' +
        '_PASIVO,ENTRADA_FACTURACION,COMPRADOR_EDI,FOLIO,TIPO_DOC_TRIBUTA' +
        'RIO,'
      
        'SII_FMA_PAGO,TIPO_VENTA,ID_TIPO_DESPACHO,FECHA_ENTREGA_REPARTO,Z' +
        '_OBSERVACION,EMPAQUETADO_EMPRESA,DIR_RECOGIDA_MANUAL,DIR_ENTREGA' +
        '_MANUAL,EQUIPO_RECOGIDA,'
      
        'EQUIPO_ENTREGA,MATRICULA_RECOGIDA,MATRICULA_ENTREGA,FECHA_RECOGI' +
        'DA_MANUAL,FECHA_ENTREGA_MANUAL,USUARIO_CREACION,ID_TIPO_GIRO_CLI' +
        'ENTE,CODIGO_GIRO_CLIENTE,ID_TIPO_GIRO_EMPRESA,CODIGO_GIRO_EMPRES' +
        'A,'
      
        'INDTRASLADO,TPOIMPRESION,CARTA_PORTE_TRANSPORTISTA,COD_MOTIVO_AB' +
        'ONO,MODO_IVA)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:ALMACEN,:MONEDA,:FECHA,:TER' +
        'CERO,:TITULO,'
      
        ':DIRECCION,:CODIGO_POSTAL,:LOCALIDAD,:CLIENTE,:CONTACTO,:SU_REFE' +
        'RENCIA,:FORMA_PAGO,:BANCO,:CAMPANYA,'
      
        ':NOTAS,:ESTADO,:BULTOS,:LINEAS,:BRUTO,:I_DTO_LINEAS,:S_BASES,:M_' +
        'BRUTO,:C_TOTAL,:AGENTE,'
      
        ':S_CUOTA_IVA,:S_CUOTA_RE,:B_DTO_LINEAS,:DTO_PP,:DTO_CIAL,:I_DTO_' +
        'CIAL,:I_DTO_PP,:B_COMISION,:I_COMISION,:POR_FINANCIACION,'
      
        ':I_FINANCIACION,:ENTRADA,:TRANSPORTISTA,:I_BASE_RETENCION,:P_RET' +
        'ENCION,:I_RETENCION,:TIPO_IRPF,:A_IRPF,:TOTAL_A_COBRAR,'
      
        ':NOMBRE_COMERCIAL,:PORTES,:TARIFA,:ID_S,:BULTOS_KRI,:GARANTIA,:A' +
        'GRUPACION_KRI,:ALMACEN_DEPOSITO,:NUM_MOV_DEPOSITO,:DEPOSITO,'
      
        ':DEVOLUCION_DEPOSITO,:IDIOMA,:TIPO_PORTES,:POR_PORTES,:I_PORTES,' +
        ':I_PORTES_CANAL,:RANGO,:INDICE,:CAMBIO_FIJO,:VALOR_CAMB_FIJO,'
      
        ':PROYECTO,:NOTAS_INTERNAS_KRI,:TIPO_LINEA_KRI,:MODIFICA_DOC,:ALB' +
        'ARAN_VALORADO,:FECHA_SERVIDO,:Z_REF_CLIENTE,:EMPLEADO_RESPONSABL' +
        'E,'
      
        ':EMPLEADO_ATENCION,:DOCUMENTO_MUESTRAS,:FACTURABLE,:INVERSION_SU' +
        'JETO_PASIVO,:ENTRADA_FACTURACION,:COMPRADOR_EDI,:FOLIO,:TIPO_DOC' +
        '_TRIBUTARIO,'
      
        ':SII_FMA_PAGO,:TIPO_VENTA,:ID_TIPO_DESPACHO,:FECHA_ENTREGA_REPAR' +
        'TO,:Z_OBSERVACION,:EMPAQUETADO_EMPRESA,:DIR_RECOGIDA_MANUAL,:DIR' +
        '_ENTREGA_MANUAL,:EQUIPO_RECOGIDA,'
      
        ':EQUIPO_ENTREGA,:MATRICULA_RECOGIDA,:MATRICULA_ENTREGA,:FECHA_RE' +
        'COGIDA_MANUAL,:FECHA_ENTREGA_MANUAL,:USUARIO_CREACION,:ID_TIPO_G' +
        'IRO_CLIENTE,:CODIGO_GIRO_CLIENTE,:ID_TIPO_GIRO_EMPRESA,:CODIGO_G' +
        'IRO_EMPRESA,'
      
        ':INDTRASLADO,:TPOIMPRESION,:CARTA_PORTE_TRANSPORTISTA,:COD_MOTIV' +
        'O_ABONO,:MODO_IVA)'
      '')
    ModifySQL.Strings = (
      'UPDATE VER_CABECERAS_ALBARAN '
      'SET'
      '  EMPRESA=:EMPRESA '
      '  ,EJERCICIO=:EJERCICIO '
      '  ,CANAL=:CANAL '
      '  ,SERIE=:SERIE '
      '  ,TIPO=:TIPO '
      '  ,RIG=:RIG '
      '  ,ALMACEN=:ALMACEN '
      '  ,MONEDA=:MONEDA '
      '  ,FECHA=:FECHA '
      '  ,TERCERO=:TERCERO '
      '  ,TITULO=:TITULO '
      '  ,DIRECCION=:DIRECCION '
      '  ,CODIGO_POSTAL=:CODIGO_POSTAL '
      '  ,LOCALIDAD=:LOCALIDAD '
      '  ,CLIENTE=:CLIENTE '
      '  ,CONTACTO=:CONTACTO '
      '  ,SU_REFERENCIA=:SU_REFERENCIA '
      '  ,FORMA_PAGO=:FORMA_PAGO '
      '  ,BANCO=:BANCO '
      '  ,CAMPANYA=:CAMPANYA '
      '  ,NOTAS=:NOTAS '
      '  ,ESTADO=:ESTADO '
      '  ,BULTOS=:BULTOS '
      '  ,LINEAS=:LINEAS '
      '  ,BRUTO=:BRUTO '
      '  ,I_DTO_LINEAS=:I_DTO_LINEAS '
      '  ,S_BASES=:S_BASES '
      '  ,M_BRUTO=:M_BRUTO '
      '  ,C_TOTAL=:C_TOTAL '
      '  ,AGENTE=:AGENTE '
      '  ,S_CUOTA_IVA=:S_CUOTA_IVA '
      '  ,S_CUOTA_RE=:S_CUOTA_RE '
      '  ,B_DTO_LINEAS=:B_DTO_LINEAS '
      '  ,DTO_PP=:DTO_PP '
      '  ,DTO_CIAL=:DTO_CIAL '
      '  ,I_DTO_CIAL=:I_DTO_CIAL '
      '  ,I_DTO_PP=:I_DTO_PP '
      '  ,B_COMISION=:B_COMISION '
      '  ,I_COMISION=:I_COMISION '
      '  ,POR_FINANCIACION=:POR_FINANCIACION '
      '  ,I_FINANCIACION=:I_FINANCIACION '
      '  ,ENTRADA=:ENTRADA '
      '  ,TRANSPORTISTA=:TRANSPORTISTA '
      '  ,I_BASE_RETENCION=:I_BASE_RETENCION '
      '  ,P_RETENCION=:P_RETENCION '
      '  ,I_RETENCION=:I_RETENCION '
      '  ,TIPO_IRPF=:TIPO_IRPF '
      '  ,A_IRPF=:A_IRPF '
      '  ,TOTAL_A_COBRAR=:TOTAL_A_COBRAR '
      '  ,NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,PORTES=:PORTES '
      '  ,TARIFA=:TARIFA '
      '  ,BULTOS_KRI=:BULTOS_KRI '
      '  ,GARANTIA=:GARANTIA '
      '  ,AGRUPACION_KRI=:AGRUPACION_KRI '
      '  ,ALMACEN_DEPOSITO=:ALMACEN_DEPOSITO '
      '  ,NUM_MOV_DEPOSITO=:NUM_MOV_DEPOSITO '
      '  ,DEPOSITO=:DEPOSITO '
      '  ,DEVOLUCION_DEPOSITO=:DEVOLUCION_DEPOSITO '
      '  ,IDIOMA=:IDIOMA '
      '  ,TIPO_PORTES=:TIPO_PORTES '
      '  ,POR_PORTES=:POR_PORTES '
      '  ,I_PORTES=:I_PORTES '
      '  ,I_PORTES_CANAL=:I_PORTES_CANAL '
      '  ,RANGO=:RANGO '
      '  ,INDICE=:INDICE '
      '  ,CAMBIO_FIJO=:CAMBIO_FIJO '
      '  ,VALOR_CAMB_FIJO=:VALOR_CAMB_FIJO '
      '  ,PROYECTO=:PROYECTO '
      '  ,NOTAS_INTERNAS_KRI=:NOTAS_INTERNAS_KRI '
      '  ,TIPO_LINEA_KRI=:TIPO_LINEA_KRI '
      '  ,MODIFICA_DOC=:MODIFICA_DOC '
      '  ,ALBARAN_VALORADO=:ALBARAN_VALORADO '
      '  ,FECHA_SERVIDO=:FECHA_SERVIDO '
      '  ,Z_REF_CLIENTE=:Z_REF_CLIENTE '
      '  ,EMPLEADO_RESPONSABLE=:EMPLEADO_RESPONSABLE '
      '  ,EMPLEADO_ATENCION=:EMPLEADO_ATENCION '
      '  ,DOCUMENTO_MUESTRAS=:DOCUMENTO_MUESTRAS '
      '  ,FACTURABLE=:FACTURABLE '
      '  ,INVERSION_SUJETO_PASIVO=:INVERSION_SUJETO_PASIVO '
      '  ,ENTRADA_FACTURACION=:ENTRADA_FACTURACION '
      '  ,COMPRADOR_EDI=:COMPRADOR_EDI '
      '  ,FOLIO=:FOLIO '
      '  ,TIPO_DOC_TRIBUTARIO=:TIPO_DOC_TRIBUTARIO '
      '  ,SII_FMA_PAGO=:SII_FMA_PAGO '
      '  ,TIPO_VENTA=:TIPO_VENTA '
      '  ,ID_TIPO_DESPACHO=:ID_TIPO_DESPACHO '
      '  ,FECHA_ENTREGA_REPARTO=:FECHA_ENTREGA_REPARTO '
      '  ,Z_OBSERVACION=:Z_OBSERVACION '
      '  ,EMPAQUETADO_EMPRESA=:EMPAQUETADO_EMPRESA '
      '  ,DIR_RECOGIDA_MANUAL=:DIR_RECOGIDA_MANUAL '
      '  ,DIR_ENTREGA_MANUAL=:DIR_ENTREGA_MANUAL '
      '  ,EQUIPO_RECOGIDA=:EQUIPO_RECOGIDA '
      '  ,EQUIPO_ENTREGA=:EQUIPO_ENTREGA '
      '  ,MATRICULA_RECOGIDA=:MATRICULA_RECOGIDA '
      '  ,MATRICULA_ENTREGA=:MATRICULA_ENTREGA '
      '  ,FECHA_RECOGIDA_MANUAL=:FECHA_RECOGIDA_MANUAL '
      '  ,FECHA_ENTREGA_MANUAL=:FECHA_ENTREGA_MANUAL '
      '  ,USUARIO_CREACION=:USUARIO_CREACION '
      '  ,ID_TIPO_GIRO_CLIENTE=:ID_TIPO_GIRO_CLIENTE '
      '  ,CODIGO_GIRO_CLIENTE=:CODIGO_GIRO_CLIENTE '
      '  ,ID_TIPO_GIRO_EMPRESA=:ID_TIPO_GIRO_EMPRESA '
      '  ,CODIGO_GIRO_EMPRESA=:CODIGO_GIRO_EMPRESA '
      '  ,INDTRASLADO=:INDTRASLADO '
      '  ,TPOIMPRESION=:TPOIMPRESION '
      '  ,CARTA_PORTE_TRANSPORTISTA=:CARTA_PORTE_TRANSPORTISTA '
      '  ,COD_MOTIVO_ABONO=:COD_MOTIVO_ABONO '
      '  ,MODO_IVA=:MODO_IVA '
      'WHERE'
      '  ID_S=:ID_S ')
    DeleteSQL.Strings = (
      
        'EXECUTE PROCEDURE G_BORRA_RIG_SALIDA(:OLD_EMPRESA, :OLD_EJERCICI' +
        'O, :OLD_CANAL, '
      #10'  :OLD_SERIE, '#39'ALB'#39', :OLD_RIG, :OLD_ID_S)'
      '')
    FetchRowSQL.Strings = (
      '/* Se establece en el OnCreate */'
      'SELECT * FROM VER_CABECERAS_ALBARAN'
      'WHERE'
      'EMPRESA=:EMPRESA AND'
      'CANAL=:CANAL AND'
      'SERIE=:SERIE AND'
      'TIPO='#39'ALB'#39
      
        'AND (EJERCICIO=:EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND ((EST' +
        'ADO = 0) OR (ESTADO = 3))))'
      'ORDER BY EJERCICIO, RIG')
    Left = 152
    Top = 40
  end
  object FDUDetalle: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_DETALLE_ALBARAN'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,LINEA,ALMACEN,ARTICULO,TITULO,UNI' +
        'DADES,'
      
        'PRECIO,PIEZAS_X_BULTO,BULTOS,DESCUENTO,DESCUENTO_2,DESCUENTO_3,C' +
        'OMISION,P_COSTE,M_MOV_STOCK,TIPO_IVA,'
      
        'P_IVA,P_RECARGO,BRUTO,B_COMISION,I_DESCUENTO,B_IMPONIBLE,I_COMIS' +
        'ION,ENTRADA,NOTAS,NOTAS2,UNIDADES_EXT,NSERIE,UNIDADES_SEC,'
      
        'ID_DETALLES_S,ID_S,ID_A,ID_C_A,NO_FABRICACION_KRI,UNIDADES_FACTU' +
        'RADAS,LINEA_SERVIDA,CAJA_EDI,TIPO_CAJA_EDI,COMISION_LINEAL,'
      
        'I_COMISION_LINEAL,FECHA_PRE_DET,FECHA_REC_DET,TITULO_IDIOMA,TIPO' +
        '_LINEA_KRI,ORDEN,TIPO_LINEA,PROC_PROMOCION,ORIGEN,ID_P,'
      
        'APLICA_UNIDADES_SECUNDARIAS,PROYECTO,LINEA_RELACION,CRC_NOTAS,CR' +
        'C_NOTAS2,PRO_NUM_PLANO,TIPO_UNIDAD_LOGISTICA,TITULO_UNIDAD_LOGIS' +
        'TICA,U_POR_U_LOGISTICA,RELACIONAR_U_LOGISTICA,'
      
        'UNIDADES_LOGISTICAS,ID_UBICACION,COMPOSICION,ID_A_UBICACION,UNID' +
        'ADES_UB,ALMACEN_UB,CALLE,ESTANTERIA,REPISA,POSICION,'
      
        'LOTE_SIMPLE,DIRECCION_ENTREGA,PAIS,COSTE_ADICIONAL,ID_IMAGEN,MAN' +
        'IPULACION,ALFA_1,ALFA_2,'
      
        'ALFA_3,ALFA_4,ALFA_5,ALFA_6,ALFA_7,ALFA_8,INVERSION_SUJETO_PASIV' +
        'O,DECIMALES_UNIDADES,SIGNO_UNIDADES,TIPO_IMPUESTO_ADICIONAL,'
      
        'P_IMPUESTO_ADICIONAL,LOTEABLE,PESO,PESO_TOTAL,PESO_REAL,ECOTASA,' +
        'REQUIERE_LOTE_SIMPLE,'
      'CONTROL_STOCK)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:LINEA,:ALMACEN,:ARTICULO,:T' +
        'ITULO,:UNIDADES,'
      
        ':PRECIO,:PIEZAS_X_BULTO,:BULTOS,:DESCUENTO,:DESCUENTO_2,:DESCUEN' +
        'TO_3,:COMISION,:P_COSTE,:M_MOV_STOCK,:TIPO_IVA,'
      
        ':P_IVA,:P_RECARGO,:BRUTO,:B_COMISION,:I_DESCUENTO,:B_IMPONIBLE,:' +
        'I_COMISION,:ENTRADA,:NOTAS,:NOTAS2,:UNIDADES_EXT,:NSERIE,:UNIDAD' +
        'ES_SEC,'
      
        ':ID_DETALLES_S,:ID_S,:ID_A,:ID_C_A,:NO_FABRICACION_KRI,:UNIDADES' +
        '_FACTURADAS,:LINEA_SERVIDA,:CAJA_EDI,:TIPO_CAJA_EDI,:COMISION_LI' +
        'NEAL,'
      
        ':I_COMISION_LINEAL,:FECHA_PRE_DET,:FECHA_REC_DET,:TITULO_IDIOMA,' +
        ':TIPO_LINEA_KRI,:ORDEN,:TIPO_LINEA,:PROC_PROMOCION,:ORIGEN,:ID_P' +
        ','
      
        ':APLICA_UNIDADES_SECUNDARIAS,:PROYECTO,:LINEA_RELACION,:CRC_NOTA' +
        'S,:CRC_NOTAS2,:PRO_NUM_PLANO,:TIPO_UNIDAD_LOGISTICA,:TITULO_UNID' +
        'AD_LOGISTICA,:U_POR_U_LOGISTICA,:RELACIONAR_U_LOGISTICA,'
      
        ':UNIDADES_LOGISTICAS,:ID_UBICACION,:COMPOSICION,:ID_A_UBICACION,' +
        ':UNIDADES_UB,:ALMACEN_UB,:CALLE,:ESTANTERIA,:REPISA,:POSICION,'
      
        ':LOTE_SIMPLE,:DIRECCION_ENTREGA,:PAIS,:COSTE_ADICIONAL,:ID_IMAGE' +
        'N,:MANIPULACION,:ALFA_1,:ALFA_2,'
      
        ':ALFA_3,:ALFA_4,:ALFA_5,:ALFA_6,:ALFA_7,:ALFA_8,:INVERSION_SUJET' +
        'O_PASIVO,:DECIMALES_UNIDADES,:SIGNO_UNIDADES,:TIPO_IMPUESTO_ADIC' +
        'IONAL,'
      
        ':P_IMPUESTO_ADICIONAL,:LOTEABLE,:PESO,:PESO_TOTAL,:PESO_REAL,:EC' +
        'OTASA,:REQUIERE_LOTE_SIMPLE,'
      ':CONTROL_STOCK)'
      '')
    ModifySQL.Strings = (
      'UPDATE VER_DETALLE_ALBARAN'
      'SET'
      '  EMPRESA=:EMPRESA '
      '  ,EJERCICIO=:EJERCICIO '
      '  ,CANAL=:CANAL '
      '  ,SERIE=:SERIE '
      '  ,TIPO=:TIPO '
      '  ,RIG=:RIG '
      '  ,LINEA=:LINEA '
      '  ,ALMACEN=:ALMACEN '
      '  ,ARTICULO=:ARTICULO '
      '  ,TITULO=:TITULO '
      '  ,UNIDADES=:UNIDADES '
      '  ,PRECIO=:PRECIO '
      '  ,PIEZAS_X_BULTO=:PIEZAS_X_BULTO '
      '  ,BULTOS=:BULTOS '
      '  ,DESCUENTO=:DESCUENTO '
      '  ,DESCUENTO_2=:DESCUENTO_2 '
      '  ,DESCUENTO_3=:DESCUENTO_3 '
      '  ,COMISION=:COMISION '
      '  ,P_COSTE=:P_COSTE '
      '  ,M_MOV_STOCK=:M_MOV_STOCK '
      '  ,TIPO_IVA=:TIPO_IVA '
      '  ,P_IVA=:P_IVA '
      '  ,P_RECARGO=:P_RECARGO '
      '  ,BRUTO=:BRUTO '
      '  ,B_COMISION=:B_COMISION '
      '  ,I_DESCUENTO=:I_DESCUENTO '
      '  ,B_IMPONIBLE=:B_IMPONIBLE '
      '  ,I_COMISION=:I_COMISION '
      '  ,ENTRADA=:ENTRADA '
      '  ,NOTAS=:NOTAS '
      '  ,NOTAS2=:NOTAS2 '
      '  ,UNIDADES_EXT=:UNIDADES_EXT '
      '  ,NSERIE=:NSERIE '
      '  ,UNIDADES_SEC=:UNIDADES_SEC '
      '  ,ID_S=:ID_S '
      '  ,ID_A=:ID_A '
      '  ,ID_C_A=:ID_C_A '
      '  ,NO_FABRICACION_KRI=:NO_FABRICACION_KRI '
      '  ,UNIDADES_FACTURADAS=:UNIDADES_FACTURADAS '
      '  ,LINEA_SERVIDA=:LINEA_SERVIDA '
      '  ,CAJA_EDI=:CAJA_EDI '
      '  ,TIPO_CAJA_EDI=:TIPO_CAJA_EDI '
      '  ,COMISION_LINEAL=:COMISION_LINEAL '
      '  ,I_COMISION_LINEAL=:I_COMISION_LINEAL '
      '  ,FECHA_PRE_DET=:FECHA_PRE_DET '
      '  ,FECHA_REC_DET=:FECHA_REC_DET '
      '  ,TITULO_IDIOMA=:TITULO_IDIOMA '
      '  ,TIPO_LINEA_KRI=:TIPO_LINEA_KRI '
      '  ,ORDEN=:ORDEN '
      '  ,TIPO_LINEA=:TIPO_LINEA '
      '  ,PROC_PROMOCION=:PROC_PROMOCION '
      '  ,ORIGEN=:ORIGEN '
      '  ,ID_P=:ID_P '
      '  ,APLICA_UNIDADES_SECUNDARIAS=:APLICA_UNIDADES_SECUNDARIAS '
      '  ,PROYECTO=:PROYECTO '
      '  ,LINEA_RELACION=:LINEA_RELACION '
      '  ,CRC_NOTAS=:CRC_NOTAS '
      '  ,CRC_NOTAS2=:CRC_NOTAS2 '
      '  ,PRO_NUM_PLANO=:PRO_NUM_PLANO '
      '  ,TIPO_UNIDAD_LOGISTICA=:TIPO_UNIDAD_LOGISTICA '
      '  ,TITULO_UNIDAD_LOGISTICA=:TITULO_UNIDAD_LOGISTICA '
      '  ,U_POR_U_LOGISTICA=:U_POR_U_LOGISTICA '
      '  ,RELACIONAR_U_LOGISTICA=:RELACIONAR_U_LOGISTICA '
      '  ,UNIDADES_LOGISTICAS=:UNIDADES_LOGISTICAS '
      '  ,ID_UBICACION=:ID_UBICACION '
      '  ,COMPOSICION=:COMPOSICION '
      '  ,ID_A_UBICACION=:ID_A_UBICACION '
      '  ,UNIDADES_UB=:UNIDADES_UB '
      '  ,ALMACEN_UB=:ALMACEN_UB '
      '  ,CALLE=:CALLE '
      '  ,ESTANTERIA=:ESTANTERIA '
      '  ,REPISA=:REPISA '
      '  ,POSICION=:POSICION '
      '  ,LOTE_SIMPLE=:LOTE_SIMPLE '
      '  ,DIRECCION_ENTREGA=:DIRECCION_ENTREGA '
      '  ,PAIS=:PAIS '
      '  ,COSTE_ADICIONAL=:COSTE_ADICIONAL '
      '  ,ID_IMAGEN=:ID_IMAGEN '
      '  ,MANIPULACION=:MANIPULACION '
      '  ,ALFA_1=:ALFA_1 '
      '  ,ALFA_2=:ALFA_2 '
      '  ,ALFA_3=:ALFA_3 '
      '  ,ALFA_4=:ALFA_4 '
      '  ,ALFA_5=:ALFA_5 '
      '  ,ALFA_6=:ALFA_6 '
      '  ,ALFA_7=:ALFA_7 '
      '  ,ALFA_8=:ALFA_8 '
      '  ,INVERSION_SUJETO_PASIVO=:INVERSION_SUJETO_PASIVO '
      '  ,DECIMALES_UNIDADES=:DECIMALES_UNIDADES '
      '  ,SIGNO_UNIDADES=:SIGNO_UNIDADES '
      '  ,TIPO_IMPUESTO_ADICIONAL=:TIPO_IMPUESTO_ADICIONAL '
      '  ,P_IMPUESTO_ADICIONAL=:P_IMPUESTO_ADICIONAL '
      '  ,LOTEABLE=:LOTEABLE '
      '  ,PESO=:PESO '
      '  ,PESO_TOTAL=:PESO_TOTAL '
      '  ,PESO_REAL=:PESO_REAL '
      '  ,ECOTASA=:ECOTASA '
      '  ,REQUIERE_LOTE_SIMPLE=:REQUIERE_LOTE_SIMPLE '
      '  ,CONTROL_STOCK=:CONTROL_STOCK '
      'WHERE'
      '  ID_DETALLES_S=:ID_DETALLES_S ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_DETALLE_ALBARAN'
      'WHERE'
      '  ID_DETALLES_S=:old_ID_DETALLES_S ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_DETALLE_FACTURA'
      'WHERE'
      '  ID_DETALLES_S=:ID_DETALLES_S ')
    Left = 144
    Top = 200
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 712
    Top = 35
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 712
    Top = 115
  end
  object QAgentes: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      '         select * from VER_AGENTES                    ')
    Left = 263
    Top = 24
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
  object QTarifa: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'SELECT TARIFA, TITULO FROM ART_TARIFAS_C'
      'WHERE'
      'EMPRESA=:EMPRESA AND'
      'ACTIVA=1'
      'ORDER BY TARIFA')
    Left = 343
    Top = 21
    ParamData = <
      item
        Name = 'EMPRESA'
        ParamType = ptInput
        Value = Null
      end>
  end
  object QFormaPago: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT FORMA, TITULO FROM VER_FORMAS_PAGO_EMP'
      'WHERE'
      'EMPRESA=:EMPRESA AND'
      'EJERCICIO=:EJERCICIO AND'
      'CANAL=:CANAL '
      'ORDER BY FORMA')
    Left = 344
    Top = 88
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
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
    object QFormaPagoFORMA: TStringField
      FieldName = 'FORMA'
      Origin = 'FORMA'
      Size = 3
    end
    object QFormaPagoTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 40
    end
  end
  object QAlmacen: TFDQuery
    IndexFieldNames = 'EMPRESA'
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA'
    DetailFields = 'EMPRESA'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUDetalle
    SQL.Strings = (
      'SELECT * FROM ART_ALMACENES'
      'WHERE'
      'EMPRESA = :EMPRESA '
      '')
    Left = 64
    Top = 272
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end>
    object smlntfldFDQuery1EMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object strngfldFDQuery1ALMACEN: TStringField
      FieldName = 'ALMACEN'
      Origin = 'ALMACEN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      FixedChar = True
      Size = 3
    end
    object strngfldFDQuery1TITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 40
    end
    object strngfldFDQuery1TIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Required = True
      FixedChar = True
      Size = 1
    end
    object intgrfldFDQuery1TERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      Required = True
    end
    object smlntfldFDQuery1DIRECCION: TSmallintField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
      Required = True
    end
    object smlntfldFDQuery1AUTO_CONTIENE: TSmallintField
      FieldName = 'AUTO_CONTIENE'
      Origin = 'AUTO_CONTIENE'
      Required = True
    end
    object smlntfldFDQuery1DEPOSITO: TSmallintField
      FieldName = 'DEPOSITO'
      Origin = 'DEPOSITO'
      Required = True
    end
    object smlntfldFDQuery1CTROL_UBICACION: TSmallintField
      FieldName = 'CTROL_UBICACION'
      Origin = 'CTROL_UBICACION'
      Required = True
    end
    object smlntfldFDQuery1DEFECTO: TSmallintField
      FieldName = 'DEFECTO'
      Origin = 'DEFECTO'
      Required = True
    end
    object smlntfldFDQuery1ALMACEN_INTELIGENTE: TSmallintField
      FieldName = 'ALMACEN_INTELIGENTE'
      Origin = 'ALMACEN_INTELIGENTE'
      Required = True
    end
    object strngfldFDQuery1SERIE_MOVIMIENTOS: TStringField
      FieldName = 'SERIE_MOVIMIENTOS'
      Origin = 'SERIE_MOVIMIENTOS'
      Required = True
      Size = 10
    end
    object strngfldFDQuery1CARPETA_IMPORTACION: TStringField
      FieldName = 'CARPETA_IMPORTACION'
      Origin = 'CARPETA_IMPORTACION'
      Size = 200
    end
    object strngfldFDQuery1CARPETA_EXPORTACION: TStringField
      FieldName = 'CARPETA_EXPORTACION'
      Origin = 'CARPETA_EXPORTACION'
      Size = 200
    end
    object strngfldFDQuery1ALMACEN_ORIGEN: TStringField
      FieldName = 'ALMACEN_ORIGEN'
      Origin = 'ALMACEN_ORIGEN'
      Required = True
      FixedChar = True
      Size = 3
    end
    object strngfldFDQuery1ALMACEN_DESTINO: TStringField
      FieldName = 'ALMACEN_DESTINO'
      Origin = 'ALMACEN_DESTINO'
      Required = True
      FixedChar = True
      Size = 3
    end
    object smlntfldFDQuery1ACTIVO: TSmallintField
      FieldName = 'ACTIVO'
      Origin = 'ACTIVO'
    end
  end
  object QMonedas: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT MONEDA,TITULO FROM SYS_MONEDAS'
      '')
    Left = 424
    Top = 24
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
  object QTransportista: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VER_TRANSPORTISTAS'
      'where EMPRESA=:EMPRESA')
    Left = 432
    Top = 90
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object QTransportistaEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QTransportistaTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QTransportistaTRANSPORTISTA: TIntegerField
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object QTransportistaTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QTransportistaTRANSPORTE_RAPIDO_KRI: TSmallintField
      FieldName = 'TRANSPORTE_RAPIDO_KRI'
      Origin = 'TRANSPORTE_RAPIDO_KRI'
    end
    object QTransportistaTRANSPORTISTA_CREA_RUTA: TSmallintField
      FieldName = 'TRANSPORTISTA_CREA_RUTA'
      Origin = 'TRANSPORTISTA_CREA_RUTA'
    end
  end
  object QRangos: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from EMP_RANGOS'
      'where empresa=:empresa')
    Left = 264
    Top = 168
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
  end
  object QIndices: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from EMP_RANGOS_INDICES'
      'where empresa=:empresa and rango=:rango')
    Left = 328
    Top = 168
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RANGO'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object QPortes: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from CON_CUENTAS_GES_PORTES'
      'where '
      'empresa=:empresa and'
      'ejercicio=:ejercicio and'
      'canal=:canal')
    Left = 392
    Top = 168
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
  end
  object xDireccion_Cliente: TFDQuery
    IndexFieldNames = 'DIRECCION'
    MasterSource = DSCabecera
    MasterFields = 'DIRECCION'
    DetailFields = 'DIRECCION'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    SQL.Strings = (
      'SELECT *'
      'FROM UT_JUSTIFICA_DOMICILIO_3(:TERCERO, :CLIENTE, :ID_S, 0)'
      'WHERE'
      '((NUM = :DIRECCION) OR (NUM = 0))')
    Left = 528
    Top = 24
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 15
      end
      item
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1015
      end
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = 38200
      end
      item
        Name = 'DIRECCION'
        DataType = ftSmallint
        ParamType = ptInput
        Value = 1
      end>
  end
  object QTerceros: TFDQuery
    IndexFieldNames = 'TERCERO'
    MasterSource = DSCabecera
    MasterFields = 'TERCERO'
    DetailFields = 'TERCERO'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM SYS_TERCEROS'
      'WHERE TERCERO=:TERCERO')
    Left = 456
    Top = 168
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object xDatosIVA: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT *'
      'FROM GES_CABECERAS_S_REDONDEOS'
      'WHERE'
      'ID_S = :ID_S'
      'ORDER BY TIPO_IVA')
    Left = 264
    Top = 256
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object QSeries: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_SERIES')
    Left = 336
    Top = 256
  end
  object xClientes: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA;EJERCICIO;CANAL;CLIENTE'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT'
      'EMPRESA, TERCERO, CLIENTE, TITULO, TARIFA, AGENTE,'
      'DESCUENTO_PP, DESCUENTO_CIAL, FORMA_PAGO,'
      'TIPO_IRPF, NO_ALB_FAC, NO_VENTA_RIESGO,'
      'POR_FINANCIACION, RIESGO_AUT, RIESGO_ACT,'
      'TRANSPORTISTA, NOMBRE_COMERCIAL,'
      'TIPO_PORTES, POR_PORTES, I_PORTES, RANGO, INDICE,'
      'IDIOMA, MONEDA, ALBARAN_VALORADO, NOTAS, '
      'NOTAS_FACTURACION_KRI, ZONA, '
      'TIPO_DOC_IDENT, NIF, DIAS_ENTREGA, '
      'PEDIDO_VALORADO, MODO_IVA, TIPO_NCF, RECC,'
      'GRUPO_CUENTAS, FECHA_ENTREGA_X_STOCK,'
      'SU_REFERENCIA, IMPORTE_MINIMO_PORTE,'
      'ID_CLIENTE'
      'FROM VER_CLIENTES_CUENTAS'
      'WHERE'
      'EMPRESA=:EMPRESA'
      'AND EJERCICIO=:EJERCICIO'
      'AND CANAL=:CANAL'
      'AND CLIENTE=:CLIENTE')
    Left = 448
    Top = 248
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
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
      end
      item
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object xClientesEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object xClientesTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object xClientesCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object xClientesTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object xClientesTARIFA: TStringField
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object xClientesAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
    end
    object xClientesDESCUENTO_PP: TCurrencyField
      FieldName = 'DESCUENTO_PP'
      Origin = 'DESCUENTO_PP'
    end
    object xClientesDESCUENTO_CIAL: TCurrencyField
      FieldName = 'DESCUENTO_CIAL'
      Origin = 'DESCUENTO_CIAL'
    end
    object xClientesFORMA_PAGO: TStringField
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object xClientesTIPO_IRPF: TSmallintField
      FieldName = 'TIPO_IRPF'
      Origin = 'TIPO_IRPF'
    end
    object xClientesNO_ALB_FAC: TSmallintField
      FieldName = 'NO_ALB_FAC'
      Origin = 'NO_ALB_FAC'
    end
    object xClientesNO_VENTA_RIESGO: TSmallintField
      FieldName = 'NO_VENTA_RIESGO'
      Origin = 'NO_VENTA_RIESGO'
    end
    object xClientesPOR_FINANCIACION: TCurrencyField
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object xClientesRIESGO_AUT: TFloatField
      FieldName = 'RIESGO_AUT'
      Origin = 'RIESGO_AUT'
    end
    object xClientesRIESGO_ACT: TFloatField
      FieldName = 'RIESGO_ACT'
      Origin = 'RIESGO_ACT'
    end
    object xClientesTRANSPORTISTA: TIntegerField
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object xClientesNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object xClientesTIPO_PORTES: TSmallintField
      FieldName = 'TIPO_PORTES'
      Origin = 'TIPO_PORTES'
    end
    object xClientesPOR_PORTES: TFloatField
      FieldName = 'POR_PORTES'
      Origin = 'POR_PORTES'
    end
    object xClientesI_PORTES: TFloatField
      FieldName = 'I_PORTES'
      Origin = 'I_PORTES'
    end
    object xClientesRANGO: TIntegerField
      FieldName = 'RANGO'
      Origin = 'RANGO'
    end
    object xClientesINDICE: TIntegerField
      FieldName = 'INDICE'
      Origin = 'INDICE'
    end
    object xClientesIDIOMA: TStringField
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
    object xClientesMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object xClientesALBARAN_VALORADO: TSmallintField
      FieldName = 'ALBARAN_VALORADO'
      Origin = 'ALBARAN_VALORADO'
    end
    object xClientesNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object xClientesNOTAS_FACTURACION_KRI: TMemoField
      FieldName = 'NOTAS_FACTURACION_KRI'
      Origin = 'NOTAS_FACTURACION_KRI'
      BlobType = ftMemo
    end
    object xClientesZONA: TStringField
      FieldName = 'ZONA'
      Origin = 'ZONA'
      Size = 15
    end
    object xClientesTIPO_DOC_IDENT: TStringField
      FieldName = 'TIPO_DOC_IDENT'
      Origin = 'TIPO_DOC_IDENT'
      Size = 3
    end
    object xClientesNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object xClientesDIAS_ENTREGA: TIntegerField
      FieldName = 'DIAS_ENTREGA'
      Origin = 'DIAS_ENTREGA'
    end
    object xClientesPEDIDO_VALORADO: TSmallintField
      FieldName = 'PEDIDO_VALORADO'
      Origin = 'PEDIDO_VALORADO'
    end
    object xClientesMODO_IVA: TSmallintField
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
    end
    object xClientesTIPO_NCF: TSmallintField
      FieldName = 'TIPO_NCF'
      Origin = 'TIPO_NCF'
    end
    object xClientesRECC: TSmallintField
      FieldName = 'RECC'
      Origin = 'RECC'
    end
    object xClientesGRUPO_CUENTAS: TIntegerField
      FieldName = 'GRUPO_CUENTAS'
      Origin = 'GRUPO_CUENTAS'
    end
    object xClientesFECHA_ENTREGA_X_STOCK: TSmallintField
      FieldName = 'FECHA_ENTREGA_X_STOCK'
      Origin = 'FECHA_ENTREGA_X_STOCK'
    end
    object xClientesSU_REFERENCIA: TStringField
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object xClientesIMPORTE_MINIMO_PORTE: TFloatField
      FieldName = 'IMPORTE_MINIMO_PORTE'
      Origin = 'IMPORTE_MINIMO_PORTE'
    end
    object xClientesID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'ID_CLIENTE'
    end
  end
  object xInfoActualizada: TFDQuery
    OnCalcFields = xInfoActualizadaCalcFields
    MasterSource = DSCabecera
    MasterFields = 'ID_S'
    Connection = DMMain.DB
    SQL.Strings = (
      'WITH I'
      
        'AS (SELECT A.BULTOS, A.S_BASES, A.S_CUOTA_IVA, A.S_CUOTA_RE, A.L' +
        'IQUIDO, A.TOTAL_A_COBRAR, A.I_BASE_RETENCION,'
      
        '           A.I_RETENCION, A.B_COMISION, A.I_COMISION, A.I_FINANC' +
        'IACION, A.B_DTO_LINEAS, A.I_DTO_LINEAS, A.ESTADO,'
      '           A.I_PORTES, A.MODIFICA_DOC,'
      '           (SELECT SUM(D.B_DTO_LINEA)'
      '            FROM GES_DETALLES_S D'
      '            JOIN ART_ARTICULOS AA ON D.ID_A = AA.ID_A'
      '            WHERE'
      '            D.ID_S = A.ID_S AND'
      '            AA.INFLUYE_MARGEN = 1) SUMA_BASES,'
      '           (SELECT SUM(D.T_COSTE)'
      '            FROM GES_DETALLES_S D'
      '            JOIN ART_ARTICULOS AA ON D.ID_A = AA.ID_A'
      '            WHERE'
      '            D.ID_S = A.ID_S AND'
      '            AA.INFLUYE_MARGEN = 1) SUMA_COSTES,'
      '           (SELECT SUM(UNIDADES)'
      '            FROM GES_DETALLES_S'
      '            WHERE'
      '            ID_S = A.ID_S) SUM_UNIDADES,'
      '           (SELECT SUM(PESO_REAL)'
      '            FROM GES_DETALLES_S'
      '            WHERE'
      '            ID_S = A.ID_S) SUM_PESO,'
      '           (SELECT COUNT(LINEA)'
      '            FROM GES_DETALLES_S'
      '            WHERE'
      '            ID_S = A.ID_S) COUNT_LINEA,'
      '           ((COALESCE((SELECT SUM(DET.LIQUIDO)'
      '                       FROM G_RELACIONES_ORIGENES_ID(A.ID_S) DOC'
      
        '                       JOIN GES_CABECERAS_S_CAR REC ON REC.ID_S ' +
        '= DOC.ID_S'
      
        '                       JOIN EMP_CARTERA CAR ON REC.ID_CARTERA = ' +
        'CAR.ID_CARTERA'
      
        '                       JOIN EMP_CARTERA_DETALLE DET ON DET.ID_CA' +
        'RTERA = CAR.ID_CARTERA), 0) + --'
      '           (COALESCE((SELECT SUM(DET.LIQUIDO)'
      '                      FROM GES_CABECERAS_S DOC'
      
        '                      JOIN GES_CABECERAS_S_CAR REC ON REC.ID_S =' +
        ' DOC.ID_S'
      
        '                      JOIN EMP_CARTERA CAR ON REC.ID_CARTERA = C' +
        'AR.ID_CARTERA'
      
        '                      JOIN EMP_CARTERA_DETALLE DET ON DET.ID_CAR' +
        'TERA = CAR.ID_CARTERA'
      '                      WHERE'
      
        '                      DOC.ID_S = A.ID_S), 0)))) AS TOTAL_ANTICIP' +
        'ADO, --'
      
        '           EC.RIESGO_AUT, EC.RIESGO_EMP, EC.RIESGO_ACT, EC.NO_VE' +
        'NTA_RIESGO,'
      '           --'
      
        '           COALESCE((SELECT SUM(D.LIQUIDO / D.UNIDADES * P.U_PEN' +
        'DIENTES)'
      '                     FROM GES_CABECERAS_S C'
      '                     JOIN GES_DETALLES_S D ON C.ID_S = D.ID_S'
      
        '                     JOIN GES_DETALLES_S_PED P ON D.ID_DETALLES_' +
        'S = P.ID_DETALLES_S'
      '                     WHERE'
      '                     C.EMPRESA = A.EMPRESA AND'
      '                     C.CANAL = A.CANAL AND'
      '                     C.TIPO = '#39'PEC'#39' AND'
      '                     C.ESTADO = 0 AND'
      '                     D.UNIDADES <> 0 AND'
      '                     P.U_PENDIENTES <> 0 AND'
      '                     C.CLIENTE = A.CLIENTE), 0) RIESGO_PED'
      '    FROM VER_CABECERAS_ALBARAN A'
      
        '    JOIN EMP_CLIENTES EC ON EC.EMPRESA = A.EMPRESA AND EC.CLIENT' +
        'E = A.CLIENTE'
      '    WHERE'
      '    A.ID_S = :ID_S)'
      'SELECT I.*,'
      '       CASE'
      '         WHEN ((I.SUMA_BASES + I.I_PORTES) <> 0) THEN'
      
        '             (1 - (I.SUMA_COSTES / (I.SUMA_BASES + I.I_PORTES)))' +
        ' * 100'
      '         ELSE 0'
      '       END AS MARGEN,'
      '       CASE'
      '         WHEN (I.SUMA_BASES <> 0) THEN'
      '             (1 - (I.SUMA_COSTES / I.SUMA_BASES)) * 100'
      '         ELSE 0'
      '       END AS MARGEN_SIN_PORTES'
      'FROM I'
      '')
    Left = 544
    Top = 224
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object xInfoActualizadaBULTOS: TSmallintField
      FieldName = 'BULTOS'
      Origin = 'BULTOS'
    end
    object xInfoActualizadaS_BASES: TFloatField
      FieldName = 'S_BASES'
      Origin = 'S_BASES'
    end
    object xInfoActualizadaS_CUOTA_IVA: TFloatField
      FieldName = 'S_CUOTA_IVA'
      Origin = 'S_CUOTA_IVA'
    end
    object xInfoActualizadaS_CUOTA_RE: TFloatField
      FieldName = 'S_CUOTA_RE'
      Origin = 'S_CUOTA_RE'
    end
    object xInfoActualizadaLIQUIDO: TFloatField
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object xInfoActualizadaTOTAL_A_COBRAR: TFloatField
      FieldName = 'TOTAL_A_COBRAR'
      Origin = 'TOTAL_A_COBRAR'
    end
    object xInfoActualizadaI_BASE_RETENCION: TFloatField
      FieldName = 'I_BASE_RETENCION'
      Origin = 'I_BASE_RETENCION'
    end
    object xInfoActualizadaI_RETENCION: TFloatField
      FieldName = 'I_RETENCION'
      Origin = 'I_RETENCION'
    end
    object xInfoActualizadaB_COMISION: TFloatField
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
    end
    object xInfoActualizadaI_COMISION: TFloatField
      FieldName = 'I_COMISION'
      Origin = 'I_COMISION'
    end
    object xInfoActualizadaI_FINANCIACION: TFloatField
      FieldName = 'I_FINANCIACION'
      Origin = 'I_FINANCIACION'
    end
    object xInfoActualizadaB_DTO_LINEAS: TFloatField
      FieldName = 'B_DTO_LINEAS'
      Origin = 'B_DTO_LINEAS'
    end
    object xInfoActualizadaI_DTO_LINEAS: TFloatField
      FieldName = 'I_DTO_LINEAS'
      Origin = 'I_DTO_LINEAS'
    end
    object xInfoActualizadaESTADO: TSmallintField
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
    end
    object xInfoActualizadaI_PORTES: TFloatField
      FieldName = 'I_PORTES'
      Origin = 'I_PORTES'
    end
    object xInfoActualizadaMODIFICA_DOC: TIntegerField
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object xInfoActualizadaSUMA_BASES: TFloatField
      FieldName = 'SUMA_BASES'
      Origin = 'SUMA_BASES'
    end
    object xInfoActualizadaSUMA_COSTES: TFloatField
      FieldName = 'SUMA_COSTES'
      Origin = 'SUMA_COSTES'
    end
    object xInfoActualizadaSUM_UNIDADES: TFloatField
      FieldName = 'SUM_UNIDADES'
      Origin = 'SUM_UNIDADES'
    end
    object xInfoActualizadaSUM_PESO: TFloatField
      FieldName = 'SUM_PESO'
      Origin = 'SUM_PESO'
    end
    object xInfoActualizadaCOUNT_LINEA: TIntegerField
      FieldName = 'COUNT_LINEA'
      Origin = 'COUNT_LINEA'
    end
    object xInfoActualizadaTOTAL_ANTICIPADO: TFloatField
      FieldName = 'TOTAL_ANTICIPADO'
      Origin = 'TOTAL_ANTICIPADO'
    end
    object xInfoActualizadaRIESGO_AUT: TFloatField
      FieldName = 'RIESGO_AUT'
      Origin = 'RIESGO_AUT'
      Required = True
    end
    object xInfoActualizadaRIESGO_EMP: TFloatField
      FieldName = 'RIESGO_EMP'
      Origin = 'RIESGO_EMP'
      Required = True
    end
    object xInfoActualizadaRIESGO_ACT: TFloatField
      FieldName = 'RIESGO_ACT'
      Origin = 'RIESGO_ACT'
      Required = True
    end
    object xInfoActualizadaNO_VENTA_RIESGO: TSmallintField
      FieldName = 'NO_VENTA_RIESGO'
      Origin = 'NO_VENTA_RIESGO'
      Required = True
    end
    object xInfoActualizadaRIESGO_PED: TFloatField
      FieldName = 'RIESGO_PED'
      Origin = 'RIESGO_PED'
    end
    object xInfoActualizadaMARGEN: TFloatField
      FieldName = 'MARGEN'
      Origin = 'MARGEN'
    end
    object xInfoActualizadaMARGEN_SIN_PORTES: TFloatField
      FieldName = 'MARGEN_SIN_PORTES'
      Origin = 'MARGEN_SIN_PORTES'
    end
    object xInfoActualizadaRIESGO_DISPONIBLE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'RIESGO_DISPONIBLE'
      Calculated = True
    end
  end
end
