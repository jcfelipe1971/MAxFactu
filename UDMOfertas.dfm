object DMOfertas: TDMOfertas
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 343
  Width = 702
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforePost = QCabeceraBeforePost
    AfterPost = QCabeceraAfterPost
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    IndexFieldNames = 'EMPRESA;EJERCICIO;CANAL;SERIE;TIPO;RIG'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    UpdateObject = FDUCabecera
    SQL.Strings = (
      '/* Se establece en el OnCreate */'
      'SELECT * FROM VER_CABECERAS_OFERTA_C'
      'WHERE '
      'EMPRESA=:EMPRESA AND'
      'CANAL=:CANAL AND'
      'SERIE=:SERIE AND'
      'TIPO='#39'OFC'#39
      
        'AND (EJERCICIO=:EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTA' +
        'DO = 0)))'
      'ORDER BY EJERCICIO,RIG')
    Left = 56
    Top = 8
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
        Name = 'SERIE'
        ParamType = ptInput
      end
      item
        Name = 'EJERCICIO'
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
      DisplayLabel = 'Oferta'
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
    object QCabeceraTERCERO: TIntegerField
      DisplayLabel = 'Tercero'
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QCabeceraTITULO: TStringField
      DisplayLabel = 'Titulo'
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
      DisplayLabel = 'Campa'#39#241#39'a'
      FieldName = 'CAMPANYA'
      Origin = 'CAMPANYA'
    end
    object QCabeceraNOTAS: TMemoField
      DisplayLabel = 'Estado'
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
      DisplayLabel = 'S. Cuota Re.'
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
    object QCabeceraB_COMISION: TFloatField
      DisplayLabel = 'B. Comision'
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
    end
    object QCabeceraI_COMISION: TFloatField
      DisplayLabel = 'Imp. Comision'
      FieldName = 'I_COMISION'
      Origin = 'I_COMISION'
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
    object QCabeceraIDIOMA: TStringField
      DisplayLabel = 'Idioma'
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
    object QCabeceraPRESUPUESTO: TSmallintField
      DisplayLabel = 'Presupuesto'
      FieldName = 'PRESUPUESTO'
      Origin = 'PRESUPUESTO'
    end
    object QCabeceraADJUNTO: TStringField
      DisplayLabel = 'Adjunto'
      FieldName = 'ADJUNTO'
      Origin = 'ADJUNTO'
      Size = 200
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
      DisplayLabel = 'Valor C. Fijo'
      FieldName = 'VALOR_CAMB_FIJO'
      Origin = 'VALOR_CAMB_FIJO'
      OnChange = QCabeceraVALOR_CAMB_FIJOChange
    end
    object QCabeceraVALOR_CAMB_FIJO_INV: TFloatField
      DisplayLabel = 'Val. Cambio Fijo Inv.'
      FieldName = 'VALOR_CAMB_FIJO_INV'
      Origin = 'VALOR_CAMB_FIJO_INV'
      OnChange = QCabeceraVALOR_CAMB_FIJO_INVChange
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
    object QCabeceraTIT_CONTACTO: TStringField
      DisplayLabel = 'Tit. Contacto'
      FieldName = 'TIT_CONTACTO'
      Origin = 'TIT_CONTACTO'
      Size = 81
    end
    object QCabeceraZ_CONTACTO: TSmallintField
      DisplayLabel = 'Contacto'
      FieldName = 'Z_CONTACTO'
      Origin = 'Z_CONTACTO'
    end
    object QCabeceraZ_OBSERVACION: TStringField
      DisplayLabel = 'Observaciones'
      FieldName = 'Z_OBSERVACION'
      Origin = 'Z_OBSERVACION'
      Size = 256
    end
    object QCabeceraZ_REF_CLIENTE: TStringField
      DisplayLabel = 'Ref. Cli.'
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
    object QCabeceraPORTES: TSmallintField
      DisplayLabel = 'Portes'
      FieldName = 'PORTES'
      Origin = 'PORTES'
    end
    object QCabeceraUSUARIO: TSmallintField
      DisplayLabel = 'Usuario'
      FieldName = 'USUARIO'
      Origin = 'USUARIO'
    end
    object QCabeceraNOMBRE: TStringField
      DisplayLabel = 'Nombre'
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 31
    end
    object QCabeceraFECHA_VALIDEZ: TSQLTimeStampField
      DisplayLabel = 'Fec. Validez'
      FieldName = 'FECHA_VALIDEZ'
      Origin = 'FECHA_VALIDEZ'
    end
    object QCabeceraPLAZO_ENTREGA: TIntegerField
      DisplayLabel = 'Plazo Entrega'
      FieldName = 'PLAZO_ENTREGA'
      Origin = 'PLAZO_ENTREGA'
    end
    object QCabeceraMODIFICA_DOC: TIntegerField
      DisplayLabel = 'Listado'
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object QCabeceraFECHA_ENTREGA_PREV: TSQLTimeStampField
      DisplayLabel = 'Fecha Entrega Prev.'
      FieldName = 'FECHA_ENTREGA_PREV'
      Origin = 'FECHA_ENTREGA_PREV'
    end
    object QCabeceraEMPLEADO_RESPONSABLE: TIntegerField
      DisplayLabel = 'Empl. Responsable'
      FieldName = 'EMPLEADO_RESPONSABLE'
      Origin = 'EMPLEADO_RESPONSABLE'
    end
    object QCabeceraEMPLEADO_ATENCION: TIntegerField
      DisplayLabel = 'Empl. Antencion'
      FieldName = 'EMPLEADO_ATENCION'
      Origin = 'EMPLEADO_ATENCION'
    end
    object QCabeceraTRANSPORTISTA: TIntegerField
      DisplayLabel = 'Transportista'
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField
      DisplayLabel = 'Inv. Sujeto Pasivo'
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object QCabeceraAUTORIZADO: TSmallintField
      DisplayLabel = 'Autorizado'
      FieldName = 'AUTORIZADO'
      Origin = 'AUTORIZADO'
    end
    object QCabeceraDOCUMENTO_MUESTRAS: TSmallintField
      DisplayLabel = 'Documento Muestra'
      FieldName = 'DOCUMENTO_MUESTRAS'
      Origin = 'DOCUMENTO_MUESTRAS'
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
    object QCabeceraPREPARADO: TSmallintField
      DisplayLabel = 'Preparado'
      FieldName = 'PREPARADO'
      Origin = 'PREPARADO'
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
      FieldName = 'FECHA_RECOGIDA_MANUAL'
      Origin = 'FECHA_RECOGIDA_MANUAL'
    end
    object QCabeceraFECHA_ENTREGA_MANUAL: TSQLTimeStampField
      FieldName = 'FECHA_ENTREGA_MANUAL'
      Origin = 'FECHA_ENTREGA_MANUAL'
    end
    object QCabeceraACEPTADA: TSmallintField
      FieldName = 'ACEPTADA'
      Origin = 'ACEPTADA'
    end
    object QCabeceraUSUARIO_CREACION: TSmallintField
      FieldName = 'USUARIO_CREACION'
      Origin = 'USUARIO_CREACION'
    end
    object QCabeceraMODO_IVA: TSmallintField
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
    end
    object QCabeceraID_FICHA_TECNICA: TIntegerField
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
    end
    object QCabeceraMATRICULA: TStringField
      FieldName = 'MATRICULA'
      Origin = 'MATRICULA'
    end
    object QCabeceraTituloPorte: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloPorte'
      Calculated = True
    end
    object QCabeceraTituloIndice: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloIndice'
      Calculated = True
    end
    object QCabeceraTituloRango: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloRango'
      Calculated = True
    end
    object QCabeceraTituloAlmacen: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloAlmacen'
      Calculated = True
    end
    object QCabeceraTituloTarifa: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloTarifa'
      Calculated = True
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
    object QCabeceraTituloContacto: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloContacto'
      Calculated = True
    end
    object QCabeceraTituloCliente: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloCliente'
      Calculated = True
    end
    object QCabeceraTituloFichaTecnica: TStringField
      DisplayWidth = 200
      FieldKind = fkCalculated
      FieldName = 'TituloFichaTecnica'
      Size = 200
      Calculated = True
    end
  end
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 56
    Top = 64
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_CABECERAS_OFERTA_C'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,ALMACEN,MONEDA,FECHA,TERCERO,TITU' +
        'LO,'
      
        'DIRECCION,CODIGO_POSTAL,LOCALIDAD,CLIENTE,CONTACTO,SU_REFERENCIA' +
        ',FORMA_PAGO,BANCO,CAMPANYA,'
      
        'NOTAS,ESTADO,BULTOS,LINEAS,BRUTO,I_DTO_LINEAS,S_BASES,M_BRUTO,C_' +
        'TOTAL,AGENTE,'
      
        'S_CUOTA_IVA,S_CUOTA_RE,B_DTO_LINEAS,DTO_PP,DTO_CIAL,I_DTO_CIAL,I' +
        '_DTO_PP,B_COMISION,I_COMISION,POR_FINANCIACION,'
      
        'I_FINANCIACION,ENTRADA,NOMBRE_COMERCIAL,TARIFA,ID_S,IDIOMA,PRESU' +
        'PUESTO,ADJUNTO,TIPO_PORTES,'
      
        'POR_PORTES,I_PORTES,I_PORTES_CANAL,CAMBIO_FIJO,VALOR_CAMB_FIJO,P' +
        'ROYECTO,NOTAS_INTERNAS_KRI,TIPO_LINEA_KRI,Z_CONTACTO,Z_OBSERVACI' +
        'ON,Z_REF_CLIENTE,RANGO,INDICE,PORTES,USUARIO,NOMBRE,FECHA_VALIDE' +
        'Z,PLAZO_ENTREGA,'
      
        'MODIFICA_DOC,FECHA_ENTREGA_PREV,EMPLEADO_RESPONSABLE,EMPLEADO_AT' +
        'ENCION,TRANSPORTISTA,INVERSION_SUJETO_PASIVO,AUTORIZADO,DOCUMENT' +
        'O_MUESTRAS,PREPARADO,EMPAQUETADO_EMPRESA,DIR_RECOGIDA_MANUAL,DIR' +
        '_ENTREGA_MANUAL,EQUIPO_RECOGIDA,EQUIPO_ENTREGA,MATRICULA_RECOGID' +
        'A,MATRICULA_ENTREGA,FECHA_RECOGIDA_MANUAL,FECHA_ENTREGA_MANUAL,'
      'ACEPTADA,USUARIO_CREACION,MODO_IVA,ID_FICHA_TECNICA)'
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
      
        ':I_FINANCIACION,:ENTRADA,:NOMBRE_COMERCIAL,:TARIFA,:ID_S,:IDIOMA' +
        ',:PRESUPUESTO,:ADJUNTO,:TIPO_PORTES,'
      
        ':POR_PORTES,:I_PORTES,:I_PORTES_CANAL,:CAMBIO_FIJO,:VALOR_CAMB_F' +
        'IJO,:PROYECTO,:NOTAS_INTERNAS_KRI,:TIPO_LINEA_KRI,:Z_CONTACTO,:Z' +
        '_OBSERVACION,:Z_REF_CLIENTE,:RANGO,:INDICE,:PORTES,:USUARIO,:NOM' +
        'BRE,:FECHA_VALIDEZ,:PLAZO_ENTREGA,'
      
        ':MODIFICA_DOC,:FECHA_ENTREGA_PREV,:EMPLEADO_RESPONSABLE,:EMPLEAD' +
        'O_ATENCION,:TRANSPORTISTA,:INVERSION_SUJETO_PASIVO,:AUTORIZADO,:' +
        'DOCUMENTO_MUESTRAS,:PREPARADO,:EMPAQUETADO_EMPRESA,:DIR_RECOGIDA' +
        '_MANUAL,:DIR_ENTREGA_MANUAL,:EQUIPO_RECOGIDA,:EQUIPO_ENTREGA,:MA' +
        'TRICULA_RECOGIDA,:MATRICULA_ENTREGA,:FECHA_RECOGIDA_MANUAL,:FECH' +
        'A_ENTREGA_MANUAL,'
      ':ACEPTADA,:USUARIO_CREACION,:MODO_IVA,:ID_FICHA_TECNICA)')
    ModifySQL.Strings = (
      'UPDATE VER_CABECERAS_OFERTA_C'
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
      '  ,NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,TARIFA=:TARIFA '
      '  ,IDIOMA=:IDIOMA '
      '  ,PRESUPUESTO=:PRESUPUESTO '
      '  ,ADJUNTO=:ADJUNTO '
      '  ,TIPO_PORTES=:TIPO_PORTES '
      '  ,POR_PORTES=:POR_PORTES '
      '  ,I_PORTES=:I_PORTES '
      '  ,I_PORTES_CANAL=:I_PORTES_CANAL '
      '  ,CAMBIO_FIJO=:CAMBIO_FIJO '
      '  ,VALOR_CAMB_FIJO=:VALOR_CAMB_FIJO '
      '  ,PROYECTO=:PROYECTO '
      '  ,NOTAS_INTERNAS_KRI=:NOTAS_INTERNAS_KRI '
      '  ,TIPO_LINEA_KRI=:TIPO_LINEA_KRI '
      '  ,Z_CONTACTO=:Z_CONTACTO '
      '  ,Z_OBSERVACION=:Z_OBSERVACION '
      '  ,Z_REF_CLIENTE=:Z_REF_CLIENTE '
      '  ,RANGO=:RANGO '
      '  ,INDICE=:INDICE '
      '  ,PORTES=:PORTES '
      '  ,USUARIO=:USUARIO '
      '  ,NOMBRE=:NOMBRE '
      '  ,FECHA_VALIDEZ=:FECHA_VALIDEZ '
      '  ,PLAZO_ENTREGA=:PLAZO_ENTREGA '
      '  ,MODIFICA_DOC=:MODIFICA_DOC '
      '  ,FECHA_ENTREGA_PREV=:FECHA_ENTREGA_PREV '
      '  ,EMPLEADO_RESPONSABLE=:EMPLEADO_RESPONSABLE '
      '  ,EMPLEADO_ATENCION=:EMPLEADO_ATENCION '
      '  ,TRANSPORTISTA=:TRANSPORTISTA '
      '  ,INVERSION_SUJETO_PASIVO=:INVERSION_SUJETO_PASIVO '
      '  ,AUTORIZADO=:AUTORIZADO '
      '  ,DOCUMENTO_MUESTRAS=:DOCUMENTO_MUESTRAS '
      '  ,PREPARADO=:PREPARADO '
      '  ,EMPAQUETADO_EMPRESA=:EMPAQUETADO_EMPRESA '
      '  ,DIR_RECOGIDA_MANUAL=:DIR_RECOGIDA_MANUAL '
      '  ,DIR_ENTREGA_MANUAL=:DIR_ENTREGA_MANUAL '
      '  ,EQUIPO_RECOGIDA=:EQUIPO_RECOGIDA '
      '  ,EQUIPO_ENTREGA=:EQUIPO_ENTREGA '
      '  ,MATRICULA_RECOGIDA=:MATRICULA_RECOGIDA '
      '  ,MATRICULA_ENTREGA=:MATRICULA_ENTREGA '
      '  ,FECHA_RECOGIDA_MANUAL=:FECHA_RECOGIDA_MANUAL '
      '  ,FECHA_ENTREGA_MANUAL=:FECHA_ENTREGA_MANUAL '
      '  ,ACEPTADA=:ACEPTADA '
      '  ,USUARIO_CREACION=:USUARIO_CREACION '
      '  ,MODO_IVA=:MODO_IVA '
      '  ,ID_FICHA_TECNICA=:ID_FICHA_TECNICA '
      'WHERE'
      '  ID_S=:ID_S ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_CABECERAS_OFERTA_C'
      'WHERE'
      '  ID_S=:old_ID_S ')
    FetchRowSQL.Strings = (
      '/* Se establece en el OnCreate */'
      'SELECT * FROM VER_CABECERAS_OFERTA_C'
      'WHERE '
      'EMPRESA=:EMPRESA AND'
      'CANAL=:CANAL AND'
      'SERIE=:SERIE AND'
      'TIPO='#39'OFC'#39
      
        'AND (EJERCICIO=:EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTA' +
        'DO = 0)))'
      'ORDER BY EJERCICIO,RIG')
    Left = 136
    Top = 8
  end
  object FDUDetalle: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_DETALLE_OFERTA_C'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,LINEA,ALMACEN,ARTICULO,TITULO,UNI' +
        'DADES,'
      
        'UNIDADES_SERVIDAS,UNIDADES_PENDIENTES,UNIDADES_RESERVADAS,SERVID' +
        'O,PRECIO,PIEZAS_X_BULTO,BULTOS,DESCUENTO,DESCUENTO_2,DESCUENTO_3' +
        ','
      
        'COMISION,P_COSTE,M_MOV_STOCK,TIPO_IVA,P_IVA,P_RECARGO,BRUTO,B_CO' +
        'MISION,I_DESCUENTO,B_IMPONIBLE,'
      'I_COMISION,ENTRADA,NOTAS,UNIDADES_EXT,'
      
        'UNIDADES_SEC,ID_DETALLES_S,ID_S,ID_A,ID_C_A,COMISION_LINEAL,I_CO' +
        'MISION_LINEAL,TITULO_IDIOMA,TIPO_LINEA_KRI,'
      
        'ORDEN,TIPO_LINEA,ORIGEN,PROC_PROMOCION,ID_P,APLICA_UNIDADES_SECU' +
        'NDARIAS,PROYECTO,NOTAS2,CRC_NOTAS,CRC_NOTAS2,'
      
        'PRO_NUM_PLANO,TIPO_UNIDAD_LOGISTICA,TITULO_UNIDAD_LOGISTICA,U_PO' +
        'R_U_LOGISTICA,RELACIONAR_U_LOGISTICA,UNIDADES_LOGISTICAS,U_LOGIS' +
        'TICAS_RESERVADAS,ID_OFERTA_ESC,TIPO_ID_ESC,ID_ESC,'
      
        'ID_ESC_2,ID_DESPIECE,COSTE_ADICIONAL,ID_IMAGEN,FECHA_ENTREGA_PRE' +
        'V,DIRECCION_ENTREGA,MANIPULACION,ALFA_1,'
      
        'ALFA_2,ALFA_3,ALFA_4,ALFA_5,ALFA_6,ALFA_7,ALFA_8,INVERSION_SUJET' +
        'O_PASIVO,DECIMALES_UNIDADES,SIGNO_UNIDADES,'
      
        'TIPO_IMPUESTO_ADICIONAL,P_IMPUESTO_ADICIONAL,PESO,PESO_TOTAL,PES' +
        'O_REAL,ENTRADA_AGRUPACION,ECOTASA,REQUIERE_LOTE_SIMPLE,CONTROL_S' +
        'TOCK)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:LINEA,:ALMACEN,:ARTICULO,:T' +
        'ITULO,:UNIDADES,'
      
        ':UNIDADES_SERVIDAS,:UNIDADES_PENDIENTES,:UNIDADES_RESERVADAS,:SE' +
        'RVIDO,:PRECIO,:PIEZAS_X_BULTO,:BULTOS,:DESCUENTO,:DESCUENTO_2,:D' +
        'ESCUENTO_3,'
      
        ':COMISION,:P_COSTE,:M_MOV_STOCK,:TIPO_IVA,:P_IVA,:P_RECARGO,:BRU' +
        'TO,:B_COMISION,:I_DESCUENTO,:B_IMPONIBLE,'
      ':I_COMISION,:ENTRADA,:NOTAS,:UNIDADES_EXT,'
      
        ':UNIDADES_SEC,:ID_DETALLES_S,:ID_S,:ID_A,:ID_C_A,:COMISION_LINEA' +
        'L,:I_COMISION_LINEAL,:TITULO_IDIOMA,:TIPO_LINEA_KRI,'
      
        ':ORDEN,:TIPO_LINEA,:ORIGEN,:PROC_PROMOCION,:ID_P,:APLICA_UNIDADE' +
        'S_SECUNDARIAS,:PROYECTO,:NOTAS2,:CRC_NOTAS,:CRC_NOTAS2,'
      
        ':PRO_NUM_PLANO,:TIPO_UNIDAD_LOGISTICA,:TITULO_UNIDAD_LOGISTICA,:' +
        'U_POR_U_LOGISTICA,:RELACIONAR_U_LOGISTICA,:UNIDADES_LOGISTICAS,:' +
        'U_LOGISTICAS_RESERVADAS,:ID_OFERTA_ESC,:TIPO_ID_ESC,:ID_ESC,'
      
        ':ID_ESC_2,:ID_DESPIECE,:COSTE_ADICIONAL,:ID_IMAGEN,:FECHA_ENTREG' +
        'A_PREV,:DIRECCION_ENTREGA,:MANIPULACION,:ALFA_1,'
      
        ':ALFA_2,:ALFA_3,:ALFA_4,:ALFA_5,:ALFA_6,:ALFA_7,:ALFA_8,:INVERSI' +
        'ON_SUJETO_PASIVO,:DECIMALES_UNIDADES,:SIGNO_UNIDADES,'
      
        ':TIPO_IMPUESTO_ADICIONAL,:P_IMPUESTO_ADICIONAL,:PESO,:PESO_TOTAL' +
        ',:PESO_REAL,:ENTRADA_AGRUPACION,:ECOTASA,:REQUIERE_LOTE_SIMPLE,:' +
        'CONTROL_STOCK)')
    ModifySQL.Strings = (
      'UPDATE VER_DETALLE_OFERTA_C'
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
      '  ,UNIDADES_SERVIDAS=:UNIDADES_SERVIDAS '
      '  ,UNIDADES_PENDIENTES=:UNIDADES_PENDIENTES '
      '  ,UNIDADES_RESERVADAS=:UNIDADES_RESERVADAS '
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
      '  ,P_IVA=:P_IVA '
      '  ,P_RECARGO=:P_RECARGO '
      '  ,BRUTO=:BRUTO '
      '  ,B_COMISION=:B_COMISION '
      '  ,I_DESCUENTO=:I_DESCUENTO '
      '  ,B_IMPONIBLE=:B_IMPONIBLE '
      '  ,I_COMISION=:I_COMISION '
      '  ,ENTRADA=:ENTRADA '
      '  ,NOTAS=:NOTAS '
      '  ,UNIDADES_EXT=:UNIDADES_EXT '
      '  ,UNIDADES_SEC=:UNIDADES_SEC '
      '  ,ID_S=:ID_S '
      '  ,ID_A=:ID_A '
      '  ,ID_C_A=:ID_C_A '
      '  ,COMISION_LINEAL=:COMISION_LINEAL '
      '  ,I_COMISION_LINEAL=:I_COMISION_LINEAL '
      '  ,TITULO_IDIOMA=:TITULO_IDIOMA '
      '  ,TIPO_LINEA_KRI=:TIPO_LINEA_KRI '
      '  ,ORDEN=:ORDEN '
      '  ,TIPO_LINEA=:TIPO_LINEA '
      '  ,ORIGEN=:ORIGEN '
      '  ,PROC_PROMOCION=:PROC_PROMOCION '
      '  ,ID_P=:ID_P '
      '  ,APLICA_UNIDADES_SECUNDARIAS=:APLICA_UNIDADES_SECUNDARIAS '
      '  ,PROYECTO=:PROYECTO '
      '  ,NOTAS2=:NOTAS2 '
      '  ,CRC_NOTAS=:CRC_NOTAS '
      '  ,CRC_NOTAS2=:CRC_NOTAS2 '
      '  ,PRO_NUM_PLANO=:PRO_NUM_PLANO '
      '  ,TIPO_UNIDAD_LOGISTICA=:TIPO_UNIDAD_LOGISTICA '
      '  ,TITULO_UNIDAD_LOGISTICA=:TITULO_UNIDAD_LOGISTICA '
      '  ,U_POR_U_LOGISTICA=:U_POR_U_LOGISTICA '
      '  ,RELACIONAR_U_LOGISTICA=:RELACIONAR_U_LOGISTICA '
      '  ,UNIDADES_LOGISTICAS=:UNIDADES_LOGISTICAS '
      '  ,U_LOGISTICAS_RESERVADAS=:U_LOGISTICAS_RESERVADAS '
      '  ,ID_OFERTA_ESC=:ID_OFERTA_ESC '
      '  ,TIPO_ID_ESC=:TIPO_ID_ESC '
      '  ,ID_ESC=:ID_ESC '
      '  ,ID_ESC_2=:ID_ESC_2 '
      '  ,ID_DESPIECE=:ID_DESPIECE '
      '  ,COSTE_ADICIONAL=:COSTE_ADICIONAL '
      '  ,ID_IMAGEN=:ID_IMAGEN '
      '  ,FECHA_ENTREGA_PREV=:FECHA_ENTREGA_PREV '
      '  ,DIRECCION_ENTREGA=:DIRECCION_ENTREGA '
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
      '  ,PESO=:PESO '
      '  ,PESO_TOTAL=:PESO_TOTAL '
      '  ,PESO_REAL=:PESO_REAL '
      '  ,ENTRADA_AGRUPACION=:ENTRADA_AGRUPACION '
      '  ,ECOTASA=:ECOTASA '
      '  ,REQUIERE_LOTE_SIMPLE=:REQUIERE_LOTE_SIMPLE '
      '  ,CONTROL_STOCK=:CONTROL_STOCK '
      'WHERE'
      '  ID_DETALLES_S=:ID_DETALLES_S ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_DETALLE_OFERTA_C'
      'WHERE'
      '  ID_DETALLES_S=:old_ID_DETALLES_S ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_DETALLE_OFERTA_C'
      'WHERE'
      '  ID_DETALLES_S=:ID_DETALLES_S ')
    Left = 144
    Top = 128
  end
  object QDetalle: TFDQuery
    AfterOpen = QDetalleAfterOpen
    BeforePost = QDetalleBeforePost
    AfterPost = QDetalleAfterPost
    OnNewRecord = QDetalleNewRecord
    IndexFieldNames = 'ID_S'
    MasterSource = DSCabecera
    MasterFields = 'ID_S'
    DetailFields = 'ID_S'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM VER_DETALLE_OFERTA_C'
      'WHERE'
      'ID_S = :ID_S'
      'ORDER BY ORDEN'
      '')
    Left = 56
    Top = 128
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
      DisplayLabel = 'Oferta'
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
      DisplayLabel = 'Art'#39#237#39'culo'
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      OnChange = QDetalleARTICULOChange
      Size = 15
    end
    object QDetalleTITULO: TStringField
      DisplayLabel = 'Desc. Art'#39#237#39'culo'
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 256
    end
    object QDetalleUNIDADES: TFloatField
      DisplayLabel = 'Unidades'
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QDetalleUNIDADES_SERVIDAS: TFloatField
      DisplayLabel = 'Uds. Servidas'
      FieldName = 'UNIDADES_SERVIDAS'
      Origin = 'UNIDADES_SERVIDAS'
    end
    object QDetalleUNIDADES_PENDIENTES: TFloatField
      DisplayLabel = 'Uds. Pendientes'
      FieldName = 'UNIDADES_PENDIENTES'
      Origin = 'UNIDADES_PENDIENTES'
    end
    object QDetalleUNIDADES_RESERVADAS: TFloatField
      DisplayLabel = 'Uds. Reservadas'
      FieldName = 'UNIDADES_RESERVADAS'
      Origin = 'UNIDADES_RESERVADAS'
    end
    object QDetalleSERVIDO: TSmallintField
      DisplayLabel = 'Servido'
      FieldName = 'SERVIDO'
      Origin = 'SERVIDO'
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
      DisplayFormat = '0.00%'
      currency = False
    end
    object QDetalleDESCUENTO_2: TCurrencyField
      DisplayLabel = 'Desc. 2'
      FieldName = 'DESCUENTO_2'
      Origin = 'DESCUENTO_2'
      DisplayFormat = '0.00%'
      currency = False
    end
    object QDetalleDESCUENTO_3: TCurrencyField
      DisplayLabel = 'Desc. 3'
      FieldName = 'DESCUENTO_3'
      Origin = 'DESCUENTO_3'
      DisplayFormat = '0.00%'
      currency = False
    end
    object QDetalleCOMISION: TCurrencyField
      DisplayLabel = 'Comision'
      FieldName = 'COMISION'
      Origin = 'COMISION'
    end
    object QDetalleP_COSTE: TFloatField
      DisplayLabel = 'P. Coste'
      FieldName = 'P_COSTE'
      Origin = 'P_COSTE'
    end
    object QDetalleM_MOV_STOCK: TIntegerField
      DisplayLabel = 'N. Mov. Stock'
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
      DisplayLabel = '% Rec'
      FieldName = 'P_RECARGO'
      Origin = 'P_RECARGO'
    end
    object QDetalleBRUTO: TFloatField
      DisplayLabel = 'Bruto'
      FieldName = 'BRUTO'
      Origin = 'BRUTO'
    end
    object QDetalleB_COMISION: TFloatField
      DisplayLabel = 'B. Comision'
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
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
    object QDetalleI_COMISION: TFloatField
      DisplayLabel = 'Imp. Comision'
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
      DisplayLabel = 'Liquido'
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
    object QDetalleUNIDADES_SEC: TFloatField
      DisplayLabel = 'Uds. Sec.'
      FieldName = 'UNIDADES_SEC'
      Origin = 'UNIDADES_SEC'
    end
    object QDetalleID_DETALLES_S: TIntegerField
      DisplayLabel = 'ID Det.'
      FieldName = 'ID_DETALLES_S'
      Origin = 'ID_DETALLES_S'
    end
    object QDetalleID_S: TIntegerField
      DisplayLabel = 'ID Cab.'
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
    object QDetalleCOMISION_LINEAL: TFloatField
      DisplayLabel = 'Comision Lineal'
      FieldName = 'COMISION_LINEAL'
      Origin = 'COMISION_LINEAL'
    end
    object QDetalleI_COMISION_LINEAL: TFloatField
      DisplayLabel = 'Imp. Com. Lineal'
      FieldName = 'I_COMISION_LINEAL'
      Origin = 'I_COMISION_LINEAL'
    end
    object QDetalleTITULO_IDIOMA: TStringField
      DisplayLabel = 'Tit. Idioma'
      FieldName = 'TITULO_IDIOMA'
      Origin = 'TITULO_IDIOMA'
      Size = 256
    end
    object QDetalleTIPO_LINEA_KRI: TIntegerField
      DisplayLabel = 'Tipo Linea'
      FieldName = 'TIPO_LINEA_KRI'
      Origin = 'TIPO_LINEA_KRI'
    end
    object QDetalleORDEN: TIntegerField
      DisplayLabel = 'Orden'
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
    end
    object QDetalleTIPO_LINEA: TStringField
      DisplayLabel = 'Tipo Linea'
      FieldName = 'TIPO_LINEA'
      Origin = 'TIPO_LINEA'
      FixedChar = True
      Size = 3
    end
    object QDetalleORIGEN: TIntegerField
      DisplayLabel = 'Origen'
      FieldName = 'ORIGEN'
      Origin = 'ORIGEN'
    end
    object QDetallePROC_PROMOCION: TSmallintField
      DisplayLabel = 'Proc. Prom.'
      FieldName = 'PROC_PROMOCION'
      Origin = 'PROC_PROMOCION'
    end
    object QDetalleID_P: TIntegerField
      DisplayLabel = 'ID Prom.'
      FieldName = 'ID_P'
      Origin = 'ID_P'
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
    object QDetallePRO_NUM_PLANO: TStringField
      DisplayLabel = 'Pro. Num. Plano'
      FieldName = 'PRO_NUM_PLANO'
      Origin = 'PRO_NUM_PLANO'
      Size = 35
    end
    object QDetalleTIPO_UNIDAD_LOGISTICA: TStringField
      DisplayLabel = 'Tipo Uds. Log.'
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
      DisplayLabel = 'Uds. Log.'
      FieldName = 'UNIDADES_LOGISTICAS'
      Origin = 'UNIDADES_LOGISTICAS'
    end
    object QDetalleU_LOGISTICAS_RESERVADAS: TFloatField
      DisplayLabel = 'U. Log. Reservadas'
      FieldName = 'U_LOGISTICAS_RESERVADAS'
      Origin = 'U_LOGISTICAS_RESERVADAS'
    end
    object QDetalleID_OFERTA_ESC: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'ID_OFERTA_ESC'
      Origin = 'ID_OFERTA_ESC'
    end
    object QDetalleTIPO_ID_ESC: TStringField
      DisplayLabel = 'Tipo Id Esc.'
      FieldName = 'TIPO_ID_ESC'
      Origin = 'TIPO_ID_ESC'
      Size = 3
    end
    object QDetalleID_ESC: TIntegerField
      DisplayLabel = 'ID Esc.'
      FieldName = 'ID_ESC'
      Origin = 'ID_ESC'
    end
    object QDetalleID_ESC_2: TIntegerField
      DisplayLabel = 'ID Esc. 2'
      FieldName = 'ID_ESC_2'
      Origin = 'ID_ESC_2'
    end
    object QDetalleID_DESPIECE: TIntegerField
      DisplayLabel = 'ID Despiece'
      FieldName = 'ID_DESPIECE'
      Origin = 'ID_DESPIECE'
    end
    object QDetalleCOSTE_ADICIONAL: TFloatField
      DisplayLabel = 'Coste Adic.'
      FieldName = 'COSTE_ADICIONAL'
      Origin = 'COSTE_ADICIONAL'
    end
    object QDetalleID_IMAGEN: TIntegerField
      DisplayLabel = 'Imagen'
      FieldName = 'ID_IMAGEN'
      Origin = 'ID_IMAGEN'
    end
    object QDetalleFECHA_ENTREGA_PREV: TSQLTimeStampField
      DisplayLabel = 'Fecha Entrega Prev.'
      FieldName = 'FECHA_ENTREGA_PREV'
      Origin = 'FECHA_ENTREGA_PREV'
    end
    object QDetalleDIRECCION_ENTREGA: TSmallintField
      DisplayLabel = 'Dir. Entrega'
      FieldName = 'DIRECCION_ENTREGA'
      Origin = 'DIRECCION_ENTREGA'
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
    object QDetalleENTRADA_AGRUPACION: TIntegerField
      FieldName = 'ENTRADA_AGRUPACION'
      Origin = 'ENTRADA_AGRUPACION'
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
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 648
    Top = 27
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 648
    Top = 91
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
    Left = 56
    Top = 264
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
    Left = 343
    Top = 21
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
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
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA'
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
  object QIndices: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA;RANGO'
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
  object QRangos: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA'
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
  object QTerceros: TFDQuery
    IndexFieldNames = 'TERCERO'
    MasterSource = DSCabecera
    MasterFields = 'TERCERO'
    DetailFields = 'TERCERO'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM SYS_TERCEROS'
      'WHERE TERCERO=:TERCERO')
    Left = 464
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
    Top = 240
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object QDirecciones: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'TERCERO;DIRECCION'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT DIRECCION,TITULO, DIR_TRANSPORTISTA '
      'FROM VER_DIRECCIONES'
      'WHERE '
      'TERCERO=:TERCERO AND '
      'DIRECCION=:DIRECCION')
    Left = 528
    Top = 96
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
      end>
  end
  object DSQDetalle: TDataSource
    DataSet = QDetalle
    Left = 56
    Top = 200
  end
  object QArticulos: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA;EJERCICIO;CANAL'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VER_ARTICULOS_CUENTAS'
      ''
      'WHERE FAMILIA <> '#39'SYS'#39' AND '
      'EMPRESA=:EMPRESA and'
      'EJERCICIO=:EJERCICIO and'
      'CANAL=:CANAL OFFSET 0 ROWS FETCH NEXT 100 ROWS ONLY')
    Left = 336
    Top = 241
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
    object QArticulosEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QArticulosEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QArticulosCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QArticulosARTICULO: TStringField
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Size = 15
    end
    object QArticulosTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QArticulosTITULO_LARGO: TStringField
      FieldName = 'TITULO_LARGO'
      Origin = 'TITULO_LARGO'
      Size = 256
    end
    object QArticulosID_FAMILIA: TIntegerField
      FieldName = 'ID_FAMILIA'
      Origin = 'ID_FAMILIA'
    end
    object QArticulosFAMILIA: TStringField
      FieldName = 'FAMILIA'
      Origin = 'FAMILIA'
      Size = 5
    end
    object QArticulosID_SUBFAMILIA: TIntegerField
      FieldName = 'ID_SUBFAMILIA'
      Origin = 'ID_SUBFAMILIA'
    end
    object QArticulosSUBFAMILIA: TStringField
      FieldName = 'SUBFAMILIA'
      Origin = 'SUBFAMILIA'
      Size = 5
    end
    object QArticulosP_COSTE: TFloatField
      FieldName = 'P_COSTE'
      Origin = 'P_COSTE'
    end
    object QArticulosABIERTO: TSmallintField
      FieldName = 'ABIERTO'
      Origin = 'ABIERTO'
    end
    object QArticulosVIRTUAL: TSmallintField
      FieldName = 'VIRTUAL'
      Origin = 'VIRTUAL'
    end
    object QArticulosCONTROL_STOCK: TSmallintField
      FieldName = 'CONTROL_STOCK'
      Origin = 'CONTROL_STOCK'
    end
    object QArticulosPAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
    end
    object QArticulosTIPO_IVA: TSmallintField
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
    end
    object QArticulosCTA_COMPRAS: TStringField
      FieldName = 'CTA_COMPRAS'
      Origin = 'CTA_COMPRAS'
      Size = 15
    end
    object QArticulosCTA_VENTAS: TStringField
      FieldName = 'CTA_VENTAS'
      Origin = 'CTA_VENTAS'
      Size = 15
    end
    object QArticulosCTA_DEVOLUCION_COMPRAS: TStringField
      FieldName = 'CTA_DEVOLUCION_COMPRAS'
      Origin = 'CTA_DEVOLUCION_COMPRAS'
      Size = 15
    end
    object QArticulosCTA_DEVOLUCION_VENTAS: TStringField
      FieldName = 'CTA_DEVOLUCION_VENTAS'
      Origin = 'CTA_DEVOLUCION_VENTAS'
      Size = 15
    end
    object QArticulosCTA_ABONO_COMPRAS: TStringField
      FieldName = 'CTA_ABONO_COMPRAS'
      Origin = 'CTA_ABONO_COMPRAS'
      Size = 15
    end
    object QArticulosCTA_ABONO_VENTAS: TStringField
      FieldName = 'CTA_ABONO_VENTAS'
      Origin = 'CTA_ABONO_VENTAS'
      Size = 15
    end
    object QArticulosENTRADA: TIntegerField
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QArticulosUNIDADES: TStringField
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
      Size = 2
    end
    object QArticulosTITULO_CORTO: TStringField
      FieldName = 'TITULO_CORTO'
      Origin = 'TITULO_CORTO'
    end
    object QArticulosNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QArticulosDISPONIBILIDAD: TSmallintField
      FieldName = 'DISPONIBILIDAD'
      Origin = 'DISPONIBILIDAD'
    end
    object QArticulosACTUALIZA_VENTA: TSmallintField
      FieldName = 'ACTUALIZA_VENTA'
      Origin = 'ACTUALIZA_VENTA'
    end
    object QArticulosPTO_VERDE: TFloatField
      FieldName = 'PTO_VERDE'
      Origin = 'PTO_VERDE'
    end
    object QArticulosCONTROLA_MEDIDAS: TIntegerField
      FieldName = 'CONTROLA_MEDIDAS'
      Origin = 'CONTROLA_MEDIDAS'
    end
    object QArticulosSERIALIZADO: TSmallintField
      FieldName = 'SERIALIZADO'
      Origin = 'SERIALIZADO'
    end
    object QArticulosGARANTIA: TSmallintField
      FieldName = 'GARANTIA'
      Origin = 'GARANTIA'
    end
    object QArticulosPRODUCCION: TSmallintField
      FieldName = 'PRODUCCION'
      Origin = 'PRODUCCION'
    end
    object QArticulosDESCUENTO: TCurrencyField
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
    end
    object QArticulosDESCUENTO_2: TCurrencyField
      FieldName = 'DESCUENTO_2'
      Origin = 'DESCUENTO_2'
    end
    object QArticulosDESCUENTO_3: TCurrencyField
      FieldName = 'DESCUENTO_3'
      Origin = 'DESCUENTO_3'
    end
    object QArticulosIVA_ESCANDALLO: TSmallintField
      FieldName = 'IVA_ESCANDALLO'
      Origin = 'IVA_ESCANDALLO'
    end
    object QArticulosPVP_POR_UD_SECUNDARIA: TSmallintField
      FieldName = 'PVP_POR_UD_SECUNDARIA'
      Origin = 'PVP_POR_UD_SECUNDARIA'
    end
    object QArticulosALFA_1: TStringField
      FieldName = 'ALFA_1'
      Origin = 'ALFA_1'
      Size = 40
    end
    object QArticulosALFA_2: TStringField
      FieldName = 'ALFA_2'
      Origin = 'ALFA_2'
      Size = 40
    end
    object QArticulosALFA_3: TStringField
      FieldName = 'ALFA_3'
      Origin = 'ALFA_3'
      Size = 40
    end
    object QArticulosALFA_4: TStringField
      FieldName = 'ALFA_4'
      Origin = 'ALFA_4'
      Size = 40
    end
    object QArticulosALFA_5: TStringField
      FieldName = 'ALFA_5'
      Origin = 'ALFA_5'
      Size = 40
    end
    object QArticulosALFA_6: TStringField
      FieldName = 'ALFA_6'
      Origin = 'ALFA_6'
      Size = 40
    end
    object QArticulosALFA_7: TStringField
      FieldName = 'ALFA_7'
      Origin = 'ALFA_7'
      Size = 40
    end
    object QArticulosALFA_8: TStringField
      FieldName = 'ALFA_8'
      Origin = 'ALFA_8'
      Size = 40
    end
    object QArticulosSERIALIZADO_KRI: TSmallintField
      FieldName = 'SERIALIZADO_KRI'
      Origin = 'SERIALIZADO_KRI'
    end
    object QArticulosLOTES_KRI: TSmallintField
      FieldName = 'LOTES_KRI'
      Origin = 'LOTES_KRI'
    end
    object QArticulosLOTES: TSmallintField
      FieldName = 'LOTES'
      Origin = 'LOTES'
    end
    object QArticulosMULTIPLO_1: TFloatField
      FieldName = 'MULTIPLO_1'
      Origin = 'MULTIPLO_1'
    end
    object QArticulosMULTIPLO_2: TFloatField
      FieldName = 'MULTIPLO_2'
      Origin = 'MULTIPLO_2'
    end
    object QArticulosMULTIPLO_3: TFloatField
      FieldName = 'MULTIPLO_3'
      Origin = 'MULTIPLO_3'
    end
    object QArticulosMULTIPLO_4: TFloatField
      FieldName = 'MULTIPLO_4'
      Origin = 'MULTIPLO_4'
    end
    object QArticulosFACTOR_ESCALA: TFloatField
      FieldName = 'FACTOR_ESCALA'
      Origin = 'FACTOR_ESCALA'
    end
    object QArticulosUD_MINIMO_COMPRA: TFloatField
      FieldName = 'UD_MINIMO_COMPRA'
      Origin = 'UD_MINIMO_COMPRA'
    end
    object QArticulosUD_MINIMO_VENTA: TFloatField
      FieldName = 'UD_MINIMO_VENTA'
      Origin = 'UD_MINIMO_VENTA'
    end
    object QArticulosID_A_M_C_T: TIntegerField
      FieldName = 'ID_A_M_C_T'
      Origin = 'ID_A_M_C_T'
    end
    object QArticulosID_A: TIntegerField
      FieldName = 'ID_A'
      Origin = 'ID_A'
    end
    object QArticulosID_C_A: TIntegerField
      FieldName = 'ID_C_A'
      Origin = 'ID_C_A'
    end
    object QArticulosIMAGEN: TIntegerField
      FieldName = 'IMAGEN'
      Origin = 'IMAGEN'
    end
    object QArticulosID_GALERIA: TIntegerField
      FieldName = 'ID_GALERIA'
      Origin = 'ID_GALERIA'
    end
    object QArticulosCODIGO_INTRA: TStringField
      FieldName = 'CODIGO_INTRA'
      Origin = 'CODIGO_INTRA'
      FixedChar = True
      Size = 10
    end
    object QArticulosPESO: TFloatField
      FieldName = 'PESO'
      Origin = 'PESO'
    end
    object QArticulosUBICABLE: TSmallintField
      FieldName = 'UBICABLE'
      Origin = 'UBICABLE'
    end
    object QArticulosVOLUMEN_UNIT: TFloatField
      FieldName = 'VOLUMEN_UNIT'
      Origin = 'VOLUMEN_UNIT'
    end
    object QArticulosDIAMETRO_UNIT: TFloatField
      FieldName = 'DIAMETRO_UNIT'
      Origin = 'DIAMETRO_UNIT'
    end
    object QArticulosDEFECTO_UD_SECUNDARIA: TFloatField
      FieldName = 'DEFECTO_UD_SECUNDARIA'
      Origin = 'DEFECTO_UD_SECUNDARIA'
    end
    object QArticulosNOTAS_COMPRAS: TMemoField
      FieldName = 'NOTAS_COMPRAS'
      Origin = 'NOTAS_COMPRAS'
      BlobType = ftMemo
    end
    object QArticulosNOTAS_VENTAS: TMemoField
      FieldName = 'NOTAS_VENTAS'
      Origin = 'NOTAS_VENTAS'
      BlobType = ftMemo
    end
    object QArticulosNO_CALCULA_STOCKMINMAX: TSmallintField
      FieldName = 'NO_CALCULA_STOCKMINMAX'
      Origin = 'NO_CALCULA_STOCKMINMAX'
    end
    object QArticulosCRC_NOTAS: TStringField
      FieldName = 'CRC_NOTAS'
      Origin = 'CRC_NOTAS'
      Size = 15
    end
    object QArticulosCRC_NOTAS_COMPRAS: TStringField
      FieldName = 'CRC_NOTAS_COMPRAS'
      Origin = 'CRC_NOTAS_COMPRAS'
      Size = 15
    end
    object QArticulosCRC_NOTAS_VENTAS: TStringField
      FieldName = 'CRC_NOTAS_VENTAS'
      Origin = 'CRC_NOTAS_VENTAS'
      Size = 15
    end
    object QArticulosANTICIPO: TSmallintField
      FieldName = 'ANTICIPO'
      Origin = 'ANTICIPO'
    end
    object QArticulosANTICIPO_CONTADO: TSmallintField
      FieldName = 'ANTICIPO_CONTADO'
      Origin = 'ANTICIPO_CONTADO'
    end
    object QArticulosANTICIPO_PREG_DATOS: TSmallintField
      FieldName = 'ANTICIPO_PREG_DATOS'
      Origin = 'ANTICIPO_PREG_DATOS'
    end
    object QArticulosWEB: TSmallintField
      FieldName = 'WEB'
      Origin = 'WEB'
    end
    object QArticulosFABRICANTE: TIntegerField
      FieldName = 'FABRICANTE'
      Origin = 'FABRICANTE'
    end
    object QArticulosBAJA: TSmallintField
      FieldName = 'BAJA'
      Origin = 'BAJA'
    end
    object QArticulosFECHA_BAJA: TSQLTimeStampField
      FieldName = 'FECHA_BAJA'
      Origin = 'FECHA_BAJA'
    end
    object QArticulosMOTIVO_BAJA: TStringField
      FieldName = 'MOTIVO_BAJA'
      Origin = 'MOTIVO_BAJA'
      Size = 60
    end
    object QArticulosTIPO_CLAVE_ADR: TIntegerField
      FieldName = 'TIPO_CLAVE_ADR'
      Origin = 'TIPO_CLAVE_ADR'
    end
    object QArticulosCANTIDAD_LIMITADA: TSmallintField
      FieldName = 'CANTIDAD_LIMITADA'
      Origin = 'CANTIDAD_LIMITADA'
    end
    object QArticulosTIPO_ARTICULO_TYC: TStringField
      FieldName = 'TIPO_ARTICULO_TYC'
      Origin = 'TIPO_ARTICULO_TYC'
      Size = 3
    end
    object QArticulosZ_MODELO: TStringField
      FieldName = 'Z_MODELO'
      Origin = 'Z_MODELO'
      FixedChar = True
      Size = 5
    end
    object QArticulosZ_LINEA: TFloatField
      FieldName = 'Z_LINEA'
      Origin = 'Z_LINEA'
    end
    object QArticulosZ_SALIDA: TFloatField
      FieldName = 'Z_SALIDA'
      Origin = 'Z_SALIDA'
    end
    object QArticulosZ_ARMAZON: TStringField
      FieldName = 'Z_ARMAZON'
      Origin = 'Z_ARMAZON'
      Size = 15
    end
    object QArticulosZ_LONA: TStringField
      FieldName = 'Z_LONA'
      Origin = 'Z_LONA'
      Size = 15
    end
    object QArticulosZ_LONA_TIPO: TStringField
      FieldName = 'Z_LONA_TIPO'
      Origin = 'Z_LONA_TIPO'
      Size = 3
    end
    object QArticulosZ_LONA_FORMA: TStringField
      FieldName = 'Z_LONA_FORMA'
      Origin = 'Z_LONA_FORMA'
      Size = 3
    end
    object QArticulosZ_LONA_MODELO: TStringField
      FieldName = 'Z_LONA_MODELO'
      Origin = 'Z_LONA_MODELO'
      Size = 10
    end
    object QArticulosZ_LONA_CONFECCION: TStringField
      FieldName = 'Z_LONA_CONFECCION'
      Origin = 'Z_LONA_CONFECCION'
      Size = 3
    end
    object QArticulosZ_LACADO: TSmallintField
      FieldName = 'Z_LACADO'
      Origin = 'Z_LACADO'
    end
    object QArticulosZ_TIPO_LACADO: TStringField
      FieldName = 'Z_TIPO_LACADO'
      Origin = 'Z_TIPO_LACADO'
      FixedChar = True
      Size = 2
    end
    object QArticulosZ_CORTE: TSmallintField
      FieldName = 'Z_CORTE'
      Origin = 'Z_CORTE'
    end
    object QArticulosZ_QUITAR_SI_HAY_MOTOR: TSmallintField
      FieldName = 'Z_QUITAR_SI_HAY_MOTOR'
      Origin = 'Z_QUITAR_SI_HAY_MOTOR'
    end
    object QArticulosZ_SUSTITUTO: TStringField
      FieldName = 'Z_SUSTITUTO'
      Origin = 'Z_SUSTITUTO'
      Size = 15
    end
    object QArticulosZ_KIT_TIPO: TStringField
      FieldName = 'Z_KIT_TIPO'
      Origin = 'Z_KIT_TIPO'
      Size = 3
    end
    object QArticulosZ_PREPARABLE: TSmallintField
      FieldName = 'Z_PREPARABLE'
      Origin = 'Z_PREPARABLE'
    end
    object QArticulosZ_MERMA: TCurrencyField
      FieldName = 'Z_MERMA'
      Origin = 'Z_MERMA'
    end
    object QArticulosZ_FORZAR_LACADO_SN: TSmallintField
      FieldName = 'Z_FORZAR_LACADO_SN'
      Origin = 'Z_FORZAR_LACADO_SN'
    end
    object QArticulosZ_TIPO_LACADO_FORZADO: TStringField
      FieldName = 'Z_TIPO_LACADO_FORZADO'
      Origin = 'Z_TIPO_LACADO_FORZADO'
      Size = 2
    end
    object QArticulosCOMPONENTE_MOTOR: TSmallintField
      FieldName = 'COMPONENTE_MOTOR'
      Origin = 'COMPONENTE_MOTOR'
    end
    object QArticulosULT_MODIFICACION: TSQLTimeStampField
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
    end
    object QArticulosZ_LAM_ANCHO: TFloatField
      FieldName = 'Z_LAM_ANCHO'
      Origin = 'Z_LAM_ANCHO'
    end
    object QArticulosZ_LAM_LARGO: TFloatField
      FieldName = 'Z_LAM_LARGO'
      Origin = 'Z_LAM_LARGO'
    end
    object QArticulosZ_LAM_COLOR: TStringField
      FieldName = 'Z_LAM_COLOR'
      Origin = 'Z_LAM_COLOR'
      FixedChar = True
      Size = 2
    end
    object QArticulosSUBTIPO_ARTICULO_TYC: TStringField
      FieldName = 'SUBTIPO_ARTICULO_TYC'
      Origin = 'SUBTIPO_ARTICULO_TYC'
      Size = 3
    end
    object QArticulosEXPORTAR: TSmallintField
      FieldName = 'EXPORTAR'
      Origin = 'EXPORTAR'
    end
    object QArticulosCOSTE_ADICIONAL: TFloatField
      FieldName = 'COSTE_ADICIONAL'
      Origin = 'COSTE_ADICIONAL'
    end
    object QArticulosZ_QUITAR_SI_ES_MANUAL: TSmallintField
      FieldName = 'Z_QUITAR_SI_ES_MANUAL'
      Origin = 'Z_QUITAR_SI_ES_MANUAL'
    end
    object QArticulosID_MARCA: TIntegerField
      FieldName = 'ID_MARCA'
      Origin = 'ID_MARCA'
    end
    object QArticulosMARCA: TStringField
      FieldName = 'MARCA'
      Origin = 'MARCA'
      Size = 5
    end
    object QArticulosTITULO_MARCA: TStringField
      FieldName = 'TITULO_MARCA'
      Origin = 'TITULO_MARCA'
      Size = 60
    end
    object QArticulosPMP: TFloatField
      FieldName = 'PMP'
      Origin = 'PMP'
    end
    object QArticulosPRECIO_MERCADO: TFloatField
      FieldName = 'PRECIO_MERCADO'
      Origin = 'PRECIO_MERCADO'
    end
    object QArticulosCOD_COLOR_HILO: TStringField
      FieldName = 'COD_COLOR_HILO'
      Origin = 'COD_COLOR_HILO'
      Size = 3
    end
    object QArticulosID_A_M: TIntegerField
      FieldName = 'ID_A_M'
      Origin = 'ID_A_M'
    end
    object QArticulosBLOQUEO_COMPRAS: TSmallintField
      FieldName = 'BLOQUEO_COMPRAS'
      Origin = 'BLOQUEO_COMPRAS'
    end
    object QArticulosMOTIVO_BLOQUEO_COMPRAS: TStringField
      FieldName = 'MOTIVO_BLOQUEO_COMPRAS'
      Origin = 'MOTIVO_BLOQUEO_COMPRAS'
      Size = 40
    end
    object QArticulosBLOQUEO_VENTAS: TSmallintField
      FieldName = 'BLOQUEO_VENTAS'
      Origin = 'BLOQUEO_VENTAS'
    end
    object QArticulosMOTIVO_BLOQUEO_VENTAS: TStringField
      FieldName = 'MOTIVO_BLOQUEO_VENTAS'
      Origin = 'MOTIVO_BLOQUEO_VENTAS'
      Size = 40
    end
    object QArticulosADR_PACKAGE: TStringField
      FieldName = 'ADR_PACKAGE'
      Origin = 'ADR_PACKAGE'
      Size = 40
    end
    object QArticulosTIPO_ARTICULO: TStringField
      FieldName = 'TIPO_ARTICULO'
      Origin = 'TIPO_ARTICULO'
      FixedChar = True
      Size = 3
    end
    object QArticulosTIPO_REGISTRO_FITOSANITARIO: TStringField
      FieldName = 'TIPO_REGISTRO_FITOSANITARIO'
      Origin = 'TIPO_REGISTRO_FITOSANITARIO'
      FixedChar = True
      Size = 1
    end
    object QArticulosPREPARABLE: TSmallintField
      FieldName = 'PREPARABLE'
      Origin = 'PREPARABLE'
    end
    object QArticulosTIPO_IBAE: TSmallintField
      FieldName = 'TIPO_IBAE'
      Origin = 'TIPO_IBAE'
    end
    object QArticulosLITROS_POR_UNIDAD: TFloatField
      FieldName = 'LITROS_POR_UNIDAD'
      Origin = 'LITROS_POR_UNIDAD'
    end
    object QArticulosZ_RIBETE_DEFECTO: TStringField
      FieldName = 'Z_RIBETE_DEFECTO'
      Origin = 'Z_RIBETE_DEFECTO'
      Size = 3
    end
    object QArticulosZ_LON_COLOR_1: TStringField
      FieldName = 'Z_LON_COLOR_1'
      Origin = 'Z_LON_COLOR_1'
      Size = 5
    end
    object QArticulosZ_LON_COLOR_2: TStringField
      FieldName = 'Z_LON_COLOR_2'
      Origin = 'Z_LON_COLOR_2'
      Size = 5
    end
    object QArticulosZ_LON_COLOR_3: TStringField
      FieldName = 'Z_LON_COLOR_3'
      Origin = 'Z_LON_COLOR_3'
      Size = 5
    end
    object QArticulosFORMULA_DEFECTO: TIntegerField
      FieldName = 'FORMULA_DEFECTO'
      Origin = 'FORMULA_DEFECTO'
    end
    object QArticulosTIPO_IMPUESTO_ADICIONAL: TSmallintField
      FieldName = 'TIPO_IMPUESTO_ADICIONAL'
      Origin = 'TIPO_IMPUESTO_ADICIONAL'
    end
    object QArticulosGENERAR_PEDIDO_COMPRA_SIEMPRE: TSmallintField
      FieldName = 'GENERAR_PEDIDO_COMPRA_SIEMPRE'
      Origin = 'GENERAR_PEDIDO_COMPRA_SIEMPRE'
    end
    object QArticulosSECCION: TStringField
      FieldName = 'SECCION'
      Origin = 'SECCION'
      FixedChar = True
      Size = 3
    end
    object QArticulosFACTOR_UNIDAD: TFloatField
      FieldName = 'FACTOR_UNIDAD'
      Origin = 'FACTOR_UNIDAD'
    end
    object QArticulosNO_APLICA_DESC_LINEA_CLIENTE: TSmallintField
      FieldName = 'NO_APLICA_DESC_LINEA_CLIENTE'
      Origin = 'NO_APLICA_DESC_LINEA_CLIENTE'
    end
    object QArticulosALTO: TFloatField
      FieldName = 'ALTO'
      Origin = 'ALTO'
    end
    object QArticulosANCHO: TFloatField
      FieldName = 'ANCHO'
      Origin = 'ANCHO'
    end
    object QArticulosFONDO: TFloatField
      FieldName = 'FONDO'
      Origin = 'FONDO'
    end
    object QArticulosFECHA_ALTA: TSQLTimeStampField
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
    end
    object QArticulosKG_PLASTICO_VIRGEN: TFloatField
      FieldName = 'KG_PLASTICO_VIRGEN'
      Origin = 'KG_PLASTICO_VIRGEN'
    end
    object QArticulosIMPORTE_IEPNR: TFloatField
      FieldName = 'IMPORTE_IEPNR'
      Origin = 'IMPORTE_IEPNR'
    end
    object QArticulosECOTASA: TFloatField
      FieldName = 'ECOTASA'
      Origin = 'ECOTASA'
    end
    object QArticulosTASA_DE_DESTRUCCION: TFloatField
      FieldName = 'TASA_DE_DESTRUCCION'
      Origin = 'TASA_DE_DESTRUCCION'
    end
    object QArticulosPASTADAS: TIntegerField
      FieldName = 'PASTADAS'
      Origin = 'PASTADAS'
    end
    object QArticulosPASTADA_CANT_ETIQUETAS: TIntegerField
      FieldName = 'PASTADA_CANT_ETIQUETAS'
      Origin = 'PASTADA_CANT_ETIQUETAS'
    end
    object QArticulosINFLUYE_MARGEN: TSmallintField
      FieldName = 'INFLUYE_MARGEN'
      Origin = 'INFLUYE_MARGEN'
    end
    object QArticulosPARETO: TStringField
      FieldName = 'PARETO'
      Origin = 'PARETO'
      Size = 1
    end
    object QArticulosESTRATEGIA_COMPRA: TIntegerField
      FieldName = 'ESTRATEGIA_COMPRA'
      Origin = 'ESTRATEGIA_COMPRA'
    end
    object QArticulosIEPNR_CLAVE_PRODUCTO: TStringField
      FieldName = 'IEPNR_CLAVE_PRODUCTO'
      Origin = 'IEPNR_CLAVE_PRODUCTO'
      Size = 1
    end
    object QArticulosIEPNR_KILOGRAMOS: TFloatField
      FieldName = 'IEPNR_KILOGRAMOS'
      Origin = 'IEPNR_KILOGRAMOS'
    end
    object QArticulosIEPNR_KILOGRAMOS_NO_RECICLADOS: TFloatField
      FieldName = 'IEPNR_KILOGRAMOS_NO_RECICLADOS'
      Origin = 'IEPNR_KILOGRAMOS_NO_RECICLADOS'
    end
    object QArticulosREQUIERE_LOTE_SIMPLE: TSmallintField
      FieldName = 'REQUIERE_LOTE_SIMPLE'
      Origin = 'REQUIERE_LOTE_SIMPLE'
    end
  end
  object QClientes: TFDQuery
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
    Left = 256
    Top = 32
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
  end
  object QSeries: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_SERIES')
    Left = 424
    Top = 232
  end
end
