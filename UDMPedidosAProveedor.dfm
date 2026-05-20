object DMPedidosAProveedor: TDMPedidosAProveedor
  OnCreate = DataModuleCreate
  Height = 525
  Width = 595
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    AfterInsert = QCabeceraAfterInsert
    BeforeEdit = QCabeceraBeforeEdit
    BeforePost = QCabeceraBeforePost
    AfterPost = QCabeceraAfterPost
    AfterScroll = QCabeceraAfterScroll
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_CABECERAS_PEDIDO_PROV'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'CANAL = :CANAL AND'
      'SERIE = :SERIE AND'
      'TIPO = '#39'PEP'#39' AND '
      
        '(EJERCICIO = :EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTADO' +
        ' = 0 OR ESTADO=3))) '
      'ORDER BY EJERCICIO,RIG')
    Left = 56
    Top = 8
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
      DisplayLabel = 'Pedido'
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
      DisplayLabel = 'Mon.'
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object QCabeceraFECHA: TSQLTimeStampField
      DisplayLabel = 'Fecha'
      FieldName = 'FECHA'
      Origin = 'FECHA'
    end
    object QCabeceraPROVEEDOR: TIntegerField
      DisplayLabel = 'Proveedor'
      FieldName = 'PROVEEDOR'
      Origin = 'PROVEEDOR'
      OnChange = QCabeceraPROVEEDORChange
    end
    object QCabeceraTERCERO: TIntegerField
      DisplayLabel = 'Tercero'
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QCabeceraDIRECCION: TSmallintField
      DisplayLabel = 'Direccion'
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
    end
    object QCabeceraTITULO: TStringField
      DisplayLabel = 'Titulo'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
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
      DisplayLabel = 'Lineas'
      FieldName = 'LINEAS'
      Origin = 'LINEAS'
    end
    object QCabeceraBRUTO: TFloatField
      DisplayLabel = 'Bruto'
      FieldName = 'BRUTO'
      Origin = 'BRUTO'
    end
    object QCabeceraI_DTO_LINEAS: TFloatField
      DisplayLabel = 'Imp. Dto. Lin.'
      FieldName = 'I_DTO_LINEAS'
      Origin = 'I_DTO_LINEAS'
    end
    object QCabeceraS_BASES: TFloatField
      DisplayLabel = 'S. Bases'
      FieldName = 'S_BASES'
      Origin = 'S_BASES'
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
      DisplayLabel = 'Base Dto. Lin.'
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
      DisplayLabel = 'Imp. Dto. PP'
      FieldName = 'I_DTO_PP'
      Origin = 'I_DTO_PP'
    end
    object QCabeceraLIQUIDO: TFloatField
      DisplayLabel = 'Liquido'
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QCabeceraENTRADA: TIntegerField
      DisplayLabel = 'Entrada'
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QCabeceraNOMBRE_COMERCIAL: TStringField
      DisplayLabel = 'Nombre Comercial'
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QCabeceraPOR_FINANCIACION: TCurrencyField
      DisplayLabel = '% Finan.'
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object QCabeceraI_FINANCIACION: TFloatField
      DisplayLabel = 'Imp. Finan.'
      FieldName = 'I_FINANCIACION'
      Origin = 'I_FINANCIACION'
    end
    object QCabeceraFORMA_DE_PAGO: TStringField
      DisplayLabel = 'F. P.'
      FieldName = 'FORMA_DE_PAGO'
      Origin = 'FORMA_DE_PAGO'
      Size = 3
    end
    object QCabeceraSU_REFERENCIA: TStringField
      DisplayLabel = 'Su Ref.'
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object QCabeceraFECHA_ENTREGA: TSQLTimeStampField
      DisplayLabel = 'Fec. Entrega'
      FieldName = 'FECHA_ENTREGA'
      Origin = 'FECHA_ENTREGA'
    end
    object QCabeceraID_E: TIntegerField
      DisplayLabel = 'ID E'
      FieldName = 'ID_E'
      Origin = 'ID_E'
    end
    object QCabeceraFECHA_PRE_CAB: TSQLTimeStampField
      DisplayLabel = 'Fec. Prev. Ent.'
      FieldName = 'FECHA_PRE_CAB'
      Origin = 'FECHA_PRE_CAB'
    end
    object QCabeceraFECHA_REC_CAB: TSQLTimeStampField
      DisplayLabel = 'Fec. Rec. Cab.'
      FieldName = 'FECHA_REC_CAB'
      Origin = 'FECHA_REC_CAB'
    end
    object QCabeceraTRANSPORTISTA: TIntegerField
      DisplayLabel = 'Transp.'
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object QCabeceraFECHA_CONFIRMADA_KRI: TSQLTimeStampField
      DisplayLabel = 'Fec. Confirm.'
      FieldName = 'FECHA_CONFIRMADA_KRI'
      Origin = 'FECHA_CONFIRMADA_KRI'
    end
    object QCabeceraPLAZO_INICIAL_KRI: TSQLTimeStampField
      DisplayLabel = 'Plazo Inicial'
      FieldName = 'PLAZO_INICIAL_KRI'
      Origin = 'PLAZO_INICIAL_KRI'
    end
    object QCabeceraPLAZO_CONFIRM_KRI: TSQLTimeStampField
      DisplayLabel = 'Plazo Confirm.'
      FieldName = 'PLAZO_CONFIRM_KRI'
      Origin = 'PLAZO_CONFIRM_KRI'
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
      DisplayLabel = 'Imp. Portes. Can.'
      FieldName = 'I_PORTES_CANAL'
      Origin = 'I_PORTES_CANAL'
    end
    object QCabeceraCAMBIO_FIJO: TSmallintField
      DisplayLabel = 'Cambio Fijo'
      FieldName = 'CAMBIO_FIJO'
      Origin = 'CAMBIO_FIJO'
    end
    object QCabeceraVALOR_CAMB_FIJO: TFloatField
      DisplayLabel = 'Valor. Camb. Fijo'
      FieldName = 'VALOR_CAMB_FIJO'
      Origin = 'VALOR_CAMB_FIJO'
    end
    object QCabeceraVALOR_CAMB_FIJO_INV: TFloatField
      DisplayLabel = 'Valor. Camb. Fijo Inv.'
      FieldName = 'VALOR_CAMB_FIJO_INV'
      Origin = 'VALOR_CAMB_FIJO_INV'
    end
    object QCabeceraPROYECTO: TIntegerField
      DisplayLabel = 'Proy.'
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QCabeceraNO_AGREGAR_LINEAS_KRI: TSmallintField
      DisplayLabel = 'Enviado'
      FieldName = 'NO_AGREGAR_LINEAS_KRI'
      Origin = 'NO_AGREGAR_LINEAS_KRI'
    end
    object QCabeceraPERMITIR_SUPERAR_IMPORTE_KRI: TSmallintField
      DisplayLabel = 'Perm. Sup. Importe'
      FieldName = 'PERMITIR_SUPERAR_IMPORTE_KRI'
      Origin = 'PERMITIR_SUPERAR_IMPORTE_KRI'
    end
    object QCabeceraID_ORDEN: TIntegerField
      DisplayLabel = 'ID Orden'
      FieldName = 'ID_ORDEN'
      Origin = 'ID_ORDEN'
    end
    object QCabeceraLINEA_FASE: TSmallintField
      DisplayLabel = 'Linea Fase'
      FieldName = 'LINEA_FASE'
      Origin = 'LINEA_FASE'
    end
    object QCabeceraRIG_ORDEN: TIntegerField
      DisplayLabel = 'RIG Orden'
      FieldName = 'RIG_ORDEN'
      Origin = 'RIG_ORDEN'
    end
    object QCabeceraMODIFICA_DOC: TIntegerField
      DisplayLabel = 'Listado'
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object QCabeceraPEDIDO_VALORADO: TSmallintField
      DisplayLabel = 'Valorado'
      FieldName = 'PEDIDO_VALORADO'
      Origin = 'PEDIDO_VALORADO'
    end
    object QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField
      DisplayLabel = 'Inv. Sujeto Pasivo'
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object QCabeceraIMPORTE_MINIMO_PORTE: TFloatField
      DisplayLabel = 'Imp. Minimo Portes'
      FieldName = 'IMPORTE_MINIMO_PORTE'
      Origin = 'IMPORTE_MINIMO_PORTE'
    end
    object QCabeceraIMPORTE_ICE_TOTAL: TFloatField
      FieldName = 'IMPORTE_ICE_TOTAL'
      Origin = 'IMPORTE_ICE_TOTAL'
    end
    object QCabeceraS_CUOTA_IMPUESTO_ADICIONAL: TFloatField
      FieldName = 'S_CUOTA_IMPUESTO_ADICIONAL'
      Origin = 'S_CUOTA_IMPUESTO_ADICIONAL'
    end
    object QCabeceraS_CUOTA_IMP_ADICIONAL_CANAL: TFloatField
      FieldName = 'S_CUOTA_IMP_ADICIONAL_CANAL'
      Origin = 'S_CUOTA_IMP_ADICIONAL_CANAL'
    end
    object QCabeceraEMPAQUETADO_EMPRESA: TSmallintField
      FieldName = 'EMPAQUETADO_EMPRESA'
      Origin = 'EMPAQUETADO_EMPRESA'
    end
    object QCabeceraDIR_RECOGIDA_MANUAL: TMemoField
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
    object QCabeceraIDIOMA: TStringField
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
    object QCabeceraACEPTA_ENTREGA_PARCIAL: TSmallintField
      FieldName = 'ACEPTA_ENTREGA_PARCIAL'
      Origin = 'ACEPTA_ENTREGA_PARCIAL'
    end
    object QCabeceraUSUARIO_CREACION: TSmallintField
      FieldName = 'USUARIO_CREACION'
      Origin = 'USUARIO_CREACION'
    end
    object QCabeceraPEDIDO_RECIBIDO: TSmallintField
      FieldName = 'PEDIDO_RECIBIDO'
      Origin = 'PEDIDO_RECIBIDO'
    end
    object QCabeceraOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Origin = 'OBSERVACIONES'
      Size = 256
    end
    object QCabeceraTITULO_ESTADO: TStringField
      FieldKind = fkCalculated
      FieldName = 'TITULO_ESTADO'
      Calculated = True
    end
    object QCabeceraDESC_FASE: TStringField
      FieldKind = fkCalculated
      FieldName = 'DESC_FASE'
      Calculated = True
    end
    object QCabeceraTituloAlmacen: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloAlmacen'
      Calculated = True
    end
    object QCabeceraTituloPorte: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloPorte'
      Calculated = True
    end
    object QCabeceraTituloProyecto: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloProyecto'
      Calculated = True
    end
    object QCabeceraTituloMoneda: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloMoneda'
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
  end
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 56
    Top = 88
  end
  object QDetalle: TFDQuery
    AfterOpen = QDetalleAfterOpen
    BeforeEdit = QDetalleBeforeEdit
    BeforePost = QDetalleBeforePost
    AfterPost = QDetalleAfterPost
    AfterDelete = QDetalleAfterDelete
    AfterScroll = QDetalleAfterScroll
    OnCalcFields = QDetalleCalcFields
    OnNewRecord = QDetalleNewRecord
    IndexFieldNames = 'ID_E'
    MasterSource = DSCabecera
    MasterFields = 'ID_E'
    DetailFields = 'ID_E'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM VER_DETALLE_PEDIDO_PROV'
      'WHERE'
      'ID_E = :ID_E'
      'ORDER BY ORDEN'
      '')
    Left = 32
    Top = 224
    ParamData = <
      item
        Name = 'ID_E'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
      DisplayLabel = 'Linea'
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
      DisplayLabel = 'Articulo'
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Size = 15
    end
    object QDetalleTITULO: TStringField
      DisplayLabel = 'Titulo'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 256
    end
    object QDetalleUNIDADES: TFloatField
      DisplayLabel = 'Uds.'
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QDetalleUNIDADES_ORIGINALES: TFloatField
      DisplayLabel = 'Uds. Orig.'
      FieldName = 'UNIDADES_ORIGINALES'
      Origin = 'UNIDADES_ORIGINALES'
    end
    object QDetalleUNIDADES_SERVIDAS: TFloatField
      DisplayLabel = 'Uds. Serv.'
      FieldName = 'UNIDADES_SERVIDAS'
      Origin = 'UNIDADES_SERVIDAS'
    end
    object QDetalleUNIDADES_POR_SERVIR: TFloatField
      DisplayLabel = 'Pdte. Recibir'
      FieldName = 'UNIDADES_POR_SERVIR'
      Origin = 'UNIDADES_POR_SERVIR'
    end
    object QDetalleLINEA_SERVIDA: TSmallintField
      DisplayLabel = 'Servido'
      FieldName = 'LINEA_SERVIDA'
      Origin = 'LINEA_SERVIDA'
    end
    object QDetallePRECIO: TFloatField
      DisplayLabel = 'Precio'
      FieldName = 'PRECIO'
      Origin = 'PRECIO'
    end
    object QDetalleDESCUENTO: TCurrencyField
      DisplayLabel = 'Desc.'
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
    end
    object QDetalleDESCUENTO_2: TCurrencyField
      DisplayLabel = 'Dto. 2'
      FieldName = 'DESCUENTO_2'
      Origin = 'DESCUENTO_2'
    end
    object QDetalleDESCUENTO_3: TCurrencyField
      DisplayLabel = 'Dto. 3'
      FieldName = 'DESCUENTO_3'
      Origin = 'DESCUENTO_3'
    end
    object QDetalleP_COSTE: TFloatField
      DisplayLabel = 'P. Coste'
      FieldName = 'P_COSTE'
      Origin = 'P_COSTE'
    end
    object QDetalleM_MOV_STOCK: TIntegerField
      DisplayLabel = 'N. Mov.'
      FieldName = 'M_MOV_STOCK'
      Origin = 'M_MOV_STOCK'
    end
    object QDetallePAIS: TStringField
      DisplayLabel = 'Pais'
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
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
    object QDetalleI_DESCUENTO: TFloatField
      DisplayLabel = 'Imp. Desc.'
      FieldName = 'I_DESCUENTO'
      Origin = 'I_DESCUENTO'
    end
    object QDetalleB_IMPONIBLE: TFloatField
      DisplayLabel = 'B. Imponible'
      FieldName = 'B_IMPONIBLE'
      Origin = 'B_IMPONIBLE'
    end
    object QDetalleB_DTO_LINEA: TFloatField
      DisplayLabel = 'B. Dto. Linea'
      FieldName = 'B_DTO_LINEA'
      Origin = 'B_DTO_LINEA'
    end
    object QDetalleC_IVA: TFloatField
      DisplayLabel = 'C. IVA'
      FieldName = 'C_IVA'
      Origin = 'C_IVA'
    end
    object QDetalleC_RECARGO: TFloatField
      DisplayLabel = 'C. Rec.'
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
      DisplayLabel = 'Liquido'
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QDetalleENTRADA: TIntegerField
      DisplayLabel = 'Entrada'
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QDetalleUNIDADES_EXT: TFloatField
      DisplayLabel = 'Uds. Ext.'
      FieldName = 'UNIDADES_EXT'
      Origin = 'UNIDADES_EXT'
    end
    object QDetalleNOTAS: TMemoField
      DisplayLabel = 'Notas'
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QDetallePROVEEDOR: TIntegerField
      DisplayLabel = 'Tipo UL'
      FieldName = 'PROVEEDOR'
      Origin = 'PROVEEDOR'
    end
    object QDetalleCODIGO_PROVEEDOR: TStringField
      DisplayLabel = 'Cod. Prov.'
      FieldName = 'CODIGO_PROVEEDOR'
      Origin = 'CODIGO_PROVEEDOR'
      Size = 40
    end
    object QDetalleTITULO_ART_PROV: TStringField
      DisplayLabel = 'Titulo Prov.'
      FieldName = 'TITULO_ART_PROV'
      Origin = 'TITULO_ART_PROV'
      Size = 256
    end
    object QDetalleID_A: TIntegerField
      DisplayLabel = 'ID Art.'
      FieldName = 'ID_A'
      Origin = 'ID_A'
    end
    object QDetalleID_C_A: TIntegerField
      DisplayLabel = 'ID Art. C.'
      FieldName = 'ID_C_A'
      Origin = 'ID_C_A'
    end
    object QDetalleID_E: TIntegerField
      DisplayLabel = 'ID E'
      FieldName = 'ID_E'
      Origin = 'ID_E'
    end
    object QDetalleID_DETALLES_E: TIntegerField
      DisplayLabel = 'ID E Det.'
      FieldName = 'ID_DETALLES_E'
      Origin = 'ID_DETALLES_E'
    end
    object QDetalleFECHA_PRE_DET: TSQLTimeStampField
      DisplayLabel = 'Fec. Prev. Det.'
      FieldName = 'FECHA_PRE_DET'
      Origin = 'FECHA_PRE_DET'
    end
    object QDetalleFECHA_REC_DET: TSQLTimeStampField
      DisplayLabel = 'Fec. Rec. Det.'
      FieldName = 'FECHA_REC_DET'
      Origin = 'FECHA_REC_DET'
    end
    object QDetalleBULTOS: TFloatField
      DisplayLabel = 'Bultos'
      FieldName = 'BULTOS'
      Origin = 'BULTOS'
    end
    object QDetalleORDEN: TIntegerField
      DisplayLabel = 'Orden'
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
    end
    object QDetalleUNIDADES_SEC: TFloatField
      DisplayLabel = 'Uds. Sec.'
      FieldName = 'UNIDADES_SEC'
      Origin = 'UNIDADES_SEC'
    end
    object QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField
      DisplayLabel = 'Apl. Uds. Sec.'
      FieldName = 'APLICA_UNIDADES_SECUNDARIAS'
      Origin = 'APLICA_UNIDADES_SECUNDARIAS'
    end
    object QDetallePROYECTO: TIntegerField
      DisplayLabel = 'Proy.'
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QDetalleNOTAS2: TMemoField
      DisplayLabel = 'Notas 2'
      FieldName = 'NOTAS2'
      Origin = 'NOTAS2'
      BlobType = ftMemo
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
    object QDetalleFECHA_CONF_KRI: TSQLTimeStampField
      DisplayLabel = 'Fec. Conf.'
      FieldName = 'FECHA_CONF_KRI'
      Origin = 'FECHA_CONF_KRI'
    end
    object QDetallePLAZO_CONFIRM_KRI: TSQLTimeStampField
      DisplayLabel = 'Plazo Conf.'
      FieldName = 'PLAZO_CONFIRM_KRI'
      Origin = 'PLAZO_CONFIRM_KRI'
    end
    object QDetalleID_DETALLES_E_REGALO: TIntegerField
      DisplayLabel = 'Tipo UL'
      FieldName = 'ID_DETALLES_E_REGALO'
      Origin = 'ID_DETALLES_E_REGALO'
    end
    object QDetalleTIPO_UNIDAD_LOGISTICA: TStringField
      DisplayLabel = 'Tipo UL'
      FieldName = 'TIPO_UNIDAD_LOGISTICA'
      Origin = 'TIPO_UNIDAD_LOGISTICA'
      Size = 5
    end
    object QDetalleTITULO_UNIDAD_LOGISTICA: TStringField
      DisplayLabel = 'Titulo UL'
      FieldName = 'TITULO_UNIDAD_LOGISTICA'
      Origin = 'TITULO_UNIDAD_LOGISTICA'
      Size = 35
    end
    object QDetalleUNIDADES_LOGISTICAS: TFloatField
      DisplayLabel = 'Unidades Log.'
      FieldName = 'UNIDADES_LOGISTICAS'
      Origin = 'UNIDADES_LOGISTICAS'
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
      DisplayLabel = 'Alfa 3'
      FieldName = 'ALFA_3'
      Origin = 'ALFA_3'
      Size = 40
    end
    object QDetalleALFA_4: TStringField
      DisplayLabel = 'Alfa 4'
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
    object QDetalleTIPO_IMPUESTO_ADICIONAL: TSmallintField
      FieldName = 'TIPO_IMPUESTO_ADICIONAL'
      Origin = 'TIPO_IMPUESTO_ADICIONAL'
    end
    object QDetalleP_IMPUESTO_ADICIONAL: TCurrencyField
      FieldName = 'P_IMPUESTO_ADICIONAL'
      Origin = 'P_IMPUESTO_ADICIONAL'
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
    object QDetallePRO_NUM_PLANO: TStringField
      FieldName = 'PRO_NUM_PLANO'
      Origin = 'PRO_NUM_PLANO'
      Size = 35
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
  end
  object FDUDetalle: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_DETALLE_PEDIDO_PROV'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,LINEA,ALMACEN,ARTICULO,TITULO,UNI' +
        'DADES,'
      
        'UNIDADES_ORIGINALES,UNIDADES_SERVIDAS,UNIDADES_POR_SERVIR,LINEA_' +
        'SERVIDA,PRECIO,DESCUENTO,DESCUENTO_2,DESCUENTO_3,P_COSTE,M_MOV_S' +
        'TOCK,'
      
        'PAIS,TIPO_IVA,P_IVA,P_RECARGO,BRUTO,I_DESCUENTO,B_IMPONIBLE,ENTR' +
        'ADA,UNIDADES_EXT,NOTAS,PROVEEDOR,CODIGO_PROVEEDOR,TITULO_ART_PRO' +
        'V,ID_A,'
      
        'ID_C_A,ID_E,ID_DETALLES_E,FECHA_PRE_DET,FECHA_REC_DET,BULTOS,ORD' +
        'EN,UNIDADES_SEC,APLICA_UNIDADES_SECUNDARIAS,PROYECTO,'
      
        'NOTAS2,CRC_NOTAS,CRC_NOTAS2,FECHA_CONF_KRI,PLAZO_CONFIRM_KRI,ID_' +
        'DETALLES_E_REGALO,TIPO_UNIDAD_LOGISTICA,TITULO_UNIDAD_LOGISTICA,' +
        'UNIDADES_LOGISTICAS,ALFA_1,'
      
        'ALFA_2,ALFA_3,ALFA_4,ALFA_5,ALFA_6,ALFA_7,ALFA_8,INVERSION_SUJET' +
        'O_PASIVO,DECIMALES_UNIDADES,TIPO_IMPUESTO_ADICIONAL,'
      'P_IMPUESTO_ADICIONAL,PESO,PESO_TOTAL,PESO_REAL,PRO_NUM_PLANO)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:LINEA,:ALMACEN,:ARTICULO,:T' +
        'ITULO,:UNIDADES,'
      
        ':UNIDADES_ORIGINALES,:UNIDADES_SERVIDAS,:UNIDADES_POR_SERVIR,:LI' +
        'NEA_SERVIDA,:PRECIO,:DESCUENTO,:DESCUENTO_2,:DESCUENTO_3,:P_COST' +
        'E,:M_MOV_STOCK,'
      
        ':PAIS,:TIPO_IVA,:P_IVA,:P_RECARGO,:BRUTO,:I_DESCUENTO,:B_IMPONIB' +
        'LE,:ENTRADA,:UNIDADES_EXT,:NOTAS,:PROVEEDOR,:CODIGO_PROVEEDOR,:T' +
        'ITULO_ART_PROV,:ID_A,'
      
        ':ID_C_A,:ID_E,:ID_DETALLES_E,:FECHA_PRE_DET,:FECHA_REC_DET,:BULT' +
        'OS,:ORDEN,:UNIDADES_SEC,:APLICA_UNIDADES_SECUNDARIAS,:PROYECTO,'
      
        ':NOTAS2,:CRC_NOTAS,:CRC_NOTAS2,:FECHA_CONF_KRI,:PLAZO_CONFIRM_KR' +
        'I,:ID_DETALLES_E_REGALO,:TIPO_UNIDAD_LOGISTICA,:TITULO_UNIDAD_LO' +
        'GISTICA,:UNIDADES_LOGISTICAS,:ALFA_1,'
      
        ':ALFA_2,:ALFA_3,:ALFA_4,:ALFA_5,:ALFA_6,:ALFA_7,:ALFA_8,:INVERSI' +
        'ON_SUJETO_PASIVO,:DECIMALES_UNIDADES,:TIPO_IMPUESTO_ADICIONAL,'
      
        ':P_IMPUESTO_ADICIONAL,:PESO,:PESO_TOTAL,:PESO_REAL,:PRO_NUM_PLAN' +
        'O)')
    ModifySQL.Strings = (
      'UPDATE VER_DETALLE_PEDIDO_PROV'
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
      '  ,UNIDADES_ORIGINALES=:UNIDADES_ORIGINALES '
      '  ,UNIDADES_SERVIDAS=:UNIDADES_SERVIDAS '
      '  ,UNIDADES_POR_SERVIR=:UNIDADES_POR_SERVIR '
      '  ,LINEA_SERVIDA=:LINEA_SERVIDA '
      '  ,PRECIO=:PRECIO '
      '  ,DESCUENTO=:DESCUENTO '
      '  ,DESCUENTO_2=:DESCUENTO_2 '
      '  ,DESCUENTO_3=:DESCUENTO_3 '
      '  ,P_COSTE=:P_COSTE '
      '  ,M_MOV_STOCK=:M_MOV_STOCK '
      '  ,PAIS=:PAIS '
      '  ,TIPO_IVA=:TIPO_IVA '
      '  ,P_IVA=:P_IVA '
      '  ,P_RECARGO=:P_RECARGO '
      '  ,BRUTO=:BRUTO '
      '  ,I_DESCUENTO=:I_DESCUENTO '
      '  ,B_IMPONIBLE=:B_IMPONIBLE '
      '  ,ENTRADA=:ENTRADA '
      '  ,UNIDADES_EXT=:UNIDADES_EXT '
      '  ,NOTAS=:NOTAS '
      '  ,PROVEEDOR=:PROVEEDOR '
      '  ,CODIGO_PROVEEDOR=:CODIGO_PROVEEDOR '
      '  ,TITULO_ART_PROV=:TITULO_ART_PROV '
      '  ,ID_A=:ID_A '
      '  ,ID_C_A=:ID_C_A '
      '  ,FECHA_PRE_DET=:FECHA_PRE_DET '
      '  ,FECHA_REC_DET=:FECHA_REC_DET '
      '  ,BULTOS=:BULTOS '
      '  ,ORDEN=:ORDEN '
      '  ,UNIDADES_SEC=:UNIDADES_SEC '
      '  ,APLICA_UNIDADES_SECUNDARIAS=:APLICA_UNIDADES_SECUNDARIAS '
      '  ,PROYECTO=:PROYECTO '
      '  ,NOTAS2=:NOTAS2 '
      '  ,CRC_NOTAS=:CRC_NOTAS '
      '  ,CRC_NOTAS2=:CRC_NOTAS2 '
      '  ,FECHA_CONF_KRI=:FECHA_CONF_KRI '
      '  ,PLAZO_CONFIRM_KRI=:PLAZO_CONFIRM_KRI '
      '  ,ID_DETALLES_E_REGALO=:ID_DETALLES_E_REGALO '
      '  ,TIPO_UNIDAD_LOGISTICA=:TIPO_UNIDAD_LOGISTICA '
      '  ,TITULO_UNIDAD_LOGISTICA=:TITULO_UNIDAD_LOGISTICA '
      '  ,UNIDADES_LOGISTICAS=:UNIDADES_LOGISTICAS '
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
      '  ,TIPO_IMPUESTO_ADICIONAL=:TIPO_IMPUESTO_ADICIONAL '
      '  ,P_IMPUESTO_ADICIONAL=:P_IMPUESTO_ADICIONAL '
      '  ,PESO=:PESO '
      '  ,PESO_TOTAL=:PESO_TOTAL '
      '  ,PESO_REAL=:PESO_REAL '
      '  ,PRO_NUM_PLANO=:PRO_NUM_PLANO '
      'WHERE'
      '  ID_DETALLES_E=:ID_DETALLES_E AND '
      '  ID_E=:ID_E ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_DETALLE_PEDIDO_PROV'
      'WHERE'
      '  ID_DETALLES_E=:old_ID_DETALLES_E AND '
      '  ID_E=:old_ID_E ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_DETALLE_PEDIDO_PROV'
      'WHERE'
      '  ID_DETALLES_E=:ID_DETALLES_E AND '
      '  ID_E=:ID_E ')
    Left = 128
    Top = 224
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_CABECERAS_PEDIDO_PROV'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,ALMACEN,MONEDA,FECHA,PROVEEDOR,TE' +
        'RCERO,'
      
        'DIRECCION,TITULO,NOTAS,ESTADO,BULTOS,LINEAS,BRUTO,I_DTO_LINEAS,S' +
        '_BASES,S_CUOTA_IVA,'
      
        'S_CUOTA_RE,DTO_PP,DTO_CIAL,I_DTO_CIAL,I_DTO_PP,ENTRADA,NOMBRE_CO' +
        'MERCIAL,POR_FINANCIACION,'
      
        'I_FINANCIACION,FORMA_DE_PAGO,SU_REFERENCIA,FECHA_ENTREGA,ID_E,FE' +
        'CHA_PRE_CAB,FECHA_REC_CAB,TRANSPORTISTA,FECHA_CONFIRMADA_KRI,PLA' +
        'ZO_INICIAL_KRI,'
      
        'PLAZO_CONFIRM_KRI,TIPO_PORTES,POR_PORTES,I_PORTES,I_PORTES_CANAL' +
        ',CAMBIO_FIJO,VALOR_CAMB_FIJO,PROYECTO,NO_AGREGAR_LINEAS_KRI,'
      
        'PERMITIR_SUPERAR_IMPORTE_KRI,ID_ORDEN,LINEA_FASE,RIG_ORDEN,MODIF' +
        'ICA_DOC,PEDIDO_VALORADO,INVERSION_SUJETO_PASIVO,IMPORTE_MINIMO_P' +
        'ORTE,IMPORTE_ICE_TOTAL,S_CUOTA_IMPUESTO_ADICIONAL,'
      
        'S_CUOTA_IMP_ADICIONAL_CANAL,EMPAQUETADO_EMPRESA,DIR_RECOGIDA_MAN' +
        'UAL,DIR_ENTREGA_MANUAL,EQUIPO_RECOGIDA,EQUIPO_ENTREGA,MATRICULA_' +
        'RECOGIDA,MATRICULA_ENTREGA,FECHA_RECOGIDA_MANUAL,FECHA_ENTREGA_M' +
        'ANUAL,'
      
        'IDIOMA,ACEPTA_ENTREGA_PARCIAL,USUARIO_CREACION,PEDIDO_RECIBIDO,O' +
        'BSERVACIONES)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:ALMACEN,:MONEDA,:FECHA,:PRO' +
        'VEEDOR,:TERCERO,'
      
        ':DIRECCION,:TITULO,:NOTAS,:ESTADO,:BULTOS,:LINEAS,:BRUTO,:I_DTO_' +
        'LINEAS,:S_BASES,:S_CUOTA_IVA,'
      
        ':S_CUOTA_RE,:DTO_PP,:DTO_CIAL,:I_DTO_CIAL,:I_DTO_PP,:ENTRADA,:NO' +
        'MBRE_COMERCIAL,:POR_FINANCIACION,'
      
        ':I_FINANCIACION,:FORMA_DE_PAGO,:SU_REFERENCIA,:FECHA_ENTREGA,:ID' +
        '_E,:FECHA_PRE_CAB,:FECHA_REC_CAB,:TRANSPORTISTA,:FECHA_CONFIRMAD' +
        'A_KRI,:PLAZO_INICIAL_KRI,'
      
        ':PLAZO_CONFIRM_KRI,:TIPO_PORTES,:POR_PORTES,:I_PORTES,:I_PORTES_' +
        'CANAL,:CAMBIO_FIJO,:VALOR_CAMB_FIJO,:PROYECTO,:NO_AGREGAR_LINEAS' +
        '_KRI,'
      
        ':PERMITIR_SUPERAR_IMPORTE_KRI,:ID_ORDEN,:LINEA_FASE,:RIG_ORDEN,:' +
        'MODIFICA_DOC,:PEDIDO_VALORADO,:INVERSION_SUJETO_PASIVO,:IMPORTE_' +
        'MINIMO_PORTE,:IMPORTE_ICE_TOTAL,:S_CUOTA_IMPUESTO_ADICIONAL,'
      
        ':S_CUOTA_IMP_ADICIONAL_CANAL,:EMPAQUETADO_EMPRESA,:DIR_RECOGIDA_' +
        'MANUAL,:DIR_ENTREGA_MANUAL,:EQUIPO_RECOGIDA,:EQUIPO_ENTREGA,:MAT' +
        'RICULA_RECOGIDA,:MATRICULA_ENTREGA,:FECHA_RECOGIDA_MANUAL,:FECHA' +
        '_ENTREGA_MANUAL,'
      
        ':IDIOMA,:ACEPTA_ENTREGA_PARCIAL,:USUARIO_CREACION,:PEDIDO_RECIBI' +
        'DO,:OBSERVACIONES)')
    ModifySQL.Strings = (
      'UPDATE VER_CABECERAS_PEDIDO_PROV'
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
      '  ,PROVEEDOR=:PROVEEDOR '
      '  ,TERCERO=:TERCERO '
      '  ,DIRECCION=:DIRECCION '
      '  ,TITULO=:TITULO '
      '  ,NOTAS=:NOTAS '
      '  ,ESTADO=:ESTADO '
      '  ,BULTOS=:BULTOS '
      '  ,LINEAS=:LINEAS '
      '  ,BRUTO=:BRUTO '
      '  ,I_DTO_LINEAS=:I_DTO_LINEAS '
      '  ,S_BASES=:S_BASES '
      '  ,S_CUOTA_IVA=:S_CUOTA_IVA '
      '  ,S_CUOTA_RE=:S_CUOTA_RE '
      '  ,DTO_PP=:DTO_PP '
      '  ,DTO_CIAL=:DTO_CIAL '
      '  ,I_DTO_CIAL=:I_DTO_CIAL '
      '  ,I_DTO_PP=:I_DTO_PP '
      '  ,ENTRADA=:ENTRADA '
      '  ,NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,POR_FINANCIACION=:POR_FINANCIACION '
      '  ,I_FINANCIACION=:I_FINANCIACION '
      '  ,FORMA_DE_PAGO=:FORMA_DE_PAGO '
      '  ,SU_REFERENCIA=:SU_REFERENCIA '
      '  ,FECHA_ENTREGA=:FECHA_ENTREGA '
      '  ,FECHA_PRE_CAB=:FECHA_PRE_CAB '
      '  ,FECHA_REC_CAB=:FECHA_REC_CAB '
      '  ,TRANSPORTISTA=:TRANSPORTISTA '
      '  ,FECHA_CONFIRMADA_KRI=:FECHA_CONFIRMADA_KRI '
      '  ,PLAZO_INICIAL_KRI=:PLAZO_INICIAL_KRI '
      '  ,PLAZO_CONFIRM_KRI=:PLAZO_CONFIRM_KRI '
      '  ,TIPO_PORTES=:TIPO_PORTES '
      '  ,POR_PORTES=:POR_PORTES '
      '  ,I_PORTES=:I_PORTES '
      '  ,I_PORTES_CANAL=:I_PORTES_CANAL '
      '  ,CAMBIO_FIJO=:CAMBIO_FIJO '
      '  ,VALOR_CAMB_FIJO=:VALOR_CAMB_FIJO '
      '  ,PROYECTO=:PROYECTO '
      '  ,NO_AGREGAR_LINEAS_KRI=:NO_AGREGAR_LINEAS_KRI '
      '  ,PERMITIR_SUPERAR_IMPORTE_KRI=:PERMITIR_SUPERAR_IMPORTE_KRI '
      '  ,ID_ORDEN=:ID_ORDEN '
      '  ,LINEA_FASE=:LINEA_FASE '
      '  ,RIG_ORDEN=:RIG_ORDEN '
      '  ,MODIFICA_DOC=:MODIFICA_DOC '
      '  ,PEDIDO_VALORADO=:PEDIDO_VALORADO '
      '  ,INVERSION_SUJETO_PASIVO=:INVERSION_SUJETO_PASIVO '
      '  ,IMPORTE_MINIMO_PORTE=:IMPORTE_MINIMO_PORTE '
      '  ,IMPORTE_ICE_TOTAL=:IMPORTE_ICE_TOTAL '
      '  ,S_CUOTA_IMPUESTO_ADICIONAL=:S_CUOTA_IMPUESTO_ADICIONAL '
      '  ,S_CUOTA_IMP_ADICIONAL_CANAL=:S_CUOTA_IMP_ADICIONAL_CANAL '
      '  ,EMPAQUETADO_EMPRESA=:EMPAQUETADO_EMPRESA '
      '  ,DIR_RECOGIDA_MANUAL=:DIR_RECOGIDA_MANUAL '
      '  ,DIR_ENTREGA_MANUAL=:DIR_ENTREGA_MANUAL '
      '  ,EQUIPO_RECOGIDA=:EQUIPO_RECOGIDA '
      '  ,EQUIPO_ENTREGA=:EQUIPO_ENTREGA '
      '  ,MATRICULA_RECOGIDA=:MATRICULA_RECOGIDA '
      '  ,MATRICULA_ENTREGA=:MATRICULA_ENTREGA '
      '  ,FECHA_RECOGIDA_MANUAL=:FECHA_RECOGIDA_MANUAL '
      '  ,FECHA_ENTREGA_MANUAL=:FECHA_ENTREGA_MANUAL '
      '  ,IDIOMA=:IDIOMA '
      '  ,ACEPTA_ENTREGA_PARCIAL=:ACEPTA_ENTREGA_PARCIAL '
      '  ,USUARIO_CREACION=:USUARIO_CREACION '
      '  ,PEDIDO_RECIBIDO=:PEDIDO_RECIBIDO '
      '  ,OBSERVACIONES=:OBSERVACIONES '
      'WHERE'
      '  ID_E=:ID_E ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_CABECERAS_PEDIDO_PROV'
      'WHERE'
      '  ID_E=:old_ID_E ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_CABECERAS_PEDIDO_PROV'
      'WHERE'
      '  ID_E=:ID_E ')
    Left = 144
    Top = 8
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 352
    Top = 35
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 352
    Top = 139
  end
  object xInfoActualizada: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'ID_E'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT S_BASES,S_CUOTA_IVA,S_CUOTA_RE,LIQUIDO,'
      'I_FINANCIACION,B_DTO_LINEAS,I_DTO_LINEAS,ESTADO, MODIFICA_DOC,'
      'IMPORTE_ICE_TOTAL, S_CUOTA_IMPUESTO_ADICIONAL'
      'FROM VER_CABECERAS_PEDIDO_PROV'
      'WHERE '
      'ID_E = :ID_E'
      '')
    Left = 296
    Top = 248
    ParamData = <
      item
        Name = 'ID_E'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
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
    object xInfoActualizadaMODIFICA_DOC: TIntegerField
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object xInfoActualizadaIMPORTE_ICE_TOTAL: TFloatField
      FieldName = 'IMPORTE_ICE_TOTAL'
      Origin = 'IMPORTE_ICE_TOTAL'
    end
    object xInfoActualizadaS_CUOTA_IMPUESTO_ADICIONAL: TFloatField
      FieldName = 'S_CUOTA_IMPUESTO_ADICIONAL'
      Origin = 'S_CUOTA_IMPUESTO_ADICIONAL'
    end
  end
  object xArticulos: TFDQuery
    MasterSource = DSQDetalle
    MasterFields = 'EMPRESA;ARTICULO'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT '
      
        'ARTICULO, ID_A, TITULO_LARGO AS TITULO, SERIALIZADO, LOTES, SERI' +
        'ALIZADO_KRI, ABIERTO,'
      'MULTIPLO_1, MULTIPLO_2, MULTIPLO_3, MULTIPLO_4,'
      'FACTOR_ESCALA, UD_MINIMO_COMPRA, UD_MINIMO_VENTA,'
      'UNIDADES, CONTROLA_MEDIDAS, PVP_POR_UD_SECUNDARIA, '
      'DEFECTO_UD_SECUNDARIA, FAMILIA, CONTROL_STOCK'
      'FROM ART_ARTICULOS'
      'WHERE '
      'EMPRESA=:EMPRESA AND '
      'ARTICULO=:ARTICULO'
      '')
    Left = 144
    Top = 328
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ARTICULO'
        DataType = ftString
        ParamType = ptInput
        Size = 15
      end>
    object xArticulosARTICULO: TStringField
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object xArticulosID_A: TIntegerField
      FieldName = 'ID_A'
      Origin = 'ID_A'
      Required = True
    end
    object xArticulosTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO_LARGO'
      Required = True
      Size = 256
    end
    object xArticulosSERIALIZADO: TSmallintField
      FieldName = 'SERIALIZADO'
      Origin = 'SERIALIZADO'
      Required = True
    end
    object xArticulosLOTES: TSmallintField
      FieldName = 'LOTES'
      Origin = 'LOTES'
      Required = True
    end
    object xArticulosSERIALIZADO_KRI: TSmallintField
      FieldName = 'SERIALIZADO_KRI'
      Origin = 'SERIALIZADO_KRI'
    end
    object xArticulosABIERTO: TSmallintField
      FieldName = 'ABIERTO'
      Origin = 'ABIERTO'
      Required = True
    end
    object xArticulosMULTIPLO_1: TFloatField
      FieldName = 'MULTIPLO_1'
      Origin = 'MULTIPLO_1'
      Required = True
    end
    object xArticulosMULTIPLO_2: TFloatField
      FieldName = 'MULTIPLO_2'
      Origin = 'MULTIPLO_2'
      Required = True
    end
    object xArticulosMULTIPLO_3: TFloatField
      FieldName = 'MULTIPLO_3'
      Origin = 'MULTIPLO_3'
      Required = True
    end
    object xArticulosMULTIPLO_4: TFloatField
      FieldName = 'MULTIPLO_4'
      Origin = 'MULTIPLO_4'
      Required = True
    end
    object xArticulosFACTOR_ESCALA: TFloatField
      FieldName = 'FACTOR_ESCALA'
      Origin = 'FACTOR_ESCALA'
      Required = True
    end
    object xArticulosUD_MINIMO_COMPRA: TFloatField
      FieldName = 'UD_MINIMO_COMPRA'
      Origin = 'UD_MINIMO_COMPRA'
      Required = True
    end
    object xArticulosUD_MINIMO_VENTA: TFloatField
      FieldName = 'UD_MINIMO_VENTA'
      Origin = 'UD_MINIMO_VENTA'
      Required = True
    end
    object xArticulosUNIDADES: TStringField
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
      Required = True
      Size = 2
    end
    object xArticulosCONTROLA_MEDIDAS: TIntegerField
      FieldName = 'CONTROLA_MEDIDAS'
      Origin = 'CONTROLA_MEDIDAS'
      Required = True
    end
    object xArticulosPVP_POR_UD_SECUNDARIA: TSmallintField
      FieldName = 'PVP_POR_UD_SECUNDARIA'
      Origin = 'PVP_POR_UD_SECUNDARIA'
      Required = True
    end
    object xArticulosDEFECTO_UD_SECUNDARIA: TFloatField
      FieldName = 'DEFECTO_UD_SECUNDARIA'
      Origin = 'DEFECTO_UD_SECUNDARIA'
      Required = True
    end
    object xArticulosFAMILIA: TStringField
      FieldName = 'FAMILIA'
      Origin = 'FAMILIA'
      Required = True
      Size = 5
    end
    object xArticulosCONTROL_STOCK: TSmallintField
      FieldName = 'CONTROL_STOCK'
      Origin = 'CONTROL_STOCK'
      Required = True
    end
  end
  object DSQDetalle: TDataSource
    DataSet = QDetalle
    Left = 32
    Top = 296
  end
  object QSeries: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_SERIES')
    Left = 296
    Top = 360
  end
  object xProveedor: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT TERCERO, NOMBRE_R_SOCIAL, DESCUENTO_PP, DESCUENTO,'
      'FORMA_PAGO, TITULO, POR_FINANCIACION, DIAS_ENTREGA, MONEDA,'
      'PEDIDO_VALORADO, NOTAS, IMPORTE_MINIMO_PORTE,'
      'TRANSPORTISTA, TRANSPORTISTA_RAPIDO,'
      'DIAS_TRANSPORTE, DIAS_TRANSPORTE_RAPIDO, DIAS_ENTREGA,'
      'ID_PROVEEDOR, IDIOMA'
      'FROM VER_PROVEEDORES_CUENTAS'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL AND'
      'PROVEEDOR = :PROVEEDOR')
    Left = 400
    Top = 312
    ParamData = <
      item
        Position = 1
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = 1
      end
      item
        Position = 2
        Name = 'EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
        Value = 2025
      end
      item
        Position = 3
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
        Value = 1
      end
      item
        Position = 4
        Name = 'PROVEEDOR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 103
      end>
    object xProveedorTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object xProveedorNOMBRE_R_SOCIAL: TStringField
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
    end
    object xProveedorDESCUENTO_PP: TCurrencyField
      FieldName = 'DESCUENTO_PP'
      Origin = 'DESCUENTO_PP'
    end
    object xProveedorDESCUENTO: TCurrencyField
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
    end
    object xProveedorFORMA_PAGO: TStringField
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object xProveedorTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object xProveedorPOR_FINANCIACION: TCurrencyField
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object xProveedorDIAS_ENTREGA: TIntegerField
      FieldName = 'DIAS_ENTREGA'
      Origin = 'DIAS_ENTREGA'
    end
    object xProveedorMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object xProveedorPEDIDO_VALORADO: TSmallintField
      FieldName = 'PEDIDO_VALORADO'
      Origin = 'PEDIDO_VALORADO'
    end
    object xProveedorNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object xProveedorIMPORTE_MINIMO_PORTE: TFloatField
      FieldName = 'IMPORTE_MINIMO_PORTE'
      Origin = 'IMPORTE_MINIMO_PORTE'
    end
    object xProveedorTRANSPORTISTA: TIntegerField
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object xProveedorTRANSPORTISTA_RAPIDO: TIntegerField
      FieldName = 'TRANSPORTISTA_RAPIDO'
      Origin = 'TRANSPORTISTA_RAPIDO'
    end
    object xProveedorDIAS_TRANSPORTE: TIntegerField
      FieldName = 'DIAS_TRANSPORTE'
      Origin = 'DIAS_TRANSPORTE'
    end
    object xProveedorDIAS_TRANSPORTE_RAPIDO: TIntegerField
      FieldName = 'DIAS_TRANSPORTE_RAPIDO'
      Origin = 'DIAS_TRANSPORTE_RAPIDO'
    end
    object xProveedorDIAS_ENTREGA_1: TIntegerField
      FieldName = 'DIAS_ENTREGA_1'
      Origin = 'DIAS_ENTREGA'
      ProviderFlags = []
    end
    object xProveedorID_PROVEEDOR: TIntegerField
      FieldName = 'ID_PROVEEDOR'
      Origin = 'ID_PROVEEDOR'
    end
    object xProveedorIDIOMA: TStringField
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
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
    Left = 144
    Top = 400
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
    Left = 224
    Top = 304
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
  object QPortes: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA;EJERCICIO;CANAL'
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from CON_CUENTAS_GES_PORTES'
      'where '
      'empresa=:empresa and'
      'ejercicio=:ejercicio and'
      'canal=:canal')
    Left = 392
    Top = 240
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
  object QTransportista: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VER_TRANSPORTISTAS'
      'where EMPRESA=:EMPRESA')
    Left = 392
    Top = 386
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
end
