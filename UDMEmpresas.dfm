object DMEmpresas: TDMEmpresas
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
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
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforePost = QCabeceraBeforePost
    AfterPost = QCabeceraAfterPost
    OnCalcFields = QCabeceraCalcFields
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_EMPRESAS')
    Left = 64
    Top = 11
    object QCabeceraEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 60
    end
    object QCabeceraTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      Required = True
    end
    object QCabeceraFECHA_ALTA: TSQLTimeStampField
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
      Required = True
    end
    object QCabeceraAPERTURA: TSQLTimeStampField
      FieldName = 'APERTURA'
      Origin = 'APERTURA'
      Required = True
    end
    object QCabeceraDURACION: TSmallintField
      FieldName = 'DURACION'
      Origin = 'DURACION'
      Required = True
    end
    object QCabeceraMONEDA: TStringField
      FieldName = 'MONEDA'
      Origin = 'MONEDA'
      Required = True
      Size = 3
    end
    object QCabeceraABIERTA: TSmallintField
      FieldName = 'ABIERTA'
      Origin = 'ABIERTA'
      Required = True
    end
    object QCabeceraMODO_IVA: TSmallintField
      FieldName = 'MODO_IVA'
      Origin = 'MODO_IVA'
      Required = True
    end
    object QCabeceraIMPRIME_CABECERA: TSmallintField
      FieldName = 'IMPRIME_CABECERA'
      Origin = 'IMPRIME_CABECERA'
      Required = True
    end
    object QCabeceraCLIENTE_AUT: TSmallintField
      FieldName = 'CLIENTE_AUT'
      Origin = 'CLIENTE_AUT'
      Required = True
    end
    object QCabeceraPMP_CERO: TSmallintField
      FieldName = 'PMP_CERO'
      Origin = 'PMP_CERO'
      Required = True
    end
    object QCabeceraFECHA_CONTABILIZACION_COMPRAS: TSmallintField
      FieldName = 'FECHA_CONTABILIZACION_COMPRAS'
      Origin = 'FECHA_CONTABILIZACION_COMPRAS'
      Required = True
    end
    object QCabeceraCIERRE_CONTABLE: TSmallintField
      FieldName = 'CIERRE_CONTABLE'
      Origin = 'CIERRE_CONTABLE'
      Required = True
    end
    object QCabeceraFECHA_VENTAS: TSmallintField
      FieldName = 'FECHA_VENTAS'
      Origin = 'FECHA_VENTAS'
      Required = True
    end
    object QCabeceraLISTAR_PEDIDOS: TSmallintField
      FieldName = 'LISTAR_PEDIDOS'
      Origin = 'LISTAR_PEDIDOS'
      Required = True
    end
    object QCabeceraSERIE_AUTOFAC: TStringField
      FieldName = 'SERIE_AUTOFAC'
      Origin = 'SERIE_AUTOFAC'
      Required = True
      Size = 10
    end
    object QCabeceraE_IMAGEN: TIntegerField
      FieldName = 'E_IMAGEN'
      Origin = 'E_IMAGEN'
      Required = True
    end
    object QCabeceraCIERRA_DOC_CERO: TSmallintField
      FieldName = 'CIERRA_DOC_CERO'
      Origin = 'CIERRA_DOC_CERO'
      Required = True
    end
    object QCabeceraREG_MERCANTIL: TMemoField
      FieldName = 'REG_MERCANTIL'
      Origin = 'REG_MERCANTIL'
      BlobType = ftMemo
    end
    object QCabeceraE_MAIL: TStringField
      FieldName = 'E_MAIL'
      Origin = 'E_MAIL'
      Required = True
      Size = 100
    end
    object QCabeceraSERIALIZADO_AUTO: TSmallintField
      FieldName = 'SERIALIZADO_AUTO'
      Origin = 'SERIALIZADO_AUTO'
      Required = True
    end
    object QCabeceraMOV_STOCK_ANULA_VENTAS: TSmallintField
      FieldName = 'MOV_STOCK_ANULA_VENTAS'
      Origin = 'MOV_STOCK_ANULA_VENTAS'
      Required = True
    end
    object QCabeceraMOV_STOCK_ANULA_COMPRAS: TSmallintField
      FieldName = 'MOV_STOCK_ANULA_COMPRAS'
      Origin = 'MOV_STOCK_ANULA_COMPRAS'
      Required = True
    end
    object QCabeceraNO_CONTABILIZAR_FECHA_KRI: TSmallintField
      FieldName = 'NO_CONTABILIZAR_FECHA_KRI'
      Origin = 'NO_CONTABILIZAR_FECHA_KRI'
      Required = True
    end
    object QCabeceraFECHA_NO_CONTABILIZACION_KRI: TSQLTimeStampField
      FieldName = 'FECHA_NO_CONTABILIZACION_KRI'
      Origin = 'FECHA_NO_CONTABILIZACION_KRI'
      Required = True
    end
    object QCabeceraPORTES_VENTAS: TSmallintField
      FieldName = 'PORTES_VENTAS'
      Origin = 'PORTES_VENTAS'
      Required = True
    end
    object QCabeceraPORTES_COMPRAS: TSmallintField
      FieldName = 'PORTES_COMPRAS'
      Origin = 'PORTES_COMPRAS'
      Required = True
    end
    object QCabeceraSEPARAR_APUNTES_REMESAS: TSmallintField
      FieldName = 'SEPARAR_APUNTES_REMESAS'
      Origin = 'SEPARAR_APUNTES_REMESAS'
      Required = True
    end
    object QCabeceraSEPARAR_PEDIDOS_RECEPCION: TSmallintField
      FieldName = 'SEPARAR_PEDIDOS_RECEPCION'
      Origin = 'SEPARAR_PEDIDOS_RECEPCION'
      Required = True
    end
    object QCabeceraCONTROL_STOCK_NEG: TSmallintField
      FieldName = 'CONTROL_STOCK_NEG'
      Origin = 'CONTROL_STOCK_NEG'
      Required = True
    end
    object QCabeceraCONTROL_ASIENTO_NEG: TSmallintField
      FieldName = 'CONTROL_ASIENTO_NEG'
      Origin = 'CONTROL_ASIENTO_NEG'
      Required = True
    end
    object QCabeceraIMPORTE_MAX_PEP: TFloatField
      FieldName = 'IMPORTE_MAX_PEP'
      Origin = 'IMPORTE_MAX_PEP'
      Required = True
    end
    object QCabeceraIMPORTE_LETRAS: TSmallintField
      FieldName = 'IMPORTE_LETRAS'
      Origin = 'IMPORTE_LETRAS'
      Required = True
    end
    object QCabeceraSEPARAR_DTO_CIAL: TSmallintField
      FieldName = 'SEPARAR_DTO_CIAL'
      Origin = 'SEPARAR_DTO_CIAL'
      Required = True
    end
    object QCabeceraRECC: TSmallintField
      FieldName = 'RECC'
      Origin = 'RECC'
      Required = True
    end
    object QCabeceraINVENTARIO_PERMANENTE: TSmallintField
      FieldName = 'INVENTARIO_PERMANENTE'
      Origin = 'INVENTARIO_PERMANENTE'
      Required = True
    end
    object QCabeceraNOTAS_PIE_EMAIL: TMemoField
      FieldName = 'NOTAS_PIE_EMAIL'
      Origin = 'NOTAS_PIE_EMAIL'
      BlobType = ftMemo
    end
    object QCabeceraTEXTO_LOPD: TMemoField
      FieldName = 'TEXTO_LOPD'
      Origin = 'TEXTO_LOPD'
      BlobType = ftMemo
    end
    object QCabeceraTEXTO_LOPD_PIE_DOCUMENTO: TMemoField
      FieldName = 'TEXTO_LOPD_PIE_DOCUMENTO'
      Origin = 'TEXTO_LOPD_PIE_DOCUMENTO'
      BlobType = ftMemo
    end
    object QCabeceraTAMANYO_EMPRESA: TStringField
      FieldName = 'TAMANYO_EMPRESA'
      Origin = 'TAMANYO_EMPRESA'
      Required = True
      Size = 60
    end
    object QCabeceraAGENCIA_TRIBUTARIA: TStringField
      FieldName = 'AGENCIA_TRIBUTARIA'
      Origin = 'AGENCIA_TRIBUTARIA'
      Required = True
      Size = 60
    end
    object QCabeceraGS1_COMPANY_PREFIX: TStringField
      FieldName = 'GS1_COMPANY_PREFIX'
      Origin = 'GS1_COMPANY_PREFIX'
      Required = True
    end
    object QCabeceraTEXTO_EMAIL_DOCUMENTO: TMemoField
      FieldName = 'TEXTO_EMAIL_DOCUMENTO'
      Origin = 'TEXTO_EMAIL_DOCUMENTO'
      BlobType = ftMemo
    end
    object QCabeceraPROVEEDOR_AUT: TSmallintField
      FieldName = 'PROVEEDOR_AUT'
      Origin = 'PROVEEDOR_AUT'
      Required = True
    end
    object QCabeceraACREEDOR_AUT: TSmallintField
      FieldName = 'ACREEDOR_AUT'
      Origin = 'ACREEDOR_AUT'
      Required = True
    end
    object QCabeceraF_IMAGEN: TIntegerField
      FieldName = 'F_IMAGEN'
      Origin = 'F_IMAGEN'
      Required = True
    end
    object QCabeceraTituloTercero: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloTercero'
      Calculated = True
    end
    object QCabeceraTituloModoIVA: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloModoIVA'
      Calculated = True
    end
    object QCabeceraTituloMoneda: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloMoneda'
      Calculated = True
    end
    object QCabeceraTituloSerie: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloSerie'
      Calculated = True
    end
  end
  object SyS_Imagenes: TFDQuery
    IndexFieldNames = 'CODIGO'
    MasterSource = DSQCabecera
    MasterFields = 'E_IMAGEN'
    DetailFields = 'CODIGO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_IMAGENES')
    Left = 65
    Top = 215
  end
  object QModoIVA: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT MODO, TITULO FROM SYS_MODO_IVA'
      'ORDER BY MODO')
    Left = 64
    Top = 88
  end
  object QMonedas: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT MONEDA,TITULO FROM SYS_MONEDAS'
      '')
    Left = 64
    Top = 280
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
  object QTerceros: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_TERCEROS'
      'ORDER BY TERCERO')
    Left = 64
    Top = 152
    object QTercerosTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QTercerosNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Required = True
      Size = 60
    end
    object QTercerosNOMBRE_R_SOCIAL: TStringField
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Required = True
      Size = 60
    end
    object QTercerosTIPO_RAZON: TStringField
      FieldName = 'TIPO_RAZON'
      Origin = 'TIPO_RAZON'
      Required = True
      Size = 4
    end
    object QTercerosNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
      Required = True
    end
    object QTercerosFECHA_ALTA: TSQLTimeStampField
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
      Required = True
    end
    object QTercerosNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QTercerosTELEFONO01: TStringField
      FieldName = 'TELEFONO01'
      Origin = 'TELEFONO01'
      Required = True
    end
    object QTercerosTELEFONO02: TStringField
      FieldName = 'TELEFONO02'
      Origin = 'TELEFONO02'
      Required = True
    end
    object QTercerosTELEFAX: TStringField
      FieldName = 'TELEFAX'
      Origin = 'TELEFAX'
      Required = True
    end
    object QTercerosEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Required = True
      Size = 100
    end
    object QTercerosWEB: TStringField
      FieldName = 'WEB'
      Origin = 'WEB'
      Required = True
      Size = 60
    end
    object QTercerosCLIENTE_POTENCIAL: TSmallintField
      FieldName = 'CLIENTE_POTENCIAL'
      Origin = 'CLIENTE_POTENCIAL'
      Required = True
    end
    object QTercerosIMAGEN: TIntegerField
      FieldName = 'IMAGEN'
      Origin = 'IMAGEN'
      Required = True
    end
    object QTercerosCODIGO_EDI: TStringField
      FieldName = 'CODIGO_EDI'
      Origin = 'CODIGO_EDI'
      Required = True
      Size = 25
    end
    object QTercerosREGISTRO_MERCANTIL: TStringField
      FieldName = 'REGISTRO_MERCANTIL'
      Origin = 'REGISTRO_MERCANTIL'
      Required = True
      Size = 100
    end
    object QTercerosCOD_CREDITO_Y_CAUCION: TIntegerField
      FieldName = 'COD_CREDITO_Y_CAUCION'
      Origin = 'COD_CREDITO_Y_CAUCION'
      Required = True
    end
    object QTercerosULT_MODIFICACION: TSQLTimeStampField
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
      Required = True
    end
    object QTercerosID_REGISTRO: TIntegerField
      FieldName = 'ID_REGISTRO'
      Origin = 'ID_REGISTRO'
      Required = True
    end
    object QTercerosFEC_PROP_CREDITO_Y_CAUCION: TSQLTimeStampField
      FieldName = 'FEC_PROP_CREDITO_Y_CAUCION'
      Origin = 'FEC_PROP_CREDITO_Y_CAUCION'
    end
    object QTercerosFECHA_NACIMIENTO: TSQLTimeStampField
      FieldName = 'FECHA_NACIMIENTO'
      Origin = 'FECHA_NACIMIENTO'
    end
    object QTercerosCARNET_APLICADOR: TStringField
      FieldName = 'CARNET_APLICADOR'
      Origin = 'CARNET_APLICADOR'
      Required = True
    end
    object QTercerosFECHA_VALIDEZ_CARNET_APLICADOR: TSQLTimeStampField
      FieldName = 'FECHA_VALIDEZ_CARNET_APLICADOR'
      Origin = 'FECHA_VALIDEZ_CARNET_APLICADOR'
    end
    object QTercerosPAIS_TERCERO: TStringField
      FieldName = 'PAIS_TERCERO'
      Origin = 'PAIS_TERCERO'
      Required = True
      FixedChar = True
      Size = 3
    end
    object QTercerosTIPO_DOC_IDENT: TStringField
      FieldName = 'TIPO_DOC_IDENT'
      Origin = 'TIPO_DOC_IDENT'
      Required = True
      Size = 3
    end
    object QTercerosCOMO_NOS_CONOCIERON: TIntegerField
      FieldName = 'COMO_NOS_CONOCIERON'
      Origin = 'COMO_NOS_CONOCIERON'
      Required = True
    end
  end
  object SPJustificaDomicilio: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      ' SELECT * FROM UT_JUSTIFICA_DOMICILIO(:TERCERO)')
    Left = 240
    Top = 176
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object SPJustificaDomicilioNUM: TIntegerField
      FieldName = 'NUM'
      Origin = 'NUM'
    end
    object SPJustificaDomicilioNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 60
    end
    object SPJustificaDomicilioDIRECCION: TStringField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
      Size = 172
    end
    object SPJustificaDomicilioCODPOB: TStringField
      FieldName = 'CODPOB'
      Origin = 'CODPOB'
      Size = 50
    end
    object SPJustificaDomicilioPROVINCIA: TStringField
      FieldName = 'PROVINCIA'
      Origin = 'PROVINCIA'
      Size = 40
    end
    object SPJustificaDomicilioCOLONIA: TStringField
      FieldName = 'COLONIA'
      Origin = 'COLONIA'
      Size = 40
    end
    object SPJustificaDomicilioPAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      Size = 60
    end
    object SPJustificaDomicilioDIR_NOMBRE_2: TStringField
      FieldName = 'DIR_NOMBRE_2'
      Origin = 'DIR_NOMBRE_2'
      Size = 40
    end
    object SPJustificaDomicilioDIR_NOMBRE_3: TStringField
      FieldName = 'DIR_NOMBRE_3'
      Origin = 'DIR_NOMBRE_3'
      Size = 40
    end
    object SPJustificaDomicilioDIR_TELEFONO01: TStringField
      FieldName = 'DIR_TELEFONO01'
      Origin = 'DIR_TELEFONO01'
    end
    object SPJustificaDomicilioDIR_TELEFONO02: TStringField
      FieldName = 'DIR_TELEFONO02'
      Origin = 'DIR_TELEFONO02'
    end
    object SPJustificaDomicilioDIR_TELEFAX: TStringField
      FieldName = 'DIR_TELEFAX'
      Origin = 'DIR_TELEFAX'
    end
    object SPJustificaDomicilioEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 100
    end
    object SPJustificaDomicilioNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object SPJustificaDomicilioDIR_DEFECTO: TSmallintField
      FieldName = 'DIR_DEFECTO'
      Origin = 'DIR_DEFECTO'
    end
    object SPJustificaDomicilioDIR_CLASE: TSmallintField
      FieldName = 'DIR_CLASE'
      Origin = 'DIR_CLASE'
    end
    object SPJustificaDomicilioNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object SPJustificaDomicilioHORARIO: TStringField
      FieldName = 'HORARIO'
      Origin = 'HORARIO'
      Size = 256
    end
    object SPJustificaDomicilioMEDIOS: TStringField
      FieldName = 'MEDIOS'
      Origin = 'MEDIOS'
      Size = 256
    end
    object SPJustificaDomicilioCODIGO_POSTAL: TStringField
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
    end
    object SPJustificaDomicilioLOCALIDAD: TStringField
      FieldName = 'LOCALIDAD'
      Origin = 'LOCALIDAD'
      Size = 40
    end
    object SPJustificaDomicilioPOBLACION: TStringField
      FieldName = 'POBLACION'
      Origin = 'POBLACION'
      Size = 40
    end
    object SPJustificaDomicilioTITULO_COD_POSTAL: TStringField
      FieldName = 'TITULO_COD_POSTAL'
      Origin = 'TITULO_COD_POSTAL'
      Size = 40
    end
    object SPJustificaDomicilioREGION: TStringField
      FieldName = 'REGION'
      Origin = 'REGION'
      Size = 40
    end
  end
  object SPChangeMoneda: TFDQuery
    SQL.Strings = (
      
        ' EXECUTE PROCEDURE e_ajusta_empresa_moneda (:EMPRESA,:ORIGEN,:DE' +
        'STINO,:FECHA,:ENTRADA)'
      '')
    Left = 240
    Top = 256
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORIGEN'
        DataType = ftString
        ParamType = ptInput
        Size = 3
      end
      item
        Name = 'DESTINO'
        DataType = ftString
        ParamType = ptInput
        Size = 3
      end
      item
        Name = 'FECHA'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Name = 'ENTRADA'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 152
    Top = 16
  end
  object QSeries: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM VER_CANALES_SERIES'
      
        'WHERE EMPRESA=:EMPRESA   AND EJERCICIO=:EJERCICIO and CANAL=:CAN' +
        'AL'
      '')
    Left = 64
    Top = 344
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
  end
end
