object DMFacturas: TDMFacturas
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 672
  Width = 1183
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 1022
    Top = 91
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 1022
    Top = 27
  end
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 56
    Top = 64
  end
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    AfterInsert = QCabeceraAfterInsert
    BeforeEdit = QCabeceraBeforeEdit
    BeforePost = QCabeceraBeforePost
    AfterPost = QCabeceraAfterPost
    BeforeDelete = QCabeceraBeforeDelete
    AfterDelete = QCabeceraAfterDelete
    AfterScroll = QCabeceraAfterScroll
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize]
    FetchOptions.RowsetSize = 100
    UpdateOptions.AssignedValues = [uvRefreshMode]
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.KeyFields = 'ID_S'
    UpdateObject = FDUCabecera
    SQL.Strings = (
      ' select * from VER_CABECERAS_FACTURA order by rig')
    Left = 56
    Top = 8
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
      OnChange = QCabeceraCONTACTOChange
    end
    object QCabeceraSU_REFERENCIA: TStringField
      DisplayLabel = 'Su Ref.'
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object QCabeceraFORMA_PAGO: TStringField
      DisplayLabel = 'Forma Pago'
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
      DisplayLabel = 'Campa'#241'a'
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
      DisplayLabel = 'S.Cuota IVA'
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
      DisplayLabel = 'Dto. P.P.'
      FieldName = 'DTO_PP'
      Origin = 'DTO_PP'
      OnChange = QCabeceraDTO_PPChange
      DisplayFormat = '0.00%'
      currency = False
    end
    object QCabeceraDTO_CIAL: TCurrencyField
      DisplayLabel = 'Dto. Cial.'
      FieldName = 'DTO_CIAL'
      Origin = 'DTO_CIAL'
      DisplayFormat = '0.00%'
      currency = False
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
      DisplayLabel = 'Liquido'
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QCabeceraENTRADA: TIntegerField
      DisplayLabel = 'Entrada'
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QCabeceraTRANSPORTISTA: TIntegerField
      DisplayLabel = 'Transp.'
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object QCabeceraI_BASE_RETENCION: TFloatField
      DisplayLabel = 'I. Base Ret.'
      FieldName = 'I_BASE_RETENCION'
      Origin = 'I_BASE_RETENCION'
    end
    object QCabeceraP_RETENCION: TCurrencyField
      DisplayLabel = '% Ret.'
      FieldName = 'P_RETENCION'
      Origin = 'P_RETENCION'
    end
    object QCabeceraI_RETENCION: TFloatField
      DisplayLabel = 'Imp. Ret.'
      FieldName = 'I_RETENCION'
      Origin = 'I_RETENCION'
    end
    object QCabeceraFUERZA_VENCIMIENTOS: TSmallintField
      DisplayLabel = 'Fuerza Venc.'
      FieldName = 'FUERZA_VENCIMIENTOS'
      Origin = 'FUERZA_VENCIMIENTOS'
    end
    object QCabeceraRIC: TIntegerField
      DisplayLabel = 'R.I.C.'
      FieldName = 'RIC'
      Origin = 'RIC'
    end
    object QCabeceraTIPO_IRPF: TSmallintField
      DisplayLabel = 'Tipo IRPF'
      FieldName = 'TIPO_IRPF'
      Origin = 'TIPO_IRPF'
      OnChange = QCabeceraTIPO_IRPFChange
    end
    object QCabeceraA_IRPF: TSmallintField
      DisplayLabel = 'A. IRPF'
      FieldName = 'A_IRPF'
      Origin = 'A_IRPF'
    end
    object QCabeceraTOTAL_A_COBRAR: TFloatField
      DisplayLabel = 'Tot. a Cobrar'
      FieldName = 'TOTAL_A_COBRAR'
      Origin = 'TOTAL_A_COBRAR'
    end
    object QCabeceraDEVOLUCION: TSmallintField
      DisplayLabel = 'Devol.'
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
      OnGetText = QCabeceraASIENTOGetText
    end
    object QCabeceraNOMBRE_COMERCIAL: TStringField
      DisplayLabel = 'Nom. Comercial'
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QCabeceraREGISTRO: TIntegerField
      DisplayLabel = 'Registro'
      FieldName = 'REGISTRO'
      Origin = 'REGISTRO'
      OnGetText = QCabeceraREGISTROGetText
    end
    object QCabeceraPORTES: TSmallintField
      DisplayLabel = 'Portes'
      FieldName = 'PORTES'
      Origin = 'PORTES'
    end
    object QCabeceraI_FINANCIACION_CANAL: TFloatField
      DisplayLabel = 'Imp. Financ. C.'
      FieldName = 'I_FINANCIACION_CANAL'
      Origin = 'I_FINANCIACION_CANAL'
    end
    object QCabeceraTARIFA: TStringField
      DisplayLabel = 'Tarifa'
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object QCabeceraCENTRO_COSTE: TSmallintField
      DisplayLabel = 'Centro Coste'
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
    end
    object QCabeceraID_S: TIntegerField
      DisplayLabel = 'ID S.'
      FieldName = 'ID_S'
      Origin = 'ID_S'
      ProviderFlags = [pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraPROCESO_AUTO: TIntegerField
      FieldName = 'PROCESO_AUTO'
      Origin = 'PROCESO_AUTO'
    end
    object QCabeceraFECHA_ENTREGA: TSQLTimeStampField
      DisplayLabel = 'Fec. Entrega'
      FieldName = 'FECHA_ENTREGA'
      Origin = 'FECHA_ENTREGA'
    end
    object QCabeceraIDIOMA: TStringField
      DisplayLabel = 'Idioma'
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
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
      DisplayFormat = '0.00%'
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
      DisplayLabel = 'Indice'
      FieldName = 'INDICE'
      Origin = 'INDICE'
    end
    object QCabeceraCAMBIO_FIJO: TSmallintField
      DisplayLabel = 'Cambio Fijo'
      FieldName = 'CAMBIO_FIJO'
      Origin = 'CAMBIO_FIJO'
    end
    object QCabeceraVALOR_CAMB_FIJO: TFloatField
      DisplayLabel = 'Val. Cambio Fijo'
      FieldName = 'VALOR_CAMB_FIJO'
      Origin = 'VALOR_CAMB_FIJO'
    end
    object QCabeceraVALOR_CAMB_FIJO_INV: TFloatField
      DisplayLabel = 'Val. Cambio Fijo Inv.'
      FieldName = 'VALOR_CAMB_FIJO_INV'
      Origin = 'VALOR_CAMB_FIJO_INV'
    end
    object QCabeceraPROYECTO: TIntegerField
      DisplayLabel = 'Proy.'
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
      DisplayLabel = 'Tipo Linea'
      FieldName = 'TIPO_LINEA_KRI'
      Origin = 'TIPO_LINEA_KRI'
    end
    object QCabeceraREGISTRO_CARTERA: TIntegerField
      DisplayLabel = 'Registro Cartera'
      FieldName = 'REGISTRO_CARTERA'
      Origin = 'REGISTRO_CARTERA'
    end
    object QCabeceraTIT_CONTACTO: TStringField
      DisplayLabel = 'Tit. Contacto'
      FieldName = 'TIT_CONTACTO'
      Origin = 'TIT_CONTACTO'
      Size = 81
    end
    object QCabeceraMODO_IVA: TSmallintField
      DisplayLabel = 'Modo IVA'
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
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
    object QCabeceraZ_TIPO_NCF: TSmallintField
      DisplayLabel = 'Tipo NCF'
      FieldName = 'Z_TIPO_NCF'
      Origin = 'Z_TIPO_NCF'
    end
    object QCabeceraCADENA_ORIGINAL: TBlobField
      FieldName = 'CADENA_ORIGINAL'
      Origin = 'CADENA_ORIGINAL'
    end
    object QCabeceraSELLO_DIGITAL: TBlobField
      FieldName = 'SELLO_DIGITAL'
      Origin = 'SELLO_DIGITAL'
    end
    object QCabeceraCERTIFICADO: TBlobField
      FieldName = 'CERTIFICADO'
      Origin = 'CERTIFICADO'
    end
    object QCabeceraFICHERO: TBlobField
      FieldName = 'FICHERO'
      Origin = 'FICHERO'
    end
    object QCabeceraMODIFICA_DOC: TIntegerField
      DisplayLabel = 'Listado'
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object QCabeceraNIF: TStringField
      DisplayLabel = 'Dir. Nombre 2'
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object QCabeceraRECC: TSmallintField
      DisplayLabel = 'Reg. Esp. Criterio de Caja'
      FieldName = 'RECC'
      Origin = 'RECC'
    end
    object QCabeceraIMPORTE_ANTICIPO: TFloatField
      DisplayLabel = 'Imp. Anticipo'
      FieldName = 'IMPORTE_ANTICIPO'
      Origin = 'IMPORTE_ANTICIPO'
    end
    object QCabeceraSALDO_ANTICIPO_A_CIERRE_FAC: TFloatField
      FieldName = 'SALDO_ANTICIPO_A_CIERRE_FAC'
      Origin = 'SALDO_ANTICIPO_A_CIERRE_FAC'
    end
    object QCabeceraUSUARIO: TSmallintField
      FieldName = 'USUARIO'
      Origin = 'USUARIO'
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
    object QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField
      DisplayLabel = 'Inv. Sujeto Pasivo'
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object QCabeceraTOTAL_ANTICIPADO: TFloatField
      DisplayLabel = 'Total Antic.'
      FieldName = 'TOTAL_ANTICIPADO'
      Origin = 'TOTAL_ANTICIPADO'
    end
    object QCabeceraUNIDADES: TFloatField
      DisplayLabel = 'Total Uds.'
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QCabeceraPOR_PROPINA: TCurrencyField
      DisplayLabel = '% Propina'
      FieldName = 'POR_PROPINA'
      Origin = 'POR_PROPINA'
    end
    object QCabeceraSFV_AUTORIZACION: TStringField
      DisplayLabel = 'Autorizaci'#243'n'
      FieldName = 'SFV_AUTORIZACION'
      Origin = 'SFV_AUTORIZACION'
    end
    object QCabeceraSFV_NUM_DOSIFICACION: TIntegerField
      DisplayLabel = 'Nro. Dosificacion'
      FieldName = 'SFV_NUM_DOSIFICACION'
      Origin = 'SFV_NUM_DOSIFICACION'
    end
    object QCabeceraSFV_CODIGO_CONTROL: TStringField
      DisplayLabel = 'C'#243'digo control'
      FieldName = 'SFV_CODIGO_CONTROL'
      Origin = 'SFV_CODIGO_CONTROL'
    end
    object QCabeceraSFV_CODIGO_RESPUESTA_RAPIDA: TStringField
      DisplayLabel = 'Cod. Respuesta Rapido'
      FieldName = 'SFV_CODIGO_RESPUESTA_RAPIDA'
      Origin = 'SFV_CODIGO_RESPUESTA_RAPIDA'
      Size = 256
    end
    object QCabeceraPOR_RETENCION_GARANTIA: TCurrencyField
      DisplayLabel = '% Ret. Garant'#237'a'
      FieldName = 'POR_RETENCION_GARANTIA'
      Origin = 'POR_RETENCION_GARANTIA'
    end
    object QCabeceraI_RETENCION_GARANTIA: TFloatField
      DisplayLabel = 'Imp. Ret. Garant'#237'a'
      FieldName = 'I_RETENCION_GARANTIA'
      Origin = 'I_RETENCION_GARANTIA'
    end
    object QCabeceraFECHA_RETENCION_GARANTIA: TSQLTimeStampField
      DisplayLabel = 'Fec. Vto. Garant'#237'a'
      FieldName = 'FECHA_RETENCION_GARANTIA'
      Origin = 'FECHA_RETENCION_GARANTIA'
    end
    object QCabeceraID_DEV: TIntegerField
      DisplayLabel = 'Id Devolucion'
      FieldName = 'ID_DEV'
      Origin = 'ID_DEV'
    end
    object QCabeceraID_TIPO_GIRO_CLIENTE: TIntegerField
      DisplayLabel = 'Id Tipo Giro Cliente'
      FieldName = 'ID_TIPO_GIRO_CLIENTE'
      Origin = 'ID_TIPO_GIRO_CLIENTE'
    end
    object QCabeceraCODIGO_GIRO_CLIENTE: TIntegerField
      DisplayLabel = 'Cod. Giro Cliente'
      FieldName = 'CODIGO_GIRO_CLIENTE'
      Origin = 'CODIGO_GIRO_CLIENTE'
    end
    object QCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField
      DisplayLabel = 'Id Tipo Giro Empresa'
      FieldName = 'ID_TIPO_GIRO_EMPRESA'
      Origin = 'ID_TIPO_GIRO_EMPRESA'
    end
    object QCabeceraCODIGO_GIRO_EMPRESA: TIntegerField
      DisplayLabel = 'Cod. Giro Empresa'
      FieldName = 'CODIGO_GIRO_EMPRESA'
      Origin = 'CODIGO_GIRO_EMPRESA'
    end
    object QCabeceraTIPO_VENTA: TIntegerField
      DisplayLabel = 'Tipo Venta SII'
      FieldName = 'TIPO_VENTA'
      Origin = 'TIPO_VENTA'
    end
    object QCabeceraCODIGO_RESPUESTA_SII: TMemoField
      DisplayLabel = 'Codigo Respuesta SII'
      FieldName = 'CODIGO_RESPUESTA_SII'
      Origin = 'CODIGO_RESPUESTA_SII'
      BlobType = ftMemo
    end
    object QCabeceraFOLIO: TIntegerField
      DisplayLabel = 'Folio'
      FieldName = 'FOLIO'
      Origin = 'FOLIO'
    end
    object QCabeceraTIPO_DOC_TRIBUTARIO: TStringField
      DisplayLabel = 'Tipo Doc Tributario'
      FieldName = 'TIPO_DOC_TRIBUTARIO'
      Origin = 'TIPO_DOC_TRIBUTARIO'
      Size = 3
    end
    object QCabeceraID_TIPO_DESPACHO: TIntegerField
      DisplayLabel = 'Tipo Despacho SII'
      FieldName = 'ID_TIPO_DESPACHO'
      Origin = 'ID_TIPO_DESPACHO'
    end
    object QCabeceraSII_FMA_PAGO: TSmallintField
      DisplayLabel = 'F. Pago SII'
      FieldName = 'SII_FMA_PAGO'
      Origin = 'SII_FMA_PAGO'
    end
    object QCabeceraSIN_RECIBOS: TSmallintField
      DisplayLabel = 'Sin Recibos'
      FieldName = 'SIN_RECIBOS'
      Origin = 'SIN_RECIBOS'
    end
    object QCabeceraFECHA_CON: TSQLTimeStampField
      DisplayLabel = 'Fecha Cont'
      FieldName = 'FECHA_CON'
      Origin = 'FECHA_CON'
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
      Size = 256
    end
    object QCabeceraENTRADA_FACTURACION: TIntegerField
      FieldName = 'ENTRADA_FACTURACION'
      Origin = 'ENTRADA_FACTURACION'
    end
    object QCabeceraZ_REF_CLIENTE: TStringField
      DisplayLabel = 'Nro. Pedido'
      FieldName = 'Z_REF_CLIENTE'
      Origin = 'Z_REF_CLIENTE'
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
    object QCabeceraSII_ID_DOC_REF: TIntegerField
      FieldName = 'SII_ID_DOC_REF'
      Origin = 'SII_ID_DOC_REF'
    end
    object QCabeceraUSUARIO_CREACION: TSmallintField
      FieldName = 'USUARIO_CREACION'
      Origin = 'USUARIO_CREACION'
    end
    object QCabeceraVALOR_UNIDAD_FOMENTO: TFloatField
      FieldName = 'VALOR_UNIDAD_FOMENTO'
      Origin = 'VALOR_UNIDAD_FOMENTO'
    end
    object QCabeceraPERIODO_FACTURACION_INI: TSQLTimeStampField
      FieldName = 'PERIODO_FACTURACION_INI'
      Origin = 'PERIODO_FACTURACION_INI'
    end
    object QCabeceraPERIODO_FACTURACION_FIN: TSQLTimeStampField
      FieldName = 'PERIODO_FACTURACION_FIN'
      Origin = 'PERIODO_FACTURACION_FIN'
    end
    object QCabeceraINDSERVICIO: TIntegerField
      FieldName = 'INDSERVICIO'
      Origin = 'INDSERVICIO'
    end
    object QCabeceraRECIBO_PAGADO: TIntegerField
      FieldName = 'RECIBO_PAGADO'
      Origin = 'RECIBO_PAGADO'
    end
    object QCabeceraLEGAL_LITERALS: TMemoField
      FieldName = 'LEGAL_LITERALS'
      Origin = 'LEGAL_LITERALS'
      BlobType = ftMemo
    end
    object QCabeceraCOD_MOTIVO_ABONO: TIntegerField
      FieldName = 'COD_MOTIVO_ABONO'
      Origin = 'COD_MOTIVO_ABONO'
    end
    object QCabeceraEMITIDA_POR_TERCEROS: TSmallintField
      FieldName = 'EMITIDA_POR_TERCEROS'
      Origin = 'EMITIDA_POR_TERCEROS'
    end
    object QCabeceraID_FICHA_TECNICA: TIntegerField
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
    end
    object QCabeceraTituloMoneda: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloMoneda'
      Calculated = True
    end
    object QCabeceraTituloContacto: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloContacto'
      Calculated = True
    end
    object QCabeceraVENCIMIENTO: TSQLTimeStampField
      FieldName = 'VENCIMIENTO'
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
    object QCabeceraRIC_FAC: TStringField
      FieldKind = fkCalculated
      FieldName = 'RIC_FAC'
      OnGetText = QCabeceraRIC_FACGetText
      Calculated = True
    end
    object QCabeceraAPLICA_IRPF: TStringField
      FieldKind = fkCalculated
      FieldName = 'APLICA_IRPF'
      OnGetText = QCabeceraAPLICA_IRPFGetText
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
    object QCabeceraAvisosMensajes: TStringField
      DisplayWidth = 255
      FieldKind = fkCalculated
      FieldName = 'AvisosMensajes'
      Size = 255
      Calculated = True
    end
    object QCabeceraAvisosNotas: TStringField
      DisplayWidth = 255
      FieldKind = fkCalculated
      FieldName = 'AvisosNotas'
      Size = 255
      Calculated = True
    end
  end
  object QArticulos: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VER_ARTICULOS_CUENTAS'
      ''
      'WHERE FAMILIA <> '#39'SYS'#39' AND '
      'EMPRESA=:EMPRESA and'
      'EJERCICIO=:EJERCICIO and'
      'CANAL=:CANAL')
    Left = 360
    Top = 73
    ParamData = <
      item
        Name = 'EMPRESA'
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EJERCICIO'
        ParamType = ptInput
      end
      item
        Name = 'CANAL'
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
  object QClientesMostrar: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VER_CLIENTES_CUENTAS '
      'WHERE'
      'EMPRESA=:EMPRESA AND '
      'EJERCICIO=:EJERCICIO AND '
      'CANAL=:CANAL')
    Left = 264
    Top = 73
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
    object QClientesMostrarEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QClientesMostrarEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QClientesMostrarCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QClientesMostrarCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object QClientesMostrarTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QClientesMostrarTARIFA: TStringField
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object QClientesMostrarFORMA_PAGO: TStringField
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object QClientesMostrarRIESGO_EMP: TFloatField
      FieldName = 'RIESGO_EMP'
      Origin = 'RIESGO_EMP'
    end
    object QClientesMostrarRIESGO_CYC: TFloatField
      FieldName = 'RIESGO_CYC'
      Origin = 'RIESGO_CYC'
    end
    object QClientesMostrarRIESGO_FACTOR: TFloatField
      FieldName = 'RIESGO_FACTOR'
      Origin = 'RIESGO_FACTOR'
    end
    object QClientesMostrarRIESGO_AUT: TFloatField
      FieldName = 'RIESGO_AUT'
      Origin = 'RIESGO_AUT'
    end
    object QClientesMostrarRIESGO_ACT: TFloatField
      FieldName = 'RIESGO_ACT'
      Origin = 'RIESGO_ACT'
    end
    object QClientesMostrarMODO_IVA: TSmallintField
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
    end
    object QClientesMostrarDIA_PAGO_1: TSmallintField
      FieldName = 'DIA_PAGO_1'
      Origin = 'DIA_PAGO_1'
    end
    object QClientesMostrarDIA_PAGO_2: TSmallintField
      FieldName = 'DIA_PAGO_2'
      Origin = 'DIA_PAGO_2'
    end
    object QClientesMostrarDIA_PAGO_3: TSmallintField
      FieldName = 'DIA_PAGO_3'
      Origin = 'DIA_PAGO_3'
    end
    object QClientesMostrarDESCUENTO_PP: TCurrencyField
      FieldName = 'DESCUENTO_PP'
      Origin = 'DESCUENTO_PP'
    end
    object QClientesMostrarDESCUENTO_CIAL: TCurrencyField
      FieldName = 'DESCUENTO_CIAL'
      Origin = 'DESCUENTO_CIAL'
    end
    object QClientesMostrarAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
    end
    object QClientesMostrarNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QClientesMostrarCUENTA: TStringField
      FieldName = 'CUENTA'
      Origin = 'CUENTA'
      Size = 15
    end
    object QClientesMostrarTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QClientesMostrarPERFIL: TStringField
      FieldName = 'PERFIL'
      Origin = 'PERFIL'
      Size = 4
    end
    object QClientesMostrarTIPO_IRPF: TSmallintField
      FieldName = 'TIPO_IRPF'
      Origin = 'TIPO_IRPF'
    end
    object QClientesMostrarPAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
    end
    object QClientesMostrarTIPO: TSmallintField
      FieldName = 'TIPO'
      Origin = 'TIPO'
    end
    object QClientesMostrarPORTES: TSmallintField
      FieldName = 'PORTES'
      Origin = 'PORTES'
    end
    object QClientesMostrarNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QClientesMostrarUSAR_ANTICIPOS: TSmallintField
      FieldName = 'USAR_ANTICIPOS'
      Origin = 'USAR_ANTICIPOS'
    end
    object QClientesMostrarSU_PROVEEDOR: TStringField
      FieldName = 'SU_PROVEEDOR'
      Origin = 'SU_PROVEEDOR'
      Size = 40
    end
    object QClientesMostrarEVAL_FEB: TSmallintField
      FieldName = 'EVAL_FEB'
      Origin = 'EVAL_FEB'
    end
    object QClientesMostrarEVAL_FEB_SI: TSmallintField
      FieldName = 'EVAL_FEB_SI'
      Origin = 'EVAL_FEB_SI'
    end
    object QClientesMostrarMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object QClientesMostrarFINANCIACION: TSmallintField
      FieldName = 'FINANCIACION'
      Origin = 'FINANCIACION'
    end
    object QClientesMostrarFACTURAR_AGENTE: TSmallintField
      FieldName = 'FACTURAR_AGENTE'
      Origin = 'FACTURAR_AGENTE'
    end
    object QClientesMostrarFACTURAR_TRANSPORTISTA: TSmallintField
      FieldName = 'FACTURAR_TRANSPORTISTA'
      Origin = 'FACTURAR_TRANSPORTISTA'
    end
    object QClientesMostrarFACTURAR_REFERENCIA: TSmallintField
      FieldName = 'FACTURAR_REFERENCIA'
      Origin = 'FACTURAR_REFERENCIA'
    end
    object QClientesMostrarFACTURAR_DIRECCION: TSmallintField
      FieldName = 'FACTURAR_DIRECCION'
      Origin = 'FACTURAR_DIRECCION'
    end
    object QClientesMostrarFACTURAR_SERIE: TSmallintField
      FieldName = 'FACTURAR_SERIE'
      Origin = 'FACTURAR_SERIE'
    end
    object QClientesMostrarSERIE_A_FACTURAR: TStringField
      FieldName = 'SERIE_A_FACTURAR'
      Origin = 'SERIE_A_FACTURAR'
      Size = 10
    end
    object QClientesMostrarALBARANAR_SERIE: TSmallintField
      FieldName = 'ALBARANAR_SERIE'
      Origin = 'ALBARANAR_SERIE'
    end
    object QClientesMostrarSERIE_A_ALBARANAR: TStringField
      FieldName = 'SERIE_A_ALBARANAR'
      Origin = 'SERIE_A_ALBARANAR'
      Size = 10
    end
    object QClientesMostrarFACTURAR_ALMACEN: TSmallintField
      FieldName = 'FACTURAR_ALMACEN'
      Origin = 'FACTURAR_ALMACEN'
    end
    object QClientesMostrarTRANSPORTISTA: TIntegerField
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object QClientesMostrarFACTURA_DIRECCION_ADMTVA: TSmallintField
      FieldName = 'FACTURA_DIRECCION_ADMTVA'
      Origin = 'FACTURA_DIRECCION_ADMTVA'
    end
    object QClientesMostrarALBARAN_DIRECCION_ENVIO: TSmallintField
      FieldName = 'ALBARAN_DIRECCION_ENVIO'
      Origin = 'ALBARAN_DIRECCION_ENVIO'
    end
    object QClientesMostrarPOR_FINANCIACION: TCurrencyField
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object QClientesMostrarNO_ALB_FAC: TSmallintField
      FieldName = 'NO_ALB_FAC'
      Origin = 'NO_ALB_FAC'
    end
    object QClientesMostrarNO_VENTA_RIESGO: TSmallintField
      FieldName = 'NO_VENTA_RIESGO'
      Origin = 'NO_VENTA_RIESGO'
    end
    object QClientesMostrarSU_REFERENCIA: TStringField
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object QClientesMostrarRIESGO_FAC: TFloatField
      FieldName = 'RIESGO_FAC'
      Origin = 'RIESGO_FAC'
    end
    object QClientesMostrarRIESGO_ALB: TFloatField
      FieldName = 'RIESGO_ALB'
      Origin = 'RIESGO_ALB'
    end
    object QClientesMostrarRIESGO_CAR: TFloatField
      FieldName = 'RIESGO_CAR'
      Origin = 'RIESGO_CAR'
    end
    object QClientesMostrarRIESGO_REM: TFloatField
      FieldName = 'RIESGO_REM'
      Origin = 'RIESGO_REM'
    end
    object QClientesMostrarMOROSO: TSmallintField
      FieldName = 'MOROSO'
      Origin = 'MOROSO'
    end
    object QClientesMostrarCREDITO_Y_CAUCION: TSmallintField
      FieldName = 'CREDITO_Y_CAUCION'
      Origin = 'CREDITO_Y_CAUCION'
    end
    object QClientesMostrarNRO_EMPLEADOS: TIntegerField
      FieldName = 'NRO_EMPLEADOS'
      Origin = 'NRO_EMPLEADOS'
    end
    object QClientesMostrarFACTURACION_TOTAL: TFloatField
      FieldName = 'FACTURACION_TOTAL'
      Origin = 'FACTURACION_TOTAL'
    end
    object QClientesMostrarCONSUMO_MATERIAL: TFloatField
      FieldName = 'CONSUMO_MATERIAL'
      Origin = 'CONSUMO_MATERIAL'
    end
    object QClientesMostrarPROVEEDORES_HABITUALES: TStringField
      FieldName = 'PROVEEDORES_HABITUALES'
      Origin = 'PROVEEDORES_HABITUALES'
      Size = 100
    end
    object QClientesMostrarRUTA: TIntegerField
      FieldName = 'RUTA'
      Origin = 'RUTA'
    end
    object QClientesMostrarRUTA_ORDEN: TIntegerField
      FieldName = 'RUTA_ORDEN'
      Origin = 'RUTA_ORDEN'
    end
    object QClientesMostrarCLIENTE_POTENCIAL: TSmallintField
      FieldName = 'CLIENTE_POTENCIAL'
      Origin = 'CLIENTE_POTENCIAL'
    end
    object QClientesMostrarTIPO_CLIENTE: TStringField
      FieldName = 'TIPO_CLIENTE'
      Origin = 'TIPO_CLIENTE'
      Size = 25
    end
    object QClientesMostrarNO_CALC_DESC_KRI: TSmallintField
      FieldName = 'NO_CALC_DESC_KRI'
      Origin = 'NO_CALC_DESC_KRI'
    end
    object QClientesMostrarNO_AGRUPAR_PED_KRI: TSmallintField
      FieldName = 'NO_AGRUPAR_PED_KRI'
      Origin = 'NO_AGRUPAR_PED_KRI'
    end
    object QClientesMostrarPOTENCIAL_DE_COMPRA: TFloatField
      FieldName = 'POTENCIAL_DE_COMPRA'
      Origin = 'POTENCIAL_DE_COMPRA'
    end
    object QClientesMostrarNOTAS_FACTURACION_KRI: TMemoField
      FieldName = 'NOTAS_FACTURACION_KRI'
      Origin = 'NOTAS_FACTURACION_KRI'
      BlobType = ftMemo
    end
    object QClientesMostrarINTRA: TSmallintField
      FieldName = 'INTRA'
      Origin = 'INTRA'
    end
    object QClientesMostrarINTRA_TRANS: TSmallintField
      FieldName = 'INTRA_TRANS'
      Origin = 'INTRA_TRANS'
    end
    object QClientesMostrarFACTURAR_TARIFA: TSmallintField
      FieldName = 'FACTURAR_TARIFA'
      Origin = 'FACTURAR_TARIFA'
    end
    object QClientesMostrarPAIS_C2: TStringField
      FieldName = 'PAIS_C2'
      Origin = 'PAIS_C2'
      FixedChar = True
      Size = 2
    end
    object QClientesMostrarTIT_LOCALIDAD: TStringField
      FieldName = 'TIT_LOCALIDAD'
      Origin = 'TIT_LOCALIDAD'
      Size = 40
    end
    object QClientesMostrarCODIGO_POSTAL: TStringField
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
    end
    object QClientesMostrarCUENTA_DTOPP: TStringField
      FieldName = 'CUENTA_DTOPP'
      Origin = 'CUENTA_DTOPP'
      Size = 15
    end
    object QClientesMostrarCUENTA_DTOCIAL: TStringField
      FieldName = 'CUENTA_DTOCIAL'
      Origin = 'CUENTA_DTOCIAL'
      Size = 15
    end
    object QClientesMostrarCUENTA_IRPF: TStringField
      FieldName = 'CUENTA_IRPF'
      Origin = 'CUENTA_IRPF'
      Size = 15
    end
    object QClientesMostrarDIAS_ENTREGA: TIntegerField
      FieldName = 'DIAS_ENTREGA'
      Origin = 'DIAS_ENTREGA'
    end
    object QClientesMostrarIDIOMA: TStringField
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
    object QClientesMostrarAPLICAR_PTO_VERDE: TSmallintField
      FieldName = 'APLICAR_PTO_VERDE'
      Origin = 'APLICAR_PTO_VERDE'
    end
    object QClientesMostrarCOD_CREDITO_Y_CAUCION: TIntegerField
      FieldName = 'COD_CREDITO_Y_CAUCION'
      Origin = 'COD_CREDITO_Y_CAUCION'
    end
    object QClientesMostrarFACTURAS_POR_EMAIL_KRI: TSmallintField
      FieldName = 'FACTURAS_POR_EMAIL_KRI'
      Origin = 'FACTURAS_POR_EMAIL_KRI'
    end
    object QClientesMostrarTIPO_PORTES: TSmallintField
      FieldName = 'TIPO_PORTES'
      Origin = 'TIPO_PORTES'
    end
    object QClientesMostrarPOR_PORTES: TFloatField
      FieldName = 'POR_PORTES'
      Origin = 'POR_PORTES'
    end
    object QClientesMostrarI_PORTES: TFloatField
      FieldName = 'I_PORTES'
      Origin = 'I_PORTES'
    end
    object QClientesMostrarRANGO: TIntegerField
      FieldName = 'RANGO'
      Origin = 'RANGO'
    end
    object QClientesMostrarINDICE: TIntegerField
      FieldName = 'INDICE'
      Origin = 'INDICE'
    end
    object QClientesMostrarFRECUENCIA: TIntegerField
      FieldName = 'FRECUENCIA'
      Origin = 'FRECUENCIA'
    end
    object QClientesMostrarZONA: TStringField
      FieldName = 'ZONA'
      Origin = 'ZONA'
      Size = 15
    end
    object QClientesMostrarTITULO_ZONA: TStringField
      FieldName = 'TITULO_ZONA'
      Origin = 'TITULO_ZONA'
      Size = 60
    end
    object QClientesMostrarPROTOCOLO: TStringField
      FieldName = 'PROTOCOLO'
      Origin = 'PROTOCOLO'
      Size = 5
    end
    object QClientesMostrarBLOQUEO: TSmallintField
      FieldName = 'BLOQUEO'
      Origin = 'BLOQUEO'
    end
    object QClientesMostrarMOTIVO_BLOQUEO: TStringField
      FieldName = 'MOTIVO_BLOQUEO'
      Origin = 'MOTIVO_BLOQUEO'
      Size = 40
    end
    object QClientesMostrarCODIGO_INCOTERM: TStringField
      FieldName = 'CODIGO_INCOTERM'
      Origin = 'CODIGO_INCOTERM'
      Size = 3
    end
    object QClientesMostrarDIR_DEFECTO_VENTAS: TSmallintField
      FieldName = 'DIR_DEFECTO_VENTAS'
      Origin = 'DIR_DEFECTO_VENTAS'
    end
    object QClientesMostrarDIRECCION_DEFECTO: TSmallintField
      FieldName = 'DIRECCION_DEFECTO'
      Origin = 'DIRECCION_DEFECTO'
    end
    object QClientesMostrarDIR_COMPLETA_N: TStringField
      FieldName = 'DIR_COMPLETA_N'
      Origin = 'DIR_COMPLETA_N'
      Size = 76
    end
    object QClientesMostrarFECHA_ENTREGA_X_STOCK: TSmallintField
      FieldName = 'FECHA_ENTREGA_X_STOCK'
      Origin = 'FECHA_ENTREGA_X_STOCK'
    end
    object QClientesMostrarSIN_DESCUENTOS: TSmallintField
      FieldName = 'SIN_DESCUENTOS'
      Origin = 'SIN_DESCUENTOS'
    end
    object QClientesMostrarUTILIZA_F_PAGO_ALTERNATIVA: TSmallintField
      FieldName = 'UTILIZA_F_PAGO_ALTERNATIVA'
      Origin = 'UTILIZA_F_PAGO_ALTERNATIVA'
    end
    object QClientesMostrarBAJA: TSmallintField
      FieldName = 'BAJA'
      Origin = 'BAJA'
    end
    object QClientesMostrarFECHA_BAJA: TSQLTimeStampField
      FieldName = 'FECHA_BAJA'
      Origin = 'FECHA_BAJA'
    end
    object QClientesMostrarMOTIVO_BAJA: TStringField
      FieldName = 'MOTIVO_BAJA'
      Origin = 'MOTIVO_BAJA'
      Size = 60
    end
    object QClientesMostrarTELEFONO: TStringField
      FieldName = 'TELEFONO'
      Origin = 'TELEFONO'
    end
    object QClientesMostrarTELEFONO02: TStringField
      FieldName = 'TELEFONO02'
      Origin = 'TELEFONO02'
    end
    object QClientesMostrarTELEFAX: TStringField
      FieldName = 'TELEFAX'
      Origin = 'TELEFAX'
    end
    object QClientesMostrarTIPO_NCF: TSmallintField
      FieldName = 'TIPO_NCF'
      Origin = 'TIPO_NCF'
    end
    object QClientesMostrarCUENTA_COMPRA: TStringField
      FieldName = 'CUENTA_COMPRA'
      Origin = 'CUENTA_COMPRA'
      Size = 15
    end
    object QClientesMostrarCUENTA_VENTA: TStringField
      FieldName = 'CUENTA_VENTA'
      Origin = 'CUENTA_VENTA'
      Size = 15
    end
    object QClientesMostrarDTO_CIAL_LINEA: TCurrencyField
      FieldName = 'DTO_CIAL_LINEA'
      Origin = 'DTO_CIAL_LINEA'
    end
    object QClientesMostrarDTO_CIAL_LINEA_2: TCurrencyField
      FieldName = 'DTO_CIAL_LINEA_2'
      Origin = 'DTO_CIAL_LINEA_2'
    end
    object QClientesMostrarDTO_CIAL_LINEA_3: TCurrencyField
      FieldName = 'DTO_CIAL_LINEA_3'
      Origin = 'DTO_CIAL_LINEA_3'
    end
    object QClientesMostrarFEC_PROP_CREDITO_Y_CAUCION: TSQLTimeStampField
      FieldName = 'FEC_PROP_CREDITO_Y_CAUCION'
      Origin = 'FEC_PROP_CREDITO_Y_CAUCION'
    end
    object QClientesMostrarRECC: TSmallintField
      FieldName = 'RECC'
      Origin = 'RECC'
    end
    object QClientesMostrarEXPORTAR: TSmallintField
      FieldName = 'EXPORTAR'
      Origin = 'EXPORTAR'
    end
    object QClientesMostrarBANCO_PAGOS: TIntegerField
      FieldName = 'BANCO_PAGOS'
      Origin = 'BANCO_PAGOS'
    end
    object QClientesMostrarPEDIDO_VALORADO: TSmallintField
      FieldName = 'PEDIDO_VALORADO'
      Origin = 'PEDIDO_VALORADO'
    end
    object QClientesMostrarALBARAN_VALORADO: TSmallintField
      FieldName = 'ALBARAN_VALORADO'
      Origin = 'ALBARAN_VALORADO'
    end
    object QClientesMostrarPERIODO_FACTURACION: TStringField
      FieldName = 'PERIODO_FACTURACION'
      Origin = 'PERIODO_FACTURACION'
      FixedChar = True
      Size = 2
    end
    object QClientesMostrarCLIENTE_PADRE: TIntegerField
      FieldName = 'CLIENTE_PADRE'
      Origin = 'CLIENTE_PADRE'
    end
    object QClientesMostrarGRUPO_CUENTAS: TIntegerField
      FieldName = 'GRUPO_CUENTAS'
      Origin = 'GRUPO_CUENTAS'
    end
    object QClientesMostrarTIPO_DOC_IDENT: TStringField
      FieldName = 'TIPO_DOC_IDENT'
      Origin = 'TIPO_DOC_IDENT'
      Size = 3
    end
    object QClientesMostrarNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object QClientesMostrarSEPARAR_DTO_CIAL: TSmallintField
      FieldName = 'SEPARAR_DTO_CIAL'
      Origin = 'SEPARAR_DTO_CIAL'
    end
    object QClientesMostrarID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'ID_CLIENTE'
    end
    object QClientesMostrarDIA_SEMANA_PAGO: TStringField
      FieldName = 'DIA_SEMANA_PAGO'
      Origin = 'DIA_SEMANA_PAGO'
      Size = 1
    end
    object QClientesMostrarCATEGORIA: TStringField
      FieldName = 'CATEGORIA'
      Origin = 'CATEGORIA'
      Size = 3
    end
    object QClientesMostrarCANAL_DST_PEC: TSmallintField
      FieldName = 'CANAL_DST_PEC'
      Origin = 'CANAL_DST_PEC'
    end
    object QClientesMostrarSERIE_DST_PEC: TStringField
      FieldName = 'SERIE_DST_PEC'
      Origin = 'SERIE_DST_PEC'
      Size = 10
    end
    object QClientesMostrarTIPO_DST_PEC: TStringField
      FieldName = 'TIPO_DST_PEC'
      Origin = 'TIPO_DST_PEC'
      Size = 3
    end
    object QClientesMostrarIMPORTE_MINIMO_PORTE: TFloatField
      FieldName = 'IMPORTE_MINIMO_PORTE'
      Origin = 'IMPORTE_MINIMO_PORTE'
    end
    object QClientesMostrarFECHA_ALTA: TSQLTimeStampField
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
    end
    object QClientesMostrarNO_AGRUPAR_ALBARANES: TSmallintField
      FieldName = 'NO_AGRUPAR_ALBARANES'
      Origin = 'NO_AGRUPAR_ALBARANES'
    end
    object QClientesMostrarEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 100
    end
    object QClientesMostrarALFA_1: TStringField
      FieldName = 'ALFA_1'
      Origin = 'ALFA_1'
      Size = 40
    end
    object QClientesMostrarALFA_2: TStringField
      FieldName = 'ALFA_2'
      Origin = 'ALFA_2'
      Size = 40
    end
    object QClientesMostrarALFA_3: TStringField
      FieldName = 'ALFA_3'
      Origin = 'ALFA_3'
      Size = 40
    end
    object QClientesMostrarALFA_4: TStringField
      FieldName = 'ALFA_4'
      Origin = 'ALFA_4'
      Size = 40
    end
    object QClientesMostrarALFA_5: TStringField
      FieldName = 'ALFA_5'
      Origin = 'ALFA_5'
      Size = 40
    end
    object QClientesMostrarALFA_6: TStringField
      FieldName = 'ALFA_6'
      Origin = 'ALFA_6'
      Size = 40
    end
    object QClientesMostrarALFA_7: TStringField
      FieldName = 'ALFA_7'
      Origin = 'ALFA_7'
      Size = 40
    end
    object QClientesMostrarALFA_8: TStringField
      FieldName = 'ALFA_8'
      Origin = 'ALFA_8'
      Size = 40
    end
    object QClientesMostrarTITULO_REGION: TStringField
      FieldName = 'TITULO_REGION'
      Origin = 'TITULO_REGION'
      Size = 40
    end
    object QClientesMostrarTITULO_PROVINCIA: TStringField
      FieldName = 'TITULO_PROVINCIA'
      Origin = 'TITULO_PROVINCIA'
      Size = 40
    end
    object QClientesMostrarTITULO_POBLACION: TStringField
      FieldName = 'TITULO_POBLACION'
      Origin = 'TITULO_POBLACION'
      Size = 40
    end
    object QClientesMostrarTITULO_CODIGO_POSTAL: TStringField
      FieldName = 'TITULO_CODIGO_POSTAL'
      Origin = 'TITULO_CODIGO_POSTAL'
      Size = 40
    end
  end
  object xInfoActualizada: TFDQuery
    IndexFieldNames = 'ID_S'
    MasterSource = DSCabecera
    MasterFields = 'ID_S'
    DetailFields = 'ID_S'
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'WITH I'
      
        'AS (SELECT F.BULTOS, F.S_BASES, F.S_CUOTA_IVA, F.S_CUOTA_RE, F.L' +
        'IQUIDO, F.B_COMISION, F.I_COMISION, F.I_FINANCIACION,'
      
        '           F.B_DTO_LINEAS, F.I_DTO_LINEAS, F.ESTADO, F.I_PORTES,' +
        ' F.MODIFICA_DOC, F.I_BASE_RETENCION, F.I_RETENCION,'
      '           F.TOTAL_A_COBRAR, F.ID_S, F.C_TOTAL,'
      '           (SELECT SUM(D.B_DTO_LINEA)'
      '            FROM GES_DETALLES_S D'
      '            JOIN ART_ARTICULOS AA ON D.ID_A = AA.ID_A'
      '            WHERE'
      '            D.ID_S = F.ID_S AND'
      '            AA.INFLUYE_MARGEN = 1) SUMA_BASES,'
      '           (SELECT SUM(D.T_COSTE)'
      '            FROM GES_DETALLES_S D'
      '            JOIN ART_ARTICULOS AA ON D.ID_A = AA.ID_A'
      '            WHERE'
      '            D.ID_S = F.ID_S AND'
      '            AA.INFLUYE_MARGEN = 1) SUMA_COSTES,'
      '           (SELECT SUM(UNIDADES)'
      '            FROM GES_DETALLES_S'
      '            WHERE'
      '            ID_S = F.ID_S) SUM_UNIDADES,'
      '           (SELECT SUM(PESO_REAL)'
      '            FROM GES_DETALLES_S'
      '            WHERE'
      '            ID_S = F.ID_S) SUM_PESO,'
      '           (SELECT COUNT(LINEA)'
      '            FROM GES_DETALLES_S'
      '            WHERE'
      '            ID_S = F.ID_S) COUNT_LINEA, --'
      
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
      '                     C.EMPRESA = F.EMPRESA AND'
      '                     C.CANAL = F.CANAL AND'
      '                     C.TIPO = '#39'PEC'#39' AND'
      '                     C.ESTADO = 0 AND'
      '                     D.UNIDADES <> 0 AND'
      '                     P.U_PENDIENTES <> 0 AND'
      '                     C.CLIENTE = F.CLIENTE), 0) RIESGO_PED'
      '    FROM VER_CABECERAS_FACTURA F'
      
        '    JOIN EMP_CLIENTES EC ON EC.EMPRESA = F.EMPRESA AND EC.CLIENT' +
        'E = F.CLIENTE'
      '    WHERE'
      '    F.ID_S = :ID_S)'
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
    Left = 592
    Top = 16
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
      DisplayFormat = '0.00'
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
      DisplayFormat = '0.00'
    end
    object xInfoActualizadaB_COMISION: TFloatField
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
      DisplayFormat = '0.00'
    end
    object xInfoActualizadaI_COMISION: TFloatField
      FieldName = 'I_COMISION'
      Origin = 'I_COMISION'
      DisplayFormat = '0.00'
    end
    object xInfoActualizadaI_FINANCIACION: TFloatField
      FieldName = 'I_FINANCIACION'
      Origin = 'I_FINANCIACION'
      DisplayFormat = '0.00'
    end
    object xInfoActualizadaB_DTO_LINEAS: TFloatField
      FieldName = 'B_DTO_LINEAS'
      Origin = 'B_DTO_LINEAS'
      DisplayFormat = '0.00'
    end
    object xInfoActualizadaI_DTO_LINEAS: TFloatField
      FieldName = 'I_DTO_LINEAS'
      Origin = 'I_DTO_LINEAS'
      DisplayFormat = '0.00'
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
    object xInfoActualizadaI_BASE_RETENCION: TFloatField
      FieldName = 'I_BASE_RETENCION'
      Origin = 'I_BASE_RETENCION'
      DisplayFormat = '0.00'
    end
    object xInfoActualizadaI_RETENCION: TFloatField
      FieldName = 'I_RETENCION'
      Origin = 'I_RETENCION'
      DisplayFormat = '0.00'
    end
    object xInfoActualizadaTOTAL_A_COBRAR: TFloatField
      FieldName = 'TOTAL_A_COBRAR'
      Origin = 'TOTAL_A_COBRAR'
      DisplayFormat = '0.00'
    end
    object xInfoActualizadaID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
    end
    object xInfoActualizadaC_TOTAL: TFloatField
      FieldName = 'C_TOTAL'
      Origin = 'C_TOTAL'
    end
    object xInfoActualizadaMARGEN: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'MARGEN'
      Origin = 'MARGEN'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = '0.00%'
    end
    object xInfoActualizadaMARGEN_SIN_PORTES: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'MARGEN_SIN_PORTES'
      Origin = 'MARGEN_SIN_PORTES'
      ProviderFlags = []
      ReadOnly = True
    end
    object xInfoActualizadaSUM_UNIDADES: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'SUM_UNIDADES'
      Origin = 'SUM_UNIDADES'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = '0.00'
    end
    object xInfoActualizadaSUM_PESO: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'SUM_PESO'
      Origin = 'SUM_PESO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = '0.00'
    end
    object xInfoActualizadaCOUNT_LINEA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COUNT_LINEA'
      Origin = 'COUNT_LINEA'
      ProviderFlags = []
      ReadOnly = True
    end
    object xInfoActualizadaRIESGO_AUT: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'RIESGO_AUT'
      Origin = 'RIESGO_AUT'
      ProviderFlags = []
      ReadOnly = True
    end
    object xInfoActualizadaRIESGO_EMP: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'RIESGO_EMP'
      Origin = 'RIESGO_EMP'
      ProviderFlags = []
      ReadOnly = True
    end
    object xInfoActualizadaRIESGO_ACT: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'RIESGO_ACT'
      Origin = 'RIESGO_ACT'
      ProviderFlags = []
      ReadOnly = True
    end
    object xInfoActualizadaNO_VENTA_RIESGO: TSmallintField
      AutoGenerateValue = arDefault
      FieldName = 'NO_VENTA_RIESGO'
      Origin = 'NO_VENTA_RIESGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object xInfoActualizadaRIESGO_PED: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'RIESGO_PED'
      Origin = 'RIESGO_PED'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object QMNIF: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM GES_CABECERAS_S_FAC_NIF'
      'WHERE'
      '   TIPO = :TIPO AND '
      '    ID_S=:ID_S')
    Left = 512
    Top = 16
    ParamData = <
      item
        Position = 1
        DataType = ftString
        ParamType = ptInput
        Size = 3
        Value = Null
      end
      item
        Position = 2
        DataType = ftInteger
        ParamType = ptInput
      end>
    object QMNIFEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QMNIFEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QMNIFCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QMNIFSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'SERIE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object QMNIFTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object QMNIFRIG: TIntegerField
      FieldName = 'RIG'
      Origin = 'RIG'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QMNIFNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Required = True
      Size = 60
    end
    object QMNIFNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
      Required = True
    end
    object QMNIFDIRECCION: TStringField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
      Required = True
      Size = 100
    end
    object QMNIFC_POSTAL: TStringField
      FieldName = 'C_POSTAL'
      Origin = 'C_POSTAL'
      Required = True
      Size = 10
    end
    object QMNIFPROVINCIA: TStringField
      FieldName = 'PROVINCIA'
      Origin = 'PROVINCIA'
      Required = True
      Size = 40
    end
    object QMNIFID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
      Required = True
    end
    object QMNIFPAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
    end
    object QMNIFLOCALIDAD: TStringField
      FieldName = 'LOCALIDAD'
      Origin = 'LOCALIDAD'
      Required = True
      Size = 40
    end
    object QMNIFTELEFONO01: TStringField
      FieldName = 'TELEFONO01'
      Origin = 'TELEFONO01'
      Required = True
    end
    object QMNIFTELEFONO02: TStringField
      FieldName = 'TELEFONO02'
      Origin = 'TELEFONO02'
      Required = True
    end
    object QMNIFTELEFAX: TStringField
      FieldName = 'TELEFAX'
      Origin = 'TELEFAX'
      Required = True
    end
    object QMNIFEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Required = True
      Size = 100
    end
    object QMNIFNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QMNIFCOLONIA: TStringField
      FieldName = 'COLONIA'
      Origin = 'COLONIA'
      Required = True
      Size = 40
    end
    object QMNIFTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      Required = True
    end
    object QMNIFCARNET_APLICADOR: TStringField
      FieldName = 'CARNET_APLICADOR'
      Origin = 'CARNET_APLICADOR'
      Required = True
    end
    object QMNIFNOMBRE_CONTACTO: TStringField
      FieldName = 'NOMBRE_CONTACTO'
      Origin = 'NOMBRE_CONTACTO'
      Required = True
      Size = 60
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
    Left = 600
    Top = 73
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
    Left = 440
    Top = 16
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
  object QTransportista: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VER_TRANSPORTISTAS'
      'where EMPRESA=:EMPRESA')
    Left = 440
    Top = 74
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
  object QDetalle: TFDQuery
    AfterOpen = QDetalleAfterOpen
    BeforeClose = QDetalleBeforeClose
    BeforeInsert = QDetalleBeforeInsert
    BeforeEdit = QDetalleBeforeEdit
    BeforePost = QDetalleBeforePost
    AfterPost = QDetalleAfterPost
    BeforeDelete = QDetalleBeforeDelete
    AfterDelete = QDetalleAfterDelete
    AfterScroll = QDetalleAfterScroll
    OnCalcFields = QDetalleCalcFields
    OnNewRecord = QDetalleNewRecord
    OnPostError = QDetallePostError
    IndexesActive = False
    MasterSource = DSCabecera
    MasterFields = 'ID_S'
    DetailFields = 'ID_S'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateOptions.AssignedValues = [uvRefreshMode]
    UpdateOptions.KeyFields = 'ID_DETALLES_S'
    SQL.Strings = (
      'SELECT * FROM VER_DETALLE_FACTURA'
      'WHERE'
      '  ID_S = :ID_S AND CERTIFICADO = 0 AND CERT_NEGATIVO =  0'
      'ORDER BY ORDEN')
    Left = 56
    Top = 120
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
      DisplayLabel = 'Linea'
      FieldName = 'LINEA'
      Origin = 'LINEA'
    end
    object QDetalleCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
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
      OnChange = QDetalleARTICULOChange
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
      DisplayLabel = 'B. Comision'
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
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
      DisplayLabel = 'M Bruto'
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
    object QDetalleNOTAS2: TMemoField
      DisplayLabel = 'Notas Int.'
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
    object QDetalleCENTRO_COSTE: TSmallintField
      DisplayLabel = 'Cent. Coste'
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
    end
    object QDetalleID_DETALLES_S: TIntegerField
      DisplayLabel = 'ID Det. S.'
      FieldName = 'ID_DETALLES_S'
      Origin = 'ID_DETALLES_S'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object QDetalleID_S: TIntegerField
      DisplayLabel = 'ID S.'
      FieldName = 'ID_S'
      Origin = 'ID_S'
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
    object QDetalleCOMISION_LINEAL: TFloatField
      DisplayLabel = 'Com. Lin.'
      FieldName = 'COMISION_LINEAL'
      Origin = 'COMISION_LINEAL'
    end
    object QDetalleI_COMISION_LINEAL: TFloatField
      DisplayLabel = 'Imp. Com. Lin.'
      FieldName = 'I_COMISION_LINEAL'
      Origin = 'I_COMISION_LINEAL'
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
    object QDetalleTITULO_IDIOMA: TStringField
      DisplayLabel = 'Titulo Idioma'
      FieldName = 'TITULO_IDIOMA'
      Origin = 'TITULO_IDIOMA'
      Size = 256
    end
    object QDetalleTIPO_LINEA_KRI: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO_LINEA_KRI'
      Origin = 'TIPO_LINEA_KRI'
    end
    object QDetalleORDEN: TIntegerField
      DisplayLabel = 'Orden'
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
    end
    object QDetalleTIPO_LINEA: TStringField
      DisplayLabel = 'Tipo'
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
      DisplayLabel = 'ID Prom.'
      FieldName = 'ID_P'
      Origin = 'ID_P'
    end
    object QDetalleFECHA_ANTICIPO: TSQLTimeStampField
      DisplayLabel = 'Fec. Ant.'
      FieldName = 'FECHA_ANTICIPO'
      Origin = 'FECHA_ANTICIPO'
    end
    object QDetalleCTA_PAGO_ANTICIPO: TStringField
      DisplayLabel = 'Cta. Pago. Ant.'
      FieldName = 'CTA_PAGO_ANTICIPO'
      Origin = 'CTA_PAGO_ANTICIPO'
      Size = 15
    end
    object QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField
      DisplayLabel = 'Aplica Uds. Sec.'
      FieldName = 'APLICA_UNIDADES_SECUNDARIAS'
      Origin = 'APLICA_UNIDADES_SECUNDARIAS'
    end
    object QDetallePROYECTO: TIntegerField
      DisplayLabel = 'Proy.'
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QDetalleLINEA_RELACION: TSmallintField
      DisplayLabel = 'L.R.'
      FieldName = 'LINEA_RELACION'
      Origin = 'LINEA_RELACION'
    end
    object QDetalleCERTIFICADO: TSmallintField
      FieldName = 'CERTIFICADO'
      Origin = 'CERTIFICADO'
    end
    object QDetalleCERT_NEGATIVO: TSmallintField
      DisplayLabel = 'Cert. Neg.'
      FieldName = 'CERT_NEGATIVO'
      Origin = 'CERT_NEGATIVO'
    end
    object QDetalleCRC_NOTAS: TStringField
      DisplayLabel = 'CRC Notas'
      FieldName = 'CRC_NOTAS'
      Origin = 'CRC_NOTAS'
      Size = 15
    end
    object QDetalleCRC_NOTAS2: TStringField
      DisplayLabel = 'CRC Notas Int.'
      FieldName = 'CRC_NOTAS2'
      Origin = 'CRC_NOTAS2'
      Size = 15
    end
    object QDetallePRO_NUM_PLANO: TStringField
      DisplayLabel = 'Num. Plano'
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
    object QDetalleCUENTA: TStringField
      DisplayLabel = 'Cuenta'
      FieldName = 'CUENTA'
      Origin = 'CUENTA'
      Size = 15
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
      DisplayLabel = 'ISP'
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
      DisplayLabel = 'Alfa 5'
      FieldName = 'ALFA_5'
      Origin = 'ALFA_5'
      Size = 40
    end
    object QDetalleALFA_6: TStringField
      DisplayLabel = 'Alfa 6'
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
    object QDetalleUNIDAD_FOMENTO: TFloatField
      FieldName = 'UNIDAD_FOMENTO'
      Origin = 'UNIDAD_FOMENTO'
    end
    object QDetalleECOTASA: TFloatField
      FieldName = 'ECOTASA'
      Origin = 'ECOTASA'
    end
    object QDetalleREQUIERE_LOTE_SIMPLE: TSmallintField
      FieldName = 'REQUIERE_LOTE_SIMPLE'
      Origin = 'REQUIERE_LOTE_SIMPLE'
    end
    object QDetalleTIPO_IVA_ART: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'TIPO_IVA_ART'
      Calculated = True
    end
    object QDetalleMARGEN: TFloatField
      FieldKind = fkCalculated
      FieldName = 'MARGEN'
      Calculated = True
    end
    object QDetalleCONTROL_STOCK: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'CONTROL_STOCK'
      Calculated = True
    end
  end
  object QMonedas: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT MONEDA,TITULO FROM SYS_MONEDAS'
      '')
    Left = 264
    Top = 16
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
  object QVerifactu: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'ID_S'
    Connection = DMMain.DB
    SQL.Strings = (
      
        'SELECT A.*, S.ENC_RA_IDEMISORFACTURA, S.ENC_RA_NUMSERIEFACTURA, ' +
        'S.ENC_RA_FECHAEXPEDICIONFACTURA, S.ENC_RA_HUELLA,'
      '       S.HUELLA'
      'FROM VF_REGISTRO_ALTA A'
      'JOIN VF_SECUENCIA S ON A.ID_SECUENCIA = S.ID_SECUENCIA'
      'WHERE'
      'A.ID_S = :ID_S'
      'ORDER BY S.ID_SECUENCIA')
    Left = 360
    Top = 16
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object QVerifactuID_SECUENCIA: TIntegerField
      FieldName = 'ID_SECUENCIA'
      Origin = 'ID_SECUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QVerifactuID_I: TIntegerField
      FieldName = 'ID_I'
      Origin = 'ID_I'
      Required = True
    end
    object QVerifactuID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
      Required = True
    end
    object QVerifactuIDVERSION: TStringField
      FieldName = 'IDVERSION'
      Origin = 'IDVERSION'
      Required = True
      Size = 3
    end
    object QVerifactuIDFACTURA_IDEMISORFACTURA: TStringField
      FieldName = 'IDFACTURA_IDEMISORFACTURA'
      Origin = 'IDFACTURA_IDEMISORFACTURA'
      Required = True
      Size = 9
    end
    object QVerifactuIDFACTURA_NUMSERIEFACTURA: TStringField
      FieldName = 'IDFACTURA_NUMSERIEFACTURA'
      Origin = 'IDFACTURA_NUMSERIEFACTURA'
      Required = True
      Size = 60
    end
    object QVerifactuIDFACTURA_FECHAEXPEDICIONFAC: TSQLTimeStampField
      FieldName = 'IDFACTURA_FECHAEXPEDICIONFAC'
      Origin = 'IDFACTURA_FECHAEXPEDICIONFAC'
      Required = True
    end
    object QVerifactuREFEXTERNA: TStringField
      FieldName = 'REFEXTERNA'
      Origin = 'REFEXTERNA'
      Required = True
      Size = 60
    end
    object QVerifactuNOMBRERAZONEMISOR: TStringField
      FieldName = 'NOMBRERAZONEMISOR'
      Origin = 'NOMBRERAZONEMISOR'
      Required = True
      Size = 120
    end
    object QVerifactuSUBSANACION: TStringField
      FieldName = 'SUBSANACION'
      Origin = 'SUBSANACION'
      Required = True
      Size = 1
    end
    object QVerifactuRECHAZOPREVIO: TStringField
      FieldName = 'RECHAZOPREVIO'
      Origin = 'RECHAZOPREVIO'
      Required = True
      Size = 1
    end
    object QVerifactuTIPOFACTURA: TStringField
      FieldName = 'TIPOFACTURA'
      Origin = 'TIPOFACTURA'
      Required = True
      Size = 2
    end
    object QVerifactuTIPORECTIFICATIVA: TStringField
      FieldName = 'TIPORECTIFICATIVA'
      Origin = 'TIPORECTIFICATIVA'
      Required = True
      Size = 1
    end
    object QVerifactuFR_IDFR_IDEMISORFACTURA: TStringField
      FieldName = 'FR_IDFR_IDEMISORFACTURA'
      Origin = 'FR_IDFR_IDEMISORFACTURA'
      Required = True
      Size = 9
    end
    object QVerifactuFR_IDFR_NUMSERIEFACTURA: TStringField
      FieldName = 'FR_IDFR_NUMSERIEFACTURA'
      Origin = 'FR_IDFR_NUMSERIEFACTURA'
      Required = True
      Size = 60
    end
    object QVerifactuFR_IDFR_FECHAEXPEDICIONFAC: TSQLTimeStampField
      FieldName = 'FR_IDFR_FECHAEXPEDICIONFAC'
      Origin = 'FR_IDFR_FECHAEXPEDICIONFAC'
      Required = True
    end
    object QVerifactuFS_IDFS_IDEMISORFACTURA: TStringField
      FieldName = 'FS_IDFS_IDEMISORFACTURA'
      Origin = 'FS_IDFS_IDEMISORFACTURA'
      Required = True
      Size = 9
    end
    object QVerifactuFS_IDFS_NUMSERIEFACTURA: TStringField
      FieldName = 'FS_IDFS_NUMSERIEFACTURA'
      Origin = 'FS_IDFS_NUMSERIEFACTURA'
      Required = True
      Size = 60
    end
    object QVerifactuFS_IDFS_FECHAEXPEDICIONFAC: TSQLTimeStampField
      FieldName = 'FS_IDFS_FECHAEXPEDICIONFAC'
      Origin = 'FS_IDFS_FECHAEXPEDICIONFAC'
      Required = True
    end
    object QVerifactuIMPORTERECT_BASERECTIFICADA: TFloatField
      FieldName = 'IMPORTERECT_BASERECTIFICADA'
      Origin = 'IMPORTERECT_BASERECTIFICADA'
      Required = True
    end
    object QVerifactuIMPORTERECT_CUOTARECTIFICADA: TFloatField
      FieldName = 'IMPORTERECT_CUOTARECTIFICADA'
      Origin = 'IMPORTERECT_CUOTARECTIFICADA'
      Required = True
    end
    object QVerifactuIMPORTERECT_CUOTARECARGORECT: TFloatField
      FieldName = 'IMPORTERECT_CUOTARECARGORECT'
      Origin = 'IMPORTERECT_CUOTARECARGORECT'
      Required = True
    end
    object QVerifactuFECHAOPERACION: TSQLTimeStampField
      FieldName = 'FECHAOPERACION'
      Origin = 'FECHAOPERACION'
      Required = True
    end
    object QVerifactuDESCRIPCIONOPERACION: TStringField
      FieldName = 'DESCRIPCIONOPERACION'
      Origin = 'DESCRIPCIONOPERACION'
      Required = True
      Size = 500
    end
    object QVerifactuFACTURASIMPLIFICADAART7273: TStringField
      FieldName = 'FACTURASIMPLIFICADAART7273'
      Origin = 'FACTURASIMPLIFICADAART7273'
      Required = True
      Size = 1
    end
    object QVerifactuFACTURASINIDENTIFDEST: TStringField
      FieldName = 'FACTURASINIDENTIFDEST'
      Origin = 'FACTURASINIDENTIFDEST'
      Required = True
      Size = 1
    end
    object QVerifactuMACRODATO: TStringField
      FieldName = 'MACRODATO'
      Origin = 'MACRODATO'
      Required = True
      Size = 1
    end
    object QVerifactuEMITIDAPORTERCEROODEST: TStringField
      FieldName = 'EMITIDAPORTERCEROODEST'
      Origin = 'EMITIDAPORTERCEROODEST'
      Required = True
      Size = 1
    end
    object QVerifactuTERCERO_NOMBRERAZON: TStringField
      FieldName = 'TERCERO_NOMBRERAZON'
      Origin = 'TERCERO_NOMBRERAZON'
      Required = True
      Size = 120
    end
    object QVerifactuTERCERO_NIF: TStringField
      FieldName = 'TERCERO_NIF'
      Origin = 'TERCERO_NIF'
      Required = True
      Size = 9
    end
    object QVerifactuTERCERO_IDOTRO_CODIGOPAIS: TStringField
      FieldName = 'TERCERO_IDOTRO_CODIGOPAIS'
      Origin = 'TERCERO_IDOTRO_CODIGOPAIS'
      Required = True
      Size = 2
    end
    object QVerifactuTERCERO_IDOTRO_IDTYPE: TStringField
      FieldName = 'TERCERO_IDOTRO_IDTYPE'
      Origin = 'TERCERO_IDOTRO_IDTYPE'
      Required = True
      Size = 2
    end
    object QVerifactuTERCERO_IDOTRO_ID: TStringField
      FieldName = 'TERCERO_IDOTRO_ID'
      Origin = 'TERCERO_IDOTRO_ID'
      Required = True
    end
    object QVerifactuDEST_IDD_NOMBRERAZON: TStringField
      FieldName = 'DEST_IDD_NOMBRERAZON'
      Origin = 'DEST_IDD_NOMBRERAZON'
      Required = True
      Size = 120
    end
    object QVerifactuDEST_IDD_NIF: TStringField
      FieldName = 'DEST_IDD_NIF'
      Origin = 'DEST_IDD_NIF'
      Required = True
      Size = 9
    end
    object QVerifactuDEST_IDD_IDOTRO_CODIGOPAIS: TStringField
      FieldName = 'DEST_IDD_IDOTRO_CODIGOPAIS'
      Origin = 'DEST_IDD_IDOTRO_CODIGOPAIS'
      Required = True
      Size = 2
    end
    object QVerifactuDEST_IDD_IDOTRO_IDTYPE: TStringField
      FieldName = 'DEST_IDD_IDOTRO_IDTYPE'
      Origin = 'DEST_IDD_IDOTRO_IDTYPE'
      Required = True
      Size = 2
    end
    object QVerifactuDEST_IDD_IDOTRO_ID: TStringField
      FieldName = 'DEST_IDD_IDOTRO_ID'
      Origin = 'DEST_IDD_IDOTRO_ID'
      Required = True
    end
    object QVerifactuCUPON: TStringField
      FieldName = 'CUPON'
      Origin = 'CUPON'
      Required = True
      Size = 1
    end
    object QVerifactuCUOTATOTAL: TFloatField
      FieldName = 'CUOTATOTAL'
      Origin = 'CUOTATOTAL'
      Required = True
    end
    object QVerifactuIMPORTETOTAL: TFloatField
      FieldName = 'IMPORTETOTAL'
      Origin = 'IMPORTETOTAL'
      Required = True
    end
    object QVerifactuNUMREGISTROACUERDOFACTURACION: TStringField
      FieldName = 'NUMREGISTROACUERDOFACTURACION'
      Origin = 'NUMREGISTROACUERDOFACTURACION'
      Required = True
    end
    object QVerifactuIDACUERDOSISTEMAINFORMATICO: TStringField
      FieldName = 'IDACUERDOSISTEMAINFORMATICO'
      Origin = 'IDACUERDOSISTEMAINFORMATICO'
      Required = True
    end
    object QVerifactuINFO_QR: TStringField
      FieldName = 'INFO_QR'
      Origin = 'INFO_QR'
      Required = True
      Size = 500
    end
    object QVerifactuENC_RA_IDEMISORFACTURA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ENC_RA_IDEMISORFACTURA'
      Origin = 'ENC_RA_IDEMISORFACTURA'
      ProviderFlags = []
      ReadOnly = True
      Size = 9
    end
    object QVerifactuENC_RA_NUMSERIEFACTURA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ENC_RA_NUMSERIEFACTURA'
      Origin = 'ENC_RA_NUMSERIEFACTURA'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object QVerifactuENC_RA_FECHAEXPEDICIONFACTURA: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'ENC_RA_FECHAEXPEDICIONFACTURA'
      Origin = 'ENC_RA_FECHAEXPEDICIONFACTURA'
      ProviderFlags = []
      ReadOnly = True
    end
    object QVerifactuENC_RA_HUELLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ENC_RA_HUELLA'
      Origin = 'ENC_RA_HUELLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 65
    end
    object QVerifactuHUELLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'HUELLA'
      Origin = 'HUELLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 65
    end
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_CABECERAS_FACTURA'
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
        'N,I_RETENCION,FUERZA_VENCIMIENTOS,RIC,TIPO_IRPF,'
      
        'A_IRPF,TOTAL_A_COBRAR,DEVOLUCION,SIN_DETALLE,ASIENTO,NOMBRE_COME' +
        'RCIAL,REGISTRO,PORTES,I_FINANCIACION_CANAL,TARIFA,'
      
        'CENTRO_COSTE,ID_S,PROCESO_AUTO,FECHA_ENTREGA,IDIOMA,RECT,ID_RECT' +
        ',TIPO_PORTES,POR_PORTES,I_PORTES,'
      
        'I_PORTES_CANAL,RANGO,INDICE,CAMBIO_FIJO,VALOR_CAMB_FIJO,PROYECTO' +
        ',NOTAS_INTERNAS_KRI,TIPO_LINEA_KRI,MODO_IVA,Z_PREFIJO_NCF,Z_CONT' +
        'ADOR_NCF,Z_TIPO_NCF,CADENA_ORIGINAL,SELLO_DIGITAL,CERTIFICADO,FI' +
        'CHERO,'
      
        'MODIFICA_DOC,NIF,RECC,IMPORTE_ANTICIPO,SALDO_ANTICIPO_A_CIERRE_F' +
        'AC,USUARIO,EMPLEADO_RESPONSABLE,EMPLEADO_ATENCION,INVERSION_SUJE' +
        'TO_PASIVO,POR_PROPINA,SFV_AUTORIZACION,SFV_NUM_DOSIFICACION,SFV_' +
        'CODIGO_CONTROL,SFV_CODIGO_RESPUESTA_RAPIDA,POR_RETENCION_GARANTI' +
        'A,I_RETENCION_GARANTIA,FECHA_RETENCION_GARANTIA,ID_DEV,'
      
        'ID_TIPO_GIRO_CLIENTE,CODIGO_GIRO_CLIENTE,ID_TIPO_GIRO_EMPRESA,CO' +
        'DIGO_GIRO_EMPRESA,TIPO_VENTA,CODIGO_RESPUESTA_SII,FOLIO,TIPO_DOC' +
        '_TRIBUTARIO,ID_TIPO_DESPACHO,SII_FMA_PAGO,'
      'SIN_RECIBOS,FECHA_CON,FECHA_ENTREGA_REPARTO,'
      
        'Z_OBSERVACION,ENTRADA_FACTURACION,Z_REF_CLIENTE,EMPAQUETADO_EMPR' +
        'ESA,DIR_RECOGIDA_MANUAL,DIR_ENTREGA_MANUAL,EQUIPO_RECOGIDA,EQUIP' +
        'O_ENTREGA,MATRICULA_RECOGIDA,MATRICULA_ENTREGA,'
      
        'FECHA_RECOGIDA_MANUAL,FECHA_ENTREGA_MANUAL,SII_ID_DOC_REF,USUARI' +
        'O_CREACION,VALOR_UNIDAD_FOMENTO,PERIODO_FACTURACION_INI,PERIODO_' +
        'FACTURACION_FIN,INDSERVICIO,LEGAL_LITERALS,'
      'COD_MOTIVO_ABONO,EMITIDA_POR_TERCEROS,ID_FICHA_TECNICA)'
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
        'ENCION,:I_RETENCION,:FUERZA_VENCIMIENTOS,:RIC,:TIPO_IRPF,'
      
        ':A_IRPF,:TOTAL_A_COBRAR,:DEVOLUCION,:SIN_DETALLE,:ASIENTO,:NOMBR' +
        'E_COMERCIAL,:REGISTRO,:PORTES,:I_FINANCIACION_CANAL,:TARIFA,'
      
        ':CENTRO_COSTE,:ID_S,:PROCESO_AUTO,:FECHA_ENTREGA,:IDIOMA,:RECT,:' +
        'ID_RECT,:TIPO_PORTES,:POR_PORTES,:I_PORTES,'
      
        ':I_PORTES_CANAL,:RANGO,:INDICE,:CAMBIO_FIJO,:VALOR_CAMB_FIJO,:PR' +
        'OYECTO,:NOTAS_INTERNAS_KRI,:TIPO_LINEA_KRI,:MODO_IVA,:Z_PREFIJO_' +
        'NCF,:Z_CONTADOR_NCF,:Z_TIPO_NCF,:CADENA_ORIGINAL,:SELLO_DIGITAL,' +
        ':CERTIFICADO,:FICHERO,'
      
        ':MODIFICA_DOC,:NIF,:RECC,:IMPORTE_ANTICIPO,:SALDO_ANTICIPO_A_CIE' +
        'RRE_FAC,:USUARIO,:EMPLEADO_RESPONSABLE,:EMPLEADO_ATENCION,:INVER' +
        'SION_SUJETO_PASIVO,:POR_PROPINA,:SFV_AUTORIZACION,:SFV_NUM_DOSIF' +
        'ICACION,:SFV_CODIGO_CONTROL,:SFV_CODIGO_RESPUESTA_RAPIDA,:POR_RE' +
        'TENCION_GARANTIA,:I_RETENCION_GARANTIA,:FECHA_RETENCION_GARANTIA' +
        ',:ID_DEV,'
      
        ':ID_TIPO_GIRO_CLIENTE,:CODIGO_GIRO_CLIENTE,:ID_TIPO_GIRO_EMPRESA' +
        ',:CODIGO_GIRO_EMPRESA,:TIPO_VENTA,:CODIGO_RESPUESTA_SII,:FOLIO,:' +
        'TIPO_DOC_TRIBUTARIO,:ID_TIPO_DESPACHO,:SII_FMA_PAGO,'
      ':SIN_RECIBOS,:FECHA_CON,:FECHA_ENTREGA_REPARTO,'
      
        ':Z_OBSERVACION,:ENTRADA_FACTURACION,:Z_REF_CLIENTE,:EMPAQUETADO_' +
        'EMPRESA,:DIR_RECOGIDA_MANUAL,:DIR_ENTREGA_MANUAL,:EQUIPO_RECOGID' +
        'A,:EQUIPO_ENTREGA,:MATRICULA_RECOGIDA,:MATRICULA_ENTREGA,'
      
        ':FECHA_RECOGIDA_MANUAL,:FECHA_ENTREGA_MANUAL,:SII_ID_DOC_REF,:US' +
        'UARIO_CREACION,:VALOR_UNIDAD_FOMENTO,:PERIODO_FACTURACION_INI,:P' +
        'ERIODO_FACTURACION_FIN,:INDSERVICIO,:LEGAL_LITERALS,'
      ':COD_MOTIVO_ABONO,:EMITIDA_POR_TERCEROS,:ID_FICHA_TECNICA)')
    ModifySQL.Strings = (
      'UPDATE VER_CABECERAS_FACTURA'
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
      '  ,FUERZA_VENCIMIENTOS=:FUERZA_VENCIMIENTOS '
      '  ,RIC=:RIC '
      '  ,TIPO_IRPF=:TIPO_IRPF '
      '  ,A_IRPF=:A_IRPF '
      '  ,TOTAL_A_COBRAR=:TOTAL_A_COBRAR '
      '  ,DEVOLUCION=:DEVOLUCION '
      '  ,SIN_DETALLE=:SIN_DETALLE '
      '  ,ASIENTO=:ASIENTO '
      '  ,NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,REGISTRO=:REGISTRO '
      '  ,PORTES=:PORTES '
      '  ,I_FINANCIACION_CANAL=:I_FINANCIACION_CANAL '
      '  ,TARIFA=:TARIFA '
      '  ,CENTRO_COSTE=:CENTRO_COSTE '
      '  ,PROCESO_AUTO=:PROCESO_AUTO '
      '  ,FECHA_ENTREGA=:FECHA_ENTREGA '
      '  ,IDIOMA=:IDIOMA '
      '  ,RECT=:RECT '
      '  ,ID_RECT=:ID_RECT '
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
      '  ,MODO_IVA=:MODO_IVA '
      '  ,Z_PREFIJO_NCF=:Z_PREFIJO_NCF '
      '  ,Z_CONTADOR_NCF=:Z_CONTADOR_NCF '
      '  ,Z_TIPO_NCF=:Z_TIPO_NCF '
      '  ,CADENA_ORIGINAL=:CADENA_ORIGINAL '
      '  ,SELLO_DIGITAL=:SELLO_DIGITAL '
      '  ,CERTIFICADO=:CERTIFICADO '
      '  ,FICHERO=:FICHERO '
      '  ,MODIFICA_DOC=:MODIFICA_DOC '
      '  ,NIF=:NIF '
      '  ,RECC=:RECC '
      '  ,IMPORTE_ANTICIPO=:IMPORTE_ANTICIPO '
      '  ,SALDO_ANTICIPO_A_CIERRE_FAC=:SALDO_ANTICIPO_A_CIERRE_FAC '
      '  ,USUARIO=:USUARIO '
      '  ,EMPLEADO_RESPONSABLE=:EMPLEADO_RESPONSABLE '
      '  ,EMPLEADO_ATENCION=:EMPLEADO_ATENCION '
      '  ,INVERSION_SUJETO_PASIVO=:INVERSION_SUJETO_PASIVO '
      '  ,POR_PROPINA=:POR_PROPINA '
      '  ,SFV_AUTORIZACION=:SFV_AUTORIZACION '
      '  ,SFV_NUM_DOSIFICACION=:SFV_NUM_DOSIFICACION '
      '  ,SFV_CODIGO_CONTROL=:SFV_CODIGO_CONTROL '
      '  ,SFV_CODIGO_RESPUESTA_RAPIDA=:SFV_CODIGO_RESPUESTA_RAPIDA '
      '  ,POR_RETENCION_GARANTIA=:POR_RETENCION_GARANTIA '
      '  ,I_RETENCION_GARANTIA=:I_RETENCION_GARANTIA '
      '  ,FECHA_RETENCION_GARANTIA=:FECHA_RETENCION_GARANTIA '
      '  ,ID_DEV=:ID_DEV '
      '  ,ID_TIPO_GIRO_CLIENTE=:ID_TIPO_GIRO_CLIENTE '
      '  ,CODIGO_GIRO_CLIENTE=:CODIGO_GIRO_CLIENTE '
      '  ,ID_TIPO_GIRO_EMPRESA=:ID_TIPO_GIRO_EMPRESA '
      '  ,CODIGO_GIRO_EMPRESA=:CODIGO_GIRO_EMPRESA '
      '  ,TIPO_VENTA=:TIPO_VENTA '
      '  ,CODIGO_RESPUESTA_SII=:CODIGO_RESPUESTA_SII '
      '  ,FOLIO=:FOLIO '
      '  ,TIPO_DOC_TRIBUTARIO=:TIPO_DOC_TRIBUTARIO '
      '  ,ID_TIPO_DESPACHO=:ID_TIPO_DESPACHO '
      '  ,SII_FMA_PAGO=:SII_FMA_PAGO '
      '  ,SIN_RECIBOS=:SIN_RECIBOS '
      '  ,FECHA_CON=:FECHA_CON '
      '  ,FECHA_ENTREGA_REPARTO=:FECHA_ENTREGA_REPARTO '
      '  ,Z_OBSERVACION=:Z_OBSERVACION '
      '  ,ENTRADA_FACTURACION=:ENTRADA_FACTURACION '
      '  ,Z_REF_CLIENTE=:Z_REF_CLIENTE '
      '  ,EMPAQUETADO_EMPRESA=:EMPAQUETADO_EMPRESA '
      '  ,DIR_RECOGIDA_MANUAL=:DIR_RECOGIDA_MANUAL '
      '  ,DIR_ENTREGA_MANUAL=:DIR_ENTREGA_MANUAL '
      '  ,EQUIPO_RECOGIDA=:EQUIPO_RECOGIDA '
      '  ,EQUIPO_ENTREGA=:EQUIPO_ENTREGA '
      '  ,MATRICULA_RECOGIDA=:MATRICULA_RECOGIDA '
      '  ,MATRICULA_ENTREGA=:MATRICULA_ENTREGA '
      '  ,FECHA_RECOGIDA_MANUAL=:FECHA_RECOGIDA_MANUAL '
      '  ,FECHA_ENTREGA_MANUAL=:FECHA_ENTREGA_MANUAL '
      '  ,SII_ID_DOC_REF=:SII_ID_DOC_REF '
      '  ,USUARIO_CREACION=:USUARIO_CREACION '
      '  ,VALOR_UNIDAD_FOMENTO=:VALOR_UNIDAD_FOMENTO '
      '  ,PERIODO_FACTURACION_INI=:PERIODO_FACTURACION_INI '
      '  ,PERIODO_FACTURACION_FIN=:PERIODO_FACTURACION_FIN '
      '  ,INDSERVICIO=:INDSERVICIO '
      '  ,LEGAL_LITERALS=:LEGAL_LITERALS '
      '  ,COD_MOTIVO_ABONO=:COD_MOTIVO_ABONO '
      '  ,EMITIDA_POR_TERCEROS=:EMITIDA_POR_TERCEROS '
      '  ,ID_FICHA_TECNICA=:ID_FICHA_TECNICA '
      'WHERE'
      '  ID_S=:ID_S ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_CABECERAS_FACTURA'
      'WHERE'
      '  ID_S=:old_ID_S ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_CABECERAS_FACTURA'
      'WHERE'
      '  ID_S=:ID_S ')
    Left = 136
    Top = 8
  end
  object FDUDetalle: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_DETALLE_FACTURA'
      '  (EMPRESA,'
      
        'EJERCICIO,CANAL,SERIE,TIPO,RIG,LINEA,CLIENTE,ALMACEN,ARTICULO,TI' +
        'TULO,'
      
        'UNIDADES,PRECIO,PIEZAS_X_BULTO,BULTOS,DESCUENTO,DESCUENTO_2,DESC' +
        'UENTO_3,COMISION,P_COSTE,M_MOV_STOCK,'
      
        'TIPO_IVA,TIPO_IVA_ART,P_IVA,P_RECARGO,BRUTO,B_COMISION,I_DESCUEN' +
        'TO,B_IMPONIBLE,I_COMISION,'
      
        'ENTRADA,NOTAS,NOTAS2,UNIDADES_EXT,NSERIE,UNIDADES_SEC,CENTRO_COS' +
        'TE,ID_DETALLES_S,ID_S,ID_A,ID_C_A,COMISION_LINEAL,I_COMISION_LIN' +
        'EAL,FECHA_PRE_DET,'
      
        'FECHA_REC_DET,TITULO_IDIOMA,TIPO_LINEA_KRI,ORDEN,TIPO_LINEA,PROC' +
        '_PROMOCION,ORIGEN,ID_P,FECHA_ANTICIPO,CTA_PAGO_ANTICIPO,'
      
        'APLICA_UNIDADES_SECUNDARIAS,PROYECTO,LINEA_RELACION,CERTIFICADO,' +
        'CERT_NEGATIVO,CRC_NOTAS,CRC_NOTAS2,PRO_NUM_PLANO,NO_FABRICACION_' +
        'KRI,TIPO_UNIDAD_LOGISTICA,'
      
        'TITULO_UNIDAD_LOGISTICA,U_POR_U_LOGISTICA,RELACIONAR_U_LOGISTICA' +
        ',UNIDADES_LOGISTICAS,CUENTA,LOTE_SIMPLE,DIRECCION_ENTREGA,PAIS,C' +
        'OSTE_ADICIONAL,ID_IMAGEN,'
      'MANIPULACION,ALFA_1,ALFA_2,ALFA_3,ALFA_4,ALFA_5,ALFA_6,ALFA_7,'
      
        'ALFA_8,INVERSION_SUJETO_PASIVO,DECIMALES_UNIDADES,SIGNO_UNIDADES' +
        ',TIPO_IMPUESTO_ADICIONAL,P_IMPUESTO_ADICIONAL,LOTEABLE,PESO,PESO' +
        '_TOTAL,PESO_REAL,UNIDAD_FOMENTO,ECOTASA,REQUIERE_LOTE_SIMPLE,CON' +
        'TROL_STOCK,UE_UNIDADES,UE_MEDIDA1,UE_MEDIDA2,'
      'UE_MEDIDA3,UE_MEDIDA4)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:LINEA,:CLIENTE,:ALMACEN,:AR' +
        'TICULO,:TITULO,'
      
        ':UNIDADES,:PRECIO,:PIEZAS_X_BULTO,:BULTOS,:DESCUENTO,:DESCUENTO_' +
        '2,:DESCUENTO_3,:COMISION,:P_COSTE,:M_MOV_STOCK,'
      
        ':TIPO_IVA,:TIPO_IVA_ART,:P_IVA,:P_RECARGO,:BRUTO,:B_COMISION,:I_' +
        'DESCUENTO,:B_IMPONIBLE,:I_COMISION,'
      
        ':ENTRADA,:NOTAS,:NOTAS2,:UNIDADES_EXT,:NSERIE,:UNIDADES_SEC,:CEN' +
        'TRO_COSTE,:ID_DETALLES_S,:ID_S,:ID_A,:ID_C_A,:COMISION_LINEAL,:I' +
        '_COMISION_LINEAL,:FECHA_PRE_DET,'
      
        ':FECHA_REC_DET,:TITULO_IDIOMA,:TIPO_LINEA_KRI,:ORDEN,:TIPO_LINEA' +
        ',:PROC_PROMOCION,:ORIGEN,:ID_P,:FECHA_ANTICIPO,:CTA_PAGO_ANTICIP' +
        'O,'
      
        ':APLICA_UNIDADES_SECUNDARIAS,:PROYECTO,:LINEA_RELACION,:CERTIFIC' +
        'ADO,:CERT_NEGATIVO,:CRC_NOTAS,:CRC_NOTAS2,:PRO_NUM_PLANO,:NO_FAB' +
        'RICACION_KRI,:TIPO_UNIDAD_LOGISTICA,'
      
        ':TITULO_UNIDAD_LOGISTICA,:U_POR_U_LOGISTICA,:RELACIONAR_U_LOGIST' +
        'ICA,:UNIDADES_LOGISTICAS,:CUENTA,:LOTE_SIMPLE,:DIRECCION_ENTREGA' +
        ',:PAIS,:COSTE_ADICIONAL,:ID_IMAGEN,'
      
        ':MANIPULACION,:ALFA_1,:ALFA_2,:ALFA_3,:ALFA_4,:ALFA_5,:ALFA_6,:A' +
        'LFA_7,'
      
        ':ALFA_8,:INVERSION_SUJETO_PASIVO,:DECIMALES_UNIDADES,:SIGNO_UNID' +
        'ADES,:TIPO_IMPUESTO_ADICIONAL,:P_IMPUESTO_ADICIONAL,:LOTEABLE,:P' +
        'ESO,:PESO_TOTAL,:PESO_REAL,:UNIDAD_FOMENTO,:ECOTASA,:REQUIERE_LO' +
        'TE_SIMPLE,:CONTROL_STOCK,:UE_UNIDADES,:UE_MEDIDA1,:UE_MEDIDA2,'
      ':UE_MEDIDA3,:UE_MEDIDA4)')
    ModifySQL.Strings = (
      'UPDATE VER_DETALLE_FACTURA'
      'SET'
      '  EMPRESA=:EMPRESA '
      '  ,EJERCICIO=:EJERCICIO '
      '  ,CANAL=:CANAL '
      '  ,SERIE=:SERIE '
      '  ,TIPO=:TIPO '
      '  ,RIG=:RIG '
      '  ,LINEA=:LINEA '
      '  ,CLIENTE=:CLIENTE '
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
      '  ,TIPO_IVA_ART=:TIPO_IVA_ART '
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
      '  ,CENTRO_COSTE=:CENTRO_COSTE '
      '  ,ID_S=:ID_S '
      '  ,ID_A=:ID_A '
      '  ,ID_C_A=:ID_C_A '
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
      '  ,FECHA_ANTICIPO=:FECHA_ANTICIPO '
      '  ,CTA_PAGO_ANTICIPO=:CTA_PAGO_ANTICIPO '
      '  ,APLICA_UNIDADES_SECUNDARIAS=:APLICA_UNIDADES_SECUNDARIAS '
      '  ,PROYECTO=:PROYECTO '
      '  ,LINEA_RELACION=:LINEA_RELACION '
      '  ,CERTIFICADO=:CERTIFICADO '
      '  ,CERT_NEGATIVO=:CERT_NEGATIVO '
      '  ,CRC_NOTAS=:CRC_NOTAS '
      '  ,CRC_NOTAS2=:CRC_NOTAS2 '
      '  ,PRO_NUM_PLANO=:PRO_NUM_PLANO '
      '  ,NO_FABRICACION_KRI=:NO_FABRICACION_KRI '
      '  ,TIPO_UNIDAD_LOGISTICA=:TIPO_UNIDAD_LOGISTICA '
      '  ,TITULO_UNIDAD_LOGISTICA=:TITULO_UNIDAD_LOGISTICA '
      '  ,U_POR_U_LOGISTICA=:U_POR_U_LOGISTICA '
      '  ,RELACIONAR_U_LOGISTICA=:RELACIONAR_U_LOGISTICA '
      '  ,UNIDADES_LOGISTICAS=:UNIDADES_LOGISTICAS '
      '  ,CUENTA=:CUENTA '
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
      '  ,UNIDAD_FOMENTO=:UNIDAD_FOMENTO '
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
      'DELETE FROM VER_DETALLE_FACTURA'
      'WHERE'
      '  ID_DETALLES_S=:old_ID_DETALLES_S ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_DETALLE_FACTURA'
      'WHERE'
      '  ID_DETALLES_S=:ID_DETALLES_S ')
    Left = 128
    Top = 120
  end
  object xDatosBancarios: TFDQuery
    IndexFieldNames = 'TERCERO'
    MasterSource = DSCabecera
    MasterFields = 'TERCERO'
    DetailFields = 'TERCERO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_TERCEROS_BANCOS'
      'where (tercero=:tercero)'
      ' and ((modo=0) or (modo=2)) and (activa=1)'
      'order by orden')
    Left = 352
    Top = 248
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object xDatosBancariosTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xDatosBancariosBANCO: TSmallintField
      FieldName = 'BANCO'
      Origin = 'BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xDatosBancariosTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 40
    end
    object xDatosBancariosENTIDAD: TStringField
      FieldName = 'ENTIDAD'
      Origin = 'ENTIDAD'
      Required = True
      FixedChar = True
      Size = 4
    end
    object xDatosBancariosSUCURSAL: TStringField
      FieldName = 'SUCURSAL'
      Origin = 'SUCURSAL'
      Required = True
      FixedChar = True
      Size = 4
    end
    object xDatosBancariosCONTROL: TStringField
      FieldName = 'CONTROL'
      Origin = 'CONTROL'
      Required = True
      FixedChar = True
      Size = 2
    end
    object xDatosBancariosCUENTA: TStringField
      FieldName = 'CUENTA'
      Origin = 'CUENTA'
      Required = True
      FixedChar = True
    end
    object xDatosBancariosACTIVA: TSmallintField
      FieldName = 'ACTIVA'
      Origin = 'ACTIVA'
      Required = True
    end
    object xDatosBancariosMODO: TSmallintField
      FieldName = 'MODO'
      Origin = 'MODO'
      Required = True
    end
    object xDatosBancariosORDEN: TSmallintField
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
      Required = True
    end
    object xDatosBancariosNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object xDatosBancariosIBAN: TStringField
      FieldName = 'IBAN'
      Origin = 'IBAN'
      Required = True
      Size = 34
    end
    object xDatosBancariosBIC: TStringField
      FieldName = 'BIC'
      Origin = 'BIC'
      Required = True
      Size = 30
    end
    object xDatosBancariosTIPO_ADEUDO_SEPA: TStringField
      FieldName = 'TIPO_ADEUDO_SEPA'
      Origin = 'TIPO_ADEUDO_SEPA'
      Required = True
      Size = 4
    end
    object xDatosBancariosFIRMA: TStringField
      FieldName = 'FIRMA'
      Origin = 'FIRMA'
      Required = True
      Size = 15
    end
    object xDatosBancariosFECHA_FIRMA: TSQLTimeStampField
      FieldName = 'FECHA_FIRMA'
      Origin = 'FECHA_FIRMA'
      Required = True
    end
    object xDatosBancariosTIPO_CONTRATO_SEPA: TStringField
      FieldName = 'TIPO_CONTRATO_SEPA'
      Origin = 'TIPO_CONTRATO_SEPA'
      Required = True
      Size = 4
    end
    object xDatosBancariosTIPO_CUENTA: TIntegerField
      FieldName = 'TIPO_CUENTA'
      Origin = 'TIPO_CUENTA'
      Required = True
    end
    object xDatosBancariosPAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      Required = True
      FixedChar = True
      Size = 3
    end
  end
  object xDireccion_Cliente: TFDQuery
    IndexFieldNames = 'DIRECCION'
    MasterSource = DSQFacturaCabecera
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
    Left = 696
    Top = 16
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
  object xDireccionFiscal: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'TERCERO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM UT_JUSTIFICA_DOMICILIO (:tercero)'
      'where (num=1)'
      '')
    Left = 696
    Top = 72
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object xEntidad: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT *  FROM SYS_BANCOS'
      'WHERE'
      'ENTIDAD IN ('
      'SELECT ENTIDAD FROM SYS_TERCEROS_BANCOS '
      'WHERE TERCERO = :TERCERO'
      'AND MODO in (0, 2) AND ACTIVA = 1'
      'ORDER BY ORDEN )')
    Left = 432
    Top = 248
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 15
      end>
  end
  object xLstFirmas: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT ID_FIRMA, NOMBRE, NIF, FECHA, COMENTARIO FROM GES_FIRMAS'
      'WHERE'
      'TIPO = :TIPO AND'
      'ID_DOC = :ID_S AND'
      'OCTET_LENGTH(COALESCE(FIRMA, '#39#39')) > 10'
      'ORDER BY ID_FIRMA')
    Left = 288
    Top = 320
    ParamData = <
      item
        Name = 'TIPO'
        DataType = ftString
        ParamType = ptInput
        Size = 3
        Value = Null
      end
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object xTransportistas: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      '          SELECT * FROM VER_TRANSPORTISTAS'
      'WHERE EMPRESA=:EMPRESA AND '
      'TRANSPORTISTA=:TRANSPORTISTA')
    Left = 511
    Top = 248
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Name = 'TRANSPORTISTA'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object DSQFacturaCabecera: TDataSource
    Left = 53
    Top = 362
  end
  object DSxDatosBancarios: TDataSource
    DataSet = xDatosBancarios
    Left = 288
    Top = 384
  end
  object xDireccionLiteral: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      
        'SELECT D.DIRECCION_LITERAL,'#39'Telef:'#39'|| D.DIR_TELEFONO01||'#39' Email:' +
        #39'||T.EMAIL  as TELEFONO_CORREO'
      'FROM SYS_TERCEROS_DIRECCIONES D'
      'left JOIN SYS_TERCEROS T ON T.TERCERO=D.TERCERO'
      'WHERE '
      ' TERCERO=1 AND'
      ' DIRECCION=1')
    Left = 384
    Top = 321
    object xDireccionLiteralDIRECCION_LITERAL: TMemoField
      FieldName = 'DIRECCION_LITERAL'
      Origin = 'DIRECCION_LITERAL'
      BlobType = ftMemo
    end
    object xDireccionLiteralTELEFONO_CORREO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TELEFONO_CORREO'
      Origin = 'TELEFONO_CORREO'
      ProviderFlags = []
      ReadOnly = True
      Size = 133
    end
  end
  object QFPProcedencia: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      ''
      
        'select '#39'Albaran: '#39'||rig_o||'#39'  Fecha:'#39'||Fecha as Procedencia from' +
        ' ('
      'SELECT * FROM  G_PROCEDENCIA_DOCUMENTO_LINEA'
      
        '(:EMPRESA, :EJERCICIO, :CANAL, :SERIE, :TIPO, :RIG, :LINEA)) as ' +
        'p ')
    Left = 511
    Top = 192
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
        Name = 'SERIE'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'TIPO'
        DataType = ftString
        ParamType = ptInput
        Size = 3
      end
      item
        Name = 'RIG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'LINEA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object QFPProcedenciaPROCEDENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PROCEDENCIA'
      Origin = 'PROCEDENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 53
    end
  end
  object DSQFacturaDetalle: TDataSource
    DataSet = QFacturaDetalle
    Left = 176
    Top = 368
  end
  object QFacturaDetalle: TFDQuery
    AfterOpen = QFacturaDetalleAfterOpen
    IndexFieldNames = 'ID_S'
    MasterSource = DSQFacturaCabecera
    MasterFields = 'ID_S'
    DetailFields = 'ID_S'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM VER_DETALLE_FACTURA'
      'WHERE ID_S = :ID_S AND TIPO_LINEA<>'#39'PRM'#39
      'order by orden'
      ''
      '')
    Left = 176
    Top = 312
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
        Value = 38177
      end>
    object QFacturaDetalleEMPRESA: TSmallintField
      DisplayLabel = 'Empresa'
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QFacturaDetalleEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QFacturaDetalleCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QFacturaDetalleSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'SERIE'
      Size = 10
    end
    object QFacturaDetalleTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Size = 3
    end
    object QFacturaDetalleRIG: TIntegerField
      FieldName = 'RIG'
      Origin = 'RIG'
    end
    object QFacturaDetalleLINEA: TIntegerField
      FieldName = 'LINEA'
      Origin = 'LINEA'
    end
    object QFacturaDetalleCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object QFacturaDetalleALMACEN: TStringField
      FieldName = 'ALMACEN'
      Origin = 'ALMACEN'
      FixedChar = True
      Size = 3
    end
    object QFacturaDetalleARTICULO: TStringField
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Size = 15
    end
    object QFacturaDetalleTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 256
    end
    object QFacturaDetalleUNIDADES: TFloatField
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QFacturaDetallePRECIO: TFloatField
      FieldName = 'PRECIO'
      Origin = 'PRECIO'
    end
    object QFacturaDetallePIEZAS_X_BULTO: TSmallintField
      FieldName = 'PIEZAS_X_BULTO'
      Origin = 'PIEZAS_X_BULTO'
    end
    object QFacturaDetalleBULTOS: TSmallintField
      FieldName = 'BULTOS'
      Origin = 'BULTOS'
    end
    object QFacturaDetalleDESCUENTO: TCurrencyField
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
    end
    object QFacturaDetalleDESCUENTO_2: TCurrencyField
      FieldName = 'DESCUENTO_2'
      Origin = 'DESCUENTO_2'
    end
    object QFacturaDetalleDESCUENTO_3: TCurrencyField
      FieldName = 'DESCUENTO_3'
      Origin = 'DESCUENTO_3'
    end
    object QFacturaDetalleCOMISION: TCurrencyField
      FieldName = 'COMISION'
      Origin = 'COMISION'
    end
    object QFacturaDetalleP_COSTE: TFloatField
      FieldName = 'P_COSTE'
      Origin = 'P_COSTE'
    end
    object QFacturaDetalleM_MOV_STOCK: TIntegerField
      FieldName = 'M_MOV_STOCK'
      Origin = 'M_MOV_STOCK'
    end
    object QFacturaDetalleTIPO_IVA: TSmallintField
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
    end
    object QFacturaDetalleP_IVA: TCurrencyField
      FieldName = 'P_IVA'
      Origin = 'P_IVA'
    end
    object QFacturaDetalleP_RECARGO: TCurrencyField
      FieldName = 'P_RECARGO'
      Origin = 'P_RECARGO'
    end
    object QFacturaDetalleBRUTO: TFloatField
      FieldName = 'BRUTO'
      Origin = 'BRUTO'
    end
    object QFacturaDetalleB_COMISION: TFloatField
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
    end
    object QFacturaDetalleI_DESCUENTO: TFloatField
      FieldName = 'I_DESCUENTO'
      Origin = 'I_DESCUENTO'
    end
    object QFacturaDetalleB_IMPONIBLE: TFloatField
      FieldName = 'B_IMPONIBLE'
      Origin = 'B_IMPONIBLE'
    end
    object QFacturaDetalleB_DTO_LINEA: TFloatField
      FieldName = 'B_DTO_LINEA'
      Origin = 'B_DTO_LINEA'
    end
    object QFacturaDetalleI_COMISION: TFloatField
      FieldName = 'I_COMISION'
      Origin = 'I_COMISION'
    end
    object QFacturaDetalleC_IVA: TFloatField
      FieldName = 'C_IVA'
      Origin = 'C_IVA'
    end
    object QFacturaDetalleC_RECARGO: TFloatField
      FieldName = 'C_RECARGO'
      Origin = 'C_RECARGO'
    end
    object QFacturaDetalleT_COSTE: TFloatField
      FieldName = 'T_COSTE'
      Origin = 'T_COSTE'
    end
    object QFacturaDetalleM_BRUTO: TFloatField
      FieldName = 'M_BRUTO'
      Origin = 'M_BRUTO'
    end
    object QFacturaDetalleLIQUIDO: TFloatField
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QFacturaDetalleENTRADA: TIntegerField
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QFacturaDetalleNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QFacturaDetalleNOTAS2: TMemoField
      FieldName = 'NOTAS2'
      Origin = 'NOTAS2'
      BlobType = ftMemo
    end
    object QFacturaDetalleUNIDADES_EXT: TFloatField
      FieldName = 'UNIDADES_EXT'
      Origin = 'UNIDADES_EXT'
    end
    object QFacturaDetalleTOTAL_UNIDADES_EXT: TFloatField
      FieldName = 'TOTAL_UNIDADES_EXT'
      Origin = 'TOTAL_UNIDADES_EXT'
    end
    object QFacturaDetalleNSERIE: TStringField
      FieldName = 'NSERIE'
      Origin = 'NSERIE'
      Size = 25
    end
    object QFacturaDetalleUNIDADES_SEC: TFloatField
      FieldName = 'UNIDADES_SEC'
      Origin = 'UNIDADES_SEC'
    end
    object QFacturaDetalleCENTRO_COSTE: TSmallintField
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
    end
    object QFacturaDetalleID_DETALLES_S: TIntegerField
      FieldName = 'ID_DETALLES_S'
      Origin = 'ID_DETALLES_S'
    end
    object QFacturaDetalleID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
    end
    object QFacturaDetalleID_A: TIntegerField
      FieldName = 'ID_A'
      Origin = 'ID_A'
    end
    object QFacturaDetalleID_C_A: TIntegerField
      FieldName = 'ID_C_A'
      Origin = 'ID_C_A'
    end
    object QFacturaDetalleCOMISION_LINEAL: TFloatField
      FieldName = 'COMISION_LINEAL'
      Origin = 'COMISION_LINEAL'
    end
    object QFacturaDetalleI_COMISION_LINEAL: TFloatField
      FieldName = 'I_COMISION_LINEAL'
      Origin = 'I_COMISION_LINEAL'
    end
    object QFacturaDetalleFECHA_PRE_DET: TSQLTimeStampField
      FieldName = 'FECHA_PRE_DET'
      Origin = 'FECHA_PRE_DET'
    end
    object QFacturaDetalleFECHA_REC_DET: TSQLTimeStampField
      FieldName = 'FECHA_REC_DET'
      Origin = 'FECHA_REC_DET'
    end
    object QFacturaDetalleTITULO_IDIOMA: TStringField
      FieldName = 'TITULO_IDIOMA'
      Origin = 'TITULO_IDIOMA'
      Size = 256
    end
    object QFacturaDetalleTIPO_LINEA_KRI: TIntegerField
      FieldName = 'TIPO_LINEA_KRI'
      Origin = 'TIPO_LINEA_KRI'
    end
    object QFacturaDetalleORDEN: TIntegerField
      FieldName = 'ORDEN'
      Origin = 'ORDEN'
    end
    object QFacturaDetalleTIPO_LINEA: TStringField
      FieldName = 'TIPO_LINEA'
      Origin = 'TIPO_LINEA'
      FixedChar = True
      Size = 3
    end
    object QFacturaDetallePROC_PROMOCION: TSmallintField
      FieldName = 'PROC_PROMOCION'
      Origin = 'PROC_PROMOCION'
    end
    object QFacturaDetalleORIGEN: TIntegerField
      FieldName = 'ORIGEN'
      Origin = 'ORIGEN'
    end
    object QFacturaDetalleID_P: TIntegerField
      FieldName = 'ID_P'
      Origin = 'ID_P'
    end
    object QFacturaDetalleFECHA_ANTICIPO: TSQLTimeStampField
      FieldName = 'FECHA_ANTICIPO'
      Origin = 'FECHA_ANTICIPO'
    end
    object QFacturaDetalleCTA_PAGO_ANTICIPO: TStringField
      FieldName = 'CTA_PAGO_ANTICIPO'
      Origin = 'CTA_PAGO_ANTICIPO'
      Size = 15
    end
    object QFacturaDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField
      FieldName = 'APLICA_UNIDADES_SECUNDARIAS'
      Origin = 'APLICA_UNIDADES_SECUNDARIAS'
    end
    object QFacturaDetallePROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QFacturaDetalleLINEA_RELACION: TSmallintField
      FieldName = 'LINEA_RELACION'
      Origin = 'LINEA_RELACION'
    end
    object QFacturaDetalleCERTIFICADO: TSmallintField
      FieldName = 'CERTIFICADO'
      Origin = 'CERTIFICADO'
    end
    object QFacturaDetalleCERT_NEGATIVO: TSmallintField
      FieldName = 'CERT_NEGATIVO'
      Origin = 'CERT_NEGATIVO'
    end
    object QFacturaDetalleCRC_NOTAS: TStringField
      FieldName = 'CRC_NOTAS'
      Origin = 'CRC_NOTAS'
      Size = 15
    end
    object QFacturaDetalleCRC_NOTAS2: TStringField
      FieldName = 'CRC_NOTAS2'
      Origin = 'CRC_NOTAS2'
      Size = 15
    end
    object QFacturaDetallePRO_NUM_PLANO: TStringField
      FieldName = 'PRO_NUM_PLANO'
      Origin = 'PRO_NUM_PLANO'
      Size = 35
    end
    object QFacturaDetalleTIPO_UNIDAD_LOGISTICA: TStringField
      FieldName = 'TIPO_UNIDAD_LOGISTICA'
      Origin = 'TIPO_UNIDAD_LOGISTICA'
      Size = 5
    end
    object QFacturaDetalleTITULO_UNIDAD_LOGISTICA: TStringField
      FieldName = 'TITULO_UNIDAD_LOGISTICA'
      Origin = 'TITULO_UNIDAD_LOGISTICA'
      Size = 35
    end
    object QFacturaDetalleU_POR_U_LOGISTICA: TFloatField
      FieldName = 'U_POR_U_LOGISTICA'
      Origin = 'U_POR_U_LOGISTICA'
    end
    object QFacturaDetalleRELACIONAR_U_LOGISTICA: TSmallintField
      FieldName = 'RELACIONAR_U_LOGISTICA'
      Origin = 'RELACIONAR_U_LOGISTICA'
    end
    object QFacturaDetalleUNIDADES_LOGISTICAS: TFloatField
      FieldName = 'UNIDADES_LOGISTICAS'
      Origin = 'UNIDADES_LOGISTICAS'
    end
    object QFacturaDetalleCUENTA: TStringField
      FieldName = 'CUENTA'
      Origin = 'CUENTA'
      Size = 15
    end
    object QFacturaDetalleLOTE_SIMPLE: TStringField
      FieldName = 'LOTE_SIMPLE'
      Origin = 'LOTE_SIMPLE'
    end
    object QFacturaDetalleDIRECCION_ENTREGA: TSmallintField
      FieldName = 'DIRECCION_ENTREGA'
      Origin = 'DIRECCION_ENTREGA'
    end
    object QFacturaDetallePAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      FixedChar = True
      Size = 3
    end
    object QFacturaDetalleCOSTE_ADICIONAL: TFloatField
      FieldName = 'COSTE_ADICIONAL'
      Origin = 'COSTE_ADICIONAL'
    end
    object QFacturaDetalleID_IMAGEN: TIntegerField
      FieldName = 'ID_IMAGEN'
      Origin = 'ID_IMAGEN'
    end
    object QFacturaDetalleCODIGO_CLIENTE: TStringField
      FieldName = 'CODIGO_CLIENTE'
      Origin = 'CODIGO_CLIENTE'
      Size = 40
    end
    object QFacturaDetalleTITULO_CLIENTE: TStringField
      FieldName = 'TITULO_CLIENTE'
      Origin = 'TITULO_CLIENTE'
      Size = 256
    end
    object QFacturaDetalleMANIPULACION: TSmallintField
      FieldName = 'MANIPULACION'
      Origin = 'MANIPULACION'
    end
    object QFacturaDetalleALFA_1: TStringField
      FieldName = 'ALFA_1'
      Origin = 'ALFA_1'
      Size = 40
    end
    object QFacturaDetalleALFA_2: TStringField
      FieldName = 'ALFA_2'
      Origin = 'ALFA_2'
      Size = 40
    end
    object QFacturaDetalleALFA_3: TStringField
      FieldName = 'ALFA_3'
      Origin = 'ALFA_3'
      Size = 40
    end
    object QFacturaDetalleALFA_4: TStringField
      FieldName = 'ALFA_4'
      Origin = 'ALFA_4'
      Size = 40
    end
    object QFacturaDetalleALFA_5: TStringField
      FieldName = 'ALFA_5'
      Origin = 'ALFA_5'
      Size = 40
    end
    object QFacturaDetalleALFA_6: TStringField
      FieldName = 'ALFA_6'
      Origin = 'ALFA_6'
      Size = 40
    end
    object QFacturaDetalleALFA_7: TStringField
      FieldName = 'ALFA_7'
      Origin = 'ALFA_7'
      Size = 40
    end
    object QFacturaDetalleALFA_8: TStringField
      FieldName = 'ALFA_8'
      Origin = 'ALFA_8'
      Size = 40
    end
    object QFacturaDetalleINVERSION_SUJETO_PASIVO: TSmallintField
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object QFacturaDetalleDECIMALES_UNIDADES: TSmallintField
      FieldName = 'DECIMALES_UNIDADES'
      Origin = 'DECIMALES_UNIDADES'
    end
    object QFacturaDetalleSIGNO_UNIDADES: TStringField
      FieldName = 'SIGNO_UNIDADES'
      Origin = 'SIGNO_UNIDADES'
      Size = 3
    end
    object QFacturaDetalleTIPO_IMPUESTO_ADICIONAL: TSmallintField
      FieldName = 'TIPO_IMPUESTO_ADICIONAL'
      Origin = 'TIPO_IMPUESTO_ADICIONAL'
    end
    object QFacturaDetalleP_IMPUESTO_ADICIONAL: TCurrencyField
      FieldName = 'P_IMPUESTO_ADICIONAL'
      Origin = 'P_IMPUESTO_ADICIONAL'
    end
    object QFacturaDetalleLOTEABLE: TSmallintField
      FieldName = 'LOTEABLE'
      Origin = 'LOTEABLE'
    end
    object QFacturaDetalleCANT_LOTE: TFloatField
      FieldName = 'CANT_LOTE'
      Origin = 'CANT_LOTE'
    end
    object QFacturaDetalleID_LOTE: TIntegerField
      FieldName = 'ID_LOTE'
      Origin = 'ID_LOTE'
    end
    object QFacturaDetalleLOTE: TStringField
      FieldName = 'LOTE'
      Origin = 'LOTE'
    end
    object QFacturaDetallePESO: TFloatField
      FieldName = 'PESO'
      Origin = 'PESO'
    end
    object QFacturaDetallePESO_TOTAL: TFloatField
      FieldName = 'PESO_TOTAL'
      Origin = 'PESO_TOTAL'
    end
    object QFacturaDetallePESO_REAL: TFloatField
      FieldName = 'PESO_REAL'
      Origin = 'PESO_REAL'
    end
    object QFacturaDetalleUNIDAD_FOMENTO: TFloatField
      FieldName = 'UNIDAD_FOMENTO'
      Origin = 'UNIDAD_FOMENTO'
    end
    object QFacturaDetalleECOTASA: TFloatField
      FieldName = 'ECOTASA'
      Origin = 'ECOTASA'
    end
    object QFacturaDetalleREQUIERE_LOTE_SIMPLE: TSmallintField
      FieldName = 'REQUIERE_LOTE_SIMPLE'
      Origin = 'REQUIERE_LOTE_SIMPLE'
    end
    object QFacturaDetalleCONTROL_STOCK: TSmallintField
      FieldName = 'CONTROL_STOCK'
      Origin = 'CONTROL_STOCK'
    end
  end
  object QFacturaCabecera: TFDQuery
    AfterOpen = QFacturaCabeceraAfterOpen
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      
        'SELECT F.*,I.IMAGEN,E.TITULO AS TITULO_EMPRESA FROM VER_CABECERA' +
        'S_FACTURA_LST F'
      'JOIN SYS_EMPRESAS E ON  E.empresa =F.EMPRESA'
      'join SYS_IMAGENES I on  E.E_IMAGEN=I.CODIGO'
      'WHERE'
      'ID_S = :ID_S')
    Left = 48
    Top = 304
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftString
        ParamType = ptInput
        Value = '38177'
      end>
    object QFacturaCabeceraEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QFacturaCabeceraEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
    end
    object QFacturaCabeceraCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QFacturaCabeceraSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'SERIE'
      Size = 10
    end
    object QFacturaCabeceraTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Size = 3
    end
    object QFacturaCabeceraRIG: TIntegerField
      FieldName = 'RIG'
      Origin = 'RIG'
    end
    object QFacturaCabeceraALMACEN: TStringField
      FieldName = 'ALMACEN'
      Origin = 'ALMACEN'
      FixedChar = True
      Size = 3
    end
    object QFacturaCabeceraMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Size = 3
    end
    object QFacturaCabeceraFECHA: TSQLTimeStampField
      FieldName = 'FECHA'
      Origin = 'FECHA'
    end
    object QFacturaCabeceraTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QFacturaCabeceraTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QFacturaCabeceraDIRECCION: TSmallintField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
    end
    object QFacturaCabeceraDIR_COMPLETA: TStringField
      FieldName = 'DIR_COMPLETA'
      Origin = 'DIR_COMPLETA'
      Size = 76
    end
    object QFacturaCabeceraCODIGO_POSTAL: TStringField
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
    end
    object QFacturaCabeceraLOCALIDAD: TStringField
      FieldName = 'LOCALIDAD'
      Origin = 'LOCALIDAD'
      Size = 40
    end
    object QFacturaCabeceraCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object QFacturaCabeceraCONTACTO: TIntegerField
      FieldName = 'CONTACTO'
      Origin = 'CONTACTO'
    end
    object QFacturaCabeceraSU_REFERENCIA: TStringField
      FieldName = 'SU_REFERENCIA'
      Origin = 'SU_REFERENCIA'
      Size = 40
    end
    object QFacturaCabeceraFORMA_PAGO: TStringField
      FieldName = 'FORMA_PAGO'
      Origin = 'FORMA_PAGO'
      Size = 3
    end
    object QFacturaCabeceraBANCO: TSmallintField
      FieldName = 'BANCO'
      Origin = 'BANCO'
    end
    object QFacturaCabeceraCAMPANYA: TIntegerField
      FieldName = 'CAMPANYA'
      Origin = 'CAMPANYA'
    end
    object QFacturaCabeceraNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QFacturaCabeceraESTADO: TSmallintField
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
    end
    object QFacturaCabeceraBULTOS: TSmallintField
      FieldName = 'BULTOS'
      Origin = 'BULTOS'
    end
    object QFacturaCabeceraLINEAS: TIntegerField
      FieldName = 'LINEAS'
      Origin = 'LINEAS'
    end
    object QFacturaCabeceraBRUTO: TFloatField
      FieldName = 'BRUTO'
      Origin = 'BRUTO'
    end
    object QFacturaCabeceraI_DTO_LINEAS: TFloatField
      FieldName = 'I_DTO_LINEAS'
      Origin = 'I_DTO_LINEAS'
    end
    object QFacturaCabeceraS_BASES: TFloatField
      FieldName = 'S_BASES'
      Origin = 'S_BASES'
    end
    object QFacturaCabeceraM_BRUTO: TFloatField
      FieldName = 'M_BRUTO'
      Origin = 'M_BRUTO'
    end
    object QFacturaCabeceraC_TOTAL: TFloatField
      FieldName = 'C_TOTAL'
      Origin = 'C_TOTAL'
    end
    object QFacturaCabeceraAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
    end
    object QFacturaCabeceraS_CUOTA_IVA: TFloatField
      FieldName = 'S_CUOTA_IVA'
      Origin = 'S_CUOTA_IVA'
    end
    object QFacturaCabeceraS_CUOTA_RE: TFloatField
      FieldName = 'S_CUOTA_RE'
      Origin = 'S_CUOTA_RE'
    end
    object QFacturaCabeceraB_DTO_LINEAS: TFloatField
      FieldName = 'B_DTO_LINEAS'
      Origin = 'B_DTO_LINEAS'
    end
    object QFacturaCabeceraDTO_PP: TCurrencyField
      FieldName = 'DTO_PP'
      Origin = 'DTO_PP'
    end
    object QFacturaCabeceraDTO_CIAL: TCurrencyField
      FieldName = 'DTO_CIAL'
      Origin = 'DTO_CIAL'
    end
    object QFacturaCabeceraI_DTO_CIAL: TFloatField
      FieldName = 'I_DTO_CIAL'
      Origin = 'I_DTO_CIAL'
    end
    object QFacturaCabeceraI_DTO_PP: TFloatField
      FieldName = 'I_DTO_PP'
      Origin = 'I_DTO_PP'
    end
    object QFacturaCabeceraB_COMISION: TFloatField
      FieldName = 'B_COMISION'
      Origin = 'B_COMISION'
    end
    object QFacturaCabeceraI_COMISION: TFloatField
      FieldName = 'I_COMISION'
      Origin = 'I_COMISION'
    end
    object QFacturaCabeceraPOR_FINANCIACION: TCurrencyField
      FieldName = 'POR_FINANCIACION'
      Origin = 'POR_FINANCIACION'
    end
    object QFacturaCabeceraI_FINANCIACION: TFloatField
      FieldName = 'I_FINANCIACION'
      Origin = 'I_FINANCIACION'
    end
    object QFacturaCabeceraLIQUIDO: TFloatField
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
    end
    object QFacturaCabeceraENTRADA: TIntegerField
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QFacturaCabeceraTRANSPORTISTA: TIntegerField
      FieldName = 'TRANSPORTISTA'
      Origin = 'TRANSPORTISTA'
    end
    object QFacturaCabeceraI_BASE_RETENCION: TFloatField
      FieldName = 'I_BASE_RETENCION'
      Origin = 'I_BASE_RETENCION'
    end
    object QFacturaCabeceraP_RETENCION: TCurrencyField
      FieldName = 'P_RETENCION'
      Origin = 'P_RETENCION'
    end
    object QFacturaCabeceraI_RETENCION: TFloatField
      FieldName = 'I_RETENCION'
      Origin = 'I_RETENCION'
    end
    object QFacturaCabeceraFUERZA_VENCIMIENTOS: TSmallintField
      FieldName = 'FUERZA_VENCIMIENTOS'
      Origin = 'FUERZA_VENCIMIENTOS'
    end
    object QFacturaCabeceraRIC: TIntegerField
      FieldName = 'RIC'
      Origin = 'RIC'
    end
    object QFacturaCabeceraTIPO_IRPF: TSmallintField
      FieldName = 'TIPO_IRPF'
      Origin = 'TIPO_IRPF'
    end
    object QFacturaCabeceraA_IRPF: TSmallintField
      FieldName = 'A_IRPF'
      Origin = 'A_IRPF'
    end
    object QFacturaCabeceraTOTAL_A_COBRAR: TFloatField
      FieldName = 'TOTAL_A_COBRAR'
      Origin = 'TOTAL_A_COBRAR'
    end
    object QFacturaCabeceraDEVOLUCION: TSmallintField
      FieldName = 'DEVOLUCION'
      Origin = 'DEVOLUCION'
    end
    object QFacturaCabeceraSIN_DETALLE: TSmallintField
      FieldName = 'SIN_DETALLE'
      Origin = 'SIN_DETALLE'
    end
    object QFacturaCabeceraASIENTO: TIntegerField
      FieldName = 'ASIENTO'
      Origin = 'ASIENTO'
    end
    object QFacturaCabeceraNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QFacturaCabeceraREGISTRO: TIntegerField
      FieldName = 'REGISTRO'
      Origin = 'REGISTRO'
    end
    object QFacturaCabeceraPORTES: TSmallintField
      FieldName = 'PORTES'
      Origin = 'PORTES'
    end
    object QFacturaCabeceraI_FINANCIACION_CANAL: TFloatField
      FieldName = 'I_FINANCIACION_CANAL'
      Origin = 'I_FINANCIACION_CANAL'
    end
    object QFacturaCabeceraTARIFA: TStringField
      FieldName = 'TARIFA'
      Origin = 'TARIFA'
      Size = 3
    end
    object QFacturaCabeceraCENTRO_COSTE: TSmallintField
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
    end
    object QFacturaCabeceraID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
    end
    object QFacturaCabeceraPROCESO_AUTO: TIntegerField
      FieldName = 'PROCESO_AUTO'
      Origin = 'PROCESO_AUTO'
    end
    object QFacturaCabeceraFECHA_ENTREGA: TSQLTimeStampField
      FieldName = 'FECHA_ENTREGA'
      Origin = 'FECHA_ENTREGA'
    end
    object QFacturaCabeceraIDIOMA: TStringField
      FieldName = 'IDIOMA'
      Origin = 'IDIOMA'
      FixedChar = True
      Size = 3
    end
    object QFacturaCabeceraRECT: TSmallintField
      FieldName = 'RECT'
      Origin = 'RECT'
    end
    object QFacturaCabeceraID_RECT: TIntegerField
      FieldName = 'ID_RECT'
      Origin = 'ID_RECT'
    end
    object QFacturaCabeceraTIPO_PORTES: TSmallintField
      FieldName = 'TIPO_PORTES'
      Origin = 'TIPO_PORTES'
    end
    object QFacturaCabeceraPOR_PORTES: TFloatField
      FieldName = 'POR_PORTES'
      Origin = 'POR_PORTES'
    end
    object QFacturaCabeceraI_PORTES: TFloatField
      FieldName = 'I_PORTES'
      Origin = 'I_PORTES'
    end
    object QFacturaCabeceraI_PORTES_CANAL: TFloatField
      FieldName = 'I_PORTES_CANAL'
      Origin = 'I_PORTES_CANAL'
    end
    object QFacturaCabeceraRANGO: TIntegerField
      FieldName = 'RANGO'
      Origin = 'RANGO'
    end
    object QFacturaCabeceraINDICE: TIntegerField
      FieldName = 'INDICE'
      Origin = 'INDICE'
    end
    object QFacturaCabeceraCAMBIO_FIJO: TSmallintField
      FieldName = 'CAMBIO_FIJO'
      Origin = 'CAMBIO_FIJO'
    end
    object QFacturaCabeceraVALOR_CAMB_FIJO: TFloatField
      FieldName = 'VALOR_CAMB_FIJO'
      Origin = 'VALOR_CAMB_FIJO'
    end
    object QFacturaCabeceraVALOR_CAMB_FIJO_INV: TFloatField
      FieldName = 'VALOR_CAMB_FIJO_INV'
      Origin = 'VALOR_CAMB_FIJO_INV'
    end
    object QFacturaCabeceraPROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QFacturaCabeceraNOTAS_INTERNAS_KRI: TMemoField
      FieldName = 'NOTAS_INTERNAS_KRI'
      Origin = 'NOTAS_INTERNAS_KRI'
      BlobType = ftMemo
    end
    object QFacturaCabeceraTIPO_LINEA_KRI: TIntegerField
      FieldName = 'TIPO_LINEA_KRI'
      Origin = 'TIPO_LINEA_KRI'
    end
    object QFacturaCabeceraREGISTRO_CARTERA: TIntegerField
      FieldName = 'REGISTRO_CARTERA'
      Origin = 'REGISTRO_CARTERA'
    end
    object QFacturaCabeceraTIT_CONTACTO: TStringField
      FieldName = 'TIT_CONTACTO'
      Origin = 'TIT_CONTACTO'
      Size = 81
    end
    object QFacturaCabeceraMODO_IVA: TSmallintField
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
    end
    object QFacturaCabeceraZ_PREFIJO_NCF: TStringField
      FieldName = 'Z_PREFIJO_NCF'
      Origin = 'Z_PREFIJO_NCF'
      FixedChar = True
      Size = 11
    end
    object QFacturaCabeceraZ_CONTADOR_NCF: TStringField
      FieldName = 'Z_CONTADOR_NCF'
      Origin = 'Z_CONTADOR_NCF'
      FixedChar = True
      Size = 8
    end
    object QFacturaCabeceraZ_TIPO_NCF: TSmallintField
      FieldName = 'Z_TIPO_NCF'
      Origin = 'Z_TIPO_NCF'
    end
    object QFacturaCabeceraCADENA_ORIGINAL: TBlobField
      FieldName = 'CADENA_ORIGINAL'
      Origin = 'CADENA_ORIGINAL'
    end
    object QFacturaCabeceraSELLO_DIGITAL: TBlobField
      FieldName = 'SELLO_DIGITAL'
      Origin = 'SELLO_DIGITAL'
    end
    object QFacturaCabeceraCERTIFICADO: TBlobField
      FieldName = 'CERTIFICADO'
      Origin = 'CERTIFICADO'
    end
    object QFacturaCabeceraFICHERO: TBlobField
      FieldName = 'FICHERO'
      Origin = 'FICHERO'
    end
    object QFacturaCabeceraMODIFICA_DOC: TIntegerField
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
    end
    object QFacturaCabeceraNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object QFacturaCabeceraRECC: TSmallintField
      FieldName = 'RECC'
      Origin = 'RECC'
    end
    object QFacturaCabeceraIMPORTE_ANTICIPO: TFloatField
      FieldName = 'IMPORTE_ANTICIPO'
      Origin = 'IMPORTE_ANTICIPO'
    end
    object QFacturaCabeceraSALDO_ANTICIPO_A_CIERRE_FAC: TFloatField
      FieldName = 'SALDO_ANTICIPO_A_CIERRE_FAC'
      Origin = 'SALDO_ANTICIPO_A_CIERRE_FAC'
    end
    object QFacturaCabeceraUSUARIO: TSmallintField
      FieldName = 'USUARIO'
      Origin = 'USUARIO'
    end
    object QFacturaCabeceraEMPLEADO_RESPONSABLE: TIntegerField
      FieldName = 'EMPLEADO_RESPONSABLE'
      Origin = 'EMPLEADO_RESPONSABLE'
    end
    object QFacturaCabeceraEMPLEADO_ATENCION: TIntegerField
      FieldName = 'EMPLEADO_ATENCION'
      Origin = 'EMPLEADO_ATENCION'
    end
    object QFacturaCabeceraINVERSION_SUJETO_PASIVO: TSmallintField
      FieldName = 'INVERSION_SUJETO_PASIVO'
      Origin = 'INVERSION_SUJETO_PASIVO'
    end
    object QFacturaCabeceraTOTAL_ANTICIPADO: TFloatField
      FieldName = 'TOTAL_ANTICIPADO'
      Origin = 'TOTAL_ANTICIPADO'
    end
    object QFacturaCabeceraUNIDADES: TFloatField
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
    end
    object QFacturaCabeceraPOR_PROPINA: TCurrencyField
      FieldName = 'POR_PROPINA'
      Origin = 'POR_PROPINA'
    end
    object QFacturaCabeceraSFV_AUTORIZACION: TStringField
      FieldName = 'SFV_AUTORIZACION'
      Origin = 'SFV_AUTORIZACION'
    end
    object QFacturaCabeceraSFV_NUM_DOSIFICACION: TIntegerField
      FieldName = 'SFV_NUM_DOSIFICACION'
      Origin = 'SFV_NUM_DOSIFICACION'
    end
    object QFacturaCabeceraSFV_CODIGO_CONTROL: TStringField
      FieldName = 'SFV_CODIGO_CONTROL'
      Origin = 'SFV_CODIGO_CONTROL'
    end
    object QFacturaCabeceraSFV_CODIGO_RESPUESTA_RAPIDA: TStringField
      FieldName = 'SFV_CODIGO_RESPUESTA_RAPIDA'
      Origin = 'SFV_CODIGO_RESPUESTA_RAPIDA'
      Size = 256
    end
    object QFacturaCabeceraPOR_RETENCION_GARANTIA: TCurrencyField
      FieldName = 'POR_RETENCION_GARANTIA'
      Origin = 'POR_RETENCION_GARANTIA'
    end
    object QFacturaCabeceraI_RETENCION_GARANTIA: TFloatField
      FieldName = 'I_RETENCION_GARANTIA'
      Origin = 'I_RETENCION_GARANTIA'
    end
    object QFacturaCabeceraFECHA_RETENCION_GARANTIA: TSQLTimeStampField
      FieldName = 'FECHA_RETENCION_GARANTIA'
      Origin = 'FECHA_RETENCION_GARANTIA'
    end
    object QFacturaCabeceraID_DEV: TIntegerField
      FieldName = 'ID_DEV'
      Origin = 'ID_DEV'
    end
    object QFacturaCabeceraID_TIPO_GIRO_CLIENTE: TIntegerField
      FieldName = 'ID_TIPO_GIRO_CLIENTE'
      Origin = 'ID_TIPO_GIRO_CLIENTE'
    end
    object QFacturaCabeceraCODIGO_GIRO_CLIENTE: TIntegerField
      FieldName = 'CODIGO_GIRO_CLIENTE'
      Origin = 'CODIGO_GIRO_CLIENTE'
    end
    object QFacturaCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField
      FieldName = 'ID_TIPO_GIRO_EMPRESA'
      Origin = 'ID_TIPO_GIRO_EMPRESA'
    end
    object QFacturaCabeceraCODIGO_GIRO_EMPRESA: TIntegerField
      FieldName = 'CODIGO_GIRO_EMPRESA'
      Origin = 'CODIGO_GIRO_EMPRESA'
    end
    object QFacturaCabeceraTIPO_VENTA: TIntegerField
      FieldName = 'TIPO_VENTA'
      Origin = 'TIPO_VENTA'
    end
    object QFacturaCabeceraCODIGO_RESPUESTA_SII: TMemoField
      FieldName = 'CODIGO_RESPUESTA_SII'
      Origin = 'CODIGO_RESPUESTA_SII'
      BlobType = ftMemo
    end
    object QFacturaCabeceraFOLIO: TIntegerField
      FieldName = 'FOLIO'
      Origin = 'FOLIO'
    end
    object QFacturaCabeceraTIPO_DOC_TRIBUTARIO: TStringField
      FieldName = 'TIPO_DOC_TRIBUTARIO'
      Origin = 'TIPO_DOC_TRIBUTARIO'
      Size = 3
    end
    object QFacturaCabeceraID_TIPO_DESPACHO: TIntegerField
      FieldName = 'ID_TIPO_DESPACHO'
      Origin = 'ID_TIPO_DESPACHO'
    end
    object QFacturaCabeceraSII_FMA_PAGO: TSmallintField
      FieldName = 'SII_FMA_PAGO'
      Origin = 'SII_FMA_PAGO'
    end
    object QFacturaCabeceraSIN_RECIBOS: TSmallintField
      FieldName = 'SIN_RECIBOS'
      Origin = 'SIN_RECIBOS'
    end
    object QFacturaCabeceraFECHA_CON: TSQLTimeStampField
      FieldName = 'FECHA_CON'
      Origin = 'FECHA_CON'
    end
    object QFacturaCabeceraFECHA_ENTREGA_REPARTO: TSQLTimeStampField
      FieldName = 'FECHA_ENTREGA_REPARTO'
      Origin = 'FECHA_ENTREGA_REPARTO'
    end
    object QFacturaCabeceraZ_OBSERVACION: TStringField
      FieldName = 'Z_OBSERVACION'
      Origin = 'Z_OBSERVACION'
      Size = 256
    end
    object QFacturaCabeceraENTRADA_FACTURACION: TIntegerField
      FieldName = 'ENTRADA_FACTURACION'
      Origin = 'ENTRADA_FACTURACION'
    end
    object QFacturaCabeceraZ_REF_CLIENTE: TStringField
      FieldName = 'Z_REF_CLIENTE'
      Origin = 'Z_REF_CLIENTE'
    end
    object QFacturaCabeceraEMPAQUETADO_EMPRESA: TSmallintField
      FieldName = 'EMPAQUETADO_EMPRESA'
      Origin = 'EMPAQUETADO_EMPRESA'
    end
    object QFacturaCabeceraDIR_RECOGIDA_MANUAL: TMemoField
      FieldName = 'DIR_RECOGIDA_MANUAL'
      Origin = 'DIR_RECOGIDA_MANUAL'
      BlobType = ftMemo
    end
    object QFacturaCabeceraDIR_ENTREGA_MANUAL: TMemoField
      FieldName = 'DIR_ENTREGA_MANUAL'
      Origin = 'DIR_ENTREGA_MANUAL'
      BlobType = ftMemo
    end
    object QFacturaCabeceraEQUIPO_RECOGIDA: TStringField
      FieldName = 'EQUIPO_RECOGIDA'
      Origin = 'EQUIPO_RECOGIDA'
      Size = 40
    end
    object QFacturaCabeceraEQUIPO_ENTREGA: TStringField
      FieldName = 'EQUIPO_ENTREGA'
      Origin = 'EQUIPO_ENTREGA'
      Size = 40
    end
    object QFacturaCabeceraMATRICULA_RECOGIDA: TStringField
      FieldName = 'MATRICULA_RECOGIDA'
      Origin = 'MATRICULA_RECOGIDA'
      Size = 40
    end
    object QFacturaCabeceraMATRICULA_ENTREGA: TStringField
      FieldName = 'MATRICULA_ENTREGA'
      Origin = 'MATRICULA_ENTREGA'
      Size = 40
    end
    object QFacturaCabeceraFECHA_RECOGIDA_MANUAL: TSQLTimeStampField
      FieldName = 'FECHA_RECOGIDA_MANUAL'
      Origin = 'FECHA_RECOGIDA_MANUAL'
    end
    object QFacturaCabeceraFECHA_ENTREGA_MANUAL: TSQLTimeStampField
      FieldName = 'FECHA_ENTREGA_MANUAL'
      Origin = 'FECHA_ENTREGA_MANUAL'
    end
    object QFacturaCabeceraSII_ID_DOC_REF: TIntegerField
      FieldName = 'SII_ID_DOC_REF'
      Origin = 'SII_ID_DOC_REF'
    end
    object QFacturaCabeceraUSUARIO_CREACION: TSmallintField
      FieldName = 'USUARIO_CREACION'
      Origin = 'USUARIO_CREACION'
    end
    object QFacturaCabeceraVALOR_UNIDAD_FOMENTO: TFloatField
      FieldName = 'VALOR_UNIDAD_FOMENTO'
      Origin = 'VALOR_UNIDAD_FOMENTO'
    end
    object QFacturaCabeceraPERIODO_FACTURACION_INI: TSQLTimeStampField
      FieldName = 'PERIODO_FACTURACION_INI'
      Origin = 'PERIODO_FACTURACION_INI'
    end
    object QFacturaCabeceraPERIODO_FACTURACION_FIN: TSQLTimeStampField
      FieldName = 'PERIODO_FACTURACION_FIN'
      Origin = 'PERIODO_FACTURACION_FIN'
    end
    object QFacturaCabeceraINDSERVICIO: TIntegerField
      FieldName = 'INDSERVICIO'
      Origin = 'INDSERVICIO'
    end
    object QFacturaCabeceraRECIBO_PAGADO: TIntegerField
      FieldName = 'RECIBO_PAGADO'
      Origin = 'RECIBO_PAGADO'
    end
    object QFacturaCabeceraLEGAL_LITERALS: TMemoField
      FieldName = 'LEGAL_LITERALS'
      Origin = 'LEGAL_LITERALS'
      BlobType = ftMemo
    end
    object QFacturaCabeceraCOD_MOTIVO_ABONO: TIntegerField
      FieldName = 'COD_MOTIVO_ABONO'
      Origin = 'COD_MOTIVO_ABONO'
    end
    object QFacturaCabeceraEMITIDA_POR_TERCEROS: TSmallintField
      FieldName = 'EMITIDA_POR_TERCEROS'
      Origin = 'EMITIDA_POR_TERCEROS'
    end
    object QFacturaCabeceraID_FICHA_TECNICA: TIntegerField
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
    end
    object QFacturaCabeceraPESO_REAL: TFloatField
      FieldName = 'PESO_REAL'
      Origin = 'PESO_REAL'
    end
    object QFacturaCabeceraIMAGEN: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'IMAGEN'
      Origin = 'IMAGEN'
      ProviderFlags = []
      ReadOnly = True
    end
    object QFacturaCabeceraTITULO_EMPRESA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TITULO_EMPRESA'
      Origin = 'TITULO'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
  end
  object xFacturaDGII: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      
        'SELECT ID_S, ID_ENVIO, STAMP_DATE, STATUS, SECURITY_CODE, SEQUEN' +
        'CE_CONSUMED, '
      '       ENCF, URL_XML, URL_PDF, DOCUMENT_STAMP_URL, TRACK_ID, '
      
        '       GOVERMENT_RESPONSE, MENSAJE_ERROR_ENVIO_ECF, STATUS_CONSU' +
        'LTA, '
      '       LEGAL_STATUS_CONSULTA'
      'FROM GES_CABECERAS_S_FAC_DGII'
      'WHERE'
      'ID_S = :ID_S'
      '')
    Left = 336
    Top = 128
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
      'select SERIE,TITULO from VER_CANALES_SERIES'
      'where '
      'EMPRESA=:EMPRESA  AND'
      'EJERCICIO=:EJERCICIO AND'
      'CANAL=:CANAL')
    Left = 424
    Top = 192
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
      '               TIPO='#39'FAC'#39' AND'
      '               RIG=:RIG AND'
      #9'LINEA=:LINEA'
      '')
    Left = 610
    Top = 128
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
  object DSQDetalle: TDataSource
    DataSet = QDetalle
    Left = 56
    Top = 176
  end
  object xCuentaArticulo: TFDQuery
    MasterSource = DSQDetalle
    MasterFields = 'EMPRESA;EJERCICIO;CANAL;ARTICULO'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT ART.CTA_VENTAS, CON.CENTRO_COSTE'
      'FROM CON_CUENTAS_GES_ART ART'
      'JOIN CON_CUENTAS CON'
      'ON'
      'ART.EMPRESA = CON.EMPRESA AND'
      'ART.EJERCICIO = CON.EJERCICIO AND'
      'ART.CANAL = CON.CANAL AND'
      'ART.CTA_VENTAS = CON.CUENTA AND'
      'ART.CTA_VENTAS_PGC = CON.PGC'
      'WHERE'
      'ART.EMPRESA = :EMPRESA AND'
      'ART.EJERCICIO = :EJERCICIO AND'
      'ART.CANAL = :CANAL AND'
      'ART.ARTICULO = :ARTICULO'
      '')
    Left = 440
    Top = 128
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
        Name = 'ARTICULO'
        DataType = ftString
        ParamType = ptInput
        Size = 15
        Value = Null
      end>
    object xCuentaArticuloCTA_VENTAS: TStringField
      FieldName = 'CTA_VENTAS'
      Origin = 'CTA_VENTAS'
      Required = True
      Size = 15
    end
    object xCuentaArticuloCENTRO_COSTE: TSmallintField
      AutoGenerateValue = arDefault
      FieldName = 'CENTRO_COSTE'
      Origin = 'CENTRO_COSTE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object xArticulos: TFDQuery
    MasterSource = DSQDetalle
    MasterFields = 'EMPRESA;ARTICULO'
    Connection = DMMain.DB
    SQL.Strings = (
      
        'SELECT A.ARTICULO, A.ID_A, A.TITULO_LARGO, A.SERIALIZADO, A.LOTE' +
        'S, A.SERIALIZADO_KRI, A.LOTES_KRI, A.ABIERTO, A.CONTROL_STOCK,'
      
        '       A.COSTE_ADICIONAL, A.ANTICIPO, A.ANTICIPO_PREG_DATOS, A.A' +
        'NTICIPO_CONTADO, A.VIRTUAL, A.TIPO_ARTICULO_TYC,'
      
        '       A.MULTIPLO_1, A.MULTIPLO_2, A.MULTIPLO_3, A.MULTIPLO_4, A' +
        '.FACTOR_ESCALA, A.UD_MINIMO_COMPRA,'
      
        '       A.UD_MINIMO_VENTA, A.UNIDADES, A.CONTROLA_MEDIDAS, A.PVP_' +
        'POR_UD_SECUNDARIA, A.DEFECTO_UD_SECUNDARIA,'
      
        '       A.TIPO_REGISTRO_FITOSANITARIO, A.TIPO_ARTICULO, A.PESO, A' +
        '.FACTOR_UNIDAD, A.BAJA, A.ALFA_1, A.ALFA_2, A.ALFA_3,'
      
        '       A.ALFA_4, A.ALFA_5, A.ALFA_6, A.ALFA_7, A.ALFA_8, U.SIGNO' +
        ', A.NO_APLICA_DESC_LINEA_CLIENTE, A.Z_COM_CORTE, A.PROYECTO'
      'FROM ART_ARTICULOS A'
      'JOIN SYS_UNIDADES_ARTICULOS U ON A.UNIDADES = U.TIPO'
      'WHERE'
      'A.EMPRESA = :EMPRESA AND'
      'A.ARTICULO = :ARTICULO')
    Left = 528
    Top = 128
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
        Value = Null
      end>
  end
  object xTipoIRPF: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'TIPO_IRPF'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT TITULO,P_IRPF,BASE FROM SYS_TIPO_IRPF'
      'WHERE TIPO = :TIPO_IRPF AND'
      'PAIS = :PAIS'
      '')
    Left = 184
    Top = 192
    ParamData = <
      item
        Name = 'TIPO_IRPF'
        DataType = ftSmallint
        ParamType = ptInput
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
  object DSxTipoIRPF: TDataSource
    DataSet = xTipoIRPF
    Left = 184
    Top = 248
  end
  object xCliente: TFDQuery
    AfterOpen = xClienteAfterOpen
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
      'PAIS_TERCERO, TIPO_DOC_IDENT, NIF, DIAS_ENTREGA, '
      'PEDIDO_VALORADO, MODO_IVA, TIPO_NCF, RECC,'
      'GRUPO_CUENTAS, FECHA_ENTREGA_X_STOCK,'
      'SU_REFERENCIA, PAIS_C2, IMPORTE_MINIMO_PORTE,'
      'ID_CLIENTE, GIRO_CLIENTE'
      'FROM VER_CLIENTES_CUENTAS'
      'WHERE'
      'EMPRESA=:EMPRESA'
      'AND EJERCICIO=:EJERCICIO'
      'AND CANAL=:CANAL'
      'AND CLIENTE=:CLIENTE')
    Left = 264
    Top = 192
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
    object xClientePAIS_TERCERO: TStringField
      FieldName = 'PAIS_TERCERO'
      Origin = 'PAIS_TERCERO'
      FixedChar = True
      Size = 3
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
    object xClientePAIS_C2: TStringField
      FieldName = 'PAIS_C2'
      Origin = 'PAIS_C2'
      FixedChar = True
      Size = 2
    end
    object xClienteIMPORTE_MINIMO_PORTE: TFloatField
      FieldName = 'IMPORTE_MINIMO_PORTE'
      Origin = 'IMPORTE_MINIMO_PORTE'
    end
    object xClienteID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'ID_CLIENTE'
      OnChange = xClienteID_CLIENTEChange
    end
    object xClienteGIRO_CLIENTE: TStringField
      FieldName = 'GIRO_CLIENTE'
      Origin = 'GIRO_CLIENTE'
      Size = 150
    end
  end
  object xAvisos: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT (SELECT MENSAJE'
      '        FROM EMP_AVISOS'
      '        WHERE'
      '        TIPO_OBJETO = '#39'CLI'#39' AND'
      '        ID_OBJETO = :ID_CLIENTE AND'
      '        TIPO_DOCUMENTO = '#39'FAC'#39' AND'
      '        ACTIVO = 1),'
      '        (SELECT NOTAS'
      '         FROM EMP_CLIENTES'
      '         WHERE'
      '         ID_CLIENTE = :ID_CLIENTE)'
      'FROM RDB$DATABASE')
    Left = 352
    Top = 192
    ParamData = <
      item
        Name = 'ID_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object xAvisosMENSAJE: TMemoField
      FieldName = 'MENSAJE'
      Origin = 'MENSAJE'
      BlobType = ftMemo
    end
    object xAvisosNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
  end
  object DSxCliente: TDataSource
    DataSet = xCliente
    Left = 264
    Top = 248
  end
  object xDirecciones: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VER_DIRECCIONES'
      'WHERE TERCERO=:TERCERO AND DIRECCION=:DIRECCION')
    Left = 528
    Top = 73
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
  object QPortes: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from CON_CUENTAS_GES_PORTES'
      'where '
      'empresa=:empresa and'
      'ejercicio=:ejercicio and'
      'canal=:canal')
    Left = 264
    Top = 128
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
  object xTicketBAI: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'ID_S'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT ID_S, CODIGO_IDENTIFICATIVO'
      'FROM GES_CABECERAS_S_FAC_TBAI'
      'WHERE'
      'ID_S = :ID_S'
      '')
    Left = 698
    Top = 128
    ParamData = <
      item
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object xTicketBAIID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
      Required = True
    end
    object xTicketBAICODIGO_IDENTIFICATIVO: TStringField
      FieldName = 'CODIGO_IDENTIFICATIVO'
      Origin = 'CODIGO_IDENTIFICATIVO'
      Required = True
      Size = 60
    end
  end
  object spDuplicaFactura: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'G_DOC_S_DUPLICA'
    Left = 560
    Top = 344
    ParamData = <
      item
        Position = 1
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'SERIE'
        DataType = ftWideString
        ParamType = ptInput
        Size = 10
      end
      item
        Position = 5
        Name = 'TIPO'
        DataType = ftWideString
        ParamType = ptInput
        Size = 3
      end
      item
        Position = 6
        Name = 'RIG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 7
        Name = 'ENTRADA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 8
        Name = 'D_EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 9
        Name = 'FECHA'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Position = 10
        Name = 'NUEVA_REFERENCIA'
        DataType = ftWideString
        ParamType = ptInput
        Size = 40
      end
      item
        Position = 11
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 12
        Name = 'RELACIONA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 13
        Name = 'GENERA_DTE'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 14
        Name = 'NRIG'
        DataType = ftInteger
        ParamType = ptOutput
      end
      item
        Position = 15
        Name = 'ID_S_DESTINO'
        DataType = ftInteger
        ParamType = ptOutput
      end>
  end
  object spActualizaCondiciones: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'UT_ACTUALIZA_CONDICIONES_CLI'
    Left = 560
    Top = 408
    ParamData = <
      item
        Position = 1
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'CREAR_CONDICION_MODELO'
        DataType = ftSmallint
        ParamType = ptInput
      end>
  end
  object qActualizaAnticipo: TFDQuery
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'UPDATE GES_CABECERAS_S_FAC '
      '    SET IMPORTE_ANTICIPO = :IMPORTE_ANTICIPO '
      '    WHERE ID_S = :ID_S '
      '    AND IMPORTE_ANTICIPO <> :IMPORTE_ANTICIPO')
    Left = 1010
    Top = 336
    ParamData = <
      item
        Name = 'IMPORTE_ANTICIPO'
        ParamType = ptInput
      end
      item
        Name = 'ID_S'
        ParamType = ptInput
      end>
  end
  object spCierraFactura: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'G_FACTURA_CIERRA2'
    Left = 632
    Top = 320
    ParamData = <
      item
        Position = 1
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'SERIE'
        DataType = ftWideString
        ParamType = ptInput
        Size = 10
      end
      item
        Position = 5
        Name = 'RIG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 6
        Name = 'FECHA'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Position = 7
        Name = 'ENTRADA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 8
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object qActualizaSFVBolivia: TFDQuery
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'UPDATE GES_CABECERAS_S_FAC '
      '    SET SFV_AUTORIZACION = :SFV_AUTORIZACION, '
      '        SFV_CODIGO_CONTROL = :SFV_CODIGO_CONTROL, '
      '        SFV_NUM_DOSIFICACION = :SFV_NUM_DOSIFICACION, '
      
        '        SFV_CODIGO_RESPUESTA_RAPIDA = :SFV_CODIGO_RESPUESTA_RAPI' +
        'DA '
      '    WHERE ID_S = :ID_S')
    Left = 1008
    Top = 408
    ParamData = <
      item
        Name = 'SFV_AUTORIZACION'
        ParamType = ptInput
      end
      item
        Name = 'SFV_CODIGO_CONTROL'
        ParamType = ptInput
      end
      item
        Name = 'SFV_NUM_DOSIFICACION'
        ParamType = ptInput
      end
      item
        Name = 'SFV_CODIGO_RESPUESTA_RAPIDA'
        ParamType = ptInput
      end
      item
        Name = 'ID_S'
        ParamType = ptInput
      end>
  end
  object spAbreFactura: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'G_FACTURA_ABRE'
    Left = 634
    Top = 376
    ParamData = <
      item
        Position = 1
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object spRefrescaDetalle: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    Left = 552
    Top = 464
  end
  object spInsertaFactura: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'G_GENERA_DOC_VENTA_ESP'
    Left = 640
    Top = 440
    ParamData = <
      item
        Position = 1
        Name = 'ENTRADA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'EJERCICIO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'CANAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 5
        Name = 'SERIE'
        DataType = ftWideString
        ParamType = ptInput
        Size = 10
      end
      item
        Position = 6
        Name = 'TIPO'
        DataType = ftWideString
        ParamType = ptInput
        Size = 3
      end
      item
        Position = 7
        Name = 'RIG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 8
        Name = 'FECHA'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Position = 9
        Name = 'NIF'
        DataType = ftWideString
        ParamType = ptInput
        Size = 20
      end
      item
        Position = 10
        Name = 'BASE_IMPONIBLE'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Position = 11
        Name = 'TIPO_IVA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 12
        Name = 'RAZON_SOCIAL'
        DataType = ftWideString
        ParamType = ptInput
        Size = 60
      end
      item
        Position = 13
        Name = 'CODIGO_POSTAL'
        DataType = ftWideString
        ParamType = ptInput
        Size = 10
      end
      item
        Position = 14
        Name = 'DIRECCION'
        DataType = ftWideString
        ParamType = ptInput
        Size = 80
      end
      item
        Position = 15
        Name = 'TITULO_PROVINCIA'
        DataType = ftWideString
        ParamType = ptInput
        Size = 40
      end
      item
        Position = 16
        Name = 'SU_REFERENCIA'
        DataType = ftWideString
        ParamType = ptInput
        Size = 40
      end
      item
        Position = 17
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptOutput
      end>
  end
  object spInsertaFacturaIndumotor: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'G_GENERA_DOCUMENTO_INDUMOTOR'
    Left = 736
    Top = 344
    ParamData = <
      item
        Position = 1
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'SERIE'
        DataType = ftWideString
        ParamType = ptInput
        Size = 3
      end
      item
        Position = 3
        Name = 'CANAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'CLIENTE_PROVEEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 5
        Name = 'RUT'
        DataType = ftWideString
        ParamType = ptInput
        Size = 256
      end
      item
        Position = 6
        Name = 'TIPO'
        DataType = ftWideString
        ParamType = ptInput
        Size = 3
      end
      item
        Position = 7
        Name = 'TIPO_DOC_TRIBUTARIO'
        DataType = ftWideString
        ParamType = ptInput
        Size = 3
      end
      item
        Position = 8
        Name = 'TIPO_VENTA_TEXTO'
        DataType = ftWideString
        ParamType = ptInput
        Size = 256
      end
      item
        Position = 9
        Name = 'RAZON_SOCIAL'
        DataType = ftWideString
        ParamType = ptInput
        Size = 256
      end
      item
        Position = 10
        Name = 'FECHA_DOCUMENTO'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Position = 11
        Name = 'FECHA_CONTABLE'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Position = 12
        Name = 'FOLIO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 13
        Name = 'MONTO_NETO'
        DataType = ftFloat
        ParamType = ptInput
      end>
  end
  object spAnulaDocumento: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'G_ANULA_DOCUMENTO_S'
    Left = 736
    Top = 406
    ParamData = <
      item
        Position = 1
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'SERIE'
        DataType = ftWideString
        ParamType = ptInput
        Size = 10
      end
      item
        Position = 5
        Name = 'TIPO'
        DataType = ftWideString
        ParamType = ptInput
        Size = 3
      end
      item
        Position = 6
        Name = 'RIG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 7
        Name = 'ENTRADA'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object spDevuelveFactura: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'G_FAC_S_DEVUELVE'
    Left = 736
    Top = 464
    ParamData = <
      item
        Position = 1
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'SERIE'
        DataType = ftWideString
        ParamType = ptInput
        Size = 10
      end
      item
        Position = 5
        Name = 'TIPO'
        DataType = ftWideString
        ParamType = ptInput
        Size = 3
      end
      item
        Position = 6
        Name = 'RIG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 7
        Name = 'ENTRADA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 8
        Name = 'FECHA'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Position = 9
        Name = 'ID_S'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 10
        Name = 'ID_S_DEVOLUCION'
        DataType = ftInteger
        ParamType = ptOutput
      end>
  end
  object spTraspasaCentroCoste: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'TMP_TRASPASA_CENTRO_COSTE'
    Left = 832
    Top = 320
    ParamData = <
      item
        Position = 1
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'SERIE'
        DataType = ftWideString
        ParamType = ptInput
        Size = 10
      end
      item
        Position = 5
        Name = 'TIPO'
        DataType = ftWideString
        ParamType = ptInput
        Size = 3
      end
      item
        Position = 6
        Name = 'RIG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 7
        Name = 'LINEA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 8
        Name = 'MODO'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 9
        Name = 'ID_TMP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 10
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptOutput
      end>
  end
  object qActualizaUnidades: TFDQuery
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    SQL.Strings = (
      
        'UPDATE GES_DETALLES_S SET UNIDADES = 1 WHERE ID_DETALLES_S = :ID' +
        '_DETALLES_S')
    Left = 1008
    Top = 480
    ParamData = <
      item
        Name = 'ID_DETALLES_S'
        ParamType = ptInput
      end>
  end
  object spComisionAgente: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'G_COMISION_AGENTE'
    Left = 832
    Top = 376
    ParamData = <
      item
        Position = 1
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'EJERCICIO'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'AGENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 5
        Name = 'CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 6
        Name = 'ARTICULO'
        DataType = ftWideString
        ParamType = ptInput
        Size = 15
      end
      item
        Position = 7
        Name = 'P_COSTE'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Position = 8
        Name = 'P_VENTA'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Position = 9
        Name = 'P_COMISION'
        DataType = ftFloat
        ParamType = ptOutput
      end
      item
        Position = 10
        Name = 'MODO'
        DataType = ftSmallint
        ParamType = ptOutput
      end
      item
        Position = 11
        Name = 'COMISION_LINEAL'
        DataType = ftFloat
        ParamType = ptOutput
      end>
  end
  object spExtraeArticulos: TFDStoredProc
    Connection = DMMain.DB
    Transaction = TUpdate
    UpdateTransaction = TUpdate
    StoredProcName = 'A_ART_EXTRAE_ARTICULOS'
    Left = 832
    Top = 436
    ParamData = <
      item
        Position = 1
        Name = 'ID_DETALLES_S'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'ID_A'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'UNIDADES'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'PRIORIDAD'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
