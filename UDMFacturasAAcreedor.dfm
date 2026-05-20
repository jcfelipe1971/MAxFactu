object DMFacturasAAcreedor: TDMFacturasAAcreedor
  OnCreate = DataModuleCreate
  Height = 537
  Width = 580
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    AfterInsert = QCabeceraAfterInsert
    BeforeEdit = QCabeceraBeforeEdit
    BeforePost = QCabeceraBeforePost
    AfterPost = QCabeceraAfterPost
    AfterScroll = QCabeceraAfterScroll
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    IndexFieldNames = 'EMPRESA;EJERCICIO;CANAL;SERIE;TIPO;RIG'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_CABECERAS_FACTURA_ACR'
      'WHERE '
      'EMPRESA = :EMPRESA AND'
      'CANAL = :CANAL AND'
      'SERIE = :SERIE AND'
      'TIPO = '#39'FCR'#39' AND '
      
        '(EJERCICIO = :EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTADO' +
        ' = 0)))'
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
      DisplayLabel = 'Factura'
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
    object QCabeceraACREEDOR: TIntegerField
      DisplayLabel = 'Acreedor'
      FieldName = 'ACREEDOR'
      Origin = 'ACREEDOR'
      OnChange = QCabeceraACREEDORChange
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
      DisplayLabel = 'notas'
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
      DisplayLabel = 'S. Cuota Rec.'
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
      DisplayLabel = 'Imp. Dto. P.P.'
      FieldName = 'I_DTO_PP'
      Origin = 'I_DTO_PP'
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
      DisplayLabel = 'N'#39#250#39'm. Factura'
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
    object QCabeceraDEVOLUCION: TSmallintField
      DisplayLabel = 'Devoluci'#39#243#39'n'
      FieldName = 'DEVOLUCION'
      Origin = 'DEVOLUCION'
    end
    object QCabeceraASIENTO: TIntegerField
      DisplayLabel = 'Asiento'
      FieldName = 'ASIENTO'
      Origin = 'ASIENTO'
    end
    object QCabeceraNOMBRE_COMERCIAL: TStringField
      DisplayLabel = 'Nombre Comercial'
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
      DisplayLabel = 'Fecha Con.'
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
    object QCabeceraARRENDAMIENTO: TSmallintField
      DisplayLabel = 'Arrendamiento'
      FieldName = 'ARRENDAMIENTO'
      Origin = 'ARRENDAMIENTO'
    end
    object QCabeceraFUERZA_VENCIMIENTOS: TSmallintField
      DisplayLabel = 'Fuerza Venc.'
      FieldName = 'FUERZA_VENCIMIENTOS'
      Origin = 'FUERZA_VENCIMIENTOS'
    end
    object QCabeceraI_FINANCIACION_CANAL: TFloatField
      DisplayLabel = 'Imp. Financ. Canal'
      FieldName = 'I_FINANCIACION_CANAL'
      Origin = 'I_FINANCIACION_CANAL'
    end
    object QCabeceraCENTRO_COSTE: TSmallintField
      DisplayLabel = 'C. Coste'
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
    end
    object QCabeceraTIPO_ASIENTO_KRI: TStringField
      DisplayLabel = 'Tipo Asiento KRI'
      FieldName = 'TIPO_ASIENTO_KRI'
      Origin = 'TIPO_ASIENTO_KRI'
      Size = 3
    end
    object QCabeceraLEASING: TSmallintField
      DisplayLabel = 'Leasing'
      FieldName = 'LEASING'
      Origin = 'LEASING'
    end
    object QCabeceraGASTOS_LEASING: TFloatField
      DisplayLabel = 'Gastos Leasing'
      FieldName = 'GASTOS_LEASING'
      Origin = 'GASTOS_LEASING'
    end
    object QCabeceraID_E: TIntegerField
      DisplayLabel = 'ID Doc.'
      FieldName = 'ID_E'
      Origin = 'ID_E'
    end
    object QCabeceraFECHA_ENTREGA: TSQLTimeStampField
      DisplayLabel = 'Fecha Entrega'
      FieldName = 'FECHA_ENTREGA'
      Origin = 'FECHA_ENTREGA'
    end
    object QCabeceraRECT: TSmallintField
      DisplayLabel = 'Rect.'
      FieldName = 'RECT'
      Origin = 'RECT'
    end
    object QCabeceraID_RECT: TIntegerField
      DisplayLabel = 'ID Rect.'
      FieldName = 'ID_RECT'
      Origin = 'ID_RECT'
    end
    object QCabeceraCAMBIO_FIJO: TSmallintField
      DisplayLabel = 'Cambio Fijo'
      FieldName = 'CAMBIO_FIJO'
      Origin = 'CAMBIO_FIJO'
      OnChange = QCabeceraCAMBIO_FIJOChange
    end
    object QCabeceraVALOR_CAMB_FIJO: TFloatField
      DisplayLabel = 'Valor Cambio Fijo'
      FieldName = 'VALOR_CAMB_FIJO'
      Origin = 'VALOR_CAMB_FIJO'
      OnChange = QCabeceraVALOR_CAMB_FIJOChange
    end
    object QCabeceraVALOR_CAMB_FIJO_INV: TFloatField
      DisplayLabel = 'Val. Cambio Fijo Inv.'
      FieldName = 'VALOR_CAMB_FIJO_INV'
      Origin = 'VALOR_CAMB_FIJO_INV'
    end
    object QCabeceraSU_REFERENCIA: TStringField
      DisplayLabel = 'Su Ref.'
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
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
      FieldName = 'VENCIMIENTO'
      Origin = 'VENCIMIENTO'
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
    object QCabeceraFOLIO: TIntegerField
      FieldName = 'FOLIO'
      Origin = 'FOLIO'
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
    object QCabeceraDESC_RECTIFICACION: TStringField
      FieldKind = fkCalculated
      FieldName = 'DESC_RECTIFICACION'
      Calculated = True
    end
    object QCabeceraAPLICA_IRPF: TStringField
      FieldKind = fkCalculated
      FieldName = 'APLICA_IRPF'
      Calculated = True
    end
    object QCabeceraTituloMoneda: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloMoneda'
      Calculated = True
    end
  end
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 56
    Top = 80
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_CABECERAS_FACTURA_ACR'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,ALMACEN,MONEDA,FECHA,ACREEDOR,TER' +
        'CERO,'
      
        'DIRECCION,TITULO,NOTAS,ESTADO,BULTOS,LINEAS,BRUTO,I_DTO_LINEAS,S' +
        '_BASES,S_CUOTA_IVA,'
      
        'S_CUOTA_RE,DTO_PP,DTO_CIAL,I_DTO_CIAL,I_DTO_PP,ENTRADA,P_IRPF,I_' +
        'IRPF,'
      
        'A_IRPF,TOTAL_FACTURA,NUM_FACTURA,FORMA_DE_PAGO,TIPO_IRPF,DEVOLUC' +
        'ION,ASIENTO,NOMBRE_COMERCIAL,REGISTRO,POR_FINANCIACION,'
      
        'I_FINANCIACION,FECHA_CON,FECHA_SII,SIN_RECIBOS,ARRENDAMIENTO,FUE' +
        'RZA_VENCIMIENTOS,I_FINANCIACION_CANAL,CENTRO_COSTE,TIPO_ASIENTO_' +
        'KRI,LEASING,'
      
        'GASTOS_LEASING,ID_E,FECHA_ENTREGA,RECT,ID_RECT,CAMBIO_FIJO,VALOR' +
        '_CAMB_FIJO,SU_REFERENCIA,PROYECTO,'
      
        'OBLIGA_AUTOFACTURA,FUERZA_MODO_IVA,MODO_IVA,Z_TIPO_BIENES,Z_TIPO' +
        '_NCF,Z_PREFIJO_NCF,Z_CONTADOR_NCF,MODIFICA_DOC,RECC,INVERSION_SU' +
        'JETO_PASIVO,'
      
        'ID_TIPO_GIRO_PRO_ACR,CODIGO_GIRO_PRO_ACR,ID_TIPO_GIRO_EMPRESA,CO' +
        'DIGO_GIRO_EMPRESA,TIPO_COMPRA,CODIGO_RESPUESTA_SII,FOLIO,IDIOMA,'
      'USUARIO_CREACION,OBSERVACIONES)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:ALMACEN,:MONEDA,:FECHA,:ACR' +
        'EEDOR,:TERCERO,'
      
        ':DIRECCION,:TITULO,:NOTAS,:ESTADO,:BULTOS,:LINEAS,:BRUTO,:I_DTO_' +
        'LINEAS,:S_BASES,:S_CUOTA_IVA,'
      
        ':S_CUOTA_RE,:DTO_PP,:DTO_CIAL,:I_DTO_CIAL,:I_DTO_PP,:ENTRADA,:P_' +
        'IRPF,:I_IRPF,'
      
        ':A_IRPF,:TOTAL_FACTURA,:NUM_FACTURA,:FORMA_DE_PAGO,:TIPO_IRPF,:D' +
        'EVOLUCION,:ASIENTO,:NOMBRE_COMERCIAL,:REGISTRO,:POR_FINANCIACION' +
        ','
      
        ':I_FINANCIACION,:FECHA_CON,:FECHA_SII,:SIN_RECIBOS,:ARRENDAMIENT' +
        'O,:FUERZA_VENCIMIENTOS,:I_FINANCIACION_CANAL,:CENTRO_COSTE,:TIPO' +
        '_ASIENTO_KRI,:LEASING,'
      
        ':GASTOS_LEASING,:ID_E,:FECHA_ENTREGA,:RECT,:ID_RECT,:CAMBIO_FIJO' +
        ',:VALOR_CAMB_FIJO,:SU_REFERENCIA,:PROYECTO,'
      
        ':OBLIGA_AUTOFACTURA,:FUERZA_MODO_IVA,:MODO_IVA,:Z_TIPO_BIENES,:Z' +
        '_TIPO_NCF,:Z_PREFIJO_NCF,:Z_CONTADOR_NCF,:MODIFICA_DOC,:RECC,:IN' +
        'VERSION_SUJETO_PASIVO,'
      
        ':ID_TIPO_GIRO_PRO_ACR,:CODIGO_GIRO_PRO_ACR,:ID_TIPO_GIRO_EMPRESA' +
        ',:CODIGO_GIRO_EMPRESA,:TIPO_COMPRA,:CODIGO_RESPUESTA_SII,:FOLIO,' +
        ':IDIOMA,'
      ':USUARIO_CREACION,:OBSERVACIONES)')
    ModifySQL.Strings = (
      'UPDATE VER_CABECERAS_FACTURA_ACR'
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
      '  ,ACREEDOR=:ACREEDOR '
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
      '  ,DEVOLUCION=:DEVOLUCION '
      '  ,ASIENTO=:ASIENTO '
      '  ,NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,REGISTRO=:REGISTRO '
      '  ,POR_FINANCIACION=:POR_FINANCIACION '
      '  ,I_FINANCIACION=:I_FINANCIACION '
      '  ,FECHA_CON=:FECHA_CON '
      '  ,FECHA_SII=:FECHA_SII '
      '  ,SIN_RECIBOS=:SIN_RECIBOS '
      '  ,ARRENDAMIENTO=:ARRENDAMIENTO '
      '  ,FUERZA_VENCIMIENTOS=:FUERZA_VENCIMIENTOS '
      '  ,I_FINANCIACION_CANAL=:I_FINANCIACION_CANAL '
      '  ,CENTRO_COSTE=:CENTRO_COSTE '
      '  ,TIPO_ASIENTO_KRI=:TIPO_ASIENTO_KRI '
      '  ,LEASING=:LEASING '
      '  ,GASTOS_LEASING=:GASTOS_LEASING '
      '  ,FECHA_ENTREGA=:FECHA_ENTREGA '
      '  ,RECT=:RECT '
      '  ,ID_RECT=:ID_RECT '
      '  ,CAMBIO_FIJO=:CAMBIO_FIJO '
      '  ,VALOR_CAMB_FIJO=:VALOR_CAMB_FIJO '
      '  ,SU_REFERENCIA=:SU_REFERENCIA '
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
      '  ,ID_TIPO_GIRO_PRO_ACR=:ID_TIPO_GIRO_PRO_ACR '
      '  ,CODIGO_GIRO_PRO_ACR=:CODIGO_GIRO_PRO_ACR '
      '  ,ID_TIPO_GIRO_EMPRESA=:ID_TIPO_GIRO_EMPRESA '
      '  ,CODIGO_GIRO_EMPRESA=:CODIGO_GIRO_EMPRESA '
      '  ,TIPO_COMPRA=:TIPO_COMPRA '
      '  ,CODIGO_RESPUESTA_SII=:CODIGO_RESPUESTA_SII '
      '  ,FOLIO=:FOLIO '
      '  ,IDIOMA=:IDIOMA '
      '  ,USUARIO_CREACION=:USUARIO_CREACION '
      '  ,OBSERVACIONES=:OBSERVACIONES '
      'WHERE'
      '  ID_E=:ID_E ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_CABECERAS_FACTURA_ACR'
      'WHERE'
      '  ID_E=:old_ID_E ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_CABECERAS_FACTURA_ACR'
      'WHERE'
      '  ID_E=:ID_E ')
    Left = 136
    Top = 8
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 408
    Top = 35
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 408
    Top = 99
  end
  object QDetalle: TFDQuery
    AfterOpen = QDetalleAfterOpen
    BeforeEdit = QDetalleBeforeEdit
    BeforePost = QDetalleBeforePost
    AfterPost = QDetalleAfterPost
    BeforeDelete = QDetalleBeforeDelete
    AfterScroll = QDetalleAfterScroll
    OnNewRecord = QDetalleNewRecord
    MasterSource = DSCabecera
    MasterFields = 'ID_E'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUDetalle
    SQL.Strings = (
      'SELECT * FROM VER_DETALLE_FACTURA_ACR'
      'WHERE'
      '  ID_E = :ID_E'
      'ORDER BY ORDEN')
    Left = 56
    Top = 192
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
      DisplayLabel = 'Doc.'
      FieldName = 'RIG'
      Origin = 'RIG'
    end
    object QDetalleLINEA: TIntegerField
      DisplayLabel = 'L'#39#237#39'nea'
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
      DisplayLabel = 'Art'#39#237#39'culo'
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Size = 15
    end
    object QDetalleTITULO: TStringField
      DisplayLabel = 'T'#39#237#39'tulo'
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
      DisplayLabel = 'Desc.'
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
    end
    object QDetalleP_COSTE: TFloatField
      DisplayLabel = 'P. Coste'
      FieldName = 'P_COSTE'
      Origin = 'P_COSTE'
    end
    object QDetalleCOSTE_ADICIONAL: TFloatField
      FieldName = 'COSTE_ADICIONAL'
      Origin = 'COSTE_ADICIONAL'
    end
    object QDetallePAIS: TStringField
      DisplayLabel = 'Pa'#39#237#39's'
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
      DisplayLabel = 'Imp. Dto.'
      FieldName = 'I_DESCUENTO'
      Origin = 'I_DESCUENTO'
    end
    object QDetalleB_IMPONIBLE: TFloatField
      DisplayLabel = 'B. Imponible'
      FieldName = 'B_IMPONIBLE'
      Origin = 'B_IMPONIBLE'
    end
    object QDetalleB_DTO_LINEA: TFloatField
      DisplayLabel = 'B. Dto L'#39#237#39'nea'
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
      DisplayLabel = 'L'#39#237#39'quido'
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QDetalleENTRADA: TIntegerField
      DisplayLabel = 'Entrada'
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QDetalleCUENTA_GASTOS: TStringField
      DisplayLabel = 'Cuenta Gastos'
      FieldName = 'CUENTA_GASTOS'
      Origin = 'CUENTA_GASTOS'
      Size = 15
    end
    object QDetalleTITULO_CUENTA: TStringField
      DisplayLabel = 'T'#39#237#39'tulo Cuenta'
      FieldName = 'TITULO_CUENTA'
      Origin = 'TITULO_CUENTA'
      Size = 150
    end
    object QDetalleNOTAS: TMemoField
      DisplayLabel = 'Notas'
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QDetalleNOTAS2: TMemoField
      DisplayLabel = 'Notas Int.'
      FieldName = 'NOTAS2'
      Origin = 'NOTAS2'
      BlobType = ftMemo
    end
    object QDetalleSUPLIDO: TSmallintField
      DisplayLabel = 'Suplido'
      FieldName = 'SUPLIDO'
      Origin = 'SUPLIDO'
    end
    object QDetalleCENTRO_COSTE: TSmallintField
      DisplayLabel = 'C. Coste'
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
    end
    object QDetalleID_A: TIntegerField
      DisplayLabel = 'ID Art.'
      FieldName = 'ID_A'
      Origin = 'ID_A'
    end
    object QDetalleID_C_A: TIntegerField
      FieldName = 'ID_C_A'
      Origin = 'ID_C_A'
    end
    object QDetalleID_E: TIntegerField
      FieldName = 'ID_E'
      Origin = 'ID_E'
    end
    object QDetalleID_DETALLES_E: TIntegerField
      FieldName = 'ID_DETALLES_E'
      Origin = 'ID_DETALLES_E'
    end
    object QDetalleORDEN: TIntegerField
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
    end
    object QDetallePROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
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
    object QDetalleINVERSION_SUJETO_PASIVO: TSmallintField
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
  end
  object FDUDetalle: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_DETALLE_FACTURA_ACR'
      
        '  (SERIE,UNIDADES,PRECIO,P_COSTE,BRUTO,I_DESCUENTO,B_IMPONIBLE,N' +
        'OTAS,NOTAS2,RIG,LINEA,DESCUENTO,P_IVA,P_RECARGO,ENTRADA,TITULO_C' +
        'UENTA,ID_A,ID_C_A,ID_E,ID_DETALLES_E,ORDEN,PROYECTO,EMPRESA,EJER' +
        'CICIO,CANAL,TITULO,TIPO_IVA,SUPLIDO,CENTRO_COSTE,INVERSION_SUJET' +
        'O_PASIVO,TIPO,ALMACEN,ARTICULO,PAIS,CUENTA_GASTOS,CRC_NOTAS,CRC_' +
        'NOTAS2)'
      'VALUES'
      
        '  (:SERIE,:UNIDADES,:PRECIO,:P_COSTE,:BRUTO,:I_DESCUENTO,:B_IMPO' +
        'NIBLE,:NOTAS,:NOTAS2,:RIG,:LINEA,:DESCUENTO,:P_IVA,:P_RECARGO,:E' +
        'NTRADA,:TITULO_CUENTA,:ID_A,:ID_C_A,:ID_E,:ID_DETALLES_E,:ORDEN,' +
        ':PROYECTO,:EMPRESA,:EJERCICIO,:CANAL,:TITULO,:TIPO_IVA,:SUPLIDO,' +
        ':CENTRO_COSTE,:INVERSION_SUJETO_PASIVO,:TIPO,:ALMACEN,:ARTICULO,' +
        ':PAIS,:CUENTA_GASTOS,:CRC_NOTAS,:CRC_NOTAS2)')
    ModifySQL.Strings = (
      'UPDATE VER_DETALLE_FACTURA_ACR'
      'SET'
      '  SERIE=:SERIE '
      '  ,UNIDADES=:UNIDADES '
      '  ,PRECIO=:PRECIO '
      '  ,P_COSTE=:P_COSTE '
      '  ,BRUTO=:BRUTO '
      '  ,I_DESCUENTO=:I_DESCUENTO '
      '  ,B_IMPONIBLE=:B_IMPONIBLE '
      '  ,NOTAS=:NOTAS '
      '  ,NOTAS2=:NOTAS2 '
      '  ,RIG=:RIG '
      '  ,LINEA=:LINEA '
      '  ,DESCUENTO=:DESCUENTO '
      '  ,P_IVA=:P_IVA '
      '  ,P_RECARGO=:P_RECARGO '
      '  ,ENTRADA=:ENTRADA '
      '  ,TITULO_CUENTA=:TITULO_CUENTA '
      '  ,ID_A=:ID_A '
      '  ,ID_C_A=:ID_C_A '
      '  ,ID_E=:ID_E '
      '  ,ORDEN=:ORDEN '
      '  ,PROYECTO=:PROYECTO '
      '  ,EMPRESA=:EMPRESA '
      '  ,EJERCICIO=:EJERCICIO '
      '  ,CANAL=:CANAL '
      '  ,TITULO=:TITULO '
      '  ,TIPO_IVA=:TIPO_IVA '
      '  ,SUPLIDO=:SUPLIDO '
      '  ,CENTRO_COSTE=:CENTRO_COSTE '
      '  ,INVERSION_SUJETO_PASIVO=:INVERSION_SUJETO_PASIVO '
      '  ,TIPO=:TIPO '
      '  ,ALMACEN=:ALMACEN '
      '  ,ARTICULO=:ARTICULO '
      '  ,PAIS=:PAIS '
      '  ,CUENTA_GASTOS=:CUENTA_GASTOS '
      '  ,CRC_NOTAS=:CRC_NOTAS '
      '  ,CRC_NOTAS2=:CRC_NOTAS2 '
      'WHERE'
      '  ID_DETALLES_E=:ID_DETALLES_E ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_DETALLE_FACTURA_ACR'
      'WHERE'
      '  ID_DETALLES_E=:old_ID_DETALLES_E ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_DETALLE_FACTURA_ACR'
      'WHERE'
      '  ID_DETALLES_E=:ID_DETALLES_E ')
    Left = 128
    Top = 192
  end
  object xInfoActualizada: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'ID_E'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT S_BASES,S_CUOTA_IVA,S_CUOTA_RE,I_IRPF,LIQUIDO,'
      'TOTAL_FACTURA,I_FINANCIACION,B_DTO_LINEAS,I_DTO_LINEAS,'
      'ESTADO,MODIFICA_DOC '
      'FROM VER_CABECERAS_FACTURA_ACR'
      'WHERE '
      'ID_E = :ID_E'
      '')
    Left = 272
    Top = 264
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
    object xInfoActualizadaMODIFICA_DOC: TIntegerField
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
  end
  object xTipoNCF: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM Z_SYS_TIPO_NCF '
      'WHERE TIPO_DOCUMENTO IN (0, 1)'
      'ORDER BY TIPO_NCF')
    Left = 384
    Top = 288
    object xTipoNCFTIPO_NCF: TSmallintField
      FieldName = 'TIPO_NCF'
      Origin = 'TIPO_NCF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xTipoNCFTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 60
    end
    object xTipoNCFDEFECTO: TSmallintField
      FieldName = 'DEFECTO'
      Origin = 'DEFECTO'
      Required = True
    end
    object xTipoNCFTIPO_DOCUMENTO: TSmallintField
      FieldName = 'TIPO_DOCUMENTO'
      Origin = 'TIPO_DOCUMENTO'
      Required = True
    end
  end
  object xCuentaArticulo: TFDQuery
    MasterSource = DSQDetalle
    MasterFields = 'EMPRESA;EJERCICIO;CANAL;CUENTA_GASTOS'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT CENTRO_COSTE FROM CON_CUENTAS '
      
        '  WHERE EMPRESA=:EMPRESA AND EJERCICIO=:EJERCICIO AND CANAL=:CAN' +
        'AL AND CUENTA=:CUENTA_GASTOS AND PGC=:PGC'
      '')
    Left = 232
    Top = 352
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
        Name = 'CUENTA_GASTOS'
        DataType = ftString
        ParamType = ptInput
        Size = 15
      end
      item
        Name = 'PGC'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object xCuentaArticuloCENTRO_COSTE: TSmallintField
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
      Required = True
    end
  end
  object QDetallesCostes: TFDQuery
    MasterSource = DSQDetalle
    MasterFields = 'EMPRESA;EJERCICIO;CANAL;SERIE;RIG;LINEA'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM GES_DETALLES_COSTES'
      '  WHERE'
      '               EMPRESA=:EMPRESA AND'
      '               EJERCICIO=:EJERCICIO AND'
      '               CANAL=:CANAL AND'
      '               SERIE=:SERIE AND'
      '               TIPO='#39'FCR'#39' AND'
      '               RIG=:RIG AND'
      #9'LINEA=:LINEA'
      '')
    Left = 352
    Top = 360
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
      end
      item
        Name = 'SERIE'
        DataType = ftString
        ParamType = ptInput
        Size = 10
        Value = Null
      end
      item
        Name = 'RIG'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LINEA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object xAcreedor: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA;EJERCICIO;CANAL;ACREEDOR'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT TERCERO, TITULO, NOMBRE_R_SOCIAL, MODO_IVA, DESCUENTO_PP,'
      'FORMA_PAGO,TIPO, CUENTA_GASTOS,TIPO_IRPF,POR_FINANCIACION,'
      'MONEDA, TIPO_NCF, RECC, NOTAS, ID_ACREEDOR, IDIOMA'
      'FROM VER_ACREEDORES_CUENTAS'
      'WHERE'
      'EMPRESA=:EMPRESA AND '
      'EJERCICIO=:EJERCICIO AND'
      'CANAL=:CANAL AND '
      'ACREEDOR=:ACREEDOR')
    Left = 160
    Top = 288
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
      end
      item
        Name = 'ACREEDOR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object QNIF: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA;EJERCICIO;CANAL;SERIE;RIG'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM GES_CABECERAS_E_FAC_NIF'
      '  WHERE'
      '               EMPRESA=:EMPRESA AND'
      '               EJERCICIO=:EJERCICIO AND'
      '               CANAL=:CANAL AND'
      '               SERIE=:SERIE AND'
      '               TIPO='#39'FCR'#39' AND'
      '               RIG=:RIG '
      '')
    Left = 464
    Top = 376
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
      end
      item
        Name = 'SERIE'
        DataType = ftString
        ParamType = ptInput
        Size = 10
        Value = Null
      end
      item
        Name = 'RIG'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object DSQDetalle: TDataSource
    DataSet = QDetalle
    Left = 56
    Top = 272
  end
  object xTipoIRPF: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT TITULO,P_IRPF,BASE FROM SYS_TIPO_IRPF'
      'WHERE TIPO = :TIPO_IRPF AND'
      'PAIS = :PAIS'
      '')
    Left = 136
    Top = 392
    ParamData = <
      item
        Name = 'TIPO_IRPF'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAIS'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 3
      end>
    object xTipoIRPFTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 15
    end
    object xTipoIRPFP_IRPF: TCurrencyField
      FieldName = 'P_IRPF'
      Origin = 'P_IRPF'
      Required = True
    end
    object xTipoIRPFBASE: TSmallintField
      FieldName = 'BASE'
      Origin = 'BASE'
      Required = True
    end
  end
  object QSeries: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_SERIES')
    Left = 312
    Top = 176
  end
end
