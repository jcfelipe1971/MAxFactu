object DMFacturasAProveedor: TDMFacturasAProveedor
  OnCreate = DataModuleCreate
  Height = 322
  Width = 476
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_CABECERAS_FACTURA_PROV'
      'WHERE '
      'EMPRESA=:EMPRESA AND'
      'CANAL=:CANAL AND'
      'SERIE=:SERIE AND'
      'TIPO='#39'FAP'#39' AND '
      
        '(EJERCICIO=:EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTADO =' +
        ' 0)))'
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
      DisplayLabel = 'Nro. Doc.'
      FieldName = 'RIG'
      Origin = 'RIG'
    end
    object QCabeceraALMACEN: TStringField
      DisplayLabel = 'Almacen'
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
    object QCabeceraPROVEEDOR: TIntegerField
      DisplayLabel = 'Proveedor'
      FieldName = 'PROVEEDOR'
      Origin = 'PROVEEDOR'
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
      DisplayLabel = 'Descripcion'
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
      DisplayLabel = 'Imp. Dto. Lineas'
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
      DisplayLabel = 'S. Couta Ret.'
      FieldName = 'S_CUOTA_RE'
      Origin = 'S_CUOTA_RE'
    end
    object QCabeceraB_DTO_LINEAS: TFloatField
      DisplayLabel = 'B. Dto. Lineas'
      FieldName = 'B_DTO_LINEAS'
      Origin = 'B_DTO_LINEAS'
    end
    object QCabeceraDTO_PP: TCurrencyField
      DisplayLabel = 'Dto. P.P.'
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
    object QCabeceraLIQUIDO: TFloatField
      DisplayLabel = 'Liquido'
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QCabeceraENTRADA: TIntegerField
      DisplayLabel = 'Sel.'
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QCabeceraP_IRPF: TCurrencyField
      DisplayLabel = '% IRPF'
      FieldName = 'P_IRPF'
      Origin = 'P_IRPF'
    end
    object QCabeceraI_IRPF: TFloatField
      DisplayLabel = 'Imp. IRPF'
      FieldName = 'I_IRPF'
      Origin = 'I_IRPF'
    end
    object QCabeceraA_IRPF: TSmallintField
      DisplayLabel = 'A. IRPF'
      FieldName = 'A_IRPF'
      Origin = 'A_IRPF'
    end
    object QCabeceraTOTAL_FACTURA: TFloatField
      DisplayLabel = 'Total Factura'
      FieldName = 'TOTAL_FACTURA'
      Origin = 'TOTAL_FACTURA'
    end
    object QCabeceraNUM_FACTURA: TStringField
      DisplayLabel = 'Num. Factura'
      FieldName = 'NUM_FACTURA'
      Origin = 'NUM_FACTURA'
      Size = 40
    end
    object QCabeceraFORMA_DE_PAGO: TStringField
      DisplayLabel = 'F. Pago'
      FieldName = 'FORMA_DE_PAGO'
      Origin = 'FORMA_DE_PAGO'
      Size = 3
    end
    object QCabeceraTIPO_IRPF: TSmallintField
      DisplayLabel = 'Tipo IRPF'
      FieldName = 'TIPO_IRPF'
      Origin = 'TIPO_IRPF'
    end
    object QCabeceraBASE_IRPF: TFloatField
      DisplayLabel = 'Base IRPF'
      FieldName = 'BASE_IRPF'
      Origin = 'BASE_IRPF'
    end
    object QCabeceraDEVOLUCION: TSmallintField
      DisplayLabel = 'Devolucion'
      FieldName = 'DEVOLUCION'
      Origin = 'DEVOLUCION'
    end
    object QCabeceraSIN_DETALLE: TSmallintField
      DisplayLabel = 'Sin Det.'
      FieldName = 'SIN_DETALLE'
      Origin = 'SIN_DETALLE'
    end
    object QCabeceraASIENTO: TIntegerField
      DisplayLabel = 'Asiento'
      FieldName = 'ASIENTO'
      Origin = 'ASIENTO'
    end
    object QCabeceraNOMBRE_COMERCIAL: TStringField
      DisplayLabel = 'Nomb. Comercial'
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QCabeceraREGISTRO: TIntegerField
      DisplayLabel = 'Registro'
      FieldName = 'REGISTRO'
      Origin = 'REGISTRO'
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
    object QCabeceraFECHA_CON: TSQLTimeStampField
      DisplayLabel = 'Fec. Con.'
      FieldName = 'FECHA_CON'
      Origin = 'FECHA_CON'
    end
    object QCabeceraFECHA_SII: TSQLTimeStampField
      DisplayLabel = 'Fecha SII'
      FieldName = 'FECHA_SII'
      Origin = 'FECHA_SII'
    end
    object QCabeceraSIN_RECIBOS: TSmallintField
      DisplayLabel = 'Sin Recibos'
      FieldName = 'SIN_RECIBOS'
      Origin = 'SIN_RECIBOS'
    end
    object QCabeceraFUERZA_VENCIMIENTOS: TSmallintField
      DisplayLabel = 'Fuerza Venc.'
      FieldName = 'FUERZA_VENCIMIENTOS'
      Origin = 'FUERZA_VENCIMIENTOS'
    end
    object QCabeceraI_FINANCIACION_CANAL: TFloatField
      DisplayLabel = 'Imp. Financ. Can.'
      FieldName = 'I_FINANCIACION_CANAL'
      Origin = 'I_FINANCIACION_CANAL'
    end
    object QCabeceraCENTRO_COSTE: TSmallintField
      DisplayLabel = 'Centro Coste'
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
    end
    object QCabeceraID_E: TIntegerField
      DisplayLabel = 'ID Doc.'
      FieldName = 'ID_E'
      Origin = 'ID_E'
    end
    object QCabeceraFECHA_ENTREGA: TSQLTimeStampField
      DisplayLabel = 'Fec. Ent.'
      FieldName = 'FECHA_ENTREGA'
      Origin = 'FECHA_ENTREGA'
    end
    object QCabeceraSU_REFERENCIA: TStringField
      DisplayLabel = 'Su Referencia'
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object QCabeceraRECT: TSmallintField
      DisplayLabel = 'Rectificativa'
      FieldName = 'RECT'
      Origin = 'RECT'
    end
    object QCabeceraID_RECT: TIntegerField
      DisplayLabel = 'ID Rect.'
      FieldName = 'ID_RECT'
      Origin = 'ID_RECT'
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
    object QCabeceraOBLIGA_AUTOFACTURA: TSmallintField
      DisplayLabel = 'Obliga Autof.'
      FieldName = 'OBLIGA_AUTOFACTURA'
      Origin = 'OBLIGA_AUTOFACTURA'
    end
    object QCabeceraFUERZA_MODO_IVA: TSmallintField
      DisplayLabel = 'Fuerza M. IVA'
      FieldName = 'FUERZA_MODO_IVA'
      Origin = 'FUERZA_MODO_IVA'
    end
    object QCabeceraMODO_IVA: TSmallintField
      DisplayLabel = 'Modo IVA'
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
    end
    object QCabeceraZ_TIPO_BIENES: TStringField
      DisplayLabel = 'Tipo Bienes'
      FieldName = 'Z_TIPO_BIENES'
      Origin = 'Z_TIPO_BIENES'
      FixedChar = True
      Size = 2
    end
    object QCabeceraZ_TIPO_NCF: TSmallintField
      DisplayLabel = 'Tipo NCF'
      FieldName = 'Z_TIPO_NCF'
      Origin = 'Z_TIPO_NCF'
    end
    object QCabeceraZ_PREFIJO_NCF: TStringField
      DisplayLabel = 'Prefijo NCF'
      FieldName = 'Z_PREFIJO_NCF'
      Origin = 'Z_PREFIJO_NCF'
      FixedChar = True
      Size = 11
    end
    object QCabeceraZ_CONTADOR_NCF: TStringField
      DisplayLabel = 'Contador NCF'
      FieldName = 'Z_CONTADOR_NCF'
      Origin = 'Z_CONTADOR_NCF'
      FixedChar = True
      Size = 8
    end
    object QCabeceraMODIFICA_DOC: TIntegerField
      DisplayLabel = 'Listado'
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object QCabeceraRECC: TSmallintField
      DisplayLabel = 'Reg. Esp. Criterio de Caja'
      FieldName = 'RECC'
      Origin = 'RECC'
    end
    object QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField
      DisplayLabel = 'Inv. Sujeto Pasivo'
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object QCabeceraREGISTRO_CARTERA: TIntegerField
      DisplayLabel = 'Registro Cartera'
      FieldName = 'REGISTRO_CARTERA'
      Origin = 'REGISTRO_CARTERA'
    end
    object QCabeceraVENCIMIENTO: TSQLTimeStampField
      DisplayLabel = '1er Vencimiento'
      FieldName = 'VENCIMIENTO'
      Origin = 'VENCIMIENTO'
    end
    object QCabeceraSFV_AUTORIZACION: TStringField
      DisplayLabel = 'Num Autorizaci'#39#243#39'n'
      FieldName = 'SFV_AUTORIZACION'
      Origin = 'SFV_AUTORIZACION'
    end
    object QCabeceraSFV_CODIGO_CONTROL: TStringField
      DisplayLabel = 'Cod. control'
      FieldName = 'SFV_CODIGO_CONTROL'
      Origin = 'SFV_CODIGO_CONTROL'
    end
    object QCabeceraSFV_CODIGO_RESPUESTA_RAPIDA: TStringField
      DisplayLabel = 'Cod. Respuesta Rapida'
      FieldName = 'SFV_CODIGO_RESPUESTA_RAPIDA'
      Origin = 'SFV_CODIGO_RESPUESTA_RAPIDA'
      Size = 256
    end
    object QCabeceraIMPORTE_ICE_TOTAL: TFloatField
      DisplayLabel = 'Importe ICE'
      FieldName = 'IMPORTE_ICE_TOTAL'
      Origin = 'IMPORTE_ICE_TOTAL'
    end
    object QCabeceraID_TIPO_GIRO_PRO_ACR: TIntegerField
      FieldName = 'ID_TIPO_GIRO_PRO_ACR'
      Origin = 'ID_TIPO_GIRO_PRO_ACR'
    end
    object QCabeceraCODIGO_GIRO_PRO_ACR: TIntegerField
      FieldName = 'CODIGO_GIRO_PRO_ACR'
      Origin = 'CODIGO_GIRO_PRO_ACR'
    end
    object QCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField
      FieldName = 'ID_TIPO_GIRO_EMPRESA'
      Origin = 'ID_TIPO_GIRO_EMPRESA'
    end
    object QCabeceraCODIGO_GIRO_EMPRESA: TIntegerField
      FieldName = 'CODIGO_GIRO_EMPRESA'
      Origin = 'CODIGO_GIRO_EMPRESA'
    end
    object QCabeceraTIPO_COMPRA: TIntegerField
      FieldName = 'TIPO_COMPRA'
      Origin = 'TIPO_COMPRA'
    end
    object QCabeceraCODIGO_RESPUESTA_SII: TMemoField
      FieldName = 'CODIGO_RESPUESTA_SII'
      Origin = 'CODIGO_RESPUESTA_SII'
      BlobType = ftMemo
    end
    object QCabeceraFOLIO: TStringField
      FieldName = 'FOLIO'
      Origin = 'FOLIO'
      Size = 40
    end
    object QCabeceraIMPORTE_MINIMO_PORTE: TFloatField
      FieldName = 'IMPORTE_MINIMO_PORTE'
      Origin = 'IMPORTE_MINIMO_PORTE'
    end
    object QCabeceraTIPO_DOC_TRIBUTARIO: TStringField
      FieldName = 'TIPO_DOC_TRIBUTARIO'
      Origin = 'TIPO_DOC_TRIBUTARIO'
      Size = 3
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
    object QCabeceraRECIBO_PAGADO: TIntegerField
      FieldName = 'RECIBO_PAGADO'
      Origin = 'RECIBO_PAGADO'
    end
    object QCabeceraUSUARIO_CREACION: TSmallintField
      FieldName = 'USUARIO_CREACION'
      Origin = 'USUARIO_CREACION'
    end
    object QCabeceraCOD_MOTIVO_ABONO: TIntegerField
      FieldName = 'COD_MOTIVO_ABONO'
      Origin = 'COD_MOTIVO_ABONO'
    end
    object QCabeceraTituloAlmacen: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloAlmacen'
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
    object QCabeceraNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object QCabeceraORIGEN_DOCUMENTO: TStringField
      FieldName = 'ORIGEN_DOCUMENTO'
      Origin = 'ORIGEN_DOCUMENTO'
      Size = 3
    end
    object QCabeceraOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Origin = 'OBSERVACIONES'
      Size = 256
    end
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_CABECERAS_FACTURA_PROV'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,ALMACEN,MONEDA,FECHA,PROVEEDOR,TE' +
        'RCERO,'
      
        'DIRECCION,TITULO,NOTAS,ESTADO,BULTOS,LINEAS,BRUTO,I_DTO_LINEAS,S' +
        '_BASES,S_CUOTA_IVA,'
      
        'S_CUOTA_RE,DTO_PP,DTO_CIAL,I_DTO_CIAL,I_DTO_PP,ENTRADA,P_IRPF,I_' +
        'IRPF,'
      
        'A_IRPF,TOTAL_FACTURA,NUM_FACTURA,FORMA_DE_PAGO,TIPO_IRPF,BASE_IR' +
        'PF,DEVOLUCION,SIN_DETALLE,ASIENTO,NOMBRE_COMERCIAL,'
      
        'REGISTRO,POR_FINANCIACION,I_FINANCIACION,FECHA_CON,FECHA_SII,SIN' +
        '_RECIBOS,FUERZA_VENCIMIENTOS,I_FINANCIACION_CANAL,CENTRO_COSTE,I' +
        'D_E,'
      
        'FECHA_ENTREGA,SU_REFERENCIA,RECT,ID_RECT,TIPO_PORTES,POR_PORTES,' +
        'I_PORTES,I_PORTES_CANAL,CAMBIO_FIJO,VALOR_CAMB_FIJO,'
      
        'PROYECTO,OBLIGA_AUTOFACTURA,FUERZA_MODO_IVA,MODO_IVA,Z_TIPO_BIEN' +
        'ES,Z_TIPO_NCF,Z_PREFIJO_NCF,Z_CONTADOR_NCF,MODIFICA_DOC,'
      
        'RECC,INVERSION_SUJETO_PASIVO,SFV_AUTORIZACION,SFV_CODIGO_CONTROL' +
        ',SFV_CODIGO_RESPUESTA_RAPIDA,IMPORTE_ICE_TOTAL,ID_TIPO_GIRO_PRO_' +
        'ACR,CODIGO_GIRO_PRO_ACR,'
      
        'ID_TIPO_GIRO_EMPRESA,CODIGO_GIRO_EMPRESA,TIPO_COMPRA,CODIGO_RESP' +
        'UESTA_SII,FOLIO,IMPORTE_MINIMO_PORTE,TIPO_DOC_TRIBUTARIO,S_CUOTA' +
        '_IMPUESTO_ADICIONAL,S_CUOTA_IMP_ADICIONAL_CANAL,EMPAQUETADO_EMPR' +
        'ESA,'
      
        'DIR_RECOGIDA_MANUAL,DIR_ENTREGA_MANUAL,EQUIPO_RECOGIDA,EQUIPO_EN' +
        'TREGA,MATRICULA_RECOGIDA,MATRICULA_ENTREGA,FECHA_RECOGIDA_MANUAL' +
        ',FECHA_ENTREGA_MANUAL,IDIOMA,USUARIO_CREACION,COD_MOTIVO_ABONO)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:ALMACEN,:MONEDA,:FECHA,:PRO' +
        'VEEDOR,:TERCERO,'
      
        ':DIRECCION,:TITULO,:NOTAS,:ESTADO,:BULTOS,:LINEAS,:BRUTO,:I_DTO_' +
        'LINEAS,:S_BASES,:S_CUOTA_IVA,'
      
        ':S_CUOTA_RE,:DTO_PP,:DTO_CIAL,:I_DTO_CIAL,:I_DTO_PP,:ENTRADA,:P_' +
        'IRPF,:I_IRPF,'
      
        ':A_IRPF,:TOTAL_FACTURA,:NUM_FACTURA,:FORMA_DE_PAGO,:TIPO_IRPF,:B' +
        'ASE_IRPF,:DEVOLUCION,:SIN_DETALLE,:ASIENTO,:NOMBRE_COMERCIAL,'
      
        ':REGISTRO,:POR_FINANCIACION,:I_FINANCIACION,:FECHA_CON,:FECHA_SI' +
        'I,:SIN_RECIBOS,:FUERZA_VENCIMIENTOS,:I_FINANCIACION_CANAL,:CENTR' +
        'O_COSTE,:ID_E,'
      
        ':FECHA_ENTREGA,:SU_REFERENCIA,:RECT,:ID_RECT,:TIPO_PORTES,:POR_P' +
        'ORTES,:I_PORTES,:I_PORTES_CANAL,:CAMBIO_FIJO,:VALOR_CAMB_FIJO,'
      
        ':PROYECTO,:OBLIGA_AUTOFACTURA,:FUERZA_MODO_IVA,:MODO_IVA,:Z_TIPO' +
        '_BIENES,:Z_TIPO_NCF,:Z_PREFIJO_NCF,:Z_CONTADOR_NCF,:MODIFICA_DOC' +
        ','
      
        ':RECC,:INVERSION_SUJETO_PASIVO,:SFV_AUTORIZACION,:SFV_CODIGO_CON' +
        'TROL,:SFV_CODIGO_RESPUESTA_RAPIDA,:IMPORTE_ICE_TOTAL,:ID_TIPO_GI' +
        'RO_PRO_ACR,:CODIGO_GIRO_PRO_ACR,'
      
        ':ID_TIPO_GIRO_EMPRESA,:CODIGO_GIRO_EMPRESA,:TIPO_COMPRA,:CODIGO_' +
        'RESPUESTA_SII,:FOLIO,:IMPORTE_MINIMO_PORTE,:TIPO_DOC_TRIBUTARIO,' +
        ':S_CUOTA_IMPUESTO_ADICIONAL,:S_CUOTA_IMP_ADICIONAL_CANAL,:EMPAQU' +
        'ETADO_EMPRESA,'
      
        ':DIR_RECOGIDA_MANUAL,:DIR_ENTREGA_MANUAL,:EQUIPO_RECOGIDA,:EQUIP' +
        'O_ENTREGA,:MATRICULA_RECOGIDA,:MATRICULA_ENTREGA,:FECHA_RECOGIDA' +
        '_MANUAL,:FECHA_ENTREGA_MANUAL,:IDIOMA,:USUARIO_CREACION,:COD_MOT' +
        'IVO_ABONO)')
    ModifySQL.Strings = (
      'UPDATE VER_CABECERAS_FACTURA_PROV'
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
      '  ,P_IRPF=:P_IRPF '
      '  ,I_IRPF=:I_IRPF '
      '  ,A_IRPF=:A_IRPF '
      '  ,TOTAL_FACTURA=:TOTAL_FACTURA '
      '  ,NUM_FACTURA=:NUM_FACTURA '
      '  ,FORMA_DE_PAGO=:FORMA_DE_PAGO '
      '  ,TIPO_IRPF=:TIPO_IRPF '
      '  ,BASE_IRPF=:BASE_IRPF '
      '  ,DEVOLUCION=:DEVOLUCION '
      '  ,SIN_DETALLE=:SIN_DETALLE '
      '  ,ASIENTO=:ASIENTO '
      '  ,NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,REGISTRO=:REGISTRO '
      '  ,POR_FINANCIACION=:POR_FINANCIACION '
      '  ,I_FINANCIACION=:I_FINANCIACION '
      '  ,FECHA_CON=:FECHA_CON '
      '  ,FECHA_SII=:FECHA_SII '
      '  ,SIN_RECIBOS=:SIN_RECIBOS '
      '  ,FUERZA_VENCIMIENTOS=:FUERZA_VENCIMIENTOS '
      '  ,I_FINANCIACION_CANAL=:I_FINANCIACION_CANAL '
      '  ,CENTRO_COSTE=:CENTRO_COSTE '
      '  ,FECHA_ENTREGA=:FECHA_ENTREGA '
      '  ,SU_REFERENCIA=:SU_REFERENCIA '
      '  ,RECT=:RECT '
      '  ,ID_RECT=:ID_RECT '
      '  ,TIPO_PORTES=:TIPO_PORTES '
      '  ,POR_PORTES=:POR_PORTES '
      '  ,I_PORTES=:I_PORTES '
      '  ,I_PORTES_CANAL=:I_PORTES_CANAL '
      '  ,CAMBIO_FIJO=:CAMBIO_FIJO '
      '  ,VALOR_CAMB_FIJO=:VALOR_CAMB_FIJO '
      '  ,PROYECTO=:PROYECTO '
      '  ,OBLIGA_AUTOFACTURA=:OBLIGA_AUTOFACTURA '
      '  ,FUERZA_MODO_IVA=:FUERZA_MODO_IVA '
      '  ,MODO_IVA=:MODO_IVA '
      '  ,Z_TIPO_BIENES=:Z_TIPO_BIENES '
      '  ,Z_TIPO_NCF=:Z_TIPO_NCF '
      '  ,Z_PREFIJO_NCF=:Z_PREFIJO_NCF '
      '  ,Z_CONTADOR_NCF=:Z_CONTADOR_NCF '
      '  ,MODIFICA_DOC=:MODIFICA_DOC '
      '  ,RECC=:RECC '
      '  ,INVERSION_SUJETO_PASIVO=:INVERSION_SUJETO_PASIVO '
      '  ,SFV_AUTORIZACION=:SFV_AUTORIZACION '
      '  ,SFV_CODIGO_CONTROL=:SFV_CODIGO_CONTROL '
      '  ,SFV_CODIGO_RESPUESTA_RAPIDA=:SFV_CODIGO_RESPUESTA_RAPIDA '
      '  ,IMPORTE_ICE_TOTAL=:IMPORTE_ICE_TOTAL '
      '  ,ID_TIPO_GIRO_PRO_ACR=:ID_TIPO_GIRO_PRO_ACR '
      '  ,CODIGO_GIRO_PRO_ACR=:CODIGO_GIRO_PRO_ACR '
      '  ,ID_TIPO_GIRO_EMPRESA=:ID_TIPO_GIRO_EMPRESA '
      '  ,CODIGO_GIRO_EMPRESA=:CODIGO_GIRO_EMPRESA '
      '  ,TIPO_COMPRA=:TIPO_COMPRA '
      '  ,CODIGO_RESPUESTA_SII=:CODIGO_RESPUESTA_SII '
      '  ,FOLIO=:FOLIO '
      '  ,IMPORTE_MINIMO_PORTE=:IMPORTE_MINIMO_PORTE '
      '  ,TIPO_DOC_TRIBUTARIO=:TIPO_DOC_TRIBUTARIO '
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
      '  ,USUARIO_CREACION=:USUARIO_CREACION '
      '  ,COD_MOTIVO_ABONO=:COD_MOTIVO_ABONO '
      'WHERE'
      '  ID_E=:ID_E ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_CABECERAS_FACTURA_PROV'
      'WHERE'
      '  ID_E=:old_ID_E ')
    FetchRowSQL.Strings = (
      'SELECT * FROM VER_CABECERAS_FACTURA_PROV'
      'WHERE '
      'EMPRESA = :EMPRESA AND'
      'CANAL = :CANAL AND'
      'SERIE = :SERIE AND'
      'TIPO = '#39'FAP'#39' AND '
      
        '(EJERCICIO = :EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTADO' +
        ' = 0)))'
      'ORDER BY EJERCICIO,RIG'
      '')
    Left = 136
    Top = 8
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 368
    Top = 27
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 368
    Top = 91
  end
  object FDUDetalle: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_DETALLE_FACTURA_PROV'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,LINEA,ALMACEN,ARTICULO,TITULO,UNI' +
        'DADES,'
      
        'PRECIO,DESCUENTO,DESCUENTO_2,DESCUENTO_3,P_COSTE,COSTE_ADICIONAL' +
        ',PAIS,TIPO_IVA,P_IVA,P_RECARGO,'
      'BRUTO,I_DESCUENTO,B_IMPONIBLE,ENTRADA,'
      
        'UNIDADES_EXT,NOTAS,NOTAS2,NSERIE,SUPLIDO,CENTRO_COSTE,ID_A,ID_C_' +
        'A,ID_E,ID_DETALLES_E,'
      
        'FECHA_PRE_DET,FECHA_REC_DET,ORDEN,UNIDADES_SEC,APLICA_UNIDADES_S' +
        'ECUNDARIAS,PROYECTO,CRC_NOTAS,CRC_NOTAS2,CUENTA,TIPO_UNIDAD_LOGI' +
        'STICA,'
      
        'TITULO_UNIDAD_LOGISTICA,UNIDADES_LOGISTICAS,ALFA_1,ALFA_2,ALFA_3' +
        ',ALFA_4,ALFA_5,ALFA_6,ALFA_7,ALFA_8,'
      
        'IMPORTE_ICE,INVERSION_SUJETO_PASIVO,DECIMALES_UNIDADES,TIPO_IMPU' +
        'ESTO_ADICIONAL,P_IMPUESTO_ADICIONAL,I_IMPUESTO_ADICIONAL,PESO,PE' +
        'SO_TOTAL,PESO_REAL,PRO_NUM_PLANO)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:LINEA,:ALMACEN,:ARTICULO,:T' +
        'ITULO,:UNIDADES,'
      
        ':PRECIO,:DESCUENTO,:DESCUENTO_2,:DESCUENTO_3,:P_COSTE,:COSTE_ADI' +
        'CIONAL,:PAIS,:TIPO_IVA,:P_IVA,:P_RECARGO,'
      ':BRUTO,:I_DESCUENTO,:B_IMPONIBLE,:ENTRADA,'
      
        ':UNIDADES_EXT,:NOTAS,:NOTAS2,:NSERIE,:SUPLIDO,:CENTRO_COSTE,:ID_' +
        'A,:ID_C_A,:ID_E,:ID_DETALLES_E,'
      
        ':FECHA_PRE_DET,:FECHA_REC_DET,:ORDEN,:UNIDADES_SEC,:APLICA_UNIDA' +
        'DES_SECUNDARIAS,:PROYECTO,:CRC_NOTAS,:CRC_NOTAS2,:CUENTA,:TIPO_U' +
        'NIDAD_LOGISTICA,'
      
        ':TITULO_UNIDAD_LOGISTICA,:UNIDADES_LOGISTICAS,:ALFA_1,:ALFA_2,:A' +
        'LFA_3,:ALFA_4,:ALFA_5,:ALFA_6,:ALFA_7,:ALFA_8,'
      
        ':IMPORTE_ICE,:INVERSION_SUJETO_PASIVO,:DECIMALES_UNIDADES,:TIPO_' +
        'IMPUESTO_ADICIONAL,:P_IMPUESTO_ADICIONAL,:I_IMPUESTO_ADICIONAL,:' +
        'PESO,:PESO_TOTAL,:PESO_REAL,:PRO_NUM_PLANO)')
    ModifySQL.Strings = (
      'UPDATE VER_DETALLE_FACTURA_PROV'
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
      '  ,DESCUENTO=:DESCUENTO '
      '  ,DESCUENTO_2=:DESCUENTO_2 '
      '  ,DESCUENTO_3=:DESCUENTO_3 '
      '  ,P_COSTE=:P_COSTE '
      '  ,COSTE_ADICIONAL=:COSTE_ADICIONAL '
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
      '  ,NOTAS2=:NOTAS2 '
      '  ,NSERIE=:NSERIE '
      '  ,SUPLIDO=:SUPLIDO '
      '  ,CENTRO_COSTE=:CENTRO_COSTE '
      '  ,ID_A=:ID_A '
      '  ,ID_C_A=:ID_C_A '
      '  ,ID_E=:ID_E '
      '  ,FECHA_PRE_DET=:FECHA_PRE_DET '
      '  ,FECHA_REC_DET=:FECHA_REC_DET '
      '  ,ORDEN=:ORDEN '
      '  ,UNIDADES_SEC=:UNIDADES_SEC '
      '  ,APLICA_UNIDADES_SECUNDARIAS=:APLICA_UNIDADES_SECUNDARIAS '
      '  ,PROYECTO=:PROYECTO '
      '  ,CRC_NOTAS=:CRC_NOTAS '
      '  ,CRC_NOTAS2=:CRC_NOTAS2 '
      '  ,CUENTA=:CUENTA '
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
      '  ,IMPORTE_ICE=:IMPORTE_ICE '
      '  ,INVERSION_SUJETO_PASIVO=:INVERSION_SUJETO_PASIVO '
      '  ,DECIMALES_UNIDADES=:DECIMALES_UNIDADES '
      '  ,TIPO_IMPUESTO_ADICIONAL=:TIPO_IMPUESTO_ADICIONAL '
      '  ,P_IMPUESTO_ADICIONAL=:P_IMPUESTO_ADICIONAL '
      '  ,I_IMPUESTO_ADICIONAL=:I_IMPUESTO_ADICIONAL '
      '  ,PESO=:PESO '
      '  ,PESO_TOTAL=:PESO_TOTAL '
      '  ,PESO_REAL=:PESO_REAL '
      '  ,PRO_NUM_PLANO=:PRO_NUM_PLANO '
      'WHERE'
      '  ID_DETALLES_E=:ID_DETALLES_E ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_DETALLE_FACTURA_PROV'
      'WHERE'
      '  ID_DETALLES_E=:old_ID_DETALLES_E '
      '')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_DETALLE_FACTURA_PROV'
      'WHERE'
      '  ID_DETALLES_E=:ID_DETALLES_E ')
    Left = 128
    Top = 120
  end
  object QDetalle: TFDQuery
    IndexFieldNames = 'ID_E'
    MasterSource = DSCabecera
    MasterFields = 'ID_E'
    DetailFields = 'ID_E'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM VER_DETALLE_FACTURA_PROV'
      'WHERE'
      'ID_E = :ID_E'
      'ORDER BY ORDEN'
      '')
    Left = 56
    Top = 120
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
      DisplayLabel = 'Almacen'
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
      DisplayLabel = 'Descripcion'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 256
    end
    object QDetalleUNIDADES: TFloatField
      DisplayLabel = 'Uds.'
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QDetallePRECIO: TFloatField
      DisplayLabel = 'Precio'
      FieldName = 'PRECIO'
      Origin = 'PRECIO'
    end
    object QDetalleDESCUENTO: TCurrencyField
      DisplayLabel = 'Dto.'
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
    object QDetalleCOSTE_ADICIONAL: TFloatField
      DisplayLabel = 'Coste Adic.'
      FieldName = 'COSTE_ADICIONAL'
      Origin = 'COSTE_ADICIONAL'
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
      DisplayLabel = 'Imp. Descuento'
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
      DisplayLabel = 'Cuota IVA'
      FieldName = 'C_IVA'
      Origin = 'C_IVA'
    end
    object QDetalleC_RECARGO: TFloatField
      DisplayLabel = 'Cuota Rec.'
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
      DisplayLabel = 'Sel.'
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
    object QDetalleNOTAS2: TMemoField
      DisplayLabel = 'Notas'
      FieldName = 'NOTAS2'
      Origin = 'NOTAS2'
      BlobType = ftMemo
    end
    object QDetalleNSERIE: TStringField
      DisplayLabel = 'Nro. Serie'
      FieldName = 'NSERIE'
      Origin = 'NSERIE'
      Size = 25
    end
    object QDetalleSUPLIDO: TSmallintField
      DisplayLabel = 'Suplido'
      FieldName = 'SUPLIDO'
      Origin = 'SUPLIDO'
    end
    object QDetalleCENTRO_COSTE: TSmallintField
      DisplayLabel = 'Centro Coste'
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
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
    object QDetalleID_E: TIntegerField
      DisplayLabel = 'ID Doc.'
      FieldName = 'ID_E'
      Origin = 'ID_E'
    end
    object QDetalleID_DETALLES_E: TIntegerField
      DisplayLabel = 'ID Det.'
      FieldName = 'ID_DETALLES_E'
      Origin = 'ID_DETALLES_E'
    end
    object QDetalleFECHA_PRE_DET: TSQLTimeStampField
      DisplayLabel = 'Fec. Prev.'
      FieldName = 'FECHA_PRE_DET'
      Origin = 'FECHA_PRE_DET'
    end
    object QDetalleFECHA_REC_DET: TSQLTimeStampField
      DisplayLabel = 'Fec. Recep.'
      FieldName = 'FECHA_REC_DET'
      Origin = 'FECHA_REC_DET'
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
      DisplayLabel = 'Aplica Uds. Sec.'
      FieldName = 'APLICA_UNIDADES_SECUNDARIAS'
      Origin = 'APLICA_UNIDADES_SECUNDARIAS'
    end
    object QDetallePROYECTO: TIntegerField
      DisplayLabel = 'Proyecto'
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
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
    object QDetalleCUENTA: TStringField
      DisplayLabel = 'Cuenta Gastos'
      FieldName = 'CUENTA'
      Origin = 'CUENTA'
      Size = 15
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
    object QDetalleIMPORTE_ICE: TFloatField
      FieldName = 'IMPORTE_ICE'
      Origin = 'IMPORTE_ICE'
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
    object QDetalleI_IMPUESTO_ADICIONAL: TFloatField
      FieldName = 'I_IMPUESTO_ADICIONAL'
      Origin = 'I_IMPUESTO_ADICIONAL'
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
  end
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 56
    Top = 64
  end
  object xInfoActualizada: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'ID_E'
    Connection = DMMain.DB
    SQL.Strings = (
      
        'SELECT S_BASES, S_CUOTA_IVA, S_CUOTA_RE, I_IRPF, LIQUIDO, TOTAL_' +
        'FACTURA,'
      
        'I_FINANCIACION, B_DTO_LINEAS, I_DTO_LINEAS, ESTADO, I_PORTES, MO' +
        'DIFICA_DOC,'
      'IMPORTE_ICE_TOTAL, S_CUOTA_IMPUESTO_ADICIONAL'
      'FROM VER_CABECERAS_FACTURA_PROV'
      'WHERE'
      'ID_E = :ID_E'
      '')
    Left = 264
    Top = 176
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
    object xInfoActualizadaI_IRPF: TFloatField
      FieldName = 'I_IRPF'
      Origin = 'I_IRPF'
    end
    object xInfoActualizadaLIQUIDO: TFloatField
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object xInfoActualizadaTOTAL_FACTURA: TFloatField
      FieldName = 'TOTAL_FACTURA'
      Origin = 'TOTAL_FACTURA'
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
    object xInfoActualizadaIMPORTE_ICE_TOTAL: TFloatField
      FieldName = 'IMPORTE_ICE_TOTAL'
      Origin = 'IMPORTE_ICE_TOTAL'
    end
    object xInfoActualizadaS_CUOTA_IMPUESTO_ADICIONAL: TFloatField
      FieldName = 'S_CUOTA_IMPUESTO_ADICIONAL'
      Origin = 'S_CUOTA_IMPUESTO_ADICIONAL'
    end
  end
end
