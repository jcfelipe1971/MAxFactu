object DMArticulos: TDMArticulos
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 477
  Width = 659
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
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 88
  end
  object SyS_Imagenes: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_IMAGENES'
      'WHERE CODIGO=:CODIGO')
    Left = 65
    Top = 199
    ParamData = <
      item
        Name = 'CODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object DSSyS_Imagenes: TDataSource
    DataSet = SyS_Imagenes
    Left = 64
    Top = 264
  end
  object QTipoIVA: TFDQuery
    MasterSource = DSQCabecera
    MasterFields = 'PAIS;TIPO_IVA'
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'SELECT TIPO, TITULO, P_IVA, P_RECARGO FROM SYS_TIPO_IVA'
      'WHERE'
      'PAIS=:PAIS AND TIPO=:TIPO_IVA'
      '')
    Left = 160
    Top = 85
    ParamData = <
      item
        Name = 'PAIS'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 3
        Value = Null
      end
      item
        Name = 'TIPO_IVA'
        DataType = ftSmallint
        ParamType = ptInput
      end>
    object QTipoIVATIPO: TSmallintField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QTipoIVATITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 15
    end
    object QTipoIVAP_IVA: TCurrencyField
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
      Required = True
      DisplayFormat = '0.00%'
      currency = False
    end
    object QTipoIVAP_RECARGO: TCurrencyField
      FieldName = 'P_RECARGO'
      Origin = 'P_RECARGO'
      Required = True
      DisplayFormat = '0.00%'
      currency = False
    end
  end
  object DSQMArticuloTarifas: TDataSource
    DataSet = QMArticuloTarifas
    Left = 288
    Top = 264
  end
  object xUnidades: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_UNIDADES_ARTICULOS')
    Left = 392
    Top = 200
  end
  object DSxUnidades: TDataSource
    DataSet = xUnidades
    Left = 392
    Top = 264
  end
  object QMArtStocks: TFDQuery
    OnUpdateRecord = QMArtStocksUpdateRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT S.*, COALESCE((SELECT SUM(MAT.UNIDADES_STOCK)'
      '                      FROM PRO_ORD_MAT MAT'
      
        '                      JOIN PRO_ORD ORD ON (ORD.ID_ORDEN = MAT.ID' +
        '_ORDEN)'
      '                      WHERE'
      '                      MAT.EMPRESA = S.EMPRESA AND'
      '                      MAT.CANAL = S.CANAL AND'
      '                      MAT.EJERCICIO <= 3000 AND'
      '                      MAT.ALMACEN = S.ALMACEN AND'
      '                      MAT.COMPONENTE = S.ARTICULO AND'
      '                      ORD.SITUACION = 1), 0) LANZADAS'
      
        'FROM A_ART_DAME_STOCK_ART_ED(:EMPRESA, :CANAL, :ARTICULO, '#39#39', 1,' +
        ' 1, 1 /*DJI LRK KRI*/ , 1 /*DJI LRK KRI*/ , 0, 0, 0, NULL) S'
      'WHERE'
      'S.EMPRESA = :EMPRESA AND'
      'S.CANAL = :CANAL'
      'ORDER BY S.ALMACEN, S.CANAL')
    Left = 168
    Top = 200
    ParamData = <
      item
        Name = 'EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'CANAL'
        ParamType = ptInput
      end
      item
        Name = 'ARTICULO'
        ParamType = ptInput
      end>
    object QMArtStocksEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      Visible = False
    end
    object QMArtStocksCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      Visible = False
    end
    object QMArtStocksARTICULO: TStringField
      DisplayLabel = 'Art'#237'culo'
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Size = 15
    end
    object QMArtStocksALMACEN: TStringField
      DisplayLabel = 'Almac'#233'n'
      FieldName = 'ALMACEN'
      Origin = 'ALMACEN'
      Size = 3
    end
    object QMArtStocksTITULO_ALM: TStringField
      DisplayLabel = 'T'#237'tulo almac'#233'n'
      FieldName = 'TITULO_ALM'
      Origin = 'TITULO_ALM'
      Size = 60
    end
    object QMArtStocksEXISTENCIAS: TFloatField
      DisplayLabel = 'Existencias'
      FieldName = 'EXISTENCIAS'
      Origin = 'EXISTENCIAS'
    end
    object QMArtStocksSTOCK_MINIMO: TFloatField
      DisplayLabel = 'Stock m'#237'nimo'
      FieldName = 'STOCK_MINIMO'
      Origin = 'STOCK_MINIMO'
    end
    object QMArtStocksPEDIDOS_D_CLI: TFloatField
      DisplayLabel = 'P cliente'
      FieldName = 'PEDIDOS_D_CLI'
      Origin = 'PEDIDOS_D_CLI'
    end
    object QMArtStocksPEDIDOS_A_PRO: TFloatField
      DisplayLabel = 'P  proveedor'
      FieldName = 'PEDIDOS_A_PRO'
      Origin = 'PEDIDOS_A_PRO'
    end
    object QMArtStocksTITULO_ART: TStringField
      FieldName = 'TITULO_ART'
      Origin = 'TITULO_ART'
      Visible = False
      Size = 256
    end
    object QMArtStocksEXISTENCIAS_EXT: TFloatField
      FieldName = 'EXISTENCIAS_EXT'
      Origin = 'EXISTENCIAS_EXT'
      Visible = False
    end
    object QMArtStocksENTRADAS: TFloatField
      FieldName = 'ENTRADAS'
      Origin = 'ENTRADAS'
      Visible = False
    end
    object QMArtStocksVALOR_ENTRADAS: TFloatField
      FieldName = 'VALOR_ENTRADAS'
      Origin = 'VALOR_ENTRADAS'
      Visible = False
    end
    object QMArtStocksSALIDAS: TFloatField
      FieldName = 'SALIDAS'
      Origin = 'SALIDAS'
      Visible = False
    end
    object QMArtStocksVALOR_SALIDAS: TFloatField
      FieldName = 'VALOR_SALIDAS'
      Origin = 'VALOR_SALIDAS'
      Visible = False
    end
    object QMArtStocksVALOR_EXISTENCIAS: TFloatField
      FieldName = 'VALOR_EXISTENCIAS'
      Origin = 'VALOR_EXISTENCIAS'
      Visible = False
    end
    object QMArtStocksP_COSTE: TFloatField
      FieldName = 'P_COSTE'
      Origin = 'P_COSTE'
      Visible = False
    end
    object QMArtStocksPMP: TFloatField
      FieldName = 'PMP'
      Origin = 'PMP'
      Visible = False
    end
    object QMArtStocksSTOCK_MAXIMO: TFloatField
      FieldName = 'STOCK_MAXIMO'
      Origin = 'STOCK_MAXIMO'
      Visible = False
    end
    object QMArtStocksPEDIDOS_A_TMP: TFloatField
      FieldName = 'PEDIDOS_A_TMP'
      Origin = 'PEDIDOS_A_TMP'
      Visible = False
    end
    object QMArtStocksSTOCK_VIRTUAL: TFloatField
      FieldName = 'STOCK_VIRTUAL'
      Origin = 'STOCK_VIRTUAL'
      Visible = False
    end
    object QMArtStocksRESERVADAS: TFloatField
      FieldName = 'RESERVADAS'
      Origin = 'RESERVADAS'
      Visible = False
    end
    object QMArtStocksDISPONIBLES: TFloatField
      FieldName = 'DISPONIBLES'
      Origin = 'DISPONIBLES'
      Visible = False
    end
    object QMArtStocksEN_PROCESO_PROD: TFloatField
      FieldName = 'EN_PROCESO_PROD'
      Origin = 'EN_PROCESO_PROD'
      Visible = False
    end
    object QMArtStocksID_A: TIntegerField
      FieldName = 'ID_A'
      Origin = 'ID_A'
      Visible = False
    end
    object QMArtStocksEXISTENCIAS_REALES: TFloatField
      FieldName = 'EXISTENCIAS_REALES'
      Origin = 'EXISTENCIAS_REALES'
      Visible = False
    end
    object QMArtStocksPREPARADAS: TFloatField
      FieldName = 'PREPARADAS'
      Origin = 'PREPARADAS'
      Visible = False
    end
    object QMArtStocksTIPO_U_LOGISTICA: TStringField
      FieldName = 'TIPO_U_LOGISTICA'
      Origin = 'TIPO_U_LOGISTICA'
      Visible = False
      Size = 5
    end
    object QMArtStocksUNIDADES_LOGISTICAS: TFloatField
      FieldName = 'UNIDADES_LOGISTICAS'
      Origin = 'UNIDADES_LOGISTICAS'
      Visible = False
    end
    object QMArtStocksEXISTENCIAS_U_LOGISTICAS: TFloatField
      FieldName = 'EXISTENCIAS_U_LOGISTICAS'
      Origin = 'EXISTENCIAS_U_LOGISTICAS'
      Visible = False
    end
    object QMArtStocksAVISO_STOCK_MINIMO: TSmallintField
      FieldName = 'AVISO_STOCK_MINIMO'
      Origin = 'AVISO_STOCK_MINIMO'
      Visible = False
    end
    object QMArtStocksALMACEN_DEFECTO: TSmallintField
      FieldName = 'ALMACEN_DEFECTO'
      Origin = 'ALMACEN_DEFECTO'
      Visible = False
    end
    object QMArtStocksLANZADAS: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'LANZADAS'
      Origin = 'LANZADAS'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
  end
  object DSQMArtStocks: TDataSource
    DataSet = QMArtStocks
    Left = 176
    Top = 264
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_ARTICULOS_CUENTAS ('
      
        'EMPRESA, EJERCICIO, CANAL, ARTICULO, TITULO, TITULO_LARGO, ID_FA' +
        'MILIA, FAMILIA, ID_SUBFAMILIA, SUBFAMILIA, P_COSTE,'
      
        ' ABIERTO, VIRTUAL, CONTROL_STOCK, PAIS, TIPO_IVA, CTA_COMPRAS, C' +
        'TA_VENTAS, CTA_DEVOLUCION_COMPRAS,'
      
        ' CTA_DEVOLUCION_VENTAS, CTA_ABONO_COMPRAS, CTA_ABONO_VENTAS, ENT' +
        'RADA, UNIDADES, TITULO_CORTO, NOTAS, DISPONIBILIDAD,'
      
        ' ACTUALIZA_VENTA, PTO_VERDE, CONTROLA_MEDIDAS, SERIALIZADO, GARA' +
        'NTIA, PRODUCCION, DESCUENTO, DESCUENTO_2, DESCUENTO_3,'
      
        ' IVA_ESCANDALLO, PVP_POR_UD_SECUNDARIA, ALFA_1, ALFA_2, ALFA_3, ' +
        'ALFA_4, ALFA_5, ALFA_6, ALFA_7, ALFA_8, SERIALIZADO_KRI,'
      
        ' LOTES_KRI, LOTES, MULTIPLO_1, MULTIPLO_2, MULTIPLO_3, MULTIPLO_' +
        '4, FACTOR_ESCALA, UD_MINIMO_COMPRA, UD_MINIMO_VENTA,'
      
        ' ID_A_M_C_T, ID_A, ID_C_A, IMAGEN, ID_GALERIA, CODIGO_INTRA, PES' +
        'O, UBICABLE, VOLUMEN_UNIT, DIAMETRO_UNIT,'
      
        ' DEFECTO_UD_SECUNDARIA, NOTAS_COMPRAS, NOTAS_VENTAS, NO_CALCULA_' +
        'STOCKMINMAX, CRC_NOTAS, CRC_NOTAS_COMPRAS,'
      
        ' CRC_NOTAS_VENTAS, ANTICIPO, ANTICIPO_CONTADO, ANTICIPO_PREG_DAT' +
        'OS, WEB, FABRICANTE, BAJA, FECHA_BAJA, MOTIVO_BAJA,'
      
        ' TIPO_CLAVE_ADR, CANTIDAD_LIMITADA, TIPO_ARTICULO_TYC, Z_MODELO,' +
        ' Z_LINEA, Z_SALIDA, Z_ARMAZON, Z_LONA, Z_LONA_TIPO,'
      
        ' Z_LONA_FORMA, Z_LONA_MODELO, Z_LONA_CONFECCION, Z_LACADO, Z_TIP' +
        'O_LACADO, Z_CORTE, Z_QUITAR_SI_HAY_MOTOR, Z_SUSTITUTO,'
      
        ' Z_KIT_TIPO, Z_PREPARABLE, Z_MERMA, Z_FORZAR_LACADO_SN, Z_TIPO_L' +
        'ACADO_FORZADO, COMPONENTE_MOTOR, ULT_MODIFICACION,'
      
        ' Z_LAM_ANCHO, Z_LAM_LARGO, Z_LAM_COLOR, SUBTIPO_ARTICULO_TYC, EX' +
        'PORTAR, COSTE_ADICIONAL, Z_QUITAR_SI_ES_MANUAL,'
      
        ' ID_MARCA, MARCA, TITULO_MARCA, PMP, PRECIO_MERCADO, COD_COLOR_H' +
        'ILO, ID_A_M, BLOQUEO_COMPRAS, MOTIVO_BLOQUEO_COMPRAS,'
      
        ' BLOQUEO_VENTAS, MOTIVO_BLOQUEO_VENTAS, ADR_PACKAGE, TIPO_ARTICU' +
        'LO, TIPO_REGISTRO_FITOSANITARIO, PREPARABLE, TIPO_IBAE,'
      
        ' LITROS_POR_UNIDAD, Z_RIBETE_DEFECTO, Z_LON_COLOR_1, Z_LON_COLOR' +
        '_2, Z_LON_COLOR_3, FORMULA_DEFECTO,'
      
        ' TIPO_IMPUESTO_ADICIONAL, GENERAR_PEDIDO_COMPRA_SIEMPRE, SECCION' +
        ', FACTOR_UNIDAD, NO_APLICA_DESC_LINEA_CLIENTE, ALTO,'
      
        ' ANCHO, FONDO, FECHA_ALTA, KG_PLASTICO_VIRGEN, IMPORTE_IEPNR, EC' +
        'OTASA, TASA_DE_DESTRUCCION, PASTADAS,'
      
        ' PASTADA_CANT_ETIQUETAS, INFLUYE_MARGEN, PARETO, ESTRATEGIA_COMP' +
        'RA, IEPNR_CLAVE_PRODUCTO, IEPNR_KILOGRAMOS,'
      
        ' IEPNR_KILOGRAMOS_NO_RECICLADOS, REQUIERE_LOTE_SIMPLE/*, BLISTER' +
        '*/)'
      'VALUES ('
      
        ':EMPRESA, :EJERCICIO, :CANAL, :ARTICULO, :TITULO, :TITULO_LARGO,' +
        ' :ID_FAMILIA, :FAMILIA, :ID_SUBFAMILIA, :SUBFAMILIA, :P_COSTE,'
      
        ':ABIERTO, :VIRTUAL, :CONTROL_STOCK, :PAIS, :TIPO_IVA, :CTA_COMPR' +
        'AS, :CTA_VENTAS, :CTA_DEVOLUCION_COMPRAS,'
      
        ':CTA_DEVOLUCION_VENTAS, :CTA_ABONO_COMPRAS, :CTA_ABONO_VENTAS, :' +
        'ENTRADA, :UNIDADES, :TITULO_CORTO, :NOTAS, :DISPONIBILIDAD,'
      
        ':ACTUALIZA_VENTA, :PTO_VERDE, :CONTROLA_MEDIDAS, :SERIALIZADO, :' +
        'GARANTIA, :PRODUCCION, :DESCUENTO, :DESCUENTO_2, :DESCUENTO_3,'
      
        ':IVA_ESCANDALLO, :PVP_POR_UD_SECUNDARIA, :ALFA_1, :ALFA_2, :ALFA' +
        '_3, :ALFA_4, :ALFA_5, :ALFA_6, :ALFA_7, :ALFA_8, :SERIALIZADO_KR' +
        'I,'
      
        ':LOTES_KRI, :LOTES, :MULTIPLO_1, :MULTIPLO_2, :MULTIPLO_3, :MULT' +
        'IPLO_4, :FACTOR_ESCALA, :UD_MINIMO_COMPRA, :UD_MINIMO_VENTA,'
      
        ':ID_A_M_C_T, :ID_A, :ID_C_A, :IMAGEN, :ID_GALERIA, :CODIGO_INTRA' +
        ', :PESO, :UBICABLE, :VOLUMEN_UNIT, :DIAMETRO_UNIT,'
      
        ':DEFECTO_UD_SECUNDARIA, :NOTAS_COMPRAS, :NOTAS_VENTAS, :NO_CALCU' +
        'LA_STOCKMINMAX, :CRC_NOTAS, :CRC_NOTAS_COMPRAS,'
      
        ':CRC_NOTAS_VENTAS, :ANTICIPO, :ANTICIPO_CONTADO, :ANTICIPO_PREG_' +
        'DATOS, :WEB, :FABRICANTE, :BAJA, :FECHA_BAJA, :MOTIVO_BAJA,'
      
        ':TIPO_CLAVE_ADR, :CANTIDAD_LIMITADA, :TIPO_ARTICULO_TYC, :Z_MODE' +
        'LO, :Z_LINEA, :Z_SALIDA, :Z_ARMAZON, :Z_LONA, :Z_LONA_TIPO,'
      
        ':Z_LONA_FORMA, :Z_LONA_MODELO, :Z_LONA_CONFECCION, :Z_LACADO, :Z' +
        '_TIPO_LACADO, :Z_CORTE, :Z_QUITAR_SI_HAY_MOTOR, :Z_SUSTITUTO,'
      
        ':Z_KIT_TIPO, :Z_PREPARABLE, :Z_MERMA, :Z_FORZAR_LACADO_SN, :Z_TI' +
        'PO_LACADO_FORZADO, :COMPONENTE_MOTOR, :ULT_MODIFICACION,'
      
        ':Z_LAM_ANCHO, :Z_LAM_LARGO, :Z_LAM_COLOR, :SUBTIPO_ARTICULO_TYC,' +
        ' :EXPORTAR, :COSTE_ADICIONAL, :Z_QUITAR_SI_ES_MANUAL,'
      
        ':ID_MARCA, :MARCA, :TITULO_MARCA, :PMP, :PRECIO_MERCADO, :COD_CO' +
        'LOR_HILO, :ID_A_M, :BLOQUEO_COMPRAS, :MOTIVO_BLOQUEO_COMPRAS,'
      
        ':BLOQUEO_VENTAS, :MOTIVO_BLOQUEO_VENTAS, :ADR_PACKAGE, :TIPO_ART' +
        'ICULO, :TIPO_REGISTRO_FITOSANITARIO, :PREPARABLE, :TIPO_IBAE,'
      
        ':LITROS_POR_UNIDAD, :Z_RIBETE_DEFECTO, :Z_LON_COLOR_1, :Z_LON_CO' +
        'LOR_2, :Z_LON_COLOR_3, :FORMULA_DEFECTO,'
      
        ':TIPO_IMPUESTO_ADICIONAL, :GENERAR_PEDIDO_COMPRA_SIEMPRE, :SECCI' +
        'ON, :FACTOR_UNIDAD, :NO_APLICA_DESC_LINEA_CLIENTE, :ALTO,'
      
        ':ANCHO, :FONDO, :FECHA_ALTA, :KG_PLASTICO_VIRGEN, :IMPORTE_IEPNR' +
        ', :ECOTASA, :TASA_DE_DESTRUCCION, :PASTADAS,'
      
        ':PASTADA_CANT_ETIQUETAS, :INFLUYE_MARGEN, :PARETO, :ESTRATEGIA_C' +
        'OMPRA, :IEPNR_CLAVE_PRODUCTO, :IEPNR_KILOGRAMOS,'
      
        ':IEPNR_KILOGRAMOS_NO_RECICLADOS, :REQUIERE_LOTE_SIMPLE/*, _BLIST' +
        'ER*/)')
    ModifySQL.Strings = (
      'UPDATE VER_ARTICULOS_CUENTAS'
      'SET'
      '    TITULO=:TITULO,'
      '    TITULO_LARGO=:TITULO_LARGO,'
      '    ID_FAMILIA=:ID_FAMILIA,'
      '    FAMILIA=:FAMILIA,'
      '    ID_SUBFAMILIA=:ID_SUBFAMILIA,'
      '    SUBFAMILIA=:SUBFAMILIA,'
      '    P_COSTE=:P_COSTE,'
      '    ABIERTO=:ABIERTO,'
      '    VIRTUAL=:VIRTUAL,'
      '    CONTROL_STOCK=:CONTROL_STOCK,'
      '    PAIS=:PAIS,'
      '    TIPO_IVA=:TIPO_IVA,'
      '    CTA_COMPRAS=:CTA_COMPRAS,'
      '    CTA_VENTAS=:CTA_VENTAS,'
      '    CTA_DEVOLUCION_COMPRAS=:CTA_DEVOLUCION_COMPRAS,'
      '    CTA_DEVOLUCION_VENTAS=:CTA_DEVOLUCION_VENTAS,'
      '    CTA_ABONO_COMPRAS=:CTA_ABONO_COMPRAS,'
      '    CTA_ABONO_VENTAS=:CTA_ABONO_VENTAS,'
      '    ENTRADA=:ENTRADA,'
      '    UNIDADES=:UNIDADES,'
      '    TITULO_CORTO=:TITULO_CORTO,'
      '    NOTAS=:NOTAS,'
      '    DISPONIBILIDAD=:DISPONIBILIDAD,'
      '    ACTUALIZA_VENTA=:ACTUALIZA_VENTA,'
      '    PTO_VERDE=:PTO_VERDE,'
      '    CONTROLA_MEDIDAS=:CONTROLA_MEDIDAS,'
      '    SERIALIZADO=:SERIALIZADO,'
      '    GARANTIA=:GARANTIA,'
      '    PRODUCCION=:PRODUCCION,'
      '    DESCUENTO=:DESCUENTO,'
      '    DESCUENTO_2=:DESCUENTO_2,'
      '    DESCUENTO_3=:DESCUENTO_3,'
      '    IVA_ESCANDALLO=:IVA_ESCANDALLO,'
      '    PVP_POR_UD_SECUNDARIA=:PVP_POR_UD_SECUNDARIA,'
      '    ALFA_1=:ALFA_1,'
      '    ALFA_2=:ALFA_2,'
      '    ALFA_3=:ALFA_3,'
      '    ALFA_4=:ALFA_4,'
      '    ALFA_5=:ALFA_5,'
      '    ALFA_6=:ALFA_6,'
      '    ALFA_7=:ALFA_7,'
      '    ALFA_8=:ALFA_8,'
      '    SERIALIZADO_KRI=:SERIALIZADO_KRI,'
      '    LOTES_KRI=:LOTES_KRI,'
      '    LOTES=:LOTES,'
      '    MULTIPLO_1=:MULTIPLO_1,'
      '    MULTIPLO_2=:MULTIPLO_2,'
      '    MULTIPLO_3=:MULTIPLO_3,'
      '    MULTIPLO_4=:MULTIPLO_4,'
      '    FACTOR_ESCALA=:FACTOR_ESCALA,'
      '    UD_MINIMO_COMPRA=:UD_MINIMO_COMPRA,'
      '    UD_MINIMO_VENTA=:UD_MINIMO_VENTA,'
      '    ID_A_M_C_T=:ID_A_M_C_T,'
      '    ID_A=:ID_A,'
      '    ID_C_A=:ID_C_A,'
      '    IMAGEN=:IMAGEN,'
      '    ID_GALERIA=:ID_GALERIA,'
      '    CODIGO_INTRA=:CODIGO_INTRA,'
      '    PESO=:PESO,'
      '    UBICABLE=:UBICABLE,'
      '    VOLUMEN_UNIT=:VOLUMEN_UNIT,'
      '    DIAMETRO_UNIT=:DIAMETRO_UNIT,'
      '    DEFECTO_UD_SECUNDARIA=:DEFECTO_UD_SECUNDARIA,'
      '    NOTAS_COMPRAS=:NOTAS_COMPRAS,'
      '    NOTAS_VENTAS=:NOTAS_VENTAS,'
      '    NO_CALCULA_STOCKMINMAX=:NO_CALCULA_STOCKMINMAX,'
      '    CRC_NOTAS=:CRC_NOTAS,'
      '    CRC_NOTAS_COMPRAS=:CRC_NOTAS_COMPRAS,'
      '    CRC_NOTAS_VENTAS=:CRC_NOTAS_VENTAS,'
      '    ANTICIPO=:ANTICIPO,'
      '    ANTICIPO_CONTADO=:ANTICIPO_CONTADO,'
      '    ANTICIPO_PREG_DATOS=:ANTICIPO_PREG_DATOS,'
      '    WEB=:WEB,'
      '    FABRICANTE=:FABRICANTE,'
      '    BAJA=:BAJA,'
      '    FECHA_BAJA=:FECHA_BAJA,'
      '    MOTIVO_BAJA=:MOTIVO_BAJA,'
      '    TIPO_CLAVE_ADR=:TIPO_CLAVE_ADR,'
      '    CANTIDAD_LIMITADA=:CANTIDAD_LIMITADA,'
      '    TIPO_ARTICULO_TYC=:TIPO_ARTICULO_TYC,'
      '    Z_MODELO=:Z_MODELO,'
      '    Z_LINEA=:Z_LINEA,'
      '    Z_SALIDA=:Z_SALIDA,'
      '    Z_ARMAZON=:Z_ARMAZON,'
      '    Z_LONA=:Z_LONA,'
      '    Z_LONA_TIPO=:Z_LONA_TIPO,'
      '    Z_LONA_FORMA=:Z_LONA_FORMA,'
      '    Z_LONA_MODELO=:Z_LONA_MODELO,'
      '    Z_LONA_CONFECCION=:Z_LONA_CONFECCION,'
      '    Z_LACADO=:Z_LACADO,'
      '    Z_TIPO_LACADO=:Z_TIPO_LACADO,'
      '    Z_CORTE=:Z_CORTE,'
      '    Z_QUITAR_SI_HAY_MOTOR=:Z_QUITAR_SI_HAY_MOTOR,'
      '    Z_SUSTITUTO=:Z_SUSTITUTO,'
      '    Z_KIT_TIPO=:Z_KIT_TIPO,'
      '    Z_PREPARABLE=:Z_PREPARABLE,'
      '    Z_MERMA=:Z_MERMA,'
      '    Z_FORZAR_LACADO_SN=:Z_FORZAR_LACADO_SN,'
      '    Z_TIPO_LACADO_FORZADO=:Z_TIPO_LACADO_FORZADO,'
      '    COMPONENTE_MOTOR=:COMPONENTE_MOTOR,'
      '    ULT_MODIFICACION=:ULT_MODIFICACION,'
      '    Z_LAM_ANCHO=:Z_LAM_ANCHO,'
      '    Z_LAM_LARGO=:Z_LAM_LARGO,'
      '    Z_LAM_COLOR=:Z_LAM_COLOR,'
      '    SUBTIPO_ARTICULO_TYC=:SUBTIPO_ARTICULO_TYC,'
      '    EXPORTAR=:EXPORTAR,'
      '    COSTE_ADICIONAL=:COSTE_ADICIONAL,'
      '    Z_QUITAR_SI_ES_MANUAL=:Z_QUITAR_SI_ES_MANUAL,'
      '    ID_MARCA=:ID_MARCA,'
      '    MARCA=:MARCA,'
      '    TITULO_MARCA=:TITULO_MARCA,'
      '    PMP=:PMP,'
      '    PRECIO_MERCADO=:PRECIO_MERCADO,'
      '    COD_COLOR_HILO=:COD_COLOR_HILO,'
      '    ID_A_M=:ID_A_M,'
      '    BLOQUEO_COMPRAS=:BLOQUEO_COMPRAS,'
      '    MOTIVO_BLOQUEO_COMPRAS=:MOTIVO_BLOQUEO_COMPRAS,'
      '    BLOQUEO_VENTAS=:BLOQUEO_VENTAS,'
      '    MOTIVO_BLOQUEO_VENTAS=:MOTIVO_BLOQUEO_VENTAS,'
      '    ADR_PACKAGE=:ADR_PACKAGE,'
      '    TIPO_ARTICULO=:TIPO_ARTICULO,'
      '    TIPO_REGISTRO_FITOSANITARIO=:TIPO_REGISTRO_FITOSANITARIO,'
      '    PREPARABLE=:PREPARABLE,'
      '    TIPO_IBAE=:TIPO_IBAE,'
      '    LITROS_POR_UNIDAD=:LITROS_POR_UNIDAD,'
      '    Z_RIBETE_DEFECTO=:Z_RIBETE_DEFECTO,'
      '    Z_LON_COLOR_1=:Z_LON_COLOR_1,'
      '    Z_LON_COLOR_2=:Z_LON_COLOR_2,'
      '    Z_LON_COLOR_3=:Z_LON_COLOR_3,'
      '    FORMULA_DEFECTO=:FORMULA_DEFECTO,'
      '    TIPO_IMPUESTO_ADICIONAL=:TIPO_IMPUESTO_ADICIONAL,'
      
        '    GENERAR_PEDIDO_COMPRA_SIEMPRE=:GENERAR_PEDIDO_COMPRA_SIEMPRE' +
        ','
      '    SECCION=:SECCION,'
      '    FACTOR_UNIDAD=:FACTOR_UNIDAD,'
      '    NO_APLICA_DESC_LINEA_CLIENTE=:NO_APLICA_DESC_LINEA_CLIENTE,'
      '    ALTO=:ALTO,'
      '    ANCHO=:ANCHO,'
      '    FONDO=:FONDO,'
      '    FECHA_ALTA=:FECHA_ALTA,'
      '    KG_PLASTICO_VIRGEN=:KG_PLASTICO_VIRGEN,'
      '    IMPORTE_IEPNR=:IMPORTE_IEPNR,'
      '    ECOTASA=:ECOTASA,'
      '    TASA_DE_DESTRUCCION=:TASA_DE_DESTRUCCION,'
      '    PASTADAS=:PASTADAS,'
      '    PASTADA_CANT_ETIQUETAS=:PASTADA_CANT_ETIQUETAS,'
      '    INFLUYE_MARGEN=:INFLUYE_MARGEN,'
      '    PARETO=:PARETO,'
      '    ESTRATEGIA_COMPRA=:ESTRATEGIA_COMPRA,'
      '    IEPNR_CLAVE_PRODUCTO=:IEPNR_CLAVE_PRODUCTO,'
      '    IEPNR_KILOGRAMOS=:IEPNR_KILOGRAMOS,'
      
        '    IEPNR_KILOGRAMOS_NO_RECICLADOS=:IEPNR_KILOGRAMOS_NO_RECICLAD' +
        'OS,'
      '    REQUIERE_LOTE_SIMPLE=:REQUIERE_LOTE_SIMPLE'
      '    /*,BLISTE=_BLISTER*/'
      'WHERE'
      '    EMPRESA=:EMPRESA AND'
      '    EJERCICIO=:EJERCICIO AND'
      '    CANAL=:CANAL AND'
      '    ARTICULO=:ARTICULO')
    DeleteSQL.Strings = (
      'DELETE FROM VER_ARTICULOS_CUENTAS'
      'WHERE'
      '    EMPRESA=:EMPRESA AND'
      '    EJERCICIO=:EJERCICIO AND'
      '    CANAL=:CANAL AND'
      '    ARTICULO=:ARTICULO')
    FetchRowSQL.Strings = (
      'SELECT * FROM VER_ARTICULOS_CUENTAS'
      'WHERE'
      '    EMPRESA=:EMPRESA AND'
      '    EJERCICIO=:EJERCICIO AND'
      '    CANAL=:CANAL AND'
      '    ARTICULO=:ARTICULO')
    Left = 160
    Top = 24
  end
  object QMArticuloTarifas: TFDQuery
    OnCalcFields = QMArticuloTarifasCalcFields
    MasterSource = DSQCabecera
    MasterFields = 'EMPRESA;EJERCICIO;CANAL;ID_A'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUQMArticuloTarifas
    SQL.Strings = (
      'SELECT * FROM VER_ART_TARIFAS_PRECIOS'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL AND'
      'ID_A = :ID_A AND'
      'ACTIVA = 1'
      'ORDER BY TARIFA, UNID_MINIMAS')
    Left = 288
    Top = 200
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
        Name = 'ID_A'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object QMArticuloTarifasEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QMArticuloTarifasEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QMArticuloTarifasCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QMArticuloTarifasTARIFA: TStringField
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object QMArticuloTarifasARTICULO: TStringField
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Size = 15
    end
    object QMArticuloTarifasBARRAS: TStringField
      FieldName = 'BARRAS'
      Origin = 'BARRAS'
      Size = 25
    end
    object QMArticuloTarifasTITULO_ARTICULO: TStringField
      FieldName = 'TITULO_ARTICULO'
      Origin = 'TITULO_ARTICULO'
      Size = 256
    end
    object QMArticuloTarifasFAMILIA: TStringField
      FieldName = 'FAMILIA'
      Origin = 'FAMILIA'
      Size = 5
    end
    object QMArticuloTarifasSUBFAMILIA: TStringField
      FieldName = 'SUBFAMILIA'
      Origin = 'SUBFAMILIA'
      Size = 5
    end
    object QMArticuloTarifasLINEA: TIntegerField
      FieldName = 'LINEA'
      Origin = 'LINEA'
    end
    object QMArticuloTarifasCALCULO: TSmallintField
      FieldName = 'CALCULO'
      Origin = 'CALCULO'
    end
    object QMArticuloTarifasTITULO_CALCULO: TStringField
      FieldName = 'TITULO_CALCULO'
      Origin = 'TITULO_CALCULO'
      Size = 60
    end
    object QMArticuloTarifasUNID_MINIMAS: TFloatField
      FieldName = 'UNID_MINIMAS'
      Origin = 'UNID_MINIMAS'
    end
    object QMArticuloTarifasUNID_MAXIMAS: TFloatField
      FieldName = 'UNID_MAXIMAS'
      Origin = 'UNID_MAXIMAS'
    end
    object QMArticuloTarifasPRECIO_BASE: TFloatField
      FieldName = 'PRECIO_BASE'
      Origin = 'PRECIO_BASE'
    end
    object QMArticuloTarifasPRECIO_VENTA: TFloatField
      FieldName = 'PRECIO_VENTA'
      Origin = 'PRECIO_VENTA'
    end
    object QMArticuloTarifasMARGEN_PC: TFloatField
      FieldName = 'MARGEN_PC'
      Origin = 'MARGEN_PC'
    end
    object QMArticuloTarifasMARGEN_PV: TFloatField
      FieldName = 'MARGEN_PV'
      Origin = 'MARGEN_PV'
    end
    object QMArticuloTarifasCOMISION: TFloatField
      FieldName = 'COMISION'
      Origin = 'COMISION'
    end
    object QMArticuloTarifasBLOQUEADO: TSmallintField
      FieldName = 'BLOQUEADO'
      Origin = 'BLOQUEADO'
    end
    object QMArticuloTarifasMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object QMArticuloTarifasACTIVA: TSmallintField
      FieldName = 'ACTIVA'
      Origin = 'ACTIVA'
    end
    object QMArticuloTarifasMARGEN: TCurrencyField
      FieldName = 'MARGEN'
      Origin = 'MARGEN'
      OnChange = QMArticuloTarifasMARGENChange
    end
    object QMArticuloTarifasID_A: TIntegerField
      FieldName = 'ID_A'
      Origin = 'ID_A'
    end
    object QMArticuloTarifasFABRICANTE: TIntegerField
      FieldName = 'FABRICANTE'
      Origin = 'FABRICANTE'
    end
    object QMArticuloTarifasDISPONIBILIDAD: TSmallintField
      FieldName = 'DISPONIBILIDAD'
      Origin = 'DISPONIBILIDAD'
    end
    object QMArticuloTarifasDESCUENTO_COMPRA: TCurrencyField
      FieldName = 'DESCUENTO_COMPRA'
      Origin = 'DESCUENTO_COMPRA'
    end
    object QMArticuloTarifasDESCUENTO_COMPRA_2: TCurrencyField
      FieldName = 'DESCUENTO_COMPRA_2'
      Origin = 'DESCUENTO_COMPRA_2'
    end
    object QMArticuloTarifasDESCUENTO_COMPRA_3: TCurrencyField
      FieldName = 'DESCUENTO_COMPRA_3'
      Origin = 'DESCUENTO_COMPRA_3'
    end
    object QMArticuloTarifasPRECIO_COMPRA: TFloatField
      FieldName = 'PRECIO_COMPRA'
      Origin = 'PRECIO_COMPRA'
    end
    object QMArticuloTarifasPRECIO_COSTE: TFloatField
      FieldName = 'PRECIO_COSTE'
      Origin = 'PRECIO_COSTE'
    end
    object QMArticuloTarifasBAJA: TSmallintField
      FieldName = 'BAJA'
      Origin = 'BAJA'
    end
    object QMArticuloTarifasCODIGO_ARTICULO_TARIFA: TStringField
      FieldName = 'CODIGO_ARTICULO_TARIFA'
      Origin = 'CODIGO_ARTICULO_TARIFA'
      Size = 40
    end
    object QMArticuloTarifasIVA_INCLUIDO: TSmallintField
      FieldName = 'IVA_INCLUIDO'
      Origin = 'IVA_INCLUIDO'
    end
    object QMArticuloTarifasTIPO_IVA: TSmallintField
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
    end
    object QMArticuloTarifasP_IVA: TCurrencyField
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
      DisplayFormat = '0.00%'
      currency = False
    end
    object QMArticuloTarifasALFA_1: TStringField
      FieldName = 'ALFA_1'
      Origin = 'ALFA_1'
      Size = 40
    end
    object QMArticuloTarifasALFA_2: TStringField
      FieldName = 'ALFA_2'
      Origin = 'ALFA_2'
      Size = 40
    end
    object QMArticuloTarifasALFA_3: TStringField
      FieldName = 'ALFA_3'
      Origin = 'ALFA_3'
      Size = 40
    end
    object QMArticuloTarifasALFA_4: TStringField
      FieldName = 'ALFA_4'
      Origin = 'ALFA_4'
      Size = 40
    end
    object QMArticuloTarifasALFA_5: TStringField
      FieldName = 'ALFA_5'
      Origin = 'ALFA_5'
      Size = 40
    end
    object QMArticuloTarifasALFA_6: TStringField
      FieldName = 'ALFA_6'
      Origin = 'ALFA_6'
      Size = 40
    end
    object QMArticuloTarifasALFA_7: TStringField
      FieldName = 'ALFA_7'
      Origin = 'ALFA_7'
      Size = 40
    end
    object QMArticuloTarifasALFA_8: TStringField
      FieldName = 'ALFA_8'
      Origin = 'ALFA_8'
      Size = 40
    end
    object QMArticuloTarifasBLISTER: TStringField
      FieldName = 'BLISTER'
      Origin = 'BLISTER'
      Size = 15
    end
    object QMArticuloTarifasTITULO_BLISTER: TStringField
      FieldName = 'TITULO_BLISTER'
      Origin = 'TITULO_BLISTER'
      Size = 256
    end
    object QMArticuloTarifasP_COSTE_BLISTER: TFloatField
      FieldName = 'P_COSTE_BLISTER'
      Origin = 'P_COSTE_BLISTER'
    end
    object QMArticuloTarifasBloq: TStringField
      FieldKind = fkCalculated
      FieldName = 'Bloq'
      Calculated = True
    end
    object QMArticuloTarifasPRECIO_VENTA_MONEDA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'PRECIO_VENTA_MONEDA'
      OnGetText = QMArticuloTarifasPRECIO_VENTA_MONEDAGetText
      OnSetText = QMArticuloTarifasPRECIO_VENTA_MONEDASetText
      Calculated = True
    end
  end
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforePost = QCabeceraBeforePost
    AfterPost = QCabeceraAfterPost
    BeforeDelete = QCabeceraBeforeDelete
    AfterScroll = QCabeceraAfterScroll
    OnNewRecord = QCabeceraNewRecord
    OnPostError = QCabeceraPostError
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateOptions.KeyFields = 'ID_C_A'
    SQL.Strings = (
      'SELECT * FROM VER_ARTICULOS_CUENTAS'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL AND'
      'FAMILIA <> :FAMILIA'
      '')
    Left = 64
    Top = 27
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
        Name = 'FAMILIA'
        DataType = ftString
        ParamType = ptInput
        Size = 5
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
    object QCabeceraARTICULO: TStringField
      DisplayLabel = 'Articulo'
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Size = 15
    end
    object QCabeceraTITULO: TStringField
      DisplayLabel = 'Titulo'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QCabeceraTITULO_LARGO: TStringField
      DisplayLabel = 'Titulo Largo'
      FieldName = 'TITULO_LARGO'
      Origin = 'TITULO_LARGO'
      Size = 256
    end
    object QCabeceraID_FAMILIA: TIntegerField
      DisplayLabel = 'Influye Margen'
      FieldName = 'ID_FAMILIA'
      Origin = 'ID_FAMILIA'
    end
    object QCabeceraFAMILIA: TStringField
      DisplayLabel = 'Familia'
      FieldName = 'FAMILIA'
      Origin = 'FAMILIA'
      Size = 5
    end
    object QCabeceraID_SUBFAMILIA: TIntegerField
      DisplayLabel = 'Influye Margen'
      FieldName = 'ID_SUBFAMILIA'
      Origin = 'ID_SUBFAMILIA'
    end
    object QCabeceraSUBFAMILIA: TStringField
      DisplayLabel = 'Subfamilia'
      FieldName = 'SUBFAMILIA'
      Origin = 'SUBFAMILIA'
      Size = 5
    end
    object QCabeceraP_COSTE: TFloatField
      DisplayLabel = 'P. Coste'
      FieldName = 'P_COSTE'
      Origin = 'P_COSTE'
    end
    object QCabeceraABIERTO: TSmallintField
      DisplayLabel = 'Abierto'
      FieldName = 'ABIERTO'
      Origin = 'ABIERTO'
    end
    object QCabeceraVIRTUAL: TSmallintField
      DisplayLabel = 'Virtual'
      FieldName = 'VIRTUAL'
      Origin = 'VIRTUAL'
    end
    object QCabeceraCONTROL_STOCK: TSmallintField
      DisplayLabel = 'Ctrol. Stock'
      FieldName = 'CONTROL_STOCK'
      Origin = 'CONTROL_STOCK'
    end
    object QCabeceraPAIS: TStringField
      DisplayLabel = 'Pais'
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
    end
    object QCabeceraTIPO_IVA: TSmallintField
      DisplayLabel = 'Tipo IVA'
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
    end
    object QCabeceraCTA_COMPRAS: TStringField
      DisplayLabel = 'Cta. Compras'
      FieldName = 'CTA_COMPRAS'
      Origin = 'CTA_COMPRAS'
      Size = 15
    end
    object QCabeceraCTA_VENTAS: TStringField
      DisplayLabel = 'Cta. Ventas'
      FieldName = 'CTA_VENTAS'
      Origin = 'CTA_VENTAS'
      Size = 15
    end
    object QCabeceraCTA_DEVOLUCION_COMPRAS: TStringField
      DisplayLabel = 'Cta. Dev. Compra'
      FieldName = 'CTA_DEVOLUCION_COMPRAS'
      Origin = 'CTA_DEVOLUCION_COMPRAS'
      Size = 15
    end
    object QCabeceraCTA_DEVOLUCION_VENTAS: TStringField
      DisplayLabel = 'Cta. Dev. Venta'
      FieldName = 'CTA_DEVOLUCION_VENTAS'
      Origin = 'CTA_DEVOLUCION_VENTAS'
      Size = 15
    end
    object QCabeceraCTA_ABONO_COMPRAS: TStringField
      DisplayLabel = 'Cta. Abono. Compra'
      FieldName = 'CTA_ABONO_COMPRAS'
      Origin = 'CTA_ABONO_COMPRAS'
      Size = 15
    end
    object QCabeceraCTA_ABONO_VENTAS: TStringField
      DisplayLabel = 'Cta. Abono Venta'
      FieldName = 'CTA_ABONO_VENTAS'
      Origin = 'CTA_ABONO_VENTAS'
      Size = 15
    end
    object QCabeceraENTRADA: TIntegerField
      DisplayLabel = 'Entrada'
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QCabeceraUNIDADES: TStringField
      DisplayLabel = 'Unidades'
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
      Size = 2
    end
    object QCabeceraTITULO_CORTO: TStringField
      DisplayLabel = 'Titulo Corto'
      FieldName = 'TITULO_CORTO'
      Origin = 'TITULO_CORTO'
    end
    object QCabeceraNOTAS: TMemoField
      DisplayLabel = 'Notas'
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QCabeceraDISPONIBILIDAD: TSmallintField
      DisplayLabel = 'Disp.'
      FieldName = 'DISPONIBILIDAD'
      Origin = 'DISPONIBILIDAD'
    end
    object QCabeceraACTUALIZA_VENTA: TSmallintField
      DisplayLabel = 'Act. Venta'
      FieldName = 'ACTUALIZA_VENTA'
      Origin = 'ACTUALIZA_VENTA'
    end
    object QCabeceraPTO_VERDE: TFloatField
      DisplayLabel = 'Pto. Verde'
      FieldName = 'PTO_VERDE'
      Origin = 'PTO_VERDE'
    end
    object QCabeceraCONTROLA_MEDIDAS: TIntegerField
      DisplayLabel = 'Ctrol. Medidas'
      FieldName = 'CONTROLA_MEDIDAS'
      Origin = 'CONTROLA_MEDIDAS'
    end
    object QCabeceraSERIALIZADO: TSmallintField
      DisplayLabel = 'Serializado'
      FieldName = 'SERIALIZADO'
      Origin = 'SERIALIZADO'
    end
    object QCabeceraGARANTIA: TSmallintField
      DisplayLabel = 'Garantia'
      FieldName = 'GARANTIA'
      Origin = 'GARANTIA'
    end
    object QCabeceraPRODUCCION: TSmallintField
      DisplayLabel = 'Prod.'
      FieldName = 'PRODUCCION'
      Origin = 'PRODUCCION'
    end
    object QCabeceraDESCUENTO: TCurrencyField
      DisplayLabel = 'Desc. 1'
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
    end
    object QCabeceraDESCUENTO_2: TCurrencyField
      DisplayLabel = 'Desc. 2'
      FieldName = 'DESCUENTO_2'
      Origin = 'DESCUENTO_2'
    end
    object QCabeceraDESCUENTO_3: TCurrencyField
      DisplayLabel = 'Desc. 3'
      FieldName = 'DESCUENTO_3'
      Origin = 'DESCUENTO_3'
    end
    object QCabeceraIVA_ESCANDALLO: TSmallintField
      DisplayLabel = 'IVA Escand.'
      FieldName = 'IVA_ESCANDALLO'
      Origin = 'IVA_ESCANDALLO'
    end
    object QCabeceraPVP_POR_UD_SECUNDARIA: TSmallintField
      DisplayLabel = 'PVP. x Uds. Sec.'
      FieldName = 'PVP_POR_UD_SECUNDARIA'
      Origin = 'PVP_POR_UD_SECUNDARIA'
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
      DisplayLabel = 'Alfa 4'
      FieldName = 'ALFA_4'
      Origin = 'ALFA_4'
      Size = 40
    end
    object QCabeceraALFA_5: TStringField
      DisplayLabel = 'Alfa 5'
      FieldName = 'ALFA_5'
      Origin = 'ALFA_5'
      Size = 40
    end
    object QCabeceraALFA_6: TStringField
      DisplayLabel = 'Alfa 6'
      FieldName = 'ALFA_6'
      Origin = 'ALFA_6'
      Size = 40
    end
    object QCabeceraALFA_7: TStringField
      DisplayLabel = 'Alfa 7'
      FieldName = 'ALFA_7'
      Origin = 'ALFA_7'
      Size = 40
    end
    object QCabeceraALFA_8: TStringField
      DisplayLabel = 'Alfa 8'
      FieldName = 'ALFA_8'
      Origin = 'ALFA_8'
      Size = 40
    end
    object QCabeceraSERIALIZADO_KRI: TSmallintField
      DisplayLabel = 'Serializado'
      FieldName = 'SERIALIZADO_KRI'
      Origin = 'SERIALIZADO_KRI'
    end
    object QCabeceraLOTES_KRI: TSmallintField
      DisplayLabel = 'Loteable'
      FieldName = 'LOTES_KRI'
      Origin = 'LOTES_KRI'
    end
    object QCabeceraLOTES: TSmallintField
      DisplayLabel = 'Loteable'
      FieldName = 'LOTES'
      Origin = 'LOTES'
    end
    object QCabeceraMULTIPLO_1: TFloatField
      DisplayLabel = 'Mult. 1'
      FieldName = 'MULTIPLO_1'
      Origin = 'MULTIPLO_1'
    end
    object QCabeceraMULTIPLO_2: TFloatField
      DisplayLabel = 'Mult. 2'
      FieldName = 'MULTIPLO_2'
      Origin = 'MULTIPLO_2'
    end
    object QCabeceraMULTIPLO_3: TFloatField
      DisplayLabel = 'Mult. 3'
      FieldName = 'MULTIPLO_3'
      Origin = 'MULTIPLO_3'
    end
    object QCabeceraMULTIPLO_4: TFloatField
      DisplayLabel = 'Mult. 4'
      FieldName = 'MULTIPLO_4'
      Origin = 'MULTIPLO_4'
    end
    object QCabeceraFACTOR_ESCALA: TFloatField
      DisplayLabel = 'Fact. Escala'
      FieldName = 'FACTOR_ESCALA'
      Origin = 'FACTOR_ESCALA'
    end
    object QCabeceraUD_MINIMO_COMPRA: TFloatField
      DisplayLabel = 'Uds. Min. Compra'
      FieldName = 'UD_MINIMO_COMPRA'
      Origin = 'UD_MINIMO_COMPRA'
    end
    object QCabeceraUD_MINIMO_VENTA: TFloatField
      DisplayLabel = 'Uds. Min. Venta'
      FieldName = 'UD_MINIMO_VENTA'
      Origin = 'UD_MINIMO_VENTA'
    end
    object QCabeceraID_A_M_C_T: TIntegerField
      DisplayLabel = 'ID Mod.'
      FieldName = 'ID_A_M_C_T'
      Origin = 'ID_A_M_C_T'
    end
    object QCabeceraID_A: TIntegerField
      DisplayLabel = 'ID Art.'
      FieldName = 'ID_A'
      Origin = 'ID_A'
    end
    object QCabeceraID_C_A: TIntegerField
      DisplayLabel = 'ID Art. Cta.'
      FieldName = 'ID_C_A'
      Origin = 'ID_C_A'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object QCabeceraIMAGEN: TIntegerField
      DisplayLabel = 'Imagen'
      FieldName = 'IMAGEN'
      Origin = 'IMAGEN'
    end
    object QCabeceraID_GALERIA: TIntegerField
      DisplayLabel = 'Id Galeria'
      FieldName = 'ID_GALERIA'
      Origin = 'ID_GALERIA'
    end
    object QCabeceraCODIGO_INTRA: TStringField
      DisplayLabel = 'Cod. Intra.'
      FieldName = 'CODIGO_INTRA'
      Origin = 'CODIGO_INTRA'
      FixedChar = True
      Size = 10
    end
    object QCabeceraPESO: TFloatField
      DisplayLabel = 'Peso'
      FieldName = 'PESO'
      Origin = 'PESO'
    end
    object QCabeceraUBICABLE: TSmallintField
      DisplayLabel = 'Ubicable'
      FieldName = 'UBICABLE'
      Origin = 'UBICABLE'
    end
    object QCabeceraVOLUMEN_UNIT: TFloatField
      DisplayLabel = 'Vol. Unit.'
      FieldName = 'VOLUMEN_UNIT'
      Origin = 'VOLUMEN_UNIT'
    end
    object QCabeceraDIAMETRO_UNIT: TFloatField
      DisplayLabel = 'Diam. Unit.'
      FieldName = 'DIAMETRO_UNIT'
      Origin = 'DIAMETRO_UNIT'
    end
    object QCabeceraDEFECTO_UD_SECUNDARIA: TFloatField
      DisplayLabel = 'Def. Uds. Sec.'
      FieldName = 'DEFECTO_UD_SECUNDARIA'
      Origin = 'DEFECTO_UD_SECUNDARIA'
    end
    object QCabeceraNOTAS_COMPRAS: TMemoField
      DisplayLabel = 'Notas Compra'
      FieldName = 'NOTAS_COMPRAS'
      Origin = 'NOTAS_COMPRAS'
      BlobType = ftMemo
    end
    object QCabeceraNOTAS_VENTAS: TMemoField
      DisplayLabel = 'Notas Venta'
      FieldName = 'NOTAS_VENTAS'
      Origin = 'NOTAS_VENTAS'
      BlobType = ftMemo
    end
    object QCabeceraNO_CALCULA_STOCKMINMAX: TSmallintField
      DisplayLabel = 'No Calc. Stock Min./Max.'
      FieldName = 'NO_CALCULA_STOCKMINMAX'
      Origin = 'NO_CALCULA_STOCKMINMAX'
    end
    object QCabeceraCRC_NOTAS: TStringField
      DisplayLabel = 'CRC Notas'
      FieldName = 'CRC_NOTAS'
      Origin = 'CRC_NOTAS'
      Size = 15
    end
    object QCabeceraCRC_NOTAS_COMPRAS: TStringField
      DisplayLabel = 'CRC Notas Compra'
      FieldName = 'CRC_NOTAS_COMPRAS'
      Origin = 'CRC_NOTAS_COMPRAS'
      Size = 15
    end
    object QCabeceraCRC_NOTAS_VENTAS: TStringField
      DisplayLabel = 'CRC Notas Venta'
      FieldName = 'CRC_NOTAS_VENTAS'
      Origin = 'CRC_NOTAS_VENTAS'
      Size = 15
    end
    object QCabeceraANTICIPO: TSmallintField
      DisplayLabel = 'Anticipo'
      FieldName = 'ANTICIPO'
      Origin = 'ANTICIPO'
    end
    object QCabeceraANTICIPO_CONTADO: TSmallintField
      DisplayLabel = 'Anticipo Contado'
      FieldName = 'ANTICIPO_CONTADO'
      Origin = 'ANTICIPO_CONTADO'
    end
    object QCabeceraANTICIPO_PREG_DATOS: TSmallintField
      DisplayLabel = 'Anticipo Preg. Datos'
      FieldName = 'ANTICIPO_PREG_DATOS'
      Origin = 'ANTICIPO_PREG_DATOS'
    end
    object QCabeceraWEB: TSmallintField
      DisplayLabel = 'Web'
      FieldName = 'WEB'
      Origin = 'WEB'
    end
    object QCabeceraFABRICANTE: TIntegerField
      DisplayLabel = 'Fabricante'
      FieldName = 'FABRICANTE'
      Origin = 'FABRICANTE'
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
    object QCabeceraTIPO_CLAVE_ADR: TIntegerField
      DisplayLabel = 'Tipo Clave ADR'
      FieldName = 'TIPO_CLAVE_ADR'
      Origin = 'TIPO_CLAVE_ADR'
    end
    object QCabeceraCANTIDAD_LIMITADA: TSmallintField
      DisplayLabel = 'Cant. Lim.'
      FieldName = 'CANTIDAD_LIMITADA'
      Origin = 'CANTIDAD_LIMITADA'
    end
    object QCabeceraTIPO_ARTICULO_TYC: TStringField
      DisplayLabel = 'Tipo Art.'
      FieldName = 'TIPO_ARTICULO_TYC'
      Origin = 'TIPO_ARTICULO_TYC'
      Size = 3
    end
    object QCabeceraZ_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'Z_MODELO'
      Origin = 'Z_MODELO'
      FixedChar = True
      Size = 5
    end
    object QCabeceraZ_LINEA: TFloatField
      DisplayLabel = 'Linea'
      FieldName = 'Z_LINEA'
      Origin = 'Z_LINEA'
    end
    object QCabeceraZ_SALIDA: TFloatField
      DisplayLabel = 'Salida'
      FieldName = 'Z_SALIDA'
      Origin = 'Z_SALIDA'
    end
    object QCabeceraZ_ARMAZON: TStringField
      DisplayLabel = 'Armazon'
      FieldName = 'Z_ARMAZON'
      Origin = 'Z_ARMAZON'
      Size = 15
    end
    object QCabeceraZ_LONA: TStringField
      DisplayLabel = 'Lona'
      FieldName = 'Z_LONA'
      Origin = 'Z_LONA'
      Size = 15
    end
    object QCabeceraZ_LONA_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'Z_LONA_TIPO'
      Origin = 'Z_LONA_TIPO'
      Size = 3
    end
    object QCabeceraZ_LONA_FORMA: TStringField
      DisplayLabel = 'Forma'
      FieldName = 'Z_LONA_FORMA'
      Origin = 'Z_LONA_FORMA'
      Size = 3
    end
    object QCabeceraZ_LONA_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'Z_LONA_MODELO'
      Origin = 'Z_LONA_MODELO'
      Size = 10
    end
    object QCabeceraZ_LONA_CONFECCION: TStringField
      DisplayLabel = 'Confexxion'
      FieldName = 'Z_LONA_CONFECCION'
      Origin = 'Z_LONA_CONFECCION'
      Size = 3
    end
    object QCabeceraZ_LACADO: TSmallintField
      DisplayLabel = 'Lacado'
      FieldName = 'Z_LACADO'
      Origin = 'Z_LACADO'
    end
    object QCabeceraZ_TIPO_LACADO: TStringField
      DisplayLabel = 'Tipo Lacado'
      FieldName = 'Z_TIPO_LACADO'
      Origin = 'Z_TIPO_LACADO'
      FixedChar = True
      Size = 2
    end
    object QCabeceraZ_CORTE: TSmallintField
      DisplayLabel = 'Corte'
      FieldName = 'Z_CORTE'
      Origin = 'Z_CORTE'
    end
    object QCabeceraZ_QUITAR_SI_HAY_MOTOR: TSmallintField
      DisplayLabel = 'Quitar Si Hay Motor'
      FieldName = 'Z_QUITAR_SI_HAY_MOTOR'
      Origin = 'Z_QUITAR_SI_HAY_MOTOR'
    end
    object QCabeceraZ_SUSTITUTO: TStringField
      DisplayLabel = 'Sustituto'
      FieldName = 'Z_SUSTITUTO'
      Origin = 'Z_SUSTITUTO'
      Size = 15
    end
    object QCabeceraZ_KIT_TIPO: TStringField
      DisplayLabel = 'Tipo KIT'
      FieldName = 'Z_KIT_TIPO'
      Origin = 'Z_KIT_TIPO'
      Size = 3
    end
    object QCabeceraZ_PREPARABLE: TSmallintField
      DisplayLabel = 'Preparable'
      FieldName = 'Z_PREPARABLE'
      Origin = 'Z_PREPARABLE'
    end
    object QCabeceraZ_MERMA: TCurrencyField
      DisplayLabel = 'Merma'
      FieldName = 'Z_MERMA'
      Origin = 'Z_MERMA'
    end
    object QCabeceraZ_FORZAR_LACADO_SN: TSmallintField
      DisplayLabel = 'Forzar Lacado SN'
      FieldName = 'Z_FORZAR_LACADO_SN'
      Origin = 'Z_FORZAR_LACADO_SN'
    end
    object QCabeceraZ_TIPO_LACADO_FORZADO: TStringField
      DisplayLabel = 'Tipo Lacado Forzado'
      FieldName = 'Z_TIPO_LACADO_FORZADO'
      Origin = 'Z_TIPO_LACADO_FORZADO'
      Size = 2
    end
    object QCabeceraCOMPONENTE_MOTOR: TSmallintField
      DisplayLabel = 'Componente Motor'
      FieldName = 'COMPONENTE_MOTOR'
      Origin = 'COMPONENTE_MOTOR'
    end
    object QCabeceraULT_MODIFICACION: TSQLTimeStampField
      DisplayLabel = 'Ult. Mod.'
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
    end
    object QCabeceraZ_LAM_ANCHO: TFloatField
      DisplayLabel = 'Lam. Ancho'
      FieldName = 'Z_LAM_ANCHO'
      Origin = 'Z_LAM_ANCHO'
    end
    object QCabeceraZ_LAM_LARGO: TFloatField
      DisplayLabel = 'Lam. Largo'
      FieldName = 'Z_LAM_LARGO'
      Origin = 'Z_LAM_LARGO'
    end
    object QCabeceraZ_LAM_COLOR: TStringField
      DisplayLabel = 'Lam. Color'
      FieldName = 'Z_LAM_COLOR'
      Origin = 'Z_LAM_COLOR'
      FixedChar = True
      Size = 2
    end
    object QCabeceraSUBTIPO_ARTICULO_TYC: TStringField
      DisplayLabel = 'Subtipo'
      FieldName = 'SUBTIPO_ARTICULO_TYC'
      Origin = 'SUBTIPO_ARTICULO_TYC'
      Size = 3
    end
    object QCabeceraEXPORTAR: TSmallintField
      DisplayLabel = 'Exportar'
      FieldName = 'EXPORTAR'
      Origin = 'EXPORTAR'
    end
    object QCabeceraCOSTE_ADICIONAL: TFloatField
      DisplayLabel = 'Coste Adic.'
      FieldName = 'COSTE_ADICIONAL'
      Origin = 'COSTE_ADICIONAL'
    end
    object QCabeceraZ_QUITAR_SI_ES_MANUAL: TSmallintField
      DisplayLabel = 'Quitar si es manual'
      FieldName = 'Z_QUITAR_SI_ES_MANUAL'
      Origin = 'Z_QUITAR_SI_ES_MANUAL'
    end
    object QCabeceraID_MARCA: TIntegerField
      DisplayLabel = 'Id Marca'
      FieldName = 'ID_MARCA'
      Origin = 'ID_MARCA'
    end
    object QCabeceraMARCA: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'MARCA'
      Origin = 'MARCA'
      Size = 5
    end
    object QCabeceraTITULO_MARCA: TStringField
      DisplayLabel = 'Titulo Marca'
      FieldName = 'TITULO_MARCA'
      Origin = 'TITULO_MARCA'
      Size = 60
    end
    object QCabeceraPMP: TFloatField
      DisplayLabel = 'P.M.P.'
      FieldName = 'PMP'
      Origin = 'PMP'
    end
    object QCabeceraPRECIO_MERCADO: TFloatField
      DisplayLabel = 'P. Mercado'
      FieldName = 'PRECIO_MERCADO'
      Origin = 'PRECIO_MERCADO'
    end
    object QCabeceraCOD_COLOR_HILO: TStringField
      DisplayLabel = 'Color Hilo'
      FieldName = 'COD_COLOR_HILO'
      Origin = 'COD_COLOR_HILO'
      Size = 3
    end
    object QCabeceraID_A_M: TIntegerField
      DisplayLabel = 'Id Modelo'
      FieldName = 'ID_A_M'
      Origin = 'ID_A_M'
    end
    object QCabeceraBLOQUEO_COMPRAS: TSmallintField
      DisplayLabel = 'Bloqueo Compras'
      FieldName = 'BLOQUEO_COMPRAS'
      Origin = 'BLOQUEO_COMPRAS'
    end
    object QCabeceraMOTIVO_BLOQUEO_COMPRAS: TStringField
      DisplayLabel = 'Motivo Bloqueo Compras'
      FieldName = 'MOTIVO_BLOQUEO_COMPRAS'
      Origin = 'MOTIVO_BLOQUEO_COMPRAS'
      Size = 40
    end
    object QCabeceraBLOQUEO_VENTAS: TSmallintField
      DisplayLabel = 'Bloqueo Ventas'
      FieldName = 'BLOQUEO_VENTAS'
      Origin = 'BLOQUEO_VENTAS'
    end
    object QCabeceraMOTIVO_BLOQUEO_VENTAS: TStringField
      DisplayLabel = 'Motivo Bloqueo Ventas'
      FieldName = 'MOTIVO_BLOQUEO_VENTAS'
      Origin = 'MOTIVO_BLOQUEO_VENTAS'
      Size = 40
    end
    object QCabeceraADR_PACKAGE: TStringField
      DisplayLabel = 'Bulto ADR'
      FieldName = 'ADR_PACKAGE'
      Origin = 'ADR_PACKAGE'
      Size = 40
    end
    object QCabeceraTIPO_ARTICULO: TStringField
      DisplayLabel = 'Tipo Art'#237'culo'
      FieldName = 'TIPO_ARTICULO'
      Origin = 'TIPO_ARTICULO'
      FixedChar = True
      Size = 3
    end
    object QCabeceraTIPO_REGISTRO_FITOSANITARIO: TStringField
      DisplayLabel = 'Tipo Reg. Fitosanitario'
      FieldName = 'TIPO_REGISTRO_FITOSANITARIO'
      Origin = 'TIPO_REGISTRO_FITOSANITARIO'
      FixedChar = True
      Size = 1
    end
    object QCabeceraPREPARABLE: TSmallintField
      DisplayLabel = 'Preparable'
      FieldName = 'PREPARABLE'
      Origin = 'PREPARABLE'
    end
    object QCabeceraTIPO_IBAE: TSmallintField
      DisplayLabel = 'Tipo IBAE'
      FieldName = 'TIPO_IBAE'
      Origin = 'TIPO_IBAE'
    end
    object QCabeceraLITROS_POR_UNIDAD: TFloatField
      FieldName = 'LITROS_POR_UNIDAD'
      Origin = 'LITROS_POR_UNIDAD'
    end
    object QCabeceraZ_RIBETE_DEFECTO: TStringField
      FieldName = 'Z_RIBETE_DEFECTO'
      Origin = 'Z_RIBETE_DEFECTO'
      Size = 3
    end
    object QCabeceraZ_LON_COLOR_1: TStringField
      FieldName = 'Z_LON_COLOR_1'
      Origin = 'Z_LON_COLOR_1'
      Size = 5
    end
    object QCabeceraZ_LON_COLOR_2: TStringField
      FieldName = 'Z_LON_COLOR_2'
      Origin = 'Z_LON_COLOR_2'
      Size = 5
    end
    object QCabeceraZ_LON_COLOR_3: TStringField
      FieldName = 'Z_LON_COLOR_3'
      Origin = 'Z_LON_COLOR_3'
      Size = 5
    end
    object QCabeceraFORMULA_DEFECTO: TIntegerField
      FieldName = 'FORMULA_DEFECTO'
      Origin = 'FORMULA_DEFECTO'
    end
    object QCabeceraTIPO_IMPUESTO_ADICIONAL: TSmallintField
      FieldName = 'TIPO_IMPUESTO_ADICIONAL'
      Origin = 'TIPO_IMPUESTO_ADICIONAL'
    end
    object QCabeceraGENERAR_PEDIDO_COMPRA_SIEMPRE: TSmallintField
      FieldName = 'GENERAR_PEDIDO_COMPRA_SIEMPRE'
      Origin = 'GENERAR_PEDIDO_COMPRA_SIEMPRE'
    end
    object QCabeceraSECCION: TStringField
      FieldName = 'SECCION'
      Origin = 'SECCION'
      FixedChar = True
      Size = 3
    end
    object QCabeceraFACTOR_UNIDAD: TFloatField
      FieldName = 'FACTOR_UNIDAD'
      Origin = 'FACTOR_UNIDAD'
    end
    object QCabeceraNO_APLICA_DESC_LINEA_CLIENTE: TSmallintField
      FieldName = 'NO_APLICA_DESC_LINEA_CLIENTE'
      Origin = 'NO_APLICA_DESC_LINEA_CLIENTE'
    end
    object QCabeceraALTO: TFloatField
      FieldName = 'ALTO'
      Origin = 'ALTO'
    end
    object QCabeceraANCHO: TFloatField
      FieldName = 'ANCHO'
      Origin = 'ANCHO'
    end
    object QCabeceraFONDO: TFloatField
      FieldName = 'FONDO'
      Origin = 'FONDO'
    end
    object QCabeceraFECHA_ALTA: TSQLTimeStampField
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
    end
    object QCabeceraKG_PLASTICO_VIRGEN: TFloatField
      FieldName = 'KG_PLASTICO_VIRGEN'
      Origin = 'KG_PLASTICO_VIRGEN'
    end
    object QCabeceraIMPORTE_IEPNR: TFloatField
      FieldName = 'IMPORTE_IEPNR'
      Origin = 'IMPORTE_IEPNR'
    end
    object QCabeceraECOTASA: TFloatField
      FieldName = 'ECOTASA'
      Origin = 'ECOTASA'
    end
    object QCabeceraTASA_DE_DESTRUCCION: TFloatField
      FieldName = 'TASA_DE_DESTRUCCION'
      Origin = 'TASA_DE_DESTRUCCION'
    end
    object QCabeceraPASTADAS: TIntegerField
      FieldName = 'PASTADAS'
      Origin = 'PASTADAS'
    end
    object QCabeceraPASTADA_CANT_ETIQUETAS: TIntegerField
      FieldName = 'PASTADA_CANT_ETIQUETAS'
      Origin = 'PASTADA_CANT_ETIQUETAS'
    end
    object QCabeceraINFLUYE_MARGEN: TSmallintField
      FieldName = 'INFLUYE_MARGEN'
      Origin = 'INFLUYE_MARGEN'
    end
    object QCabeceraPARETO: TStringField
      FieldName = 'PARETO'
      Origin = 'PARETO'
      Size = 1
    end
    object QCabeceraESTRATEGIA_COMPRA: TIntegerField
      FieldName = 'ESTRATEGIA_COMPRA'
      Origin = 'ESTRATEGIA_COMPRA'
    end
    object QCabeceraIEPNR_CLAVE_PRODUCTO: TStringField
      FieldName = 'IEPNR_CLAVE_PRODUCTO'
      Origin = 'IEPNR_CLAVE_PRODUCTO'
      Size = 1
    end
    object QCabeceraIEPNR_KILOGRAMOS: TFloatField
      FieldName = 'IEPNR_KILOGRAMOS'
      Origin = 'IEPNR_KILOGRAMOS'
    end
    object QCabeceraIEPNR_KILOGRAMOS_NO_RECICLADOS: TFloatField
      FieldName = 'IEPNR_KILOGRAMOS_NO_RECICLADOS'
      Origin = 'IEPNR_KILOGRAMOS_NO_RECICLADOS'
    end
    object QCabeceraREQUIERE_LOTE_SIMPLE: TSmallintField
      FieldName = 'REQUIERE_LOTE_SIMPLE'
      Origin = 'REQUIERE_LOTE_SIMPLE'
    end
    object QCabeceraBLISTER: TStringField
      FieldName = 'BLISTER'
      Origin = 'BLISTER'
      Size = 15
    end
    object QCabeceraPROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
  end
  object FDUQMArticuloTarifas: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'SELECT * FROM VER_ART_TARIFAS_PRECIOS'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL AND'
      'ID_A = :ID_A AND'
      'ACTIVA = 1')
    ModifySQL.Strings = (
      'UPDATE VER_ART_TARIFAS_PRECIOS'
      'SET'
      '  PRECIO_VENTA=:PRECIO_VENTA '
      '  ,COMISION=:COMISION '
      '  ,BLOQUEADO=:BLOQUEADO '
      '  ,MARGEN=:MARGEN '
      '  ,DESCUENTO_COMPRA=:DESCUENTO_COMPRA '
      '  ,DESCUENTO_COMPRA_2=:DESCUENTO_COMPRA_2 '
      '  ,DESCUENTO_COMPRA_3=:DESCUENTO_COMPRA_3 '
      '  ,PRECIO_COMPRA=:PRECIO_COMPRA '
      '  ,CODIGO_ARTICULO_TARIFA=:CODIGO_ARTICULO_TARIFA'
      '  ,MARGEN_PV=:MARGEN_PV'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  TARIFA=:TARIFA AND '
      '  ARTICULO=:ARTICULO AND '
      '  LINEA=:LINEA ')
    DeleteSQL.Strings = (
      'SELECT * FROM VER_ART_TARIFAS_PRECIOS'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL AND'
      'ID_A = :ID_A AND'
      'ACTIVA = 1')
    FetchRowSQL.Strings = (
      'SELECT * FROM VER_ART_TARIFAS_PRECIOS'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'EJERCICIO = :EJERCICIO AND'
      'CANAL = :CANAL AND'
      'ID_A = :ID_A AND'
      'ACTIVA = 1'
      'ORDER BY TARIFA, UNID_MINIMAS')
    Left = 496
    Top = 200
  end
end
