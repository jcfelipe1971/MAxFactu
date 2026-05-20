object DMENCFDOM: TDMENCFDOM
  OnCreate = DataModuleCreate
  Height = 577
  Width = 831
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 752
    Top = 75
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 752
    Top = 139
  end
  object xFacturaCabecera: TFDQuery
    AfterOpen = xFacturaCabeceraAfterOpen
    BeforeClose = xFacturaCabeceraBeforeClose
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    SQL.Strings = (
      'SELECT * FROM VER_CABECERAS_FACTURA'
      'WHERE'
      'ID_S = :ID_S')
    Left = 88
    Top = 56
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object xFacturaCabeceraEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object xFacturaCabeceraEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object xFacturaCabeceraCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object xFacturaCabeceraSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'SERIE'
      Size = 10
    end
    object xFacturaCabeceraTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Size = 3
    end
    object xFacturaCabeceraRIG: TIntegerField
      FieldName = 'RIG'
      Origin = 'RIG'
    end
    object xFacturaCabeceraALMACEN: TStringField
      FieldName = 'ALMACEN'
      Origin = 'ALMACEN'
      FixedChar = True
      Size = 3
    end
    object xFacturaCabeceraMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object xFacturaCabeceraFECHA: TSQLTimeStampField
      FieldName = 'FECHA'
      Origin = 'FECHA'
    end
    object xFacturaCabeceraTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object xFacturaCabeceraTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object xFacturaCabeceraDIRECCION: TSmallintField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
    end
    object xFacturaCabeceraDIR_COMPLETA: TStringField
      FieldName = 'DIR_COMPLETA'
      Origin = 'DIR_COMPLETA'
      Size = 76
    end
    object xFacturaCabeceraDIR_NOMBRE_2: TStringField
      FieldName = 'DIR_NOMBRE_2'
      Origin = 'DIR_NOMBRE_2'
      Size = 40
    end
    object xFacturaCabeceraCODIGO_POSTAL: TStringField
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
    end
    object xFacturaCabeceraLOCALIDAD: TStringField
      FieldName = 'LOCALIDAD'
      Origin = 'LOCALIDAD'
      Size = 40
    end
    object xFacturaCabeceraCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object xFacturaCabeceraCONTACTO: TIntegerField
      FieldName = 'CONTACTO'
      Origin = 'CONTACTO'
    end
    object xFacturaCabeceraSU_REFERENCIA: TStringField
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object xFacturaCabeceraFORMA_PAGO: TStringField
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object xFacturaCabeceraBANCO: TSmallintField
      FieldName = 'BANCO'
      Origin = 'BANCO'
    end
    object xFacturaCabeceraCAMPANYA: TIntegerField
      FieldName = 'CAMPANYA'
      Origin = 'CAMPANYA'
    end
    object xFacturaCabeceraNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object xFacturaCabeceraESTADO: TSmallintField
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
    end
    object xFacturaCabeceraBULTOS: TSmallintField
      FieldName = 'BULTOS'
      Origin = 'BULTOS'
    end
    object xFacturaCabeceraLINEAS: TIntegerField
      FieldName = 'LINEAS'
      Origin = 'LINEAS'
    end
    object xFacturaCabeceraBRUTO: TFloatField
      FieldName = 'BRUTO'
      Origin = 'BRUTO'
    end
    object xFacturaCabeceraI_DTO_LINEAS: TFloatField
      FieldName = 'I_DTO_LINEAS'
      Origin = 'I_DTO_LINEAS'
    end
    object xFacturaCabeceraS_BASES: TFloatField
      FieldName = 'S_BASES'
      Origin = 'S_BASES'
    end
    object xFacturaCabeceraM_BRUTO: TFloatField
      FieldName = 'M_BRUTO'
      Origin = 'M_BRUTO'
    end
    object xFacturaCabeceraC_TOTAL: TFloatField
      FieldName = 'C_TOTAL'
      Origin = 'C_TOTAL'
    end
    object xFacturaCabeceraAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
    end
    object xFacturaCabeceraS_CUOTA_IVA: TFloatField
      FieldName = 'S_CUOTA_IVA'
      Origin = 'S_CUOTA_IVA'
    end
    object xFacturaCabeceraS_CUOTA_RE: TFloatField
      FieldName = 'S_CUOTA_RE'
      Origin = 'S_CUOTA_RE'
    end
    object xFacturaCabeceraB_DTO_LINEAS: TFloatField
      FieldName = 'B_DTO_LINEAS'
      Origin = 'B_DTO_LINEAS'
    end
    object xFacturaCabeceraDTO_PP: TCurrencyField
      FieldName = 'DTO_PP'
      Origin = 'DTO_PP'
    end
    object xFacturaCabeceraDTO_CIAL: TCurrencyField
      FieldName = 'DTO_CIAL'
      Origin = 'DTO_CIAL'
    end
    object xFacturaCabeceraI_DTO_CIAL: TFloatField
      FieldName = 'I_DTO_CIAL'
      Origin = 'I_DTO_CIAL'
    end
    object xFacturaCabeceraI_DTO_PP: TFloatField
      FieldName = 'I_DTO_PP'
      Origin = 'I_DTO_PP'
    end
    object xFacturaCabeceraB_COMISION: TFloatField
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
    end
    object xFacturaCabeceraI_COMISION: TFloatField
      FieldName = 'I_COMISION'
      Origin = 'I_COMISION'
    end
    object xFacturaCabeceraPOR_FINANCIACION: TCurrencyField
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object xFacturaCabeceraI_FINANCIACION: TFloatField
      FieldName = 'I_FINANCIACION'
      Origin = 'I_FINANCIACION'
    end
    object xFacturaCabeceraLIQUIDO: TFloatField
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object xFacturaCabeceraENTRADA: TIntegerField
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object xFacturaCabeceraTRANSPORTISTA: TIntegerField
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object xFacturaCabeceraI_BASE_RETENCION: TFloatField
      FieldName = 'I_BASE_RETENCION'
      Origin = 'I_BASE_RETENCION'
    end
    object xFacturaCabeceraP_RETENCION: TCurrencyField
      FieldName = 'P_RETENCION'
      Origin = 'P_RETENCION'
    end
    object xFacturaCabeceraI_RETENCION: TFloatField
      FieldName = 'I_RETENCION'
      Origin = 'I_RETENCION'
    end
    object xFacturaCabeceraFUERZA_VENCIMIENTOS: TSmallintField
      FieldName = 'FUERZA_VENCIMIENTOS'
      Origin = 'FUERZA_VENCIMIENTOS'
    end
    object xFacturaCabeceraRIC: TIntegerField
      FieldName = 'RIC'
      Origin = 'RIC'
    end
    object xFacturaCabeceraTIPO_IRPF: TSmallintField
      FieldName = 'TIPO_IRPF'
      Origin = 'TIPO_IRPF'
    end
    object xFacturaCabeceraA_IRPF: TSmallintField
      FieldName = 'A_IRPF'
      Origin = 'A_IRPF'
    end
    object xFacturaCabeceraTOTAL_A_COBRAR: TFloatField
      FieldName = 'TOTAL_A_COBRAR'
      Origin = 'TOTAL_A_COBRAR'
    end
    object xFacturaCabeceraDEVOLUCION: TSmallintField
      FieldName = 'DEVOLUCION'
      Origin = 'DEVOLUCION'
    end
    object xFacturaCabeceraSIN_DETALLE: TSmallintField
      FieldName = 'SIN_DETALLE'
      Origin = 'SIN_DETALLE'
    end
    object xFacturaCabeceraASIENTO: TIntegerField
      FieldName = 'ASIENTO'
      Origin = 'ASIENTO'
    end
    object xFacturaCabeceraNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object xFacturaCabeceraREGISTRO: TIntegerField
      FieldName = 'REGISTRO'
      Origin = 'REGISTRO'
    end
    object xFacturaCabeceraPORTES: TSmallintField
      FieldName = 'PORTES'
      Origin = 'PORTES'
    end
    object xFacturaCabeceraI_FINANCIACION_CANAL: TFloatField
      FieldName = 'I_FINANCIACION_CANAL'
      Origin = 'I_FINANCIACION_CANAL'
    end
    object xFacturaCabeceraTARIFA: TStringField
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object xFacturaCabeceraCENTRO_COSTE: TSmallintField
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
    end
    object xFacturaCabeceraID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
    end
    object xFacturaCabeceraPROCESO_AUTO: TIntegerField
      FieldName = 'PROCESO_AUTO'
      Origin = 'PROCESO_AUTO'
    end
    object xFacturaCabeceraFECHA_ENTREGA: TSQLTimeStampField
      FieldName = 'FECHA_ENTREGA'
      Origin = 'FECHA_ENTREGA'
    end
    object xFacturaCabeceraIDIOMA: TStringField
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
    object xFacturaCabeceraRECT: TSmallintField
      FieldName = 'RECT'
      Origin = 'RECT'
    end
    object xFacturaCabeceraID_RECT: TIntegerField
      FieldName = 'ID_RECT'
      Origin = 'ID_RECT'
    end
    object xFacturaCabeceraTIPO_PORTES: TSmallintField
      FieldName = 'TIPO_PORTES'
      Origin = 'TIPO_PORTES'
    end
    object xFacturaCabeceraPOR_PORTES: TFloatField
      FieldName = 'POR_PORTES'
      Origin = 'POR_PORTES'
    end
    object xFacturaCabeceraI_PORTES: TFloatField
      FieldName = 'I_PORTES'
      Origin = 'I_PORTES'
    end
    object xFacturaCabeceraI_PORTES_CANAL: TFloatField
      FieldName = 'I_PORTES_CANAL'
      Origin = 'I_PORTES_CANAL'
    end
    object xFacturaCabeceraRANGO: TIntegerField
      FieldName = 'RANGO'
      Origin = 'RANGO'
    end
    object xFacturaCabeceraINDICE: TIntegerField
      FieldName = 'INDICE'
      Origin = 'INDICE'
    end
    object xFacturaCabeceraCAMBIO_FIJO: TSmallintField
      FieldName = 'CAMBIO_FIJO'
      Origin = 'CAMBIO_FIJO'
    end
    object xFacturaCabeceraVALOR_CAMB_FIJO: TFloatField
      FieldName = 'VALOR_CAMB_FIJO'
      Origin = 'VALOR_CAMB_FIJO'
    end
    object xFacturaCabeceraVALOR_CAMB_FIJO_INV: TFloatField
      FieldName = 'VALOR_CAMB_FIJO_INV'
      Origin = 'VALOR_CAMB_FIJO_INV'
    end
    object xFacturaCabeceraPROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object xFacturaCabeceraNOTAS_INTERNAS_KRI: TMemoField
      FieldName = 'NOTAS_INTERNAS_KRI'
      Origin = 'NOTAS_INTERNAS_KRI'
      BlobType = ftMemo
    end
    object xFacturaCabeceraTIPO_LINEA_KRI: TIntegerField
      FieldName = 'TIPO_LINEA_KRI'
      Origin = 'TIPO_LINEA_KRI'
    end
    object xFacturaCabeceraREGISTRO_CARTERA: TIntegerField
      FieldName = 'REGISTRO_CARTERA'
      Origin = 'REGISTRO_CARTERA'
    end
    object xFacturaCabeceraVENCIMIENTO: TSQLTimeStampField
      FieldName = 'VENCIMIENTO'
      Origin = 'VENCIMIENTO'
    end
    object xFacturaCabeceraTIT_CONTACTO: TStringField
      FieldName = 'TIT_CONTACTO'
      Origin = 'TIT_CONTACTO'
      Size = 81
    end
    object xFacturaCabeceraMODO_IVA: TSmallintField
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
    end
    object xFacturaCabeceraZ_PREFIJO_NCF: TStringField
      FieldName = 'Z_PREFIJO_NCF'
      Origin = 'Z_PREFIJO_NCF'
      FixedChar = True
      Size = 11
    end
    object xFacturaCabeceraZ_CONTADOR_NCF: TStringField
      FieldName = 'Z_CONTADOR_NCF'
      Origin = 'Z_CONTADOR_NCF'
      FixedChar = True
      Size = 8
    end
    object xFacturaCabeceraZ_TIPO_NCF: TSmallintField
      FieldName = 'Z_TIPO_NCF'
      Origin = 'Z_TIPO_NCF'
    end
    object xFacturaCabeceraCADENA_ORIGINAL: TBlobField
      FieldName = 'CADENA_ORIGINAL'
      Origin = 'CADENA_ORIGINAL'
    end
    object xFacturaCabeceraSELLO_DIGITAL: TBlobField
      FieldName = 'SELLO_DIGITAL'
      Origin = 'SELLO_DIGITAL'
    end
    object xFacturaCabeceraCERTIFICADO: TBlobField
      FieldName = 'CERTIFICADO'
      Origin = 'CERTIFICADO'
    end
    object xFacturaCabeceraFICHERO: TBlobField
      FieldName = 'FICHERO'
      Origin = 'FICHERO'
    end
    object xFacturaCabeceraMODIFICA_DOC: TIntegerField
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object xFacturaCabeceraNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object xFacturaCabeceraRECC: TSmallintField
      FieldName = 'RECC'
      Origin = 'RECC'
    end
    object xFacturaCabeceraIMPORTE_ANTICIPO: TFloatField
      FieldName = 'IMPORTE_ANTICIPO'
      Origin = 'IMPORTE_ANTICIPO'
    end
    object xFacturaCabeceraSALDO_ANTICIPO_A_CIERRE_FAC: TFloatField
      FieldName = 'SALDO_ANTICIPO_A_CIERRE_FAC'
      Origin = 'SALDO_ANTICIPO_A_CIERRE_FAC'
    end
    object xFacturaCabeceraUSUARIO: TSmallintField
      FieldName = 'USUARIO'
      Origin = 'USUARIO'
    end
    object xFacturaCabeceraEMPLEADO_RESPONSABLE: TIntegerField
      FieldName = 'EMPLEADO_RESPONSABLE'
      Origin = 'EMPLEADO_RESPONSABLE'
    end
    object xFacturaCabeceraEMPLEADO_ATENCION: TIntegerField
      FieldName = 'EMPLEADO_ATENCION'
      Origin = 'EMPLEADO_ATENCION'
    end
    object xFacturaCabeceraINVERSION_SUJETO_PASIVO: TSmallintField
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object xFacturaCabeceraTOTAL_ANTICIPADO: TFloatField
      FieldName = 'TOTAL_ANTICIPADO'
      Origin = 'TOTAL_ANTICIPADO'
    end
    object xFacturaCabeceraUNIDADES: TFloatField
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object xFacturaCabeceraPOR_PROPINA: TCurrencyField
      FieldName = 'POR_PROPINA'
      Origin = 'POR_PROPINA'
    end
    object xFacturaCabeceraSFV_AUTORIZACION: TStringField
      FieldName = 'SFV_AUTORIZACION'
      Origin = 'SFV_AUTORIZACION'
    end
    object xFacturaCabeceraSFV_NUM_DOSIFICACION: TIntegerField
      FieldName = 'SFV_NUM_DOSIFICACION'
      Origin = 'SFV_NUM_DOSIFICACION'
    end
    object xFacturaCabeceraSFV_CODIGO_CONTROL: TStringField
      FieldName = 'SFV_CODIGO_CONTROL'
      Origin = 'SFV_CODIGO_CONTROL'
    end
    object xFacturaCabeceraSFV_CODIGO_RESPUESTA_RAPIDA: TStringField
      FieldName = 'SFV_CODIGO_RESPUESTA_RAPIDA'
      Origin = 'SFV_CODIGO_RESPUESTA_RAPIDA'
      Size = 256
    end
    object xFacturaCabeceraPOR_RETENCION_GARANTIA: TCurrencyField
      FieldName = 'POR_RETENCION_GARANTIA'
      Origin = 'POR_RETENCION_GARANTIA'
    end
    object xFacturaCabeceraI_RETENCION_GARANTIA: TFloatField
      FieldName = 'I_RETENCION_GARANTIA'
      Origin = 'I_RETENCION_GARANTIA'
    end
    object xFacturaCabeceraFECHA_RETENCION_GARANTIA: TSQLTimeStampField
      FieldName = 'FECHA_RETENCION_GARANTIA'
      Origin = 'FECHA_RETENCION_GARANTIA'
    end
    object xFacturaCabeceraID_DEV: TIntegerField
      FieldName = 'ID_DEV'
      Origin = 'ID_DEV'
    end
    object xFacturaCabeceraID_TIPO_GIRO_CLIENTE: TIntegerField
      FieldName = 'ID_TIPO_GIRO_CLIENTE'
      Origin = 'ID_TIPO_GIRO_CLIENTE'
    end
    object xFacturaCabeceraCODIGO_GIRO_CLIENTE: TIntegerField
      FieldName = 'CODIGO_GIRO_CLIENTE'
      Origin = 'CODIGO_GIRO_CLIENTE'
    end
    object xFacturaCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField
      FieldName = 'ID_TIPO_GIRO_EMPRESA'
      Origin = 'ID_TIPO_GIRO_EMPRESA'
    end
    object xFacturaCabeceraCODIGO_GIRO_EMPRESA: TIntegerField
      FieldName = 'CODIGO_GIRO_EMPRESA'
      Origin = 'CODIGO_GIRO_EMPRESA'
    end
    object xFacturaCabeceraTIPO_VENTA: TIntegerField
      FieldName = 'TIPO_VENTA'
      Origin = 'TIPO_VENTA'
    end
    object xFacturaCabeceraCODIGO_RESPUESTA_SII: TMemoField
      FieldName = 'CODIGO_RESPUESTA_SII'
      Origin = 'CODIGO_RESPUESTA_SII'
      BlobType = ftMemo
    end
    object xFacturaCabeceraFOLIO: TIntegerField
      FieldName = 'FOLIO'
      Origin = 'FOLIO'
    end
    object xFacturaCabeceraTIPO_DOC_TRIBUTARIO: TStringField
      FieldName = 'TIPO_DOC_TRIBUTARIO'
      Origin = 'TIPO_DOC_TRIBUTARIO'
      Size = 3
    end
    object xFacturaCabeceraID_TIPO_DESPACHO: TIntegerField
      FieldName = 'ID_TIPO_DESPACHO'
      Origin = 'ID_TIPO_DESPACHO'
    end
    object xFacturaCabeceraSII_FMA_PAGO: TSmallintField
      FieldName = 'SII_FMA_PAGO'
      Origin = 'SII_FMA_PAGO'
    end
    object xFacturaCabeceraSIN_RECIBOS: TSmallintField
      FieldName = 'SIN_RECIBOS'
      Origin = 'SIN_RECIBOS'
    end
    object xFacturaCabeceraFECHA_CON: TSQLTimeStampField
      FieldName = 'FECHA_CON'
      Origin = 'FECHA_CON'
    end
    object xFacturaCabeceraNROLINREF: TIntegerField
      FieldName = 'NROLINREF'
      Origin = 'NROLINREF'
    end
    object xFacturaCabeceraTPODOCREF: TStringField
      FieldName = 'TPODOCREF'
      Origin = 'TPODOCREF'
      Size = 3
    end
    object xFacturaCabeceraFOLIOREF: TStringField
      FieldName = 'FOLIOREF'
      Origin = 'FOLIOREF'
      Size = 40
    end
    object xFacturaCabeceraRUTOTR: TStringField
      FieldName = 'RUTOTR'
      Origin = 'RUTOTR'
    end
    object xFacturaCabeceraFCHREF: TSQLTimeStampField
      FieldName = 'FCHREF'
      Origin = 'FCHREF'
    end
    object xFacturaCabeceraCODREF: TIntegerField
      FieldName = 'CODREF'
      Origin = 'CODREF'
    end
    object xFacturaCabeceraRAZONREF: TStringField
      FieldName = 'RAZONREF'
      Origin = 'RAZONREF'
      Size = 100
    end
    object xFacturaCabeceraFECHA_ENTREGA_REPARTO: TSQLTimeStampField
      FieldName = 'FECHA_ENTREGA_REPARTO'
      Origin = 'FECHA_ENTREGA_REPARTO'
    end
    object xFacturaCabeceraZ_OBSERVACION: TStringField
      FieldName = 'Z_OBSERVACION'
      Origin = 'Z_OBSERVACION'
      Size = 256
    end
    object xFacturaCabeceraENTRADA_FACTURACION: TIntegerField
      FieldName = 'ENTRADA_FACTURACION'
      Origin = 'ENTRADA_FACTURACION'
    end
    object xFacturaCabeceraZ_REF_CLIENTE: TStringField
      FieldName = 'Z_REF_CLIENTE'
      Origin = 'Z_REF_CLIENTE'
    end
    object xFacturaCabeceraEMPAQUETADO_EMPRESA: TSmallintField
      FieldName = 'EMPAQUETADO_EMPRESA'
      Origin = 'EMPAQUETADO_EMPRESA'
    end
    object xFacturaCabeceraDIR_RECOGIDA_MANUAL: TMemoField
      FieldName = 'DIR_RECOGIDA_MANUAL'
      Origin = 'DIR_RECOGIDA_MANUAL'
      BlobType = ftMemo
    end
    object xFacturaCabeceraDIR_ENTREGA_MANUAL: TMemoField
      FieldName = 'DIR_ENTREGA_MANUAL'
      Origin = 'DIR_ENTREGA_MANUAL'
      BlobType = ftMemo
    end
    object xFacturaCabeceraEQUIPO_RECOGIDA: TStringField
      FieldName = 'EQUIPO_RECOGIDA'
      Origin = 'EQUIPO_RECOGIDA'
      Size = 40
    end
    object xFacturaCabeceraEQUIPO_ENTREGA: TStringField
      FieldName = 'EQUIPO_ENTREGA'
      Origin = 'EQUIPO_ENTREGA'
      Size = 40
    end
    object xFacturaCabeceraMATRICULA_RECOGIDA: TStringField
      FieldName = 'MATRICULA_RECOGIDA'
      Origin = 'MATRICULA_RECOGIDA'
      Size = 40
    end
    object xFacturaCabeceraMATRICULA_ENTREGA: TStringField
      FieldName = 'MATRICULA_ENTREGA'
      Origin = 'MATRICULA_ENTREGA'
      Size = 40
    end
    object xFacturaCabeceraFECHA_RECOGIDA_MANUAL: TSQLTimeStampField
      FieldName = 'FECHA_RECOGIDA_MANUAL'
      Origin = 'FECHA_RECOGIDA_MANUAL'
    end
    object xFacturaCabeceraFECHA_ENTREGA_MANUAL: TSQLTimeStampField
      FieldName = 'FECHA_ENTREGA_MANUAL'
      Origin = 'FECHA_ENTREGA_MANUAL'
    end
    object xFacturaCabeceraSII_ID_DOC_REF: TIntegerField
      FieldName = 'SII_ID_DOC_REF'
      Origin = 'SII_ID_DOC_REF'
    end
    object xFacturaCabeceraUSUARIO_CREACION: TSmallintField
      FieldName = 'USUARIO_CREACION'
      Origin = 'USUARIO_CREACION'
    end
    object xFacturaCabeceraVALOR_UNIDAD_FOMENTO: TFloatField
      FieldName = 'VALOR_UNIDAD_FOMENTO'
      Origin = 'VALOR_UNIDAD_FOMENTO'
    end
    object xFacturaCabeceraPERIODO_FACTURACION_INI: TSQLTimeStampField
      FieldName = 'PERIODO_FACTURACION_INI'
      Origin = 'PERIODO_FACTURACION_INI'
    end
    object xFacturaCabeceraPERIODO_FACTURACION_FIN: TSQLTimeStampField
      FieldName = 'PERIODO_FACTURACION_FIN'
      Origin = 'PERIODO_FACTURACION_FIN'
    end
    object xFacturaCabeceraINDSERVICIO: TIntegerField
      FieldName = 'INDSERVICIO'
      Origin = 'INDSERVICIO'
    end
    object xFacturaCabeceraRECIBO_PAGADO: TIntegerField
      FieldName = 'RECIBO_PAGADO'
      Origin = 'RECIBO_PAGADO'
    end
    object xFacturaCabeceraLEGAL_LITERALS: TMemoField
      FieldName = 'LEGAL_LITERALS'
      Origin = 'LEGAL_LITERALS'
      BlobType = ftMemo
    end
    object xFacturaCabeceraCOD_MOTIVO_ABONO: TIntegerField
      FieldName = 'COD_MOTIVO_ABONO'
      Origin = 'COD_MOTIVO_ABONO'
    end
    object xFacturaCabeceraEMITIDA_POR_TERCEROS: TSmallintField
      FieldName = 'EMITIDA_POR_TERCEROS'
      Origin = 'EMITIDA_POR_TERCEROS'
    end
    object xFacturaCabeceraID_FICHA_TECNICA: TIntegerField
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
    end
    object xFacturaCabeceraMATRICULA: TStringField
      FieldName = 'MATRICULA'
      Origin = 'MATRICULA'
    end
    object xFacturaCabeceraTITULO_GIRO_CLIENTE: TStringField
      FieldName = 'TITULO_GIRO_CLIENTE'
      Origin = 'TITULO_GIRO_CLIENTE'
      Size = 150
    end
    object xFacturaCabeceraORIGEN_DOCUMENTO: TStringField
      FieldName = 'ORIGEN_DOCUMENTO'
      Origin = 'ORIGEN_DOCUMENTO'
      Size = 3
    end
  end
  object DSxFacturaCabecera: TDataSource
    DataSet = xFacturaCabecera
    Left = 216
    Top = 56
  end
  object xFacturaDetalle: TFDQuery
    MasterSource = DSxFacturaCabecera
    MasterFields = 'ID_S'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      
        'SELECT ORDEN, LINEA, ARTICULO, TITULO, UNIDADES, PRECIO, I_DESCU' +
        'ENTO, NOTAS, DESCUENTO, SIGNO_UNIDADES, TIPO_IVA,'
      
        '       B_IMPONIBLE, B_DTO_LINEA, B_COMISION, BRUTO, COMISION, CO' +
        'STE_ADICIONAL, P_IVA LIQUIDO, P_IVA'
      'FROM VER_DETALLE_FACTURA'
      'WHERE '
      'ID_S = :ID_S'
      'ORDER BY ORDEN')
    Left = 88
    Top = 128
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object xFacturaDetalleORDEN: TIntegerField
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
    end
    object xFacturaDetalleLINEA: TIntegerField
      FieldName = 'LINEA'
      Origin = 'LINEA'
    end
    object xFacturaDetalleARTICULO: TStringField
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Size = 15
    end
    object xFacturaDetalleTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 256
    end
    object xFacturaDetalleUNIDADES: TFloatField
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object xFacturaDetallePRECIO: TFloatField
      FieldName = 'PRECIO'
      Origin = 'PRECIO'
    end
    object xFacturaDetalleI_DESCUENTO: TFloatField
      FieldName = 'I_DESCUENTO'
      Origin = 'I_DESCUENTO'
    end
    object xFacturaDetalleNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object xFacturaDetalleDESCUENTO: TCurrencyField
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
    end
    object xFacturaDetalleSIGNO_UNIDADES: TStringField
      FieldName = 'SIGNO_UNIDADES'
      Origin = 'SIGNO_UNIDADES'
      Size = 3
    end
    object xFacturaDetalleTIPO_IVA: TSmallintField
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
    end
    object xFacturaDetalleB_IMPONIBLE: TFloatField
      FieldName = 'B_IMPONIBLE'
      Origin = 'B_IMPONIBLE'
    end
    object xFacturaDetalleB_DTO_LINEA: TFloatField
      FieldName = 'B_DTO_LINEA'
      Origin = 'B_DTO_LINEA'
    end
    object xFacturaDetalleB_COMISION: TFloatField
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
    end
    object xFacturaDetalleBRUTO: TFloatField
      FieldName = 'BRUTO'
      Origin = 'BRUTO'
    end
    object xFacturaDetalleCOMISION: TCurrencyField
      FieldName = 'COMISION'
      Origin = 'COMISION'
    end
    object xFacturaDetalleCOSTE_ADICIONAL: TFloatField
      FieldName = 'COSTE_ADICIONAL'
      Origin = 'COSTE_ADICIONAL'
    end
    object xFacturaDetalleLIQUIDO: TCurrencyField
      FieldName = 'LIQUIDO'
      Origin = 'P_IVA'
    end
    object xFacturaDetalleP_IVA: TCurrencyField
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
      ProviderFlags = []
    end
  end
  object DSxFacturaDetalle: TDataSource
    DataSet = xFacturaDetalle
    Left = 216
    Top = 128
  end
  object xNcfDet: TFDQuery
    MasterSource = DSxFacturaCabecera
    MasterFields = 'Z_TIPO_NCF'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT FIRST 1 * FROM Z_SYS_NCF_DET'
      'WHERE '
      'TIPO_NCF = :Z_TIPO_NCF AND'
      'ACTIVO = 1'
      'ORDER BY LINEA DESC')
    Left = 80
    Top = 208
    ParamData = <
      item
        Name = 'Z_TIPO_NCF'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object xNcfDetTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object xNcfDetSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'SERIE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object xNcfDetPREFIJO: TStringField
      FieldName = 'PREFIJO'
      Origin = 'PREFIJO'
      Required = True
      FixedChar = True
      Size = 11
    end
    object xNcfDetLINEA: TSmallintField
      FieldName = 'LINEA'
      Origin = 'LINEA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xNcfDetORDEN: TSmallintField
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
      Required = True
    end
    object xNcfDetFECHA_INI: TSQLTimeStampField
      FieldName = 'FECHA_INI'
      Origin = 'FECHA_INI'
      Required = True
    end
    object xNcfDetCONTADOR_INI: TIntegerField
      FieldName = 'CONTADOR_INI'
      Origin = 'CONTADOR_INI'
      Required = True
    end
    object xNcfDetCONTADOR_FIN: TIntegerField
      FieldName = 'CONTADOR_FIN'
      Origin = 'CONTADOR_FIN'
      Required = True
    end
    object xNcfDetCONTADOR_ACTUAL: TIntegerField
      FieldName = 'CONTADOR_ACTUAL'
      Origin = 'CONTADOR_ACTUAL'
      Required = True
    end
    object xNcfDetACTIVO: TSmallintField
      FieldName = 'ACTIVO'
      Origin = 'ACTIVO'
      Required = True
    end
    object xNcfDetTIPO_NCF: TSmallintField
      FieldName = 'TIPO_NCF'
      Origin = 'TIPO_NCF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xNcfDetFECHA_FIN: TSQLTimeStampField
      FieldName = 'FECHA_FIN'
      Origin = 'FECHA_FIN'
      Required = True
    end
    object xNcfDetFOLIO_INI: TIntegerField
      FieldName = 'FOLIO_INI'
      Origin = 'FOLIO_INI'
      Required = True
    end
    object xNcfDetFOLIO_FIN: TIntegerField
      FieldName = 'FOLIO_FIN'
      Origin = 'FOLIO_FIN'
      Required = True
    end
    object xNcfDetNUM_APROBACION: TIntegerField
      FieldName = 'NUM_APROBACION'
      Origin = 'NUM_APROBACION'
      Required = True
    end
    object xNcfDetANO_APROBACION: TIntegerField
      FieldName = 'ANO_APROBACION'
      Origin = 'ANO_APROBACION'
      Required = True
    end
    object xNcfDetSERIE_DIR: TStringField
      FieldName = 'SERIE_DIR'
      Origin = 'SERIE_DIR'
      Required = True
      Size = 100
    end
    object xNcfDetFICHERO: TStringField
      FieldName = 'FICHERO'
      Origin = 'FICHERO'
      Required = True
      Size = 100
    end
    object xNcfDetCLAVE: TStringField
      FieldName = 'CLAVE'
      Origin = 'CLAVE'
      Required = True
      Size = 25
    end
    object xNcfDetCERTIFICADO: TStringField
      FieldName = 'CERTIFICADO'
      Origin = 'CERTIFICADO'
      Required = True
      Size = 60
    end
    object xNcfDetEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xNcfDetCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xNcfDetVERSION_NCF: TStringField
      FieldName = 'VERSION_NCF'
      Origin = 'VERSION_NCF'
      Required = True
      Size = 15
    end
  end
  object DSxNcfDet: TDataSource
    DataSet = xNcfDet
    Left = 216
    Top = 208
  end
  object xFormaPago: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT IIF(TIPO_EFECTO = '#39'CRE'#39', 2, 1) TIPO_PAGO'
      'FROM SYS_FORMAS_PAGO'
      'WHERE '
      'FORMA = :FORMA_PAGO  '
      '')
    Left = 80
    Top = 288
    ParamData = <
      item
        Name = 'FORMA_PAGO'
        DataType = ftString
        ParamType = ptInput
        Size = 3
        Value = Null
      end>
    object xFormaPagoTIPO_PAGO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'TIPO_PAGO'
      Origin = 'TIPO_PAGO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object DSxFormaPago: TDataSource
    DataSet = xFormaPago
    Left = 208
    Top = 296
  end
  object xTerceroCliente: TFDQuery
    MasterSource = DSxFacturaCabecera
    MasterFields = 'TERCERO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT *'
      'FROM VER_TERCEROS_EDICION'
      'WHERE'
      'TERCERO = :TERCERO')
    Left = 80
    Top = 368
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object xTerceroClienteTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object xTerceroClienteNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object xTerceroClienteNOMBRE_R_SOCIAL: TStringField
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
    end
    object xTerceroClienteTIPO_RAZON: TStringField
      FieldName = 'TIPO_RAZON'
      Origin = 'TIPO_RAZON'
      Size = 4
    end
    object xTerceroClienteNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object xTerceroClienteDIR_CLASE: TSmallintField
      FieldName = 'DIR_CLASE'
      Origin = 'DIR_CLASE'
    end
    object xTerceroClienteDIR_TIPO: TStringField
      FieldName = 'DIR_TIPO'
      Origin = 'DIR_TIPO'
      FixedChar = True
      Size = 3
    end
    object xTerceroClienteDIR_NOMBRE: TStringField
      FieldName = 'DIR_NOMBRE'
      Origin = 'DIR_NOMBRE'
      Size = 40
    end
    object xTerceroClienteDIR_NOMBRE_2: TStringField
      FieldName = 'DIR_NOMBRE_2'
      Origin = 'DIR_NOMBRE_2'
      Size = 40
    end
    object xTerceroClienteDIR_NOMBRE_3: TStringField
      FieldName = 'DIR_NOMBRE_3'
      Origin = 'DIR_NOMBRE_3'
      Size = 40
    end
    object xTerceroClienteDIR_NUMERO: TStringField
      FieldName = 'DIR_NUMERO'
      Origin = 'DIR_NUMERO'
      Size = 15
    end
    object xTerceroClienteDIR_BLOQUE_ESCALERA: TStringField
      FieldName = 'DIR_BLOQUE_ESCALERA'
      Origin = 'DIR_BLOQUE_ESCALERA'
      Size = 4
    end
    object xTerceroClienteDIR_PISO: TStringField
      FieldName = 'DIR_PISO'
      Origin = 'DIR_PISO'
      Size = 2
    end
    object xTerceroClienteDIR_PUERTA: TStringField
      FieldName = 'DIR_PUERTA'
      Origin = 'DIR_PUERTA'
      Size = 6
    end
    object xTerceroClienteDIR_LOCALIDAD: TStringField
      FieldName = 'DIR_LOCALIDAD'
      Origin = 'DIR_LOCALIDAD'
      FixedChar = True
      Size = 8
    end
    object xTerceroClienteCOLONIA: TStringField
      FieldName = 'COLONIA'
      Origin = 'COLONIA'
      Size = 40
    end
    object xTerceroClienteDIR_DEFECTO: TSmallintField
      FieldName = 'DIR_DEFECTO'
      Origin = 'DIR_DEFECTO'
    end
    object xTerceroClienteFECHA_ALTA: TSQLTimeStampField
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
    end
    object xTerceroClienteNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object xTerceroClienteTELEFONO01: TStringField
      FieldName = 'TELEFONO01'
      Origin = 'TELEFONO01'
    end
    object xTerceroClienteTELEFONO02: TStringField
      FieldName = 'TELEFONO02'
      Origin = 'TELEFONO02'
    end
    object xTerceroClienteTELEFAX: TStringField
      FieldName = 'TELEFAX'
      Origin = 'TELEFAX'
    end
    object xTerceroClienteEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 100
    end
    object xTerceroClienteWEB: TStringField
      FieldName = 'WEB'
      Origin = 'WEB'
      Size = 60
    end
    object xTerceroClienteIMAGEN: TIntegerField
      FieldName = 'IMAGEN'
      Origin = 'IMAGEN'
    end
    object xTerceroClienteCLIENTE_POTENCIAL: TSmallintField
      FieldName = 'CLIENTE_POTENCIAL'
      Origin = 'CLIENTE_POTENCIAL'
    end
    object xTerceroClienteCODIGO_EDI: TStringField
      FieldName = 'CODIGO_EDI'
      Origin = 'CODIGO_EDI'
      Size = 25
    end
    object xTerceroClienteREGISTRO_MERCANTIL: TStringField
      FieldName = 'REGISTRO_MERCANTIL'
      Origin = 'REGISTRO_MERCANTIL'
      Size = 100
    end
    object xTerceroClienteTIT_LOCALIDAD: TStringField
      FieldName = 'TIT_LOCALIDAD'
      Origin = 'TIT_LOCALIDAD'
      Size = 40
    end
    object xTerceroClienteCODIGO_POSTAL: TStringField
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
    end
    object xTerceroClienteID_LOCAL: TIntegerField
      FieldName = 'ID_LOCAL'
      Origin = 'ID_LOCAL'
    end
    object xTerceroClienteFECHA_NACIMIENTO: TSQLTimeStampField
      FieldName = 'FECHA_NACIMIENTO'
      Origin = 'FECHA_NACIMIENTO'
    end
    object xTerceroClienteCARNET_APLICADOR: TStringField
      FieldName = 'CARNET_APLICADOR'
      Origin = 'CARNET_APLICADOR'
    end
    object xTerceroClienteFECHA_VALIDEZ_CARNET_APLICADOR: TSQLTimeStampField
      FieldName = 'FECHA_VALIDEZ_CARNET_APLICADOR'
      Origin = 'FECHA_VALIDEZ_CARNET_APLICADOR'
    end
    object xTerceroClienteLATITUD: TFloatField
      FieldName = 'LATITUD'
      Origin = 'LATITUD'
    end
    object xTerceroClienteLONGITUD: TFloatField
      FieldName = 'LONGITUD'
      Origin = 'LONGITUD'
    end
    object xTerceroClientePAIS_TERCERO: TStringField
      FieldName = 'PAIS_TERCERO'
      Origin = 'PAIS_TERCERO'
      FixedChar = True
      Size = 3
    end
    object xTerceroClienteTIPO_DOC_IDENT: TStringField
      FieldName = 'TIPO_DOC_IDENT'
      Origin = 'TIPO_DOC_IDENT'
      Size = 3
    end
    object xTerceroClientePAIS_DIRECCION: TStringField
      FieldName = 'PAIS_DIRECCION'
      Origin = 'PAIS_DIRECCION'
      FixedChar = True
      Size = 3
    end
    object xTerceroClientePROVINCIA_DIRECCION: TStringField
      FieldName = 'PROVINCIA_DIRECCION'
      Origin = 'PROVINCIA_DIRECCION'
      FixedChar = True
      Size = 2
    end
    object xTerceroClienteREGION_DIRECCION: TStringField
      FieldName = 'REGION_DIRECCION'
      Origin = 'REGION_DIRECCION'
      Size = 15
    end
    object xTerceroClientePOBLACION_DIRECCION: TStringField
      FieldName = 'POBLACION_DIRECCION'
      Origin = 'POBLACION_DIRECCION'
      Size = 15
    end
    object xTerceroClienteDIRECCION: TSmallintField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
    end
    object xTerceroClienteDIR_TRANSPORTISTA: TIntegerField
      FieldName = 'DIR_TRANSPORTISTA'
      Origin = 'DIR_TRANSPORTISTA'
    end
    object xTerceroClienteDIRECCION_LITERAL: TMemoField
      FieldName = 'DIRECCION_LITERAL'
      Origin = 'DIRECCION_LITERAL'
      BlobType = ftMemo
    end
    object xTerceroClienteDIRECCION_CODIGO_POSTAL: TStringField
      FieldName = 'DIRECCION_CODIGO_POSTAL'
      Origin = 'DIRECCION_CODIGO_POSTAL'
      Size = 10
    end
    object xTerceroClienteTITULO_REGION: TStringField
      FieldName = 'TITULO_REGION'
      Origin = 'TITULO_REGION'
      Size = 40
    end
    object xTerceroClienteTITULO_PROVINCIA: TStringField
      FieldName = 'TITULO_PROVINCIA'
      Origin = 'TITULO_PROVINCIA'
      Size = 40
    end
    object xTerceroClienteTITULO_POBLACION: TStringField
      FieldName = 'TITULO_POBLACION'
      Origin = 'TITULO_POBLACION'
      Size = 40
    end
    object xTerceroClienteTITULO_CODIGO_POSTAL: TStringField
      FieldName = 'TITULO_CODIGO_POSTAL'
      Origin = 'TITULO_CODIGO_POSTAL'
      Size = 40
    end
    object xTerceroClienteTITULO_PROVINCIA_LOC: TStringField
      FieldName = 'TITULO_PROVINCIA_LOC'
      Origin = 'TITULO_PROVINCIA_LOC'
      Size = 40
    end
    object xTerceroClienteCOMO_NOS_CONOCIERON: TIntegerField
      FieldName = 'COMO_NOS_CONOCIERON'
      Origin = 'COMO_NOS_CONOCIERON'
    end
  end
  object DSxTerceroCliente: TDataSource
    DataSet = xTerceroCliente
    Left = 208
    Top = 368
  end
  object xEmisor: TFDQuery
    MasterSource = DSxFacturaCabecera
    MasterFields = 'EMPRESA'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      
        'SELECT T.NIF, T.NOMBRE_R_SOCIAL, T.TELEFONO01, T.EMAIL, D.DIR_CO' +
        'MPLETA_N, T.WEB, T.NOMBRE_COMERCIAL'
      'FROM SYS_EMPRESAS E'
      'JOIN SYS_TERCEROS T ON E.TERCERO = T.TERCERO'
      'JOIN SYS_TERCEROS_DIRECCIONES D ON T.TERCERO = D.TERCERO'
      'WHERE '
      'E.EMPRESA = :EMPRESA AND'
      'D.DIR_DEFECTO = 1')
    Left = 80
    Top = 440
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object xEmisorNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
      Required = True
    end
    object xEmisorNOMBRE_R_SOCIAL: TStringField
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Required = True
      Size = 60
    end
    object xEmisorTELEFONO01: TStringField
      FieldName = 'TELEFONO01'
      Origin = 'TELEFONO01'
      Required = True
    end
    object xEmisorEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Required = True
      Size = 100
    end
    object xEmisorDIR_COMPLETA_N: TStringField
      FieldName = 'DIR_COMPLETA_N'
      Origin = 'DIR_COMPLETA_N'
      Size = 76
    end
    object xEmisorWEB: TStringField
      FieldName = 'WEB'
      Origin = 'WEB'
      Required = True
      Size = 60
    end
    object xEmisorNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Required = True
      Size = 60
    end
  end
  object DSxEmisor: TDataSource
    DataSet = xEmisor
    Left = 208
    Top = 440
  end
  object xDGIIConfiguracion: TFDQuery
    MasterSource = DSxFacturaCabecera
    MasterFields = 'EMPRESA'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT *'
      'FROM DGII_CONFIGURACION'
      'WHERE '
      'EMPRESA = :EMPRESA'
      '')
    Left = 384
    Top = 56
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object xDGIIConfiguracionEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      Required = True
    end
    object xDGIIConfiguracionTOKEN: TStringField
      FieldName = 'TOKEN'
      Origin = 'TOKEN'
      Size = 3000
    end
    object xDGIIConfiguracionURL_BASE: TStringField
      FieldName = 'URL_BASE'
      Origin = 'URL_BASE'
      Required = True
      Size = 256
    end
  end
  object DSxDGIIConfiguracion: TDataSource
    DataSet = xDGIIConfiguracion
    Left = 512
    Top = 56
  end
  object xECFVentas: TFDQuery
    MasterSource = DSxFacturaCabecera
    MasterFields = 'ID_S'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM GES_CABECERAS_S_FAC_DGII'
      'WHERE ID_S = :ID_S'
      '')
    Left = 384
    Top = 144
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object xECFVentasID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xECFVentasID_ENVIO: TStringField
      FieldName = 'ID_ENVIO'
      Origin = 'ID_ENVIO'
      Required = True
      Size = 40
    end
    object xECFVentasSTAMP_DATE: TStringField
      FieldName = 'STAMP_DATE'
      Origin = 'STAMP_DATE'
      Required = True
    end
    object xECFVentasSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Required = True
    end
    object xECFVentasSECURITY_CODE: TStringField
      FieldName = 'SECURITY_CODE'
      Origin = 'SECURITY_CODE'
      Required = True
    end
    object xECFVentasSEQUENCE_CONSUMED: TSmallintField
      FieldName = 'SEQUENCE_CONSUMED'
      Origin = 'SEQUENCE_CONSUMED'
      Required = True
    end
    object xECFVentasENCF: TStringField
      FieldName = 'ENCF'
      Origin = 'ENCF'
      Required = True
    end
    object xECFVentasURL_XML: TStringField
      FieldName = 'URL_XML'
      Origin = 'URL_XML'
      Required = True
      Size = 500
    end
    object xECFVentasURL_PDF: TStringField
      FieldName = 'URL_PDF'
      Origin = 'URL_PDF'
      Required = True
      Size = 500
    end
    object xECFVentasXML: TMemoField
      FieldName = 'XML'
      Origin = 'XML'
      BlobType = ftMemo
    end
    object xECFVentasPDF: TBlobField
      FieldName = 'PDF'
      Origin = 'PDF'
    end
    object xECFVentasDOCUMENT_STAMP_URL: TStringField
      FieldName = 'DOCUMENT_STAMP_URL'
      Origin = 'DOCUMENT_STAMP_URL'
      Required = True
      Size = 500
    end
    object xECFVentasTRACK_ID: TStringField
      FieldName = 'TRACK_ID'
      Origin = 'TRACK_ID'
      Required = True
      Size = 40
    end
    object xECFVentasENVIO_RESPUESTA_JSON: TMemoField
      FieldName = 'ENVIO_RESPUESTA_JSON'
      Origin = 'ENVIO_RESPUESTA_JSON'
      BlobType = ftMemo
    end
    object xECFVentasCONSULTA_RESPUESTA_JSON: TMemoField
      FieldName = 'CONSULTA_RESPUESTA_JSON'
      Origin = 'CONSULTA_RESPUESTA_JSON'
      BlobType = ftMemo
    end
    object xECFVentasGOVERMENT_RESPONSE: TStringField
      FieldName = 'GOVERMENT_RESPONSE'
      Origin = 'GOVERMENT_RESPONSE'
      Required = True
      Size = 256
    end
    object xECFVentasMENSAJE_ERROR_ENVIO_ECF: TStringField
      FieldName = 'MENSAJE_ERROR_ENVIO_ECF'
      Origin = 'MENSAJE_ERROR_ENVIO_ECF'
      Required = True
      Size = 500
    end
    object xECFVentasSTATUS_CONSULTA: TStringField
      FieldName = 'STATUS_CONSULTA'
      Origin = 'STATUS_CONSULTA'
      Required = True
    end
    object xECFVentasLEGAL_STATUS_CONSULTA: TStringField
      FieldName = 'LEGAL_STATUS_CONSULTA'
      Origin = 'LEGAL_STATUS_CONSULTA'
      Required = True
    end
  end
  object DSxECFVentas: TDataSource
    DataSet = xECFVentas
    Left = 496
    Top = 144
  end
end
