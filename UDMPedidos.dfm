object DMPedidos: TDMPedidos
  OnCreate = DataModuleCreate
  Height = 351
  Width = 477
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforeInsert = QCabeceraBeforeInsert
    BeforeEdit = QCabeceraBeforeEdit
    BeforePost = QCabeceraBeforePost
    AfterPost = QCabeceraAfterPost
    BeforeDelete = QCabeceraBeforeDelete
    AfterScroll = QCabeceraAfterScroll
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    IndexesActive = False
    IndexFieldNames = 'EMPRESA;EJERCICIO;CANAL;SERIE;TIPO;RIG'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_CABECERAS_PEDIDO'
      'WHERE'
      'EMPRESA=:EMPRESA AND'
      'EJERCICIO=:EJERCICIO AND'
      'CANAL=:CANAL AND'
      'SERIE=:SERIE AND'
      'TIPO='#39'PEC'#39' '
      'ORDER BY EJERCICIO,RIG')
    Left = 24
    Top = 27
    ParamData = <
      item
        Name = 'EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'EJERCICIO'
        ParamType = ptInput
      end
      item
        Name = 'CANAL'
        ParamType = ptInput
      end
      item
        Name = 'SERIE'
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
      OnChange = QCabeceraDIRECCIONChange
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
      DisplayLabel = 'Su Ref.'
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
      DisplayLabel = 'Camapa'#39#241#39'a'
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
      DisplayLabel = 'B. Dto. Lineas'
      FieldName = 'B_DTO_LINEAS'
      Origin = 'B_DTO_LINEAS'
    end
    object QCabeceraDTO_PP: TCurrencyField
      DisplayLabel = 'Dto. PP'
      FieldName = 'DTO_PP'
      Origin = 'DTO_PP'
    end
    object QCabeceraDTO_CIAL: TCurrencyField
      DisplayLabel = 'Dto. Cial.'
      FieldName = 'DTO_CIAL'
      Origin = 'DTO_CIAL'
    end
    object QCabeceraI_DTO_CIAL: TFloatField
      DisplayLabel = 'Imp. Dto. Cial.'
      FieldName = 'I_DTO_CIAL'
      Origin = 'I_DTO_CIAL'
    end
    object QCabeceraI_DTO_PP: TFloatField
      DisplayLabel = 'Imp. Dto. PP.'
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
      DisplayLabel = '% Financ.'
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object QCabeceraI_FINANCIACION: TFloatField
      DisplayLabel = 'Imp. Financ.'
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
    object QCabeceraFECHA_ENTREGA_PREV: TSQLTimeStampField
      DisplayLabel = 'Fec. Entrega'
      FieldName = 'FECHA_ENTREGA_PREV'
      Origin = 'FECHA_ENTREGA_PREV'
    end
    object QCabeceraFECHA_REC_CAB: TSQLTimeStampField
      DisplayLabel = 'Fec. Rec. Cab.'
      FieldName = 'FECHA_REC_CAB'
      Origin = 'FECHA_REC_CAB'
    end
    object QCabeceraSERVIDO: TSmallintField
      DisplayLabel = 'Servido'
      FieldName = 'SERVIDO'
      Origin = 'SERVIDO'
    end
    object QCabeceraNOMBRE_COMERCIAL: TStringField
      DisplayLabel = 'Nomb. Comercial'
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QCabeceraPORTES: TSmallintField
      DisplayLabel = 'Portes'
      FieldName = 'PORTES'
      Origin = 'PORTES'
    end
    object QCabeceraTARIFA: TStringField
      DisplayLabel = 'Tarifa'
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object QCabeceraAGRUPACION_KRI: TIntegerField
      DisplayLabel = 'Agrupaci'#39#243#39'n'
      FieldName = 'AGRUPACION_KRI'
      Origin = 'AGRUPACION_KRI'
    end
    object QCabeceraID_S: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'ID_S'
      Origin = 'ID_S'
    end
    object QCabeceraIDIOMA: TStringField
      DisplayLabel = 'Idioma'
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
    object QCabeceraMARGEN_KRI: TCurrencyField
      DisplayLabel = 'Margen'
      FieldName = 'MARGEN_KRI'
      Origin = 'MARGEN_KRI'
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
      FieldName = 'I_PORTES_CANAL'
      Origin = 'I_PORTES_CANAL'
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
      DisplayLabel = 'Notas Int.'
      FieldName = 'NOTAS_INTERNAS_KRI'
      Origin = 'NOTAS_INTERNAS_KRI'
      BlobType = ftMemo
    end
    object QCabeceraTIPO_LINEA_KRI: TIntegerField
      DisplayLabel = 'Tipo Linea'
      FieldName = 'TIPO_LINEA_KRI'
      Origin = 'TIPO_LINEA_KRI'
    end
    object QCabeceraFECHA_CLIENTE: TSQLTimeStampField
      DisplayLabel = 'Fecha Cli.'
      FieldName = 'FECHA_CLIENTE'
      Origin = 'FECHA_CLIENTE'
    end
    object QCabeceraTIT_CONTACTO: TStringField
      DisplayLabel = 'Tit. Contacto'
      FieldName = 'TIT_CONTACTO'
      Origin = 'TIT_CONTACTO'
      Size = 81
    end
    object QCabeceraFECHA_CREACION_KRI: TSQLTimeStampField
      DisplayLabel = 'Fecha Creaci'#39#243#39'n'
      FieldName = 'FECHA_CREACION_KRI'
      Origin = 'FECHA_CREACION_KRI'
    end
    object QCabeceraZ_REF_CLIENTE: TStringField
      DisplayLabel = 'Nro. Pedido'
      FieldName = 'Z_REF_CLIENTE'
      Origin = 'Z_REF_CLIENTE'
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
    object QCabeceraTRANSPORTISTA: TIntegerField
      DisplayLabel = 'Transportista'
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object QCabeceraMODIFICA_DOC: TIntegerField
      DisplayLabel = 'Listado'
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object QCabeceraZ_CONTACTO: TSmallintField
      DisplayLabel = 'Contacto'
      FieldName = 'Z_CONTACTO'
      Origin = 'Z_CONTACTO'
    end
    object QCabeceraZ_COD_BARRAS_PED: TIntegerField
      DisplayLabel = 'Cod Barras'
      FieldName = 'Z_COD_BARRAS_PED'
      Origin = 'Z_COD_BARRAS_PED'
    end
    object QCabeceraLISTO_PARA_PREPARAR: TSmallintField
      DisplayLabel = 'Valorado'
      FieldName = 'LISTO_PARA_PREPARAR'
      Origin = 'LISTO_PARA_PREPARAR'
    end
    object QCabeceraPEDIDO_VALORADO: TSmallintField
      DisplayLabel = 'Valorado'
      FieldName = 'PEDIDO_VALORADO'
      Origin = 'PEDIDO_VALORADO'
    end
    object QCabeceraEMPLEADO_RESPONSABLE: TIntegerField
      DisplayLabel = 'Empl. Responsable'
      FieldName = 'EMPLEADO_RESPONSABLE'
      Origin = 'EMPLEADO_RESPONSABLE'
    end
    object QCabeceraEMPLEADO_ATENCION: TIntegerField
      DisplayLabel = 'Empl. Atencion'
      FieldName = 'EMPLEADO_ATENCION'
      Origin = 'EMPLEADO_ATENCION'
    end
    object QCabeceraDOCUMENTO_MUESTRAS: TSmallintField
      DisplayLabel = 'Muestras'
      FieldName = 'DOCUMENTO_MUESTRAS'
      Origin = 'DOCUMENTO_MUESTRAS'
    end
    object QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField
      DisplayLabel = 'Inv. Sujeto Pasivo'
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object QCabeceraASEGURADO: TStringField
      DisplayLabel = 'Asegurado'
      FieldName = 'ASEGURADO'
      Origin = 'ASEGURADO'
      Size = 25
    end
    object QCabeceraPACIENTE: TStringField
      DisplayLabel = 'Paciente'
      FieldName = 'PACIENTE'
      Origin = 'PACIENTE'
      Size = 25
    end
    object QCabeceraAUTORIZACION: TStringField
      DisplayLabel = 'Autorizacion'
      FieldName = 'AUTORIZACION'
      Origin = 'AUTORIZACION'
    end
    object QCabeceraPOLIZA: TStringField
      DisplayLabel = 'Poliza'
      FieldName = 'POLIZA'
      Origin = 'POLIZA'
    end
    object QCabeceraFEC_REC_IH: TSQLTimeStampField
      DisplayLabel = 'Fecha Rec IH'
      FieldName = 'FEC_REC_IH'
      Origin = 'FEC_REC_IH'
    end
    object QCabeceraTOTAL_ANTICIPADO: TFloatField
      DisplayLabel = 'T. Anticipado'
      FieldName = 'TOTAL_ANTICIPADO'
      Origin = 'TOTAL_ANTICIPADO'
    end
    object QCabeceraUNIDADES: TFloatField
      DisplayLabel = 'Total Uds.'
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QCabeceraZ_OBSERVACION: TStringField
      DisplayLabel = 'Observaciones'
      FieldName = 'Z_OBSERVACION'
      Origin = 'Z_OBSERVACION'
      Size = 256
    end
    object QCabeceraCANAL_DST_PEC: TSmallintField
      DisplayLabel = 'Canal Destino'
      FieldName = 'CANAL_DST_PEC'
      Origin = 'CANAL_DST_PEC'
    end
    object QCabeceraSERIE_DST_PEC: TStringField
      DisplayLabel = 'Serie Destino'
      FieldName = 'SERIE_DST_PEC'
      Origin = 'SERIE_DST_PEC'
      Size = 10
    end
    object QCabeceraTIPO_DST_PEC: TStringField
      DisplayLabel = 'Tipo Doc. Destino'
      FieldName = 'TIPO_DST_PEC'
      Origin = 'TIPO_DST_PEC'
      Size = 3
    end
    object QCabeceraQPIDE: TStringField
      DisplayLabel = 'Quien Pide'
      FieldName = 'QPIDE'
      Origin = 'QPIDE'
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
      FieldName = 'EQUIPO_ENTREGA'
      Origin = 'EQUIPO_ENTREGA'
      Size = 40
    end
    object QCabeceraMATRICULA_RECOGIDA: TStringField
      FieldName = 'MATRICULA_RECOGIDA'
      Origin = 'MATRICULA_RECOGIDA'
      Size = 40
    end
    object QCabeceraMATRICULA_ENTREGA: TStringField
      FieldName = 'MATRICULA_ENTREGA'
      Origin = 'MATRICULA_ENTREGA'
      Size = 40
    end
    object QCabeceraFECHA_RECOGIDA_MANUAL: TSQLTimeStampField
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
    object QCabeceraUSUARIO: TSmallintField
      FieldName = 'USUARIO'
      Origin = 'USUARIO'
    end
    object QCabeceraRUTA: TIntegerField
      FieldName = 'RUTA'
      Origin = 'RUTA'
    end
    object QCabeceraRUTA_ORDEN: TIntegerField
      FieldName = 'RUTA_ORDEN'
      Origin = 'RUTA_ORDEN'
    end
    object QCabeceraMODO_IVA: TSmallintField
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
    end
    object QCabeceraID_FICHA_TECNICA: TIntegerField
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
    end
    object QCabeceraTRATADO: TSmallintField
      FieldName = 'TRATADO'
      Origin = 'TRATADO'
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
    object QCabeceraMARGEN: TFloatField
      FieldKind = fkCalculated
      FieldName = 'MARGEN'
      Calculated = True
    end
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
  object QDetalle: TFDQuery
    AfterPost = QDetalleAfterPost
    AfterDelete = QDetalleAfterDelete
    MasterSource = DSCabecera
    MasterFields = 'ID_S'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUDetalle
    SQL.Strings = (
      'SELECT * FROM VER_DETALLE_PEDIDO'
      'WHERE'
      'ID_S = :ID_S'
      'ORDER BY ORDEN')
    Left = 24
    Top = 187
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object QDetalleEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QDetalleEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QDetalleCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QDetalleSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'SERIE'
      Size = 10
    end
    object QDetalleTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Size = 3
    end
    object QDetalleRIG: TIntegerField
      FieldName = 'RIG'
      Origin = 'RIG'
    end
    object QDetalleLINEA: TIntegerField
      FieldName = 'LINEA'
      Origin = 'LINEA'
    end
    object QDetalleESTADO: TSmallintField
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
    end
    object QDetalleCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object QDetalleMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object QDetalleALMACEN: TStringField
      FieldName = 'ALMACEN'
      Origin = 'ALMACEN'
      FixedChar = True
      Size = 3
    end
    object QDetalleARTICULO: TStringField
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Size = 15
    end
    object QDetalleTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 256
    end
    object QDetalleUNIDADES: TFloatField
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QDetalleUNIDADES_SERVIDAS: TFloatField
      FieldName = 'UNIDADES_SERVIDAS'
      Origin = 'UNIDADES_SERVIDAS'
    end
    object QDetalleUNIDADES_PENDIENTES: TFloatField
      FieldName = 'UNIDADES_PENDIENTES'
      Origin = 'UNIDADES_PENDIENTES'
    end
    object QDetalleUNIDADES_RESERVADAS: TFloatField
      FieldName = 'UNIDADES_RESERVADAS'
      Origin = 'UNIDADES_RESERVADAS'
    end
    object QDetalleUNIDADES_PREPARADAS: TFloatField
      FieldName = 'UNIDADES_PREPARADAS'
      Origin = 'UNIDADES_PREPARADAS'
    end
    object QDetalleSERVIDO: TSmallintField
      FieldName = 'SERVIDO'
      Origin = 'SERVIDO'
    end
    object QDetallePRECIO: TFloatField
      FieldName = 'PRECIO'
      Origin = 'PRECIO'
    end
    object QDetallePIEZAS_X_BULTO: TSmallintField
      FieldName = 'PIEZAS_X_BULTO'
      Origin = 'PIEZAS_X_BULTO'
    end
    object QDetalleBULTOS: TSmallintField
      FieldName = 'BULTOS'
      Origin = 'BULTOS'
    end
    object QDetalleDESCUENTO: TCurrencyField
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
    end
    object QDetalleDESCUENTO_2: TCurrencyField
      FieldName = 'DESCUENTO_2'
      Origin = 'DESCUENTO_2'
    end
    object QDetalleDESCUENTO_3: TCurrencyField
      FieldName = 'DESCUENTO_3'
      Origin = 'DESCUENTO_3'
    end
    object QDetallePRECIO_U_C_DESC: TFloatField
      FieldName = 'PRECIO_U_C_DESC'
      Origin = 'PRECIO_U_C_DESC'
    end
    object QDetalleCOMISION: TCurrencyField
      FieldName = 'COMISION'
      Origin = 'COMISION'
    end
    object QDetalleP_COSTE: TFloatField
      FieldName = 'P_COSTE'
      Origin = 'P_COSTE'
    end
    object QDetalleM_MOV_STOCK: TIntegerField
      FieldName = 'M_MOV_STOCK'
      Origin = 'M_MOV_STOCK'
    end
    object QDetalleTIPO_IVA: TSmallintField
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
    end
    object QDetalleTIPO_IVA_ART: TSmallintField
      FieldName = 'TIPO_IVA_ART'
      Origin = 'TIPO_IVA_ART'
    end
    object QDetalleP_IVA: TCurrencyField
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
    end
    object QDetalleP_RECARGO: TCurrencyField
      FieldName = 'P_RECARGO'
      Origin = 'P_RECARGO'
    end
    object QDetalleBRUTO: TFloatField
      FieldName = 'BRUTO'
      Origin = 'BRUTO'
    end
    object QDetalleB_COMISION: TFloatField
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
    end
    object QDetalleI_DESCUENTO: TFloatField
      FieldName = 'I_DESCUENTO'
      Origin = 'I_DESCUENTO'
    end
    object QDetalleB_IMPONIBLE: TFloatField
      FieldName = 'B_IMPONIBLE'
      Origin = 'B_IMPONIBLE'
    end
    object QDetalleB_DTO_LINEA: TFloatField
      FieldName = 'B_DTO_LINEA'
      Origin = 'B_DTO_LINEA'
    end
    object QDetalleI_COMISION: TFloatField
      FieldName = 'I_COMISION'
      Origin = 'I_COMISION'
    end
    object QDetalleC_IVA: TFloatField
      FieldName = 'C_IVA'
      Origin = 'C_IVA'
    end
    object QDetalleC_RECARGO: TFloatField
      FieldName = 'C_RECARGO'
      Origin = 'C_RECARGO'
    end
    object QDetalleT_COSTE: TFloatField
      FieldName = 'T_COSTE'
      Origin = 'T_COSTE'
    end
    object QDetalleM_BRUTO: TFloatField
      FieldName = 'M_BRUTO'
      Origin = 'M_BRUTO'
    end
    object QDetalleLIQUIDO: TFloatField
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QDetalleENTRADA: TIntegerField
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QDetalleENTRADA_AGRUPACION: TIntegerField
      FieldName = 'ENTRADA_AGRUPACION'
      Origin = 'ENTRADA_AGRUPACION'
    end
    object QDetalleNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QDetalleUNIDADES_EXT: TFloatField
      FieldName = 'UNIDADES_EXT'
      Origin = 'UNIDADES_EXT'
    end
    object QDetalleTOTAL_UNIDADES_EXT: TFloatField
      FieldName = 'TOTAL_UNIDADES_EXT'
      Origin = 'TOTAL_UNIDADES_EXT'
    end
    object QDetalleORDEN_PRODUCCION: TIntegerField
      FieldName = 'ORDEN_PRODUCCION'
      Origin = 'ORDEN_PRODUCCION'
    end
    object QDetalleUNIDADES_SEC: TFloatField
      FieldName = 'UNIDADES_SEC'
      Origin = 'UNIDADES_SEC'
    end
    object QDetalleDIRECCION_ENTREGA: TSmallintField
      FieldName = 'DIRECCION_ENTREGA'
      Origin = 'DIRECCION_ENTREGA'
    end
    object QDetallePAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
    end
    object QDetalleID_DETALLES_S: TIntegerField
      FieldName = 'ID_DETALLES_S'
      Origin = 'ID_DETALLES_S'
    end
    object QDetalleID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
    end
    object QDetalleID_A: TIntegerField
      FieldName = 'ID_A'
      Origin = 'ID_A'
    end
    object QDetalleID_C_A: TIntegerField
      FieldName = 'ID_C_A'
      Origin = 'ID_C_A'
    end
    object QDetalleCOMISION_LINEAL: TFloatField
      FieldName = 'COMISION_LINEAL'
      Origin = 'COMISION_LINEAL'
    end
    object QDetalleI_COMISION_LINEAL: TFloatField
      FieldName = 'I_COMISION_LINEAL'
      Origin = 'I_COMISION_LINEAL'
    end
    object QDetalleFECHA_ENTREGA_PREV: TSQLTimeStampField
      FieldName = 'FECHA_ENTREGA_PREV'
      Origin = 'FECHA_ENTREGA_PREV'
    end
    object QDetalleFECHA_REC_DET: TSQLTimeStampField
      FieldName = 'FECHA_REC_DET'
      Origin = 'FECHA_REC_DET'
    end
    object QDetalleTITULO_IDIOMA: TStringField
      FieldName = 'TITULO_IDIOMA'
      Origin = 'TITULO_IDIOMA'
      Size = 256
    end
    object QDetalleMARGEN_KRI: TCurrencyField
      FieldName = 'MARGEN_KRI'
      Origin = 'MARGEN_KRI'
    end
    object QDetalleTIPO_LINEA_KRI: TIntegerField
      FieldName = 'TIPO_LINEA_KRI'
      Origin = 'TIPO_LINEA_KRI'
    end
    object QDetalleORDEN: TIntegerField
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
    end
    object QDetalleTIPO_LINEA: TStringField
      FieldName = 'TIPO_LINEA'
      Origin = 'TIPO_LINEA'
      FixedChar = True
      Size = 3
    end
    object QDetallePROC_PROMOCION: TSmallintField
      FieldName = 'PROC_PROMOCION'
      Origin = 'PROC_PROMOCION'
    end
    object QDetalleORIGEN: TIntegerField
      FieldName = 'ORIGEN'
      Origin = 'ORIGEN'
    end
    object QDetalleID_P: TIntegerField
      FieldName = 'ID_P'
      Origin = 'ID_P'
    end
    object QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField
      FieldName = 'APLICA_UNIDADES_SECUNDARIAS'
      Origin = 'APLICA_UNIDADES_SECUNDARIAS'
    end
    object QDetallePROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QDetalleNOTAS2: TMemoField
      FieldName = 'NOTAS2'
      Origin = 'NOTAS2'
      BlobType = ftMemo
    end
    object QDetalleCRC_NOTAS: TStringField
      FieldName = 'CRC_NOTAS'
      Origin = 'CRC_NOTAS'
      Size = 15
    end
    object QDetalleCRC_NOTAS2: TStringField
      FieldName = 'CRC_NOTAS2'
      Origin = 'CRC_NOTAS2'
      Size = 15
    end
    object QDetallePRO_NUM_PLANO: TStringField
      FieldName = 'PRO_NUM_PLANO'
      Origin = 'PRO_NUM_PLANO'
      Size = 35
    end
    object QDetalleNO_FABRICACION_KRI: TStringField
      FieldName = 'NO_FABRICACION_KRI'
      Origin = 'NO_FABRICACION_KRI'
      Size = 15
    end
    object QDetalleTIPO_UNIDAD_LOGISTICA: TStringField
      FieldName = 'TIPO_UNIDAD_LOGISTICA'
      Origin = 'TIPO_UNIDAD_LOGISTICA'
      Size = 5
    end
    object QDetalleTITULO_UNIDAD_LOGISTICA: TStringField
      FieldName = 'TITULO_UNIDAD_LOGISTICA'
      Origin = 'TITULO_UNIDAD_LOGISTICA'
      Size = 35
    end
    object QDetalleU_POR_U_LOGISTICA: TFloatField
      FieldName = 'U_POR_U_LOGISTICA'
      Origin = 'U_POR_U_LOGISTICA'
    end
    object QDetalleRELACIONAR_U_LOGISTICA: TSmallintField
      FieldName = 'RELACIONAR_U_LOGISTICA'
      Origin = 'RELACIONAR_U_LOGISTICA'
    end
    object QDetalleUNIDADES_LOGISTICAS: TFloatField
      FieldName = 'UNIDADES_LOGISTICAS'
      Origin = 'UNIDADES_LOGISTICAS'
    end
    object QDetalleU_LOGISTICAS_RESERVADAS: TFloatField
      FieldName = 'U_LOGISTICAS_RESERVADAS'
      Origin = 'U_LOGISTICAS_RESERVADAS'
    end
    object QDetalleLOTE_SIMPLE: TStringField
      FieldName = 'LOTE_SIMPLE'
      Origin = 'LOTE_SIMPLE'
    end
    object QDetalleID_DESPIECE: TIntegerField
      FieldName = 'ID_DESPIECE'
      Origin = 'ID_DESPIECE'
    end
    object QDetalleFECHA_CAB: TSQLTimeStampField
      FieldName = 'FECHA_CAB'
      Origin = 'FECHA_CAB'
    end
    object QDetalleFECHA_CONF_DET: TSQLTimeStampField
      FieldName = 'FECHA_CONF_DET'
      Origin = 'FECHA_CONF_DET'
    end
    object QDetalleCOSTE_ADICIONAL: TFloatField
      FieldName = 'COSTE_ADICIONAL'
      Origin = 'COSTE_ADICIONAL'
    end
    object QDetalleID_IMAGEN: TIntegerField
      FieldName = 'ID_IMAGEN'
      Origin = 'ID_IMAGEN'
    end
    object QDetallePEDIR: TSmallintField
      FieldName = 'PEDIR'
      Origin = 'PEDIR'
    end
    object QDetalleCODIGO_CLIENTE: TStringField
      FieldName = 'CODIGO_CLIENTE'
      Origin = 'CODIGO_CLIENTE'
      Size = 40
    end
    object QDetalleTITULO_CLIENTE: TStringField
      FieldName = 'TITULO_CLIENTE'
      Origin = 'TITULO_CLIENTE'
      Size = 256
    end
    object QDetalleMANIPULACION: TSmallintField
      FieldName = 'MANIPULACION'
      Origin = 'MANIPULACION'
    end
    object QDetalleALFA_1: TStringField
      FieldName = 'ALFA_1'
      Origin = 'ALFA_1'
      Size = 40
    end
    object QDetalleALFA_2: TStringField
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
    object QDetalleSU_REFERENCIA: TStringField
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object QDetalleASEGURADO: TStringField
      FieldName = 'ASEGURADO'
      Origin = 'ASEGURADO'
      Size = 25
    end
    object QDetallePACIENTE: TStringField
      FieldName = 'PACIENTE'
      Origin = 'PACIENTE'
      Size = 25
    end
    object QDetalleAUTORIZACION: TStringField
      FieldName = 'AUTORIZACION'
      Origin = 'AUTORIZACION'
    end
    object QDetallePOLIZA: TStringField
      FieldName = 'POLIZA'
      Origin = 'POLIZA'
    end
    object QDetalleFEC_REC_IH: TSQLTimeStampField
      FieldName = 'FEC_REC_IH'
      Origin = 'FEC_REC_IH'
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
    object QDetalleID_ESC: TIntegerField
      FieldName = 'ID_ESC'
      Origin = 'ID_ESC'
    end
    object QDetalleID_ESC_2: TIntegerField
      FieldName = 'ID_ESC_2'
      Origin = 'ID_ESC_2'
    end
    object QDetalleID_MEDIDA: TIntegerField
      FieldName = 'ID_MEDIDA'
      Origin = 'ID_MEDIDA'
    end
    object QDetalleID_ORDEN: TIntegerField
      FieldName = 'ID_ORDEN'
      Origin = 'ID_ORDEN'
    end
    object QDetalleAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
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
    object QDetalleDIRECCION_ALM_LOGISTICO: TIntegerField
      FieldName = 'DIRECCION_ALM_LOGISTICO'
      Origin = 'DIRECCION_ALM_LOGISTICO'
    end
    object QDetalleLISTO_PARA_PREPARAR: TSmallintField
      FieldName = 'LISTO_PARA_PREPARAR'
      Origin = 'LISTO_PARA_PREPARAR'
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
    object QDetalleBARRAS: TStringField
      FieldName = 'BARRAS'
      Origin = 'BARRAS'
      Size = 25
    end
    object QDetalleUE_UNIDADES: TSmallintField
      FieldName = 'UE_UNIDADES'
      Origin = 'UE_UNIDADES'
    end
    object QDetalleUE_MEDIDA1: TFloatField
      FieldName = 'UE_MEDIDA1'
      Origin = 'UE_MEDIDA1'
    end
    object QDetalleUE_MEDIDA2: TFloatField
      FieldName = 'UE_MEDIDA2'
      Origin = 'UE_MEDIDA2'
    end
    object QDetalleUE_MEDIDA3: TFloatField
      FieldName = 'UE_MEDIDA3'
      Origin = 'UE_MEDIDA3'
    end
    object QDetalleUE_MEDIDA4: TFloatField
      FieldName = 'UE_MEDIDA4'
      Origin = 'UE_MEDIDA4'
    end
  end
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 24
    Top = 88
  end
  object QSeries: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_SERIES')
    Left = 168
    Top = 240
  end
  object xCliente: TFDQuery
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
      'ID_CLIENTE, RUTA, RUTA_ORDEN, ENVIAR_CONFIRMACION_PEDIDO'
      'FROM VER_CLIENTES_CUENTAS'
      'WHERE'
      'EMPRESA=:EMPRESA'
      'AND EJERCICIO=:EJERCICIO'
      'AND CANAL=:CANAL'
      'AND CLIENTE=:CLIENTE'
      '')
    Left = 176
    Top = 136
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
      end
      item
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object xClienteEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object xClienteTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object xClienteCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object xClienteTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object xClienteTARIFA: TStringField
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object xClienteAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
    end
    object xClienteDESCUENTO_PP: TCurrencyField
      FieldName = 'DESCUENTO_PP'
      Origin = 'DESCUENTO_PP'
    end
    object xClienteDESCUENTO_CIAL: TCurrencyField
      FieldName = 'DESCUENTO_CIAL'
      Origin = 'DESCUENTO_CIAL'
    end
    object xClienteFORMA_PAGO: TStringField
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object xClienteTIPO_IRPF: TSmallintField
      FieldName = 'TIPO_IRPF'
      Origin = 'TIPO_IRPF'
    end
    object xClienteNO_ALB_FAC: TSmallintField
      FieldName = 'NO_ALB_FAC'
      Origin = 'NO_ALB_FAC'
    end
    object xClienteNO_VENTA_RIESGO: TSmallintField
      FieldName = 'NO_VENTA_RIESGO'
      Origin = 'NO_VENTA_RIESGO'
    end
    object xClientePOR_FINANCIACION: TCurrencyField
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object xClienteRIESGO_AUT: TFloatField
      FieldName = 'RIESGO_AUT'
      Origin = 'RIESGO_AUT'
    end
    object xClienteRIESGO_ACT: TFloatField
      FieldName = 'RIESGO_ACT'
      Origin = 'RIESGO_ACT'
    end
    object xClienteTRANSPORTISTA: TIntegerField
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object xClienteNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object xClienteTIPO_PORTES: TSmallintField
      FieldName = 'TIPO_PORTES'
      Origin = 'TIPO_PORTES'
    end
    object xClientePOR_PORTES: TFloatField
      FieldName = 'POR_PORTES'
      Origin = 'POR_PORTES'
    end
    object xClienteI_PORTES: TFloatField
      FieldName = 'I_PORTES'
      Origin = 'I_PORTES'
    end
    object xClienteRANGO: TIntegerField
      FieldName = 'RANGO'
      Origin = 'RANGO'
    end
    object xClienteINDICE: TIntegerField
      FieldName = 'INDICE'
      Origin = 'INDICE'
    end
    object xClienteIDIOMA: TStringField
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
    object xClienteMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object xClienteALBARAN_VALORADO: TSmallintField
      FieldName = 'ALBARAN_VALORADO'
      Origin = 'ALBARAN_VALORADO'
    end
    object xClienteNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object xClienteNOTAS_FACTURACION_KRI: TMemoField
      FieldName = 'NOTAS_FACTURACION_KRI'
      Origin = 'NOTAS_FACTURACION_KRI'
      BlobType = ftMemo
    end
    object xClienteZONA: TStringField
      FieldName = 'ZONA'
      Origin = 'ZONA'
      Size = 15
    end
    object xClienteTIPO_DOC_IDENT: TStringField
      FieldName = 'TIPO_DOC_IDENT'
      Origin = 'TIPO_DOC_IDENT'
      Size = 3
    end
    object xClienteNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object xClienteDIAS_ENTREGA: TIntegerField
      FieldName = 'DIAS_ENTREGA'
      Origin = 'DIAS_ENTREGA'
    end
    object xClientePEDIDO_VALORADO: TSmallintField
      FieldName = 'PEDIDO_VALORADO'
      Origin = 'PEDIDO_VALORADO'
    end
    object xClienteMODO_IVA: TSmallintField
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
    end
    object xClienteTIPO_NCF: TSmallintField
      FieldName = 'TIPO_NCF'
      Origin = 'TIPO_NCF'
    end
    object xClienteRECC: TSmallintField
      FieldName = 'RECC'
      Origin = 'RECC'
    end
    object xClienteGRUPO_CUENTAS: TIntegerField
      FieldName = 'GRUPO_CUENTAS'
      Origin = 'GRUPO_CUENTAS'
    end
    object xClienteFECHA_ENTREGA_X_STOCK: TSmallintField
      FieldName = 'FECHA_ENTREGA_X_STOCK'
      Origin = 'FECHA_ENTREGA_X_STOCK'
    end
    object xClienteSU_REFERENCIA: TStringField
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object xClienteIMPORTE_MINIMO_PORTE: TFloatField
      FieldName = 'IMPORTE_MINIMO_PORTE'
      Origin = 'IMPORTE_MINIMO_PORTE'
    end
    object xClienteID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'ID_CLIENTE'
    end
    object xClienteRUTA: TIntegerField
      FieldName = 'RUTA'
      Origin = 'RUTA'
    end
    object xClienteRUTA_ORDEN: TIntegerField
      FieldName = 'RUTA_ORDEN'
      Origin = 'RUTA_ORDEN'
    end
    object xClienteENVIAR_CONFIRMACION_PEDIDO: TSmallintField
      FieldName = 'ENVIAR_CONFIRMACION_PEDIDO'
      Origin = 'ENVIAR_CONFIRMACION_PEDIDO'
    end
  end
  object xDirecciones: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'TERCERO;DIRECCION'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VER_DIRECCIONES'
      'WHERE TERCERO=:TERCERO AND DIRECCION=:DIRECCION')
    Left = 264
    Top = 168
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DIRECCION'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object xDireccionesTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object xDireccionesDIRECCION: TSmallintField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
    end
    object xDireccionesTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 109
    end
    object xDireccionesDIR_NOMBRE_2: TStringField
      FieldName = 'DIR_NOMBRE_2'
      Origin = 'DIR_NOMBRE_2'
      Size = 40
    end
    object xDireccionesDIR_NOMBRE_3: TStringField
      FieldName = 'DIR_NOMBRE_3'
      Origin = 'DIR_NOMBRE_3'
      Size = 40
    end
    object xDireccionesLOCALIDAD: TStringField
      FieldName = 'LOCALIDAD'
      Origin = 'LOCALIDAD'
      Size = 40
    end
    object xDireccionesCOD_POSTAL: TStringField
      FieldName = 'COD_POSTAL'
      Origin = 'COD_POSTAL'
      Size = 10
    end
    object xDireccionesDIR_TRANSPORTISTA: TIntegerField
      FieldName = 'DIR_TRANSPORTISTA'
      Origin = 'DIR_TRANSPORTISTA'
    end
    object xDireccionesCLASE: TSmallintField
      FieldName = 'CLASE'
      Origin = 'CLASE'
    end
  end
  object QTarifa: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA'
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'SELECT TARIFA, TITULO FROM ART_TARIFAS_C'
      'WHERE'
      'EMPRESA=:EMPRESA AND'
      'ACTIVA=1'
      'ORDER BY TARIFA')
    Left = 264
    Top = 101
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
  end
  object QFormaPago: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA;EJERCICIO;CANAL'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT FORMA, TITULO FROM VER_FORMAS_PAGO_EMP'
      'WHERE'
      'EMPRESA=:EMPRESA AND'
      'EJERCICIO=:EJERCICIO AND'
      'CANAL=:CANAL '
      'ORDER BY FORMA')
    Left = 392
    Top = 160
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
        Value = Null
      end
      item
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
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
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_CABECERAS_PEDIDO'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,ALMACEN,MONEDA,FECHA,TERCERO,TITU' +
        'LO,'
      
        'DIRECCION,DIR_NOMBRE_2,CODIGO_POSTAL,LOCALIDAD,CLIENTE,CONTACTO,' +
        'SU_REFERENCIA,FORMA_PAGO,BANCO,'
      
        'CAMPANYA,NOTAS,ESTADO,BULTOS,LINEAS,BRUTO,I_DTO_LINEAS,S_BASES,M' +
        '_BRUTO,C_TOTAL,'
      
        'AGENTE,S_CUOTA_IVA,S_CUOTA_RE,B_DTO_LINEAS,DTO_PP,DTO_CIAL,I_DTO' +
        '_CIAL,I_DTO_PP,B_COMISION,I_COMISION,'
      
        'POR_FINANCIACION,I_FINANCIACION,ENTRADA,FECHA_ENTREGA_PREV,FECHA' +
        '_REC_CAB,SERVIDO,NOMBRE_COMERCIAL,PORTES,TARIFA,'
      
        'AGRUPACION_KRI,ID_S,IDIOMA,MARGEN_KRI,TIPO_PORTES,POR_PORTES,I_P' +
        'ORTES,I_PORTES_CANAL,CAMBIO_FIJO,VALOR_CAMB_FIJO,'
      
        'PROYECTO,NOTAS_INTERNAS_KRI,TIPO_LINEA_KRI,FECHA_CLIENTE,FECHA_C' +
        'REACION_KRI,Z_REF_CLIENTE,RANGO,INDICE,'
      
        'TRANSPORTISTA,MODIFICA_DOC,Z_CONTACTO,Z_COD_BARRAS_PED,LISTO_PAR' +
        'A_PREPARAR,PEDIDO_VALORADO,EMPLEADO_RESPONSABLE,EMPLEADO_ATENCIO' +
        'N,DOCUMENTO_MUESTRAS,INVERSION_SUJETO_PASIVO,'
      
        'ASEGURADO,PACIENTE,AUTORIZACION,POLIZA,FEC_REC_IH,Z_OBSERVACION,' +
        'CANAL_DST_PEC,SERIE_DST_PEC,'
      
        'TIPO_DST_PEC,EMPAQUETADO_EMPRESA,DIR_RECOGIDA_MANUAL,DIR_ENTREGA' +
        '_MANUAL,EQUIPO_RECOGIDA,EQUIPO_ENTREGA,MATRICULA_RECOGIDA,MATRIC' +
        'ULA_ENTREGA,FECHA_RECOGIDA_MANUAL,'
      
        'FECHA_ENTREGA_MANUAL,USUARIO_CREACION,USUARIO,RUTA,RUTA_ORDEN,MO' +
        'DO_IVA,ID_FICHA_TECNICA,TRATADO,ORIGEN_DOCUMENTO)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:ALMACEN,:MONEDA,:FECHA,:TER' +
        'CERO,:TITULO,'
      
        ':DIRECCION,:DIR_NOMBRE_2,:CODIGO_POSTAL,:LOCALIDAD,:CLIENTE,:CON' +
        'TACTO,:SU_REFERENCIA,:FORMA_PAGO,:BANCO,'
      
        ':CAMPANYA,:NOTAS,:ESTADO,:BULTOS,:LINEAS,:BRUTO,:I_DTO_LINEAS,:S' +
        '_BASES,:M_BRUTO,:C_TOTAL,'
      
        ':AGENTE,:S_CUOTA_IVA,:S_CUOTA_RE,:B_DTO_LINEAS,:DTO_PP,:DTO_CIAL' +
        ',:I_DTO_CIAL,:I_DTO_PP,:B_COMISION,:I_COMISION,'
      
        ':POR_FINANCIACION,:I_FINANCIACION,:ENTRADA,:FECHA_ENTREGA_PREV,:' +
        'FECHA_REC_CAB,:SERVIDO,:NOMBRE_COMERCIAL,:PORTES,:TARIFA,'
      
        ':AGRUPACION_KRI,:ID_S,:IDIOMA,:MARGEN_KRI,:TIPO_PORTES,:POR_PORT' +
        'ES,:I_PORTES,:I_PORTES_CANAL,:CAMBIO_FIJO,:VALOR_CAMB_FIJO,'
      
        ':PROYECTO,:NOTAS_INTERNAS_KRI,:TIPO_LINEA_KRI,:FECHA_CLIENTE,:FE' +
        'CHA_CREACION_KRI,:Z_REF_CLIENTE,:RANGO,:INDICE,'
      
        ':TRANSPORTISTA,:MODIFICA_DOC,:Z_CONTACTO,:Z_COD_BARRAS_PED,:LIST' +
        'O_PARA_PREPARAR,:PEDIDO_VALORADO,:EMPLEADO_RESPONSABLE,:EMPLEADO' +
        '_ATENCION,:DOCUMENTO_MUESTRAS,:INVERSION_SUJETO_PASIVO,'
      
        ':ASEGURADO,:PACIENTE,:AUTORIZACION,:POLIZA,:FEC_REC_IH,:Z_OBSERV' +
        'ACION,:CANAL_DST_PEC,:SERIE_DST_PEC,'
      
        ':TIPO_DST_PEC,:EMPAQUETADO_EMPRESA,:DIR_RECOGIDA_MANUAL,:DIR_ENT' +
        'REGA_MANUAL,:EQUIPO_RECOGIDA,:EQUIPO_ENTREGA,:MATRICULA_RECOGIDA' +
        ',:MATRICULA_ENTREGA,:FECHA_RECOGIDA_MANUAL,'
      
        ':FECHA_ENTREGA_MANUAL,:USUARIO_CREACION,:USUARIO,:RUTA,:RUTA_ORD' +
        'EN,:MODO_IVA,:ID_FICHA_TECNICA,:TRATADO,:ORIGEN_DOCUMENTO)')
    ModifySQL.Strings = (
      'UPDATE VER_CABECERAS_PEDIDO'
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
      '  ,DIR_NOMBRE_2=:DIR_NOMBRE_2 '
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
      '  ,FECHA_ENTREGA_PREV=:FECHA_ENTREGA_PREV '
      '  ,FECHA_REC_CAB=:FECHA_REC_CAB '
      '  ,SERVIDO=:SERVIDO '
      '  ,NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,PORTES=:PORTES '
      '  ,TARIFA=:TARIFA '
      '  ,AGRUPACION_KRI=:AGRUPACION_KRI '
      '  ,IDIOMA=:IDIOMA '
      '  ,MARGEN_KRI=:MARGEN_KRI '
      '  ,TIPO_PORTES=:TIPO_PORTES '
      '  ,POR_PORTES=:POR_PORTES '
      '  ,I_PORTES=:I_PORTES '
      '  ,I_PORTES_CANAL=:I_PORTES_CANAL '
      '  ,CAMBIO_FIJO=:CAMBIO_FIJO '
      '  ,VALOR_CAMB_FIJO=:VALOR_CAMB_FIJO '
      '  ,PROYECTO=:PROYECTO '
      '  ,NOTAS_INTERNAS_KRI=:NOTAS_INTERNAS_KRI '
      '  ,TIPO_LINEA_KRI=:TIPO_LINEA_KRI '
      '  ,FECHA_CLIENTE=:FECHA_CLIENTE '
      '  ,FECHA_CREACION_KRI=:FECHA_CREACION_KRI '
      '  ,Z_REF_CLIENTE=:Z_REF_CLIENTE '
      '  ,RANGO=:RANGO '
      '  ,INDICE=:INDICE '
      '  ,TRANSPORTISTA=:TRANSPORTISTA '
      '  ,MODIFICA_DOC=:MODIFICA_DOC '
      '  ,Z_CONTACTO=:Z_CONTACTO '
      '  ,Z_COD_BARRAS_PED=:Z_COD_BARRAS_PED '
      '  ,LISTO_PARA_PREPARAR=:LISTO_PARA_PREPARAR '
      '  ,PEDIDO_VALORADO=:PEDIDO_VALORADO '
      '  ,EMPLEADO_RESPONSABLE=:EMPLEADO_RESPONSABLE '
      '  ,EMPLEADO_ATENCION=:EMPLEADO_ATENCION '
      '  ,DOCUMENTO_MUESTRAS=:DOCUMENTO_MUESTRAS '
      '  ,INVERSION_SUJETO_PASIVO=:INVERSION_SUJETO_PASIVO '
      '  ,ASEGURADO=:ASEGURADO '
      '  ,PACIENTE=:PACIENTE '
      '  ,AUTORIZACION=:AUTORIZACION '
      '  ,POLIZA=:POLIZA '
      '  ,FEC_REC_IH=:FEC_REC_IH '
      '  ,Z_OBSERVACION=:Z_OBSERVACION '
      '  ,CANAL_DST_PEC=:CANAL_DST_PEC '
      '  ,SERIE_DST_PEC=:SERIE_DST_PEC '
      '  ,TIPO_DST_PEC=:TIPO_DST_PEC '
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
      '  ,USUARIO=:USUARIO '
      '  ,RUTA=:RUTA '
      '  ,RUTA_ORDEN=:RUTA_ORDEN '
      '  ,MODO_IVA=:MODO_IVA '
      '  ,ID_FICHA_TECNICA=:ID_FICHA_TECNICA '
      '  ,TRATADO=:TRATADO '
      '  ,ORIGEN_DOCUMENTO=:ORIGEN_DOCUMENTO '
      'WHERE'
      '  ID_S=:ID_S ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_CABECERAS_PEDIDO'
      'WHERE'
      '  ID_S=:old_ID_S ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_CABECERAS_PEDIDO'
      'WHERE'
      '  ID_S=:ID_S ')
    Left = 96
    Top = 56
  end
  object FDUDetalle: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_DETALLE_PEDIDO'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,LINEA,ESTADO,CLIENTE,MONEDA,ALMAC' +
        'EN,'
      
        'ARTICULO,TITULO,UNIDADES,UNIDADES_SERVIDAS,UNIDADES_PENDIENTES,U' +
        'NIDADES_RESERVADAS,UNIDADES_PREPARADAS,SERVIDO,PRECIO,PIEZAS_X_B' +
        'ULTO,'
      
        'BULTOS,DESCUENTO,DESCUENTO_2,DESCUENTO_3,COMISION,P_COSTE,M_MOV_' +
        'STOCK,TIPO_IVA,TIPO_IVA_ART,P_IVA,'
      
        'P_RECARGO,BRUTO,B_COMISION,I_DESCUENTO,B_IMPONIBLE,I_COMISION,EN' +
        'TRADA,ENTRADA_AGRUPACION,NOTAS,UNIDADES_EXT,ORDEN_PRODUCCION,UNI' +
        'DADES_SEC,DIRECCION_ENTREGA,'
      
        'PAIS,ID_DETALLES_S,ID_S,ID_A,ID_C_A,COMISION_LINEAL,I_COMISION_L' +
        'INEAL,FECHA_ENTREGA_PREV,FECHA_REC_DET,TITULO_IDIOMA,'
      
        'MARGEN_KRI,TIPO_LINEA_KRI,ORDEN,TIPO_LINEA,PROC_PROMOCION,ORIGEN' +
        ',ID_P,APLICA_UNIDADES_SECUNDARIAS,PROYECTO,NOTAS2,'
      
        'CRC_NOTAS,CRC_NOTAS2,PRO_NUM_PLANO,NO_FABRICACION_KRI,TIPO_UNIDA' +
        'D_LOGISTICA,TITULO_UNIDAD_LOGISTICA,U_POR_U_LOGISTICA,RELACIONAR' +
        '_U_LOGISTICA,UNIDADES_LOGISTICAS,U_LOGISTICAS_RESERVADAS,'
      
        'LOTE_SIMPLE,ID_DESPIECE,FECHA_CAB,FECHA_CONF_DET,COSTE_ADICIONAL' +
        ',ID_IMAGEN,PEDIR,MANIPULACION,'
      
        'ALFA_1,ALFA_2,ALFA_3,ALFA_4,ALFA_5,ALFA_6,ALFA_7,ALFA_8,SU_REFER' +
        'ENCIA,ASEGURADO,'
      
        'PACIENTE,AUTORIZACION,POLIZA,FEC_REC_IH,INVERSION_SUJETO_PASIVO,' +
        'DECIMALES_UNIDADES,SIGNO_UNIDADES,TIPO_IMPUESTO_ADICIONAL,P_IMPU' +
        'ESTO_ADICIONAL,ID_ESC,'
      
        'ID_ESC_2,ID_MEDIDA,ID_ORDEN,AGENTE,PESO,PESO_TOTAL,PESO_REAL,DIR' +
        'ECCION_ALM_LOGISTICO,LISTO_PARA_PREPARAR,ECOTASA,'
      
        'REQUIERE_LOTE_SIMPLE,CONTROL_STOCK,UE_UNIDADES,UE_MEDIDA1,UE_MED' +
        'IDA2,UE_MEDIDA3,UE_MEDIDA4)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:LINEA,:ESTADO,:CLIENTE,:MON' +
        'EDA,:ALMACEN,'
      
        ':ARTICULO,:TITULO,:UNIDADES,:UNIDADES_SERVIDAS,:UNIDADES_PENDIEN' +
        'TES,:UNIDADES_RESERVADAS,:UNIDADES_PREPARADAS,:SERVIDO,:PRECIO,:' +
        'PIEZAS_X_BULTO,'
      
        ':BULTOS,:DESCUENTO,:DESCUENTO_2,:DESCUENTO_3,:COMISION,:P_COSTE,' +
        ':M_MOV_STOCK,:TIPO_IVA,:TIPO_IVA_ART,:P_IVA,'
      
        ':P_RECARGO,:BRUTO,:B_COMISION,:I_DESCUENTO,:B_IMPONIBLE,:I_COMIS' +
        'ION,:ENTRADA,:ENTRADA_AGRUPACION,:NOTAS,:UNIDADES_EXT,:ORDEN_PRO' +
        'DUCCION,:UNIDADES_SEC,:DIRECCION_ENTREGA,'
      
        ':PAIS,:ID_DETALLES_S,:ID_S,:ID_A,:ID_C_A,:COMISION_LINEAL,:I_COM' +
        'ISION_LINEAL,:FECHA_ENTREGA_PREV,:FECHA_REC_DET,:TITULO_IDIOMA,'
      
        ':MARGEN_KRI,:TIPO_LINEA_KRI,:ORDEN,:TIPO_LINEA,:PROC_PROMOCION,:' +
        'ORIGEN,:ID_P,:APLICA_UNIDADES_SECUNDARIAS,:PROYECTO,:NOTAS2,'
      
        ':CRC_NOTAS,:CRC_NOTAS2,:PRO_NUM_PLANO,:NO_FABRICACION_KRI,:TIPO_' +
        'UNIDAD_LOGISTICA,:TITULO_UNIDAD_LOGISTICA,:U_POR_U_LOGISTICA,:RE' +
        'LACIONAR_U_LOGISTICA,:UNIDADES_LOGISTICAS,:U_LOGISTICAS_RESERVAD' +
        'AS,'
      
        ':LOTE_SIMPLE,:ID_DESPIECE,:FECHA_CAB,:FECHA_CONF_DET,:COSTE_ADIC' +
        'IONAL,:ID_IMAGEN,:PEDIR,:MANIPULACION,'
      
        ':ALFA_1,:ALFA_2,:ALFA_3,:ALFA_4,:ALFA_5,:ALFA_6,:ALFA_7,:ALFA_8,' +
        ':SU_REFERENCIA,:ASEGURADO,'
      
        ':PACIENTE,:AUTORIZACION,:POLIZA,:FEC_REC_IH,:INVERSION_SUJETO_PA' +
        'SIVO,:DECIMALES_UNIDADES,:SIGNO_UNIDADES,:TIPO_IMPUESTO_ADICIONA' +
        'L,:P_IMPUESTO_ADICIONAL,:ID_ESC,'
      
        ':ID_ESC_2,:ID_MEDIDA,:ID_ORDEN,:AGENTE,:PESO,:PESO_TOTAL,:PESO_R' +
        'EAL,:DIRECCION_ALM_LOGISTICO,:LISTO_PARA_PREPARAR,:ECOTASA,'
      
        ':REQUIERE_LOTE_SIMPLE,:CONTROL_STOCK,:UE_UNIDADES,:UE_MEDIDA1,:U' +
        'E_MEDIDA2,:UE_MEDIDA3,:UE_MEDIDA4)')
    ModifySQL.Strings = (
      'UPDATE VER_DETALLE_PEDIDO'
      'SET'
      '  EMPRESA=:EMPRESA '
      '  ,EJERCICIO=:EJERCICIO '
      '  ,CANAL=:CANAL '
      '  ,SERIE=:SERIE '
      '  ,TIPO=:TIPO '
      '  ,RIG=:RIG '
      '  ,LINEA=:LINEA '
      '  ,ESTADO=:ESTADO '
      '  ,CLIENTE=:CLIENTE '
      '  ,MONEDA=:MONEDA '
      '  ,ALMACEN=:ALMACEN '
      '  ,ARTICULO=:ARTICULO '
      '  ,TITULO=:TITULO '
      '  ,UNIDADES=:UNIDADES '
      '  ,UNIDADES_SERVIDAS=:UNIDADES_SERVIDAS '
      '  ,UNIDADES_PENDIENTES=:UNIDADES_PENDIENTES '
      '  ,UNIDADES_RESERVADAS=:UNIDADES_RESERVADAS '
      '  ,UNIDADES_PREPARADAS=:UNIDADES_PREPARADAS '
      '  ,SERVIDO=:SERVIDO '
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
      '  ,TIPO_IVA_ART=:TIPO_IVA_ART '
      '  ,P_IVA=:P_IVA '
      '  ,P_RECARGO=:P_RECARGO '
      '  ,BRUTO=:BRUTO '
      '  ,B_COMISION=:B_COMISION '
      '  ,I_DESCUENTO=:I_DESCUENTO '
      '  ,B_IMPONIBLE=:B_IMPONIBLE '
      '  ,I_COMISION=:I_COMISION '
      '  ,ENTRADA=:ENTRADA '
      '  ,ENTRADA_AGRUPACION=:ENTRADA_AGRUPACION '
      '  ,NOTAS=:NOTAS '
      '  ,UNIDADES_EXT=:UNIDADES_EXT '
      '  ,ORDEN_PRODUCCION=:ORDEN_PRODUCCION '
      '  ,UNIDADES_SEC=:UNIDADES_SEC '
      '  ,DIRECCION_ENTREGA=:DIRECCION_ENTREGA '
      '  ,PAIS=:PAIS '
      '  ,ID_S=:ID_S '
      '  ,ID_A=:ID_A '
      '  ,ID_C_A=:ID_C_A '
      '  ,COMISION_LINEAL=:COMISION_LINEAL '
      '  ,I_COMISION_LINEAL=:I_COMISION_LINEAL '
      '  ,FECHA_ENTREGA_PREV=:FECHA_ENTREGA_PREV '
      '  ,FECHA_REC_DET=:FECHA_REC_DET '
      '  ,TITULO_IDIOMA=:TITULO_IDIOMA '
      '  ,MARGEN_KRI=:MARGEN_KRI '
      '  ,TIPO_LINEA_KRI=:TIPO_LINEA_KRI '
      '  ,ORDEN=:ORDEN '
      '  ,TIPO_LINEA=:TIPO_LINEA '
      '  ,PROC_PROMOCION=:PROC_PROMOCION '
      '  ,ORIGEN=:ORIGEN '
      '  ,ID_P=:ID_P '
      '  ,APLICA_UNIDADES_SECUNDARIAS=:APLICA_UNIDADES_SECUNDARIAS '
      '  ,PROYECTO=:PROYECTO '
      '  ,NOTAS2=:NOTAS2 '
      '  ,CRC_NOTAS=:CRC_NOTAS '
      '  ,CRC_NOTAS2=:CRC_NOTAS2 '
      '  ,PRO_NUM_PLANO=:PRO_NUM_PLANO '
      '  ,NO_FABRICACION_KRI=:NO_FABRICACION_KRI '
      '  ,TIPO_UNIDAD_LOGISTICA=:TIPO_UNIDAD_LOGISTICA '
      '  ,TITULO_UNIDAD_LOGISTICA=:TITULO_UNIDAD_LOGISTICA '
      '  ,U_POR_U_LOGISTICA=:U_POR_U_LOGISTICA '
      '  ,RELACIONAR_U_LOGISTICA=:RELACIONAR_U_LOGISTICA '
      '  ,UNIDADES_LOGISTICAS=:UNIDADES_LOGISTICAS '
      '  ,U_LOGISTICAS_RESERVADAS=:U_LOGISTICAS_RESERVADAS '
      '  ,LOTE_SIMPLE=:LOTE_SIMPLE '
      '  ,ID_DESPIECE=:ID_DESPIECE '
      '  ,FECHA_CAB=:FECHA_CAB '
      '  ,FECHA_CONF_DET=:FECHA_CONF_DET '
      '  ,COSTE_ADICIONAL=:COSTE_ADICIONAL '
      '  ,ID_IMAGEN=:ID_IMAGEN '
      '  ,PEDIR=:PEDIR '
      '  ,MANIPULACION=:MANIPULACION '
      '  ,ALFA_1=:ALFA_1 '
      '  ,ALFA_2=:ALFA_2 '
      '  ,ALFA_3=:ALFA_3 '
      '  ,ALFA_4=:ALFA_4 '
      '  ,ALFA_5=:ALFA_5 '
      '  ,ALFA_6=:ALFA_6 '
      '  ,ALFA_7=:ALFA_7 '
      '  ,ALFA_8=:ALFA_8 '
      '  ,SU_REFERENCIA=:SU_REFERENCIA '
      '  ,ASEGURADO=:ASEGURADO '
      '  ,PACIENTE=:PACIENTE '
      '  ,AUTORIZACION=:AUTORIZACION '
      '  ,POLIZA=:POLIZA '
      '  ,FEC_REC_IH=:FEC_REC_IH '
      '  ,INVERSION_SUJETO_PASIVO=:INVERSION_SUJETO_PASIVO '
      '  ,DECIMALES_UNIDADES=:DECIMALES_UNIDADES '
      '  ,SIGNO_UNIDADES=:SIGNO_UNIDADES '
      '  ,TIPO_IMPUESTO_ADICIONAL=:TIPO_IMPUESTO_ADICIONAL '
      '  ,P_IMPUESTO_ADICIONAL=:P_IMPUESTO_ADICIONAL '
      '  ,ID_ESC=:ID_ESC '
      '  ,ID_ESC_2=:ID_ESC_2 '
      '  ,ID_MEDIDA=:ID_MEDIDA '
      '  ,ID_ORDEN=:ID_ORDEN '
      '  ,AGENTE=:AGENTE '
      '  ,PESO=:PESO '
      '  ,PESO_TOTAL=:PESO_TOTAL '
      '  ,PESO_REAL=:PESO_REAL '
      '  ,DIRECCION_ALM_LOGISTICO=:DIRECCION_ALM_LOGISTICO '
      '  ,LISTO_PARA_PREPARAR=:LISTO_PARA_PREPARAR '
      '  ,ECOTASA=:ECOTASA '
      '  ,REQUIERE_LOTE_SIMPLE=:REQUIERE_LOTE_SIMPLE '
      '  ,CONTROL_STOCK=:CONTROL_STOCK '
      '  ,UE_UNIDADES=:UE_UNIDADES '
      '  ,UE_MEDIDA1=:UE_MEDIDA1 '
      '  ,UE_MEDIDA2=:UE_MEDIDA2 '
      '  ,UE_MEDIDA3=:UE_MEDIDA3 '
      '  ,UE_MEDIDA4=:UE_MEDIDA4 '
      'WHERE'
      '  ID_DETALLES_S=:ID_DETALLES_S ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_DETALLE_PEDIDO'
      'WHERE'
      '  ID_DETALLES_S=:old_ID_DETALLES_S ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_DETALLE_PEDIDO'
      'WHERE'
      '  ID_DETALLES_S=:ID_DETALLES_S ')
    Left = 88
    Top = 184
  end
  object SPDireccionEnvio: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'G_DAME_DIRECCION_ENVIO_CLI'
    Left = 272
    Top = 256
    ParamData = <
      item
        Position = 1
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'DIRECCION'
        DataType = ftSmallint
        ParamType = ptOutput
      end>
  end
end
