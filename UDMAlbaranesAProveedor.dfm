object DMAlbaranesAProveedor: TDMAlbaranesAProveedor
  OnCreate = DataModuleCreate
  Height = 409
  Width = 575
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
      'SELECT * FROM VER_CABECERAS_ALBARAN_PROV'
      'WHERE '
      'EMPRESA = :EMPRESA AND'
      'CANAL = :CANAL AND'
      'SERIE = :SERIE AND'
      'TIPO = '#39'ALP'#39' AND '
      
        '(EJERCICIO = :EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTADO' +
        ' = 0)))'
      'ORDER BY EJERCICIO,RIG')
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
      DisplayLabel = 'Suma Bases'
      FieldName = 'S_BASES'
      Origin = 'S_BASES'
    end
    object QCabeceraS_CUOTA_IVA: TFloatField
      DisplayLabel = 'Suma C. IVA'
      FieldName = 'S_CUOTA_IVA'
      Origin = 'S_CUOTA_IVA'
    end
    object QCabeceraS_CUOTA_RE: TFloatField
      DisplayLabel = 'Suma C. RE'
      FieldName = 'S_CUOTA_RE'
      Origin = 'S_CUOTA_RE'
    end
    object QCabeceraB_DTO_LINEAS: TFloatField
      DisplayLabel = 'Base Dto. Lineas'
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
    object QCabeceraENTRADA_FACTURACION: TIntegerField
      DisplayLabel = 'Ent. Fact.'
      FieldName = 'ENTRADA_FACTURACION'
      Origin = 'ENTRADA_FACTURACION'
    end
    object QCabeceraFECHA_ALBARAN: TSQLTimeStampField
      DisplayLabel = 'Fec. Alb.'
      FieldName = 'FECHA_ALBARAN'
      Origin = 'FECHA_ALBARAN'
    end
    object QCabeceraNUM_ALBARAN: TStringField
      DisplayLabel = 'Num. Albaran'
      FieldName = 'NUM_ALBARAN'
      Origin = 'NUM_ALBARAN'
      Size = 40
    end
    object QCabeceraNOMBRE_COMERCIAL: TStringField
      DisplayLabel = 'Nombre Com.'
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
      DisplayLabel = 'F. Pago'
      FieldName = 'FORMA_DE_PAGO'
      Origin = 'FORMA_DE_PAGO'
      Size = 3
    end
    object QCabeceraID_E: TIntegerField
      DisplayLabel = 'ID E'
      FieldName = 'ID_E'
      Origin = 'ID_E'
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
      DisplayLabel = 'A IRPF'
      FieldName = 'A_IRPF'
      Origin = 'A_IRPF'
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
    object QCabeceraTOTAL_ALBARAN: TFloatField
      DisplayLabel = 'Total Alb.'
      FieldName = 'TOTAL_ALBARAN'
      Origin = 'TOTAL_ALBARAN'
    end
    object QCabeceraSU_REFERENCIA: TStringField
      DisplayLabel = 'Su Referencia'
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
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
      DisplayLabel = 'Imp. Portes Can.'
      FieldName = 'I_PORTES_CANAL'
      Origin = 'I_PORTES_CANAL'
    end
    object QCabeceraCAMBIO_FIJO: TSmallintField
      DisplayLabel = 'Cambio Fijo'
      FieldName = 'CAMBIO_FIJO'
      Origin = 'CAMBIO_FIJO'
    end
    object QCabeceraVALOR_CAMB_FIJO: TFloatField
      DisplayLabel = 'Valor Camb. Fijo'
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
    object QCabeceraMODIFICA_DOC: TIntegerField
      DisplayLabel = 'Listado'
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object QCabeceraALBARAN_VALORADO: TSmallintField
      DisplayLabel = 'Valorar'
      FieldName = 'ALBARAN_VALORADO'
      Origin = 'ALBARAN_VALORADO'
    end
    object QCabeceraDEVOLUCION: TSmallintField
      DisplayLabel = 'Devolucion'
      FieldName = 'DEVOLUCION'
      Origin = 'DEVOLUCION'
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
    object QCabeceraUSUARIO_CREACION: TSmallintField
      FieldName = 'USUARIO_CREACION'
      Origin = 'USUARIO_CREACION'
    end
    object QCabeceraCOD_MOTIVO_ABONO: TIntegerField
      FieldName = 'COD_MOTIVO_ABONO'
      Origin = 'COD_MOTIVO_ABONO'
    end
    object QCabeceraENTREGA_DIRECTA: TIntegerField
      FieldName = 'ENTREGA_DIRECTA'
      Origin = 'ENTREGA_DIRECTA'
    end
    object QCabeceraOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Origin = 'OBSERVACIONES'
      Size = 256
    end
    object QCabeceraTituloAlmacen: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloAlmacen'
      Calculated = True
    end
    object QCabeceraID_ORDEN: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'ID_ORDEN'
      OnGetText = QCabeceraID_ORDENGetText
      Calculated = True
    end
    object QCabeceraTituloPorte: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloPorte'
      Calculated = True
    end
    object QCabeceraTituloMotivoAbono: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloMotivoAbono'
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
    object QCabeceraAPLICA_IRPF: TStringField
      FieldKind = fkCalculated
      FieldName = 'APLICA_IRPF'
      Calculated = True
    end
  end
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 112
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_CABECERAS_ALBARAN_PROV'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,ALMACEN,MONEDA,FECHA,PROVEEDOR,TE' +
        'RCERO,'
      
        'DIRECCION,TITULO,NOTAS,ESTADO,BULTOS,LINEAS,BRUTO,I_DTO_LINEAS,S' +
        '_BASES,S_CUOTA_IVA,'
      
        'S_CUOTA_RE,DTO_PP,DTO_CIAL,I_DTO_CIAL,I_DTO_PP,ENTRADA,ENTRADA_F' +
        'ACTURACION,FECHA_ALBARAN,'
      
        'NUM_ALBARAN,NOMBRE_COMERCIAL,POR_FINANCIACION,I_FINANCIACION,FOR' +
        'MA_DE_PAGO,ID_E,P_IRPF,I_IRPF,A_IRPF,TIPO_IRPF,'
      
        'BASE_IRPF,TOTAL_ALBARAN,SU_REFERENCIA,TIPO_PORTES,POR_PORTES,I_P' +
        'ORTES,I_PORTES_CANAL,CAMBIO_FIJO,VALOR_CAMB_FIJO,PROYECTO,MODIFI' +
        'CA_DOC,ALBARAN_VALORADO,DEVOLUCION,INVERSION_SUJETO_PASIVO,IMPOR' +
        'TE_MINIMO_PORTE,IMPORTE_ICE_TOTAL,S_CUOTA_IMPUESTO_ADICIONAL,S_C' +
        'UOTA_IMP_ADICIONAL_CANAL,EMPAQUETADO_EMPRESA,'
      
        'DIR_RECOGIDA_MANUAL,DIR_ENTREGA_MANUAL,EQUIPO_RECOGIDA,EQUIPO_EN' +
        'TREGA,MATRICULA_RECOGIDA,MATRICULA_ENTREGA,FECHA_RECOGIDA_MANUAL' +
        ',FECHA_ENTREGA_MANUAL,IDIOMA,USUARIO_CREACION,'
      'COD_MOTIVO_ABONO,ENTREGA_DIRECTA,OBSERVACIONES)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:ALMACEN,:MONEDA,:FECHA,:PRO' +
        'VEEDOR,:TERCERO,'
      
        ':DIRECCION,:TITULO,:NOTAS,:ESTADO,:BULTOS,:LINEAS,:BRUTO,:I_DTO_' +
        'LINEAS,:S_BASES,:S_CUOTA_IVA,'
      
        ':S_CUOTA_RE,:DTO_PP,:DTO_CIAL,:I_DTO_CIAL,:I_DTO_PP,:ENTRADA,:EN' +
        'TRADA_FACTURACION,:FECHA_ALBARAN,'
      
        ':NUM_ALBARAN,:NOMBRE_COMERCIAL,:POR_FINANCIACION,:I_FINANCIACION' +
        ',:FORMA_DE_PAGO,:ID_E,:P_IRPF,:I_IRPF,:A_IRPF,:TIPO_IRPF,'
      
        ':BASE_IRPF,:TOTAL_ALBARAN,:SU_REFERENCIA,:TIPO_PORTES,:POR_PORTE' +
        'S,:I_PORTES,:I_PORTES_CANAL,:CAMBIO_FIJO,:VALOR_CAMB_FIJO,:PROYE' +
        'CTO,:MODIFICA_DOC,:ALBARAN_VALORADO,:DEVOLUCION,:INVERSION_SUJET' +
        'O_PASIVO,:IMPORTE_MINIMO_PORTE,:IMPORTE_ICE_TOTAL,:S_CUOTA_IMPUE' +
        'STO_ADICIONAL,:S_CUOTA_IMP_ADICIONAL_CANAL,:EMPAQUETADO_EMPRESA,'
      
        ':DIR_RECOGIDA_MANUAL,:DIR_ENTREGA_MANUAL,:EQUIPO_RECOGIDA,:EQUIP' +
        'O_ENTREGA,:MATRICULA_RECOGIDA,:MATRICULA_ENTREGA,:FECHA_RECOGIDA' +
        '_MANUAL,:FECHA_ENTREGA_MANUAL,:IDIOMA,:USUARIO_CREACION,'
      ':COD_MOTIVO_ABONO,:ENTREGA_DIRECTA,:OBSERVACIONES)')
    ModifySQL.Strings = (
      'UPDATE VER_CABECERAS_ALBARAN_PROV'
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
      '  ,ENTRADA_FACTURACION=:ENTRADA_FACTURACION '
      '  ,FECHA_ALBARAN=:FECHA_ALBARAN '
      '  ,NUM_ALBARAN=:NUM_ALBARAN '
      '  ,NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,POR_FINANCIACION=:POR_FINANCIACION '
      '  ,I_FINANCIACION=:I_FINANCIACION '
      '  ,FORMA_DE_PAGO=:FORMA_DE_PAGO '
      '  ,P_IRPF=:P_IRPF '
      '  ,I_IRPF=:I_IRPF '
      '  ,A_IRPF=:A_IRPF '
      '  ,TIPO_IRPF=:TIPO_IRPF '
      '  ,BASE_IRPF=:BASE_IRPF '
      '  ,TOTAL_ALBARAN=:TOTAL_ALBARAN '
      '  ,SU_REFERENCIA=:SU_REFERENCIA '
      '  ,TIPO_PORTES=:TIPO_PORTES '
      '  ,POR_PORTES=:POR_PORTES '
      '  ,I_PORTES=:I_PORTES '
      '  ,I_PORTES_CANAL=:I_PORTES_CANAL '
      '  ,CAMBIO_FIJO=:CAMBIO_FIJO '
      '  ,VALOR_CAMB_FIJO=:VALOR_CAMB_FIJO '
      '  ,PROYECTO=:PROYECTO '
      '  ,MODIFICA_DOC=:MODIFICA_DOC '
      '  ,ALBARAN_VALORADO=:ALBARAN_VALORADO '
      '  ,DEVOLUCION=:DEVOLUCION '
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
      '  ,USUARIO_CREACION=:USUARIO_CREACION '
      '  ,COD_MOTIVO_ABONO=:COD_MOTIVO_ABONO '
      '  ,ENTREGA_DIRECTA=:ENTREGA_DIRECTA '
      '  ,OBSERVACIONES=:OBSERVACIONES '
      'WHERE'
      '  ID_E=:ID_E ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_CABECERAS_ALBARAN_PROV'
      'WHERE'
      '  ID_E=:old_ID_E ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_CABECERAS_ALBARAN_PROV'
      'WHERE'
      '  ID_E=:ID_E ')
    Left = 168
    Top = 112
  end
  object QDetalle: TFDQuery
    AfterOpen = QDetalleAfterOpen
    BeforePost = QDetalleBeforePost
    AfterPost = QDetalleAfterPost
    AfterDelete = QDetalleAfterDelete
    AfterScroll = QDetalleAfterScroll
    OnNewRecord = QDetalleNewRecord
    MasterSource = DSCabecera
    MasterFields = 'ID_E'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUDetalle
    SQL.Strings = (
      'SELECT * FROM VER_DETALLE_ALBARAN_PROV'
      'WHERE'
      'ID_E = :ID_E'
      'ORDER BY ORDEN')
    Left = 56
    Top = 288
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
      DisplayLabel = 'Unidades'
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QDetalleUNIDADES_PENDIENTES: TFloatField
      DisplayLabel = 'Uds. Pend.'
      FieldName = 'UNIDADES_PENDIENTES'
      Origin = 'UNIDADES_PENDIENTES'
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
      DisplayLabel = 'T. IVA'
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
    end
    object QDetalleP_IVA: TCurrencyField
      DisplayLabel = '% IVA'
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
    end
    object QDetalleP_RECARGO: TCurrencyField
      DisplayLabel = '% Recargo'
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
      DisplayLabel = 'C. Recargo'
      FieldName = 'C_RECARGO'
      Origin = 'C_RECARGO'
    end
    object QDetalleT_COSTE: TFloatField
      DisplayLabel = 'Total Coste'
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
    object QDetalleM_MOV_STOCK: TIntegerField
      DisplayLabel = 'N. Mov. Stock'
      FieldName = 'M_MOV_STOCK'
      Origin = 'M_MOV_STOCK'
    end
    object QDetalleUNIDADES_EXT: TFloatField
      DisplayLabel = 'Uds. Ext.'
      FieldName = 'UNIDADES_EXT'
      Origin = 'UNIDADES_EXT'
    end
    object QDetalleTOTAL_UNIDADES_EXT: TFloatField
      DisplayLabel = 'Tot. Unid. Ext.'
      FieldName = 'TOTAL_UNIDADES_EXT'
      Origin = 'TOTAL_UNIDADES_EXT'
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
    object QDetalleID_A: TIntegerField
      DisplayLabel = 'ID Art.'
      FieldName = 'ID_A'
      Origin = 'ID_A'
    end
    object QDetalleID_C_A: TIntegerField
      DisplayLabel = 'ID Cta. Art.'
      FieldName = 'ID_C_A'
      Origin = 'ID_C_A'
    end
    object QDetalleID_E: TIntegerField
      DisplayLabel = 'ID E'
      FieldName = 'ID_E'
      Origin = 'ID_E'
    end
    object QDetalleID_DETALLES_E: TIntegerField
      DisplayLabel = 'ID Det. E'
      FieldName = 'ID_DETALLES_E'
      Origin = 'ID_DETALLES_E'
    end
    object QDetalleFECHA_PRE_DET: TSQLTimeStampField
      DisplayLabel = 'Fec. Prev.'
      FieldName = 'FECHA_PRE_DET'
      Origin = 'FECHA_PRE_DET'
    end
    object QDetalleFECHA_REC_DET: TSQLTimeStampField
      DisplayLabel = 'Fec. Rec.'
      FieldName = 'FECHA_REC_DET'
      Origin = 'FECHA_REC_DET'
    end
    object QDetalleSUPLIDO: TSmallintField
      DisplayLabel = 'Supl.'
      FieldName = 'SUPLIDO'
      Origin = 'SUPLIDO'
    end
    object QDetalleNSERIE: TStringField
      DisplayLabel = 'N. Serie'
      FieldName = 'NSERIE'
      Origin = 'NSERIE'
      Size = 25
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
      DisplayLabel = 'ID Art. Ubic.'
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
      DisplayLabel = 'Est.'
      FieldName = 'ESTANTERIA'
      Origin = 'ESTANTERIA'
      FixedChar = True
      Size = 3
    end
    object QDetalleREPISA: TStringField
      DisplayLabel = 'Rep.'
      FieldName = 'REPISA'
      Origin = 'REPISA'
      FixedChar = True
      Size = 3
    end
    object QDetallePOSICION: TStringField
      DisplayLabel = 'Pos.'
      FieldName = 'POSICION'
      Origin = 'POSICION'
      FixedChar = True
      Size = 3
    end
    object QDetalleID_LOTE: TIntegerField
      DisplayLabel = 'ID Lote'
      FieldName = 'ID_LOTE'
      Origin = 'ID_LOTE'
    end
    object QDetalleLOTE: TStringField
      DisplayLabel = 'Lote'
      FieldName = 'LOTE'
      Origin = 'LOTE'
    end
    object QDetalleUNIDADES_LOT: TFloatField
      DisplayLabel = 'Uds. Lote'
      FieldName = 'UNIDADES_LOT'
      Origin = 'UNIDADES_LOT'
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
    object QDetalleLOTEABLE: TSmallintField
      DisplayLabel = 'Loteable'
      FieldName = 'LOTEABLE'
      Origin = 'LOTEABLE'
    end
    object QDetalleCANT_LOTE: TFloatField
      DisplayLabel = 'Cant. Lote'
      FieldName = 'CANT_LOTE'
      Origin = 'CANT_LOTE'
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
    Left = 136
    Top = 288
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 480
    Top = 35
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 480
    Top = 115
  end
  object xInfoActualizada: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'ID_E'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT A.S_BASES, A.S_CUOTA_IVA, A.S_CUOTA_RE, A.LIQUIDO,'
      'A.I_FINANCIACION, A.B_DTO_LINEAS, A.I_DTO_LINEAS, A.ESTADO,'
      
        'A.POR_FINANCIACION, A.I_IRPF, A.TOTAL_ALBARAN, A.I_PORTES, A.MOD' +
        'IFICA_DOC,'
      
        '(SELECT SUM(UNIDADES) FROM GES_DETALLES_E WHERE ID_E = A.ID_E) S' +
        'UM_UNIDADES,'
      'IMPORTE_ICE_TOTAL, S_CUOTA_IMPUESTO_ADICIONAL'
      'FROM VER_CABECERAS_ALBARAN_PROV A'
      'WHERE'
      'A.ID_E = :ID_E'
      '')
    Left = 344
    Top = 240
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
    object xInfoActualizadaPOR_FINANCIACION: TCurrencyField
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object xInfoActualizadaI_IRPF: TFloatField
      FieldName = 'I_IRPF'
      Origin = 'I_IRPF'
    end
    object xInfoActualizadaTOTAL_ALBARAN: TFloatField
      FieldName = 'TOTAL_ALBARAN'
      Origin = 'TOTAL_ALBARAN'
    end
    object xInfoActualizadaI_PORTES: TFloatField
      FieldName = 'I_PORTES'
      Origin = 'I_PORTES'
    end
    object xInfoActualizadaMODIFICA_DOC: TIntegerField
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object xInfoActualizadaSUM_UNIDADES: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'SUM_UNIDADES'
      Origin = 'SUM_UNIDADES'
      ProviderFlags = []
      ReadOnly = True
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
    Top = 104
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
    SQL.Strings = (
      'SELECT * FROM ART_ALMACENES'
      'WHERE'
      'EMPRESA = :EMPRESA '
      '')
    Left = 248
    Top = 208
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
  object QSeries: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_SERIES')
    Left = 248
    Top = 272
  end
  object QPortes: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from CON_CUENTAS_GES_PORTES'
      'where '
      'empresa=:empresa and'
      'ejercicio=:ejercicio and'
      'canal=:canal')
    Left = 344
    Top = 184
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
  object xProveedor: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT TERCERO, NOMBRE_R_SOCIAL,DESCUENTO_PP,DESCUENTO,'
      'FORMA_PAGO,TITULO,POR_FINANCIACION,TIPO_IRPF, MONEDA,'
      'TIPO_PORTES, POR_PORTES, I_PORTES,ALBARAN_VALORADO,'
      'NOTAS, IMPORTE_MINIMO_PORTE, ID_PROVEEDOR, IDIOMA'
      'FROM VER_PROVEEDORES_CUENTAS'
      'WHERE '
      'EMPRESA=:EMPRESA AND '
      'EJERCICIO=:EJERCICIO AND '
      'CANAL=:CANAL AND '
      'PROVEEDOR=:PROVEEDOR')
    Left = 464
    Top = 216
    ParamData = <
      item
        Position = 1
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Position = 2
        Name = 'EJERCICIO'
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'CANAL'
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'PROVEEDOR'
        ParamType = ptInput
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
    object xProveedorTIPO_IRPF: TSmallintField
      FieldName = 'TIPO_IRPF'
      Origin = 'TIPO_IRPF'
    end
    object xProveedorMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object xProveedorTIPO_PORTES: TSmallintField
      FieldName = 'TIPO_PORTES'
      Origin = 'TIPO_PORTES'
    end
    object xProveedorPOR_PORTES: TFloatField
      FieldName = 'POR_PORTES'
      Origin = 'POR_PORTES'
    end
    object xProveedorI_PORTES: TFloatField
      FieldName = 'I_PORTES'
      Origin = 'I_PORTES'
    end
    object xProveedorALBARAN_VALORADO: TSmallintField
      FieldName = 'ALBARAN_VALORADO'
      Origin = 'ALBARAN_VALORADO'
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
  object xTipoIRPF: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT TITULO,P_IRPF,BASE FROM SYS_TIPO_IRPF'
      'WHERE '
      'TIPO = :TIPO_IRPF AND'
      'PAIS = :PAIS')
    Left = 464
    Top = 280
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
end
