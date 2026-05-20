object DMTerceros: TDMTerceros
  OnCreate = DataModuleCreate
  Height = 507
  Width = 638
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
  object QTarifa: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    SQL.Strings = (
      'SELECT TARIFA, TITULO FROM ART_TARIFAS_C'
      'WHERE'
      'EMPRESA=1 AND'
      'ACTIVA=1'
      'ORDER BY TARIFA')
    Left = 112
    Top = 197
  end
  object QPaises: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from VER_PAISES')
    Left = 56
    Top = 208
  end
  object DSQPaisesMostrar: TDataSource
    DataSet = QPaisesMostrar
    Left = 208
    Top = 272
  end
  object QPaisesMostrar: TFDQuery
    IndexFieldNames = 'PAIS'
    MasterSource = DSQCabecera
    MasterFields = 'PAIS_TERCERO'
    DetailFields = 'PAIS'
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from VER_PAISES')
    Left = 208
    Top = 208
  end
  object DSQCabecera: TDataSource
    DataSet = QCabecera
    Left = 64
    Top = 88
  end
  object DSQPaises: TDataSource
    DataSet = QPaises
    Left = 56
    Top = 280
  end
  object DSQDirecciones: TDataSource
    DataSet = QDirecciones
    Left = 384
    Top = 272
  end
  object DSQClaseDireccion: TDataSource
    DataSet = QClaseDireccion
    Left = 533
    Top = 342
  end
  object QClaseDireccion: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_CLASE_DIRECCION')
    Left = 536
    Top = 288
    object QClaseDireccionCLASE: TSmallintField
      FieldName = 'CLASE'
      Origin = 'CLASE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QClaseDireccionTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 40
    end
  end
  object QDirecciones: TFDQuery
    AfterOpen = QDireccionesAfterOpen
    BeforePost = QDireccionesBeforePost
    AfterPost = QDireccionesAfterPost
    OnCalcFields = QDireccionesCalcFields
    OnNewRecord = QDireccionesNewRecord
    IndexFieldNames = 'TERCERO'
    MasterSource = DSQCabecera
    MasterFields = 'TERCERO'
    DetailFields = 'TERCERO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUDirecciones
    SQL.Strings = (
      
        'SELECT DI.*, PO.TITULO AS TITULO_POBLACION, PR.TITULO AS TITULO_' +
        'PROVINCIA, PA.TITULO AS TITULO_PAIS,'
      
        '       CP.TITULO AS TITULO_COD_POSTAL, LO.TITULO AS TIT_LOCALIDA' +
        'D, PRL.TITULO AS TIT_PROVINCIA_LOC'
      'FROM SYS_TERCEROS_DIRECCIONES DI'
      'JOIN SYS_PAISES PA ON (PA.PAIS = DI.PAIS_DIRECCION)'
      'JOIN SYS_LOCALIDADES LO ON(DI.DIR_LOCALIDAD = LO.LOCALIDAD)'
      
        'JOIN SYS_PROVINCIAS PRL ON(LO.PAIS = PRL.PAIS AND LO.PROVINCIA =' +
        ' PRL.PROVINCIA)'
      
        'LEFT JOIN SYS_PROVINCIAS PR ON (PR.PAIS = DI.PAIS_DIRECCION AND ' +
        'PR.PROVINCIA = DI.PROVINCIA)'
      
        'LEFT JOIN SYS_POBLACION PO ON (PO.PAIS = DI.PAIS_DIRECCION AND P' +
        'O.POBLACION = DI.POBLACION)'
      
        'LEFT JOIN SYS_CODIGOS_POSTALES CP ON (CP.PAIS = DI.PAIS_DIRECCIO' +
        'N AND CP.CODIGO_POSTAL = DI.CODIGO_POSTAL)'
      'WHERE'
      'DI.TERCERO = :TERCERO'
      'ORDER BY DI.DIR_DEFECTO DESC, DI.DIRECCION'
      '')
    Left = 384
    Top = 208
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object QDireccionesTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDireccionesDIRECCION: TSmallintField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDireccionesDIR_TIPO: TStringField
      FieldName = 'DIR_TIPO'
      Origin = 'DIR_TIPO'
      Required = True
      FixedChar = True
      Size = 3
    end
    object QDireccionesDIR_NOMBRE: TStringField
      FieldName = 'DIR_NOMBRE'
      Origin = 'DIR_NOMBRE'
      Required = True
      Size = 40
    end
    object QDireccionesDIR_NOMBRE_2: TStringField
      FieldName = 'DIR_NOMBRE_2'
      Origin = 'DIR_NOMBRE_2'
      Required = True
      Size = 40
    end
    object QDireccionesDIR_NUMERO: TStringField
      FieldName = 'DIR_NUMERO'
      Origin = 'DIR_NUMERO'
      Required = True
      Size = 15
    end
    object QDireccionesDIR_BLOQUE_ESCALERA: TStringField
      FieldName = 'DIR_BLOQUE_ESCALERA'
      Origin = 'DIR_BLOQUE_ESCALERA'
      Required = True
      Size = 4
    end
    object QDireccionesDIR_PISO: TStringField
      FieldName = 'DIR_PISO'
      Origin = 'DIR_PISO'
      Required = True
      Size = 2
    end
    object QDireccionesDIR_PUERTA: TStringField
      FieldName = 'DIR_PUERTA'
      Origin = 'DIR_PUERTA'
      Required = True
      Size = 6
    end
    object QDireccionesDIR_LOCALIDAD: TStringField
      FieldName = 'DIR_LOCALIDAD'
      Origin = 'DIR_LOCALIDAD'
      Required = True
      FixedChar = True
      Size = 8
    end
    object QDireccionesDIR_CLASE: TSmallintField
      FieldName = 'DIR_CLASE'
      Origin = 'DIR_CLASE'
      Required = True
    end
    object QDireccionesDIR_TELEFONO01: TStringField
      FieldName = 'DIR_TELEFONO01'
      Origin = 'DIR_TELEFONO01'
      Required = True
    end
    object QDireccionesDIR_TELEFONO02: TStringField
      FieldName = 'DIR_TELEFONO02'
      Origin = 'DIR_TELEFONO02'
      Required = True
    end
    object QDireccionesDIR_TELEFAX: TStringField
      FieldName = 'DIR_TELEFAX'
      Origin = 'DIR_TELEFAX'
      Required = True
    end
    object QDireccionesCODIGO_EDI: TStringField
      FieldName = 'CODIGO_EDI'
      Origin = 'CODIGO_EDI'
      Required = True
      Size = 25
    end
    object QDireccionesDIR_DEFECTO: TSmallintField
      FieldName = 'DIR_DEFECTO'
      Origin = 'DIR_DEFECTO'
      Required = True
    end
    object QDireccionesID_LOCAL: TIntegerField
      FieldName = 'ID_LOCAL'
      Origin = 'ID_LOCAL'
      Required = True
    end
    object QDireccionesULT_MODIFICACION: TSQLTimeStampField
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
      Required = True
    end
    object QDireccionesDIR_TRANSPORTISTA: TIntegerField
      FieldName = 'DIR_TRANSPORTISTA'
      Origin = 'DIR_TRANSPORTISTA'
      Required = True
    end
    object QDireccionesCOLONIA: TStringField
      FieldName = 'COLONIA'
      Origin = 'COLONIA'
      Required = True
      Size = 40
    end
    object QDireccionesDIR_NOMBRE_3: TStringField
      FieldName = 'DIR_NOMBRE_3'
      Origin = 'DIR_NOMBRE_3'
      Required = True
      Size = 40
    end
    object QDireccionesACTIVO: TSmallintField
      FieldName = 'ACTIVO'
      Origin = 'ACTIVO'
    end
    object QDireccionesID_FORCEMANAGER: TIntegerField
      FieldName = 'ID_FORCEMANAGER'
      Origin = 'ID_FORCEMANAGER'
      Required = True
    end
    object QDireccionesDIR_COMPLETA: TStringField
      FieldName = 'DIR_COMPLETA'
      Origin = 'DIR_COMPLETA'
      Size = 69
    end
    object QDireccionesDIR_COMPLETA_N: TStringField
      FieldName = 'DIR_COMPLETA_N'
      Origin = 'DIR_COMPLETA_N'
      Size = 76
    end
    object QDireccionesNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QDireccionesBANCO: TSmallintField
      FieldName = 'BANCO'
      Origin = 'BANCO'
      Required = True
    end
    object QDireccionesPOBLACION: TStringField
      FieldName = 'POBLACION'
      Origin = 'POBLACION'
      Required = True
      Size = 15
    end
    object QDireccionesREGION: TStringField
      FieldName = 'REGION'
      Origin = 'REGION'
      Required = True
      Size = 15
    end
    object QDireccionesCODIGO_POSTAL: TStringField
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Required = True
      Size = 10
    end
    object QDireccionesID_CODIGO_POSTAL: TIntegerField
      FieldName = 'ID_CODIGO_POSTAL'
      Origin = 'ID_CODIGO_POSTAL'
      Required = True
    end
    object QDireccionesLATITUD: TFloatField
      FieldName = 'LATITUD'
      Origin = 'LATITUD'
      Required = True
    end
    object QDireccionesLONGITUD: TFloatField
      FieldName = 'LONGITUD'
      Origin = 'LONGITUD'
      Required = True
    end
    object QDireccionesPAIS_DIRECCION: TStringField
      FieldName = 'PAIS_DIRECCION'
      Origin = 'PAIS_DIRECCION'
      Required = True
      FixedChar = True
      Size = 3
    end
    object QDireccionesDIRECCION_LITERAL: TMemoField
      FieldName = 'DIRECCION_LITERAL'
      Origin = 'DIRECCION_LITERAL'
      BlobType = ftMemo
    end
    object QDireccionesPROVINCIA: TStringField
      FieldName = 'PROVINCIA'
      Origin = 'PROVINCIA'
      Required = True
      FixedChar = True
      Size = 2
    end
    object QDireccionesHORARIO: TStringField
      FieldName = 'HORARIO'
      Origin = 'HORARIO'
      Required = True
      Size = 256
    end
    object QDireccionesMEDIOS: TStringField
      FieldName = 'MEDIOS'
      Origin = 'MEDIOS'
      Required = True
      Size = 256
    end
    object QDireccionesDIR_CORREO: TStringField
      FieldName = 'DIR_CORREO'
      Origin = 'DIR_CORREO'
      Required = True
      Size = 256
    end
    object QDireccionesDIR_CONTACTO: TStringField
      FieldName = 'DIR_CONTACTO'
      Origin = 'DIR_CONTACTO'
      Required = True
      Size = 256
    end
    object QDireccionesTITULO_POBLACION: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TITULO_POBLACION'
      Origin = 'TITULO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object QDireccionesTITULO_PROVINCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TITULO_PROVINCIA'
      Origin = 'TITULO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object QDireccionesTITULO_PAIS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TITULO_PAIS'
      Origin = 'TITULO'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object QDireccionesTITULO_COD_POSTAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TITULO_COD_POSTAL'
      Origin = 'TITULO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object QDireccionesTIT_LOCALIDAD: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TIT_LOCALIDAD'
      Origin = 'TITULO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object QDireccionesTIT_PROVINCIA_LOC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TIT_PROVINCIA_LOC'
      Origin = 'TITULO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object QDireccionesTituloCLase: TStringField
      DisplayWidth = 60
      FieldKind = fkCalculated
      FieldName = 'TituloCLase'
      Size = 60
      Calculated = True
    end
  end
  object DSQContactos: TDataSource
    DataSet = QContactos
    Left = 200
    Top = 392
  end
  object QContactos: TFDQuery
    BeforePost = QContactosBeforePost
    OnNewRecord = QContactosNewRecord
    IndexFieldNames = 'TERCERO'
    ConstraintsEnabled = True
    MasterSource = DSQCabecera
    MasterFields = 'TERCERO'
    DetailFields = 'TERCERO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUContactos
    SQL.Strings = (
      'select * from SYS_TERCEROS_CONTACTOS')
    Left = 198
    Top = 335
    object QContactosTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QContactosCONTACTO: TSmallintField
      FieldName = 'CONTACTO'
      Origin = 'CONTACTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QContactosNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Required = True
      Size = 40
    end
    object QContactosAPELLIDOS: TStringField
      FieldName = 'APELLIDOS'
      Origin = 'APELLIDOS'
      Required = True
      Size = 40
    end
    object QContactosMOVIL: TStringField
      FieldName = 'MOVIL'
      Origin = 'MOVIL'
      Required = True
    end
    object QContactosTELEFONO: TStringField
      FieldName = 'TELEFONO'
      Origin = 'TELEFONO'
      Required = True
    end
    object QContactosFAX: TStringField
      FieldName = 'FAX'
      Origin = 'FAX'
      Required = True
    end
    object QContactosEXTENSION: TStringField
      FieldName = 'EXTENSION'
      Origin = 'EXTENSION'
      Required = True
      Size = 5
    end
    object QContactosCORREO: TStringField
      FieldName = 'CORREO'
      Origin = 'CORREO'
      Required = True
      Size = 100
    end
    object QContactosNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QContactosAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
      Required = True
    end
    object QContactosZONA: TStringField
      FieldName = 'ZONA'
      Origin = 'ZONA'
      Required = True
      Size = 3
    end
    object QContactosDIRECCION: TSmallintField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
      Required = True
    end
    object QContactosPADRE: TSmallintField
      FieldName = 'PADRE'
      Origin = 'PADRE'
      Required = True
    end
    object QContactosDEPARTAMENTO: TStringField
      FieldName = 'DEPARTAMENTO'
      Origin = 'DEPARTAMENTO'
      Size = 5
    end
    object QContactosULT_MODIFICACION: TSQLTimeStampField
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
      Required = True
    end
    object QContactosID_FORCEMANAGER: TIntegerField
      FieldName = 'ID_FORCEMANAGER'
      Origin = 'ID_FORCEMANAGER'
      Required = True
    end
    object QContactosEMAIL_OFC: TSmallintField
      FieldName = 'EMAIL_OFC'
      Origin = 'EMAIL_OFC'
      Required = True
    end
    object QContactosEMAIL_PEC: TSmallintField
      FieldName = 'EMAIL_PEC'
      Origin = 'EMAIL_PEC'
      Required = True
    end
    object QContactosEMAIL_ALB: TSmallintField
      FieldName = 'EMAIL_ALB'
      Origin = 'EMAIL_ALB'
      Required = True
    end
    object QContactosEMAIL_FAC: TSmallintField
      FieldName = 'EMAIL_FAC'
      Origin = 'EMAIL_FAC'
      Required = True
    end
    object QContactosEMAIL_OFP: TSmallintField
      FieldName = 'EMAIL_OFP'
      Origin = 'EMAIL_OFP'
      Required = True
    end
    object QContactosEMAIL_OCP: TSmallintField
      FieldName = 'EMAIL_OCP'
      Origin = 'EMAIL_OCP'
      Required = True
    end
    object QContactosEMAIL_PEP: TSmallintField
      FieldName = 'EMAIL_PEP'
      Origin = 'EMAIL_PEP'
      Required = True
    end
    object QContactosEMAIL_ALP: TSmallintField
      FieldName = 'EMAIL_ALP'
      Origin = 'EMAIL_ALP'
      Required = True
    end
    object QContactosEMAIL_FAP: TSmallintField
      FieldName = 'EMAIL_FAP'
      Origin = 'EMAIL_FAP'
      Required = True
    end
    object QContactosEMAIL_FCR: TSmallintField
      FieldName = 'EMAIL_FCR'
      Origin = 'EMAIL_FCR'
      Required = True
    end
    object QContactosENTRADA: TIntegerField
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
      Required = True
    end
    object QContactosID_USUARIO_WEB: TIntegerField
      FieldName = 'ID_USUARIO_WEB'
      Origin = 'ID_USUARIO_WEB'
      Required = True
    end
  end
  object DSSyS_Imagenes: TDataSource
    DataSet = SyS_Imagenes
    Left = 56
    Top = 400
  end
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforePost = QCabeceraBeforePost
    BeforeDelete = QCabeceraBeforeDelete
    AfterScroll = QCabeceraAfterScroll
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_TERCEROS_EDICION')
    Left = 64
    Top = 27
    object QCabeceraTERCERO: TIntegerField
      DisplayLabel = 'Tercero'
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object QCabeceraNOMBRE_COMERCIAL: TStringField
      DisplayLabel = 'Nombre Comercial'
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QCabeceraNOMBRE_R_SOCIAL: TStringField
      DisplayLabel = 'Nombre R. Social'
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
    end
    object QCabeceraTIPO_RAZON: TStringField
      DisplayLabel = 'Tipo Raz'#243'n'
      FieldName = 'TIPO_RAZON'
      Origin = 'TIPO_RAZON'
      Size = 4
    end
    object QCabeceraNIF: TStringField
      DisplayLabel = 'N.I.F.'
      FieldName = 'NIF'
      Origin = 'NIF'
    end
    object QCabeceraDIR_CLASE: TSmallintField
      DisplayLabel = 'Clase Dir.'
      FieldName = 'DIR_CLASE'
      Origin = 'DIR_CLASE'
    end
    object QCabeceraDIR_TIPO: TStringField
      DisplayLabel = 'Tipo Dir.'
      FieldName = 'DIR_TIPO'
      Origin = 'DIR_TIPO'
      FixedChar = True
      Size = 3
    end
    object QCabeceraDIR_NOMBRE: TStringField
      DisplayLabel = 'Direcci'#243'n'
      FieldName = 'DIR_NOMBRE'
      Origin = 'DIR_NOMBRE'
      Size = 40
    end
    object QCabeceraDIR_NOMBRE_2: TStringField
      DisplayLabel = 'Direcci'#243'n 2'
      FieldName = 'DIR_NOMBRE_2'
      Origin = 'DIR_NOMBRE_2'
      Size = 40
    end
    object QCabeceraDIR_NOMBRE_3: TStringField
      DisplayLabel = 'Direccion literal'
      FieldName = 'DIR_NOMBRE_3'
      Origin = 'DIR_NOMBRE_3'
      Size = 40
    end
    object QCabeceraDIR_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'DIR_NUMERO'
      Origin = 'DIR_NUMERO'
      Size = 15
    end
    object QCabeceraDIR_BLOQUE_ESCALERA: TStringField
      DisplayLabel = 'Bloq./Esc.'
      FieldName = 'DIR_BLOQUE_ESCALERA'
      Origin = 'DIR_BLOQUE_ESCALERA'
      Size = 4
    end
    object QCabeceraDIR_PISO: TStringField
      DisplayLabel = 'Piso'
      FieldName = 'DIR_PISO'
      Origin = 'DIR_PISO'
      Size = 2
    end
    object QCabeceraDIR_PUERTA: TStringField
      DisplayLabel = 'Puerta'
      FieldName = 'DIR_PUERTA'
      Origin = 'DIR_PUERTA'
      Size = 6
    end
    object QCabeceraDIR_LOCALIDAD: TStringField
      DisplayLabel = 'Localidad'
      FieldName = 'DIR_LOCALIDAD'
      Origin = 'DIR_LOCALIDAD'
      FixedChar = True
      Size = 8
    end
    object QCabeceraCOLONIA: TStringField
      DisplayLabel = 'Colonia'
      FieldName = 'COLONIA'
      Origin = 'COLONIA'
      Size = 40
    end
    object QCabeceraDIR_DEFECTO: TSmallintField
      DisplayLabel = 'Dir. Defecto'
      FieldName = 'DIR_DEFECTO'
      Origin = 'DIR_DEFECTO'
    end
    object QCabeceraFECHA_ALTA: TSQLTimeStampField
      DisplayLabel = 'Fec. Alta'
      FieldName = 'FECHA_ALTA'
      Origin = 'FECHA_ALTA'
    end
    object QCabeceraNOTAS: TMemoField
      DisplayLabel = 'Notas'
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
    end
    object QCabeceraTELEFONO01: TStringField
      DisplayLabel = 'Tel'#233'fono 1'
      FieldName = 'TELEFONO01'
      Origin = 'TELEFONO01'
    end
    object QCabeceraTELEFONO02: TStringField
      DisplayLabel = 'Tel'#233'fono 2'
      FieldName = 'TELEFONO02'
      Origin = 'TELEFONO02'
    end
    object QCabeceraTELEFAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'TELEFAX'
      Origin = 'TELEFAX'
    end
    object QCabeceraEMAIL: TStringField
      DisplayLabel = 'e-mail'
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 100
    end
    object QCabeceraWEB: TStringField
      DisplayLabel = 'web'
      FieldName = 'WEB'
      Origin = 'WEB'
      Size = 60
    end
    object QCabeceraIMAGEN: TIntegerField
      DisplayLabel = 'Imagen'
      FieldName = 'IMAGEN'
      Origin = 'IMAGEN'
    end
    object QCabeceraCLIENTE_POTENCIAL: TSmallintField
      DisplayLabel = 'Cli. Pot.'
      FieldName = 'CLIENTE_POTENCIAL'
      Origin = 'CLIENTE_POTENCIAL'
    end
    object QCabeceraCODIGO_EDI: TStringField
      DisplayLabel = 'Cod. EDI'
      FieldName = 'CODIGO_EDI'
      Origin = 'CODIGO_EDI'
      Size = 25
    end
    object QCabeceraREGISTRO_MERCANTIL: TStringField
      DisplayLabel = 'Registro Mercantil'
      FieldName = 'REGISTRO_MERCANTIL'
      Origin = 'REGISTRO_MERCANTIL'
      Size = 100
    end
    object QCabeceraTIT_LOCALIDAD: TStringField
      DisplayLabel = 'Localidad'
      FieldName = 'TIT_LOCALIDAD'
      Origin = 'TIT_LOCALIDAD'
      Size = 40
    end
    object QCabeceraCODIGO_POSTAL: TStringField
      DisplayLabel = 'Cod. Postal'
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
    end
    object QCabeceraID_LOCAL: TIntegerField
      DisplayLabel = 'ID Local'
      FieldName = 'ID_LOCAL'
      Origin = 'ID_LOCAL'
    end
    object QCabeceraFECHA_NACIMIENTO: TSQLTimeStampField
      DisplayLabel = 'Fec. Nacimiento'
      FieldName = 'FECHA_NACIMIENTO'
      Origin = 'FECHA_NACIMIENTO'
    end
    object QCabeceraCARNET_APLICADOR: TStringField
      DisplayLabel = 'Carnet Aplicador'
      FieldName = 'CARNET_APLICADOR'
      Origin = 'CARNET_APLICADOR'
    end
    object QCabeceraFECHA_VALIDEZ_CARNET_APLICADOR: TSQLTimeStampField
      DisplayLabel = 'Fec. Val. Carnet'
      FieldName = 'FECHA_VALIDEZ_CARNET_APLICADOR'
      Origin = 'FECHA_VALIDEZ_CARNET_APLICADOR'
    end
    object QCabeceraLATITUD: TFloatField
      DisplayLabel = 'Latitud'
      FieldName = 'LATITUD'
      Origin = 'LATITUD'
    end
    object QCabeceraLONGITUD: TFloatField
      DisplayLabel = 'Longitud'
      FieldName = 'LONGITUD'
      Origin = 'LONGITUD'
    end
    object QCabeceraPAIS_TERCERO: TStringField
      DisplayLabel = 'Pais Dir.'
      FieldName = 'PAIS_TERCERO'
      Origin = 'PAIS_TERCERO'
      FixedChar = True
      Size = 3
    end
    object QCabeceraTIPO_DOC_IDENT: TStringField
      DisplayLabel = 'Pais Dir.'
      FieldName = 'TIPO_DOC_IDENT'
      Origin = 'TIPO_DOC_IDENT'
      Size = 3
    end
    object QCabeceraPAIS_DIRECCION: TStringField
      DisplayLabel = 'Pais Dir.'
      FieldName = 'PAIS_DIRECCION'
      Origin = 'PAIS_DIRECCION'
      FixedChar = True
      Size = 3
    end
    object QCabeceraPROVINCIA_DIRECCION: TStringField
      DisplayLabel = 'Direccion literal'
      FieldName = 'PROVINCIA_DIRECCION'
      Origin = 'PROVINCIA_DIRECCION'
      FixedChar = True
      Size = 2
    end
    object QCabeceraREGION_DIRECCION: TStringField
      DisplayLabel = 'Regi'#243'n'
      FieldName = 'REGION_DIRECCION'
      Origin = 'REGION_DIRECCION'
      Size = 15
    end
    object QCabeceraPOBLACION_DIRECCION: TStringField
      DisplayLabel = 'Cod. Poblaci'#243'n'
      FieldName = 'POBLACION_DIRECCION'
      Origin = 'POBLACION_DIRECCION'
      Size = 15
    end
    object QCabeceraDIRECCION: TSmallintField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
    end
    object QCabeceraDIR_TRANSPORTISTA: TIntegerField
      FieldName = 'DIR_TRANSPORTISTA'
      Origin = 'DIR_TRANSPORTISTA'
    end
    object QCabeceraDIRECCION_LITERAL: TMemoField
      FieldName = 'DIRECCION_LITERAL'
      Origin = 'DIRECCION_LITERAL'
      BlobType = ftMemo
    end
    object QCabeceraDIRECCION_CODIGO_POSTAL: TStringField
      FieldName = 'DIRECCION_CODIGO_POSTAL'
      Origin = 'DIRECCION_CODIGO_POSTAL'
      Size = 10
    end
    object QCabeceraTITULO_REGION: TStringField
      FieldName = 'TITULO_REGION'
      Origin = 'TITULO_REGION'
      Size = 40
    end
    object QCabeceraTITULO_PROVINCIA: TStringField
      FieldName = 'TITULO_PROVINCIA'
      Origin = 'TITULO_PROVINCIA'
      Size = 40
    end
    object QCabeceraTITULO_POBLACION: TStringField
      FieldName = 'TITULO_POBLACION'
      Origin = 'TITULO_POBLACION'
      Size = 40
    end
    object QCabeceraTITULO_CODIGO_POSTAL: TStringField
      FieldName = 'TITULO_CODIGO_POSTAL'
      Origin = 'TITULO_CODIGO_POSTAL'
      Size = 40
    end
    object QCabeceraTITULO_PROVINCIA_LOC: TStringField
      FieldName = 'TITULO_PROVINCIA_LOC'
      Origin = 'TITULO_PROVINCIA_LOC'
      Size = 40
    end
    object QCabeceraCOMO_NOS_CONOCIERON: TIntegerField
      FieldName = 'COMO_NOS_CONOCIERON'
      Origin = 'COMO_NOS_CONOCIERON'
    end
  end
  object SyS_Imagenes: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_IMAGENES'
      'WHERE CODIGO=:CODIGO')
    Left = 57
    Top = 343
    ParamData = <
      item
        Name = 'CODIGO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_TERCEROS_EDICION'
      '  (TERCERO,'
      
        'NOMBRE_COMERCIAL,NOMBRE_R_SOCIAL,TIPO_RAZON,NIF,DIR_CLASE,DIR_TI' +
        'PO,DIR_NOMBRE,DIR_NOMBRE_2,DIR_NOMBRE_3,DIR_NUMERO,'
      
        'DIR_BLOQUE_ESCALERA,DIR_PISO,DIR_PUERTA,DIR_LOCALIDAD,COLONIA,DI' +
        'R_DEFECTO,FECHA_ALTA,NOTAS,TELEFONO01,TELEFONO02,'
      
        'TELEFAX,EMAIL,WEB,IMAGEN,CLIENTE_POTENCIAL,CODIGO_EDI,REGISTRO_M' +
        'ERCANTIL,TIT_LOCALIDAD,CODIGO_POSTAL,ID_LOCAL,'
      
        'FECHA_NACIMIENTO,CARNET_APLICADOR,FECHA_VALIDEZ_CARNET_APLICADOR' +
        ',LATITUD,LONGITUD,PAIS_TERCERO,TIPO_DOC_IDENT,PAIS_DIRECCION,PRO' +
        'VINCIA_DIRECCION,REGION_DIRECCION,'
      
        'POBLACION_DIRECCION,DIRECCION,DIR_TRANSPORTISTA,DIRECCION_LITERA' +
        'L,DIRECCION_CODIGO_POSTAL,TITULO_REGION,TITULO_PROVINCIA,TITULO_' +
        'POBLACION,TITULO_CODIGO_POSTAL,TITULO_PROVINCIA_LOC,'
      'COMO_NOS_CONOCIERON)'
      'VALUES'
      '  (:TERCERO,'
      
        ':NOMBRE_COMERCIAL,:NOMBRE_R_SOCIAL,:TIPO_RAZON,:NIF,:DIR_CLASE,:' +
        'DIR_TIPO,:DIR_NOMBRE,:DIR_NOMBRE_2,:DIR_NOMBRE_3,:DIR_NUMERO,'
      
        ':DIR_BLOQUE_ESCALERA,:DIR_PISO,:DIR_PUERTA,:DIR_LOCALIDAD,:COLON' +
        'IA,:DIR_DEFECTO,:FECHA_ALTA,:NOTAS,:TELEFONO01,:TELEFONO02,'
      
        ':TELEFAX,:EMAIL,:WEB,:IMAGEN,:CLIENTE_POTENCIAL,:CODIGO_EDI,:REG' +
        'ISTRO_MERCANTIL,:TIT_LOCALIDAD,:CODIGO_POSTAL,:ID_LOCAL,'
      
        ':FECHA_NACIMIENTO,:CARNET_APLICADOR,:FECHA_VALIDEZ_CARNET_APLICA' +
        'DOR,:LATITUD,:LONGITUD,:PAIS_TERCERO,:TIPO_DOC_IDENT,:PAIS_DIREC' +
        'CION,:PROVINCIA_DIRECCION,:REGION_DIRECCION,'
      
        ':POBLACION_DIRECCION,:DIRECCION,:DIR_TRANSPORTISTA,:DIRECCION_LI' +
        'TERAL,:DIRECCION_CODIGO_POSTAL,:TITULO_REGION,:TITULO_PROVINCIA,' +
        ':TITULO_POBLACION,:TITULO_CODIGO_POSTAL,:TITULO_PROVINCIA_LOC,'
      ':COMO_NOS_CONOCIERON)')
    ModifySQL.Strings = (
      'UPDATE VER_TERCEROS_EDICION'
      'SET'
      '  NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,NOMBRE_R_SOCIAL=:NOMBRE_R_SOCIAL '
      '  ,TIPO_RAZON=:TIPO_RAZON '
      '  ,NIF=:NIF '
      '  ,DIR_CLASE=:DIR_CLASE '
      '  ,DIR_TIPO=:DIR_TIPO '
      '  ,DIR_NOMBRE=:DIR_NOMBRE '
      '  ,DIR_NOMBRE_2=:DIR_NOMBRE_2 '
      '  ,DIR_NOMBRE_3=:DIR_NOMBRE_3 '
      '  ,DIR_NUMERO=:DIR_NUMERO '
      '  ,DIR_BLOQUE_ESCALERA=:DIR_BLOQUE_ESCALERA '
      '  ,DIR_PISO=:DIR_PISO '
      '  ,DIR_PUERTA=:DIR_PUERTA '
      '  ,DIR_LOCALIDAD=:DIR_LOCALIDAD '
      '  ,COLONIA=:COLONIA '
      '  ,DIR_DEFECTO=:DIR_DEFECTO '
      '  ,FECHA_ALTA=:FECHA_ALTA '
      '  ,NOTAS=:NOTAS '
      '  ,TELEFONO01=:TELEFONO01 '
      '  ,TELEFONO02=:TELEFONO02 '
      '  ,TELEFAX=:TELEFAX '
      '  ,EMAIL=:EMAIL '
      '  ,WEB=:WEB '
      '  ,IMAGEN=:IMAGEN '
      '  ,CLIENTE_POTENCIAL=:CLIENTE_POTENCIAL '
      '  ,CODIGO_EDI=:CODIGO_EDI '
      '  ,REGISTRO_MERCANTIL=:REGISTRO_MERCANTIL '
      '  ,TIT_LOCALIDAD=:TIT_LOCALIDAD '
      '  ,CODIGO_POSTAL=:CODIGO_POSTAL '
      '  ,ID_LOCAL=:ID_LOCAL '
      '  ,FECHA_NACIMIENTO=:FECHA_NACIMIENTO '
      '  ,CARNET_APLICADOR=:CARNET_APLICADOR '
      
        '  ,FECHA_VALIDEZ_CARNET_APLICADOR=:FECHA_VALIDEZ_CARNET_APLICADO' +
        'R '
      '  ,LATITUD=:LATITUD '
      '  ,LONGITUD=:LONGITUD '
      '  ,PAIS_TERCERO=:PAIS_TERCERO '
      '  ,TIPO_DOC_IDENT=:TIPO_DOC_IDENT '
      '  ,PAIS_DIRECCION=:PAIS_DIRECCION '
      '  ,PROVINCIA_DIRECCION=:PROVINCIA_DIRECCION '
      '  ,REGION_DIRECCION=:REGION_DIRECCION '
      '  ,POBLACION_DIRECCION=:POBLACION_DIRECCION '
      '  ,DIRECCION=:DIRECCION '
      '  ,DIR_TRANSPORTISTA=:DIR_TRANSPORTISTA '
      '  ,DIRECCION_LITERAL=:DIRECCION_LITERAL '
      '  ,DIRECCION_CODIGO_POSTAL=:DIRECCION_CODIGO_POSTAL '
      '  ,TITULO_REGION=:TITULO_REGION '
      '  ,TITULO_PROVINCIA=:TITULO_PROVINCIA '
      '  ,TITULO_POBLACION=:TITULO_POBLACION '
      '  ,TITULO_CODIGO_POSTAL=:TITULO_CODIGO_POSTAL '
      '  ,TITULO_PROVINCIA_LOC=:TITULO_PROVINCIA_LOC '
      '  ,COMO_NOS_CONOCIERON=:COMO_NOS_CONOCIERON '
      'WHERE'
      '  TERCERO=:TERCERO ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_TERCEROS_EDICION'
      'WHERE'
      '  TERCERO=:old_TERCERO ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_TERCEROS_EDICION'
      'WHERE'
      '  TERCERO=:TERCERO ')
    Left = 128
    Top = 56
  end
  object xLoc_t: TFDQuery
    MasterSource = DSQCabecera
    MasterFields = 'DIR_LOCALIDAD'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT'
      'LOCALIDAD, PAIS, CODPOSTAL, TITULO, PROVINCIA,'
      'ID_LOCAL, C_PAIS /*DJI LRK KRI*/'
      'FROM VER_LOCALIDADES'
      'WHERE'
      'LOCALIDAD = :DIR_LOCALIDAD')
    Left = 248
    Top = 120
    ParamData = <
      item
        Name = 'DIR_LOCALIDAD'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 8
        Value = Null
      end>
    object xLoc_tLOCALIDAD: TStringField
      FieldName = 'LOCALIDAD'
      Origin = 'LOCALIDAD'
      FixedChar = True
      Size = 8
    end
    object xLoc_tPAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      Size = 60
    end
    object xLoc_tCODPOSTAL: TStringField
      FieldName = 'CODPOSTAL'
      Origin = 'CODPOSTAL'
      Size = 10
    end
    object xLoc_tTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 40
    end
    object xLoc_tPROVINCIA: TStringField
      FieldName = 'PROVINCIA'
      Origin = 'PROVINCIA'
      Size = 40
    end
    object xLoc_tID_LOCAL: TIntegerField
      FieldName = 'ID_LOCAL'
      Origin = 'ID_LOCAL'
    end
    object xLoc_tC_PAIS: TStringField
      FieldName = 'C_PAIS'
      Origin = 'C_PAIS'
      FixedChar = True
      Size = 3
    end
  end
  object FDUDirecciones: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO SYS_TERCEROS_DIRECCIONES'
      
        '  (DIR_PISO,DIR_LOCALIDAD,ULT_MODIFICACION,NOTAS,CODIGO_POSTAL,L' +
        'ATITUD,LONGITUD,'
      
        '  DIRECCION_LITERAL,TERCERO,DIR_PUERTA,ID_LOCAL,DIR_TRANSPORTIST' +
        'A,'
      
        '  ID_FORCEMANAGER,ID_CODIGO_POSTAL,DIRECCION,DIR_NOMBRE,DIR_NOMB' +
        'RE_2,'
      
        '  DIR_BLOQUE_ESCALERA,DIR_CLASE,DIR_TELEFONO01,DIR_TELEFONO02,DI' +
        'R_TELEFAX,'
      
        '  DIR_DEFECTO,COLONIA,DIR_NOMBRE_3,ACTIVO,BANCO,PROVINCIA,DIR_TI' +
        'PO,'
      
        '  DIR_NUMERO,CODIGO_EDI,POBLACION,REGION,PAIS_DIRECCION,HORARIO,' +
        'MEDIOS,'
      '  DIR_CORREO,DIR_CONTACTO)'
      'VALUES'
      
        '  (:DIR_PISO,:DIR_LOCALIDAD,:ULT_MODIFICACION,:NOTAS,:CODIGO_POS' +
        'TAL,:LATITUD,:LONGITUD,'
      
        '  :DIRECCION_LITERAL,:TERCERO,:DIR_PUERTA,:ID_LOCAL,:DIR_TRANSPO' +
        'RTISTA,'
      
        '  :ID_FORCEMANAGER,:ID_CODIGO_POSTAL,:DIRECCION,:DIR_NOMBRE,:DIR' +
        '_NOMBRE_2,'
      
        '  :DIR_BLOQUE_ESCALERA,:DIR_CLASE,:DIR_TELEFONO01,:DIR_TELEFONO0' +
        '2,:DIR_TELEFAX,'
      
        '  :DIR_DEFECTO,:COLONIA,:DIR_NOMBRE_3,:ACTIVO,:BANCO,:PROVINCIA,' +
        ':DIR_TIPO,'
      
        '  :DIR_NUMERO,:CODIGO_EDI,:POBLACION,:REGION,:PAIS_DIRECCION,:HO' +
        'RARIO,:MEDIOS,'
      '  :DIR_CORREO,:DIR_CONTACTO)')
    ModifySQL.Strings = (
      'UPDATE SYS_TERCEROS_DIRECCIONES'
      'SET'
      '  DIR_PISO=:DIR_PISO '
      '  ,DIR_LOCALIDAD=:DIR_LOCALIDAD '
      '  ,ULT_MODIFICACION=:ULT_MODIFICACION '
      '  ,NOTAS=:NOTAS '
      '  ,CODIGO_POSTAL=:CODIGO_POSTAL '
      '  ,LATITUD=:LATITUD '
      '  ,LONGITUD=:LONGITUD '
      '  ,DIRECCION_LITERAL=:DIRECCION_LITERAL '
      '  ,DIR_PUERTA=:DIR_PUERTA '
      '  ,ID_LOCAL=:ID_LOCAL '
      '  ,DIR_TRANSPORTISTA=:DIR_TRANSPORTISTA '
      '  ,ID_FORCEMANAGER=:ID_FORCEMANAGER '
      '  ,ID_CODIGO_POSTAL=:ID_CODIGO_POSTAL '
      '  ,DIR_NOMBRE=:DIR_NOMBRE '
      '  ,DIR_NOMBRE_2=:DIR_NOMBRE_2 '
      '  ,DIR_BLOQUE_ESCALERA=:DIR_BLOQUE_ESCALERA '
      '  ,DIR_CLASE=:DIR_CLASE '
      '  ,DIR_TELEFONO01=:DIR_TELEFONO01 '
      '  ,DIR_TELEFONO02=:DIR_TELEFONO02 '
      '  ,DIR_TELEFAX=:DIR_TELEFAX '
      '  ,DIR_DEFECTO=:DIR_DEFECTO '
      '  ,COLONIA=:COLONIA '
      '  ,DIR_NOMBRE_3=:DIR_NOMBRE_3 '
      '  ,ACTIVO=:ACTIVO '
      '  ,BANCO=:BANCO '
      '  ,PROVINCIA=:PROVINCIA '
      '  ,DIR_TIPO=:DIR_TIPO '
      '  ,DIR_NUMERO=:DIR_NUMERO '
      '  ,CODIGO_EDI=:CODIGO_EDI '
      '  ,POBLACION=:POBLACION '
      '  ,REGION=:REGION '
      '  ,PAIS_DIRECCION=:PAIS_DIRECCION '
      '  ,HORARIO=:HORARIO '
      '  ,MEDIOS=:MEDIOS'
      '  ,DIR_CORREO=:DIR_CORREO'
      '  ,DIR_CONTACTO=:DIR_CONTACTO'
      'WHERE'
      '  TERCERO=:TERCERO AND '
      '  DIRECCION=:DIRECCION ')
    DeleteSQL.Strings = (
      'DELETE FROM SYS_TERCEROS_DIRECCIONES'
      'WHERE'
      '  TERCERO=:old_TERCERO AND '
      '  DIRECCION=:old_DIRECCION ')
    FetchRowSQL.Strings = (
      
        'SELECT DI.*, PO.TITULO AS TITULO_POBLACION, PR.TITULO AS TITULO_' +
        'PROVINCIA, PA.TITULO AS TITULO_PAIS,'
      '       CP.TITULO AS TITULO_COD_POSTAL'
      'FROM SYS_TERCEROS_DIRECCIONES DI'
      'JOIN SYS_PAISES PA ON (PA.PAIS = DI.PAIS_DIRECCION)'
      
        'LEFT JOIN SYS_PROVINCIAS PR ON (PR.PAIS = DI.PAIS_DIRECCION AND ' +
        'PR.PROVINCIA = DI.PROVINCIA)'
      
        'LEFT JOIN SYS_POBLACION PO ON (PO.PAIS = DI.PAIS_DIRECCION AND P' +
        'O.POBLACION = DI.POBLACION)'
      
        'LEFT JOIN SYS_CODIGOS_POSTALES CP ON (CP.PAIS = DI.PAIS_DIRECCIO' +
        'N AND CP.CODIGO_POSTAL = DI.CODIGO_POSTAL)'
      'WHERE'
      'DI.TERCERO = :TERCERO AND'
      'DI.DIRECCION = :DIRECCION ')
    Left = 456
    Top = 232
  end
  object FDUContactos: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO SYS_TERCEROS_CONTACTOS'
      
        '  (NOTAS,ULT_MODIFICACION,TERCERO,AGENTE,ID_FORCEMANAGER,ENTRADA' +
        ',CONTACTO,NOMBRE,APELLIDOS,MOVIL,TELEFONO,FAX,CORREO,DIRECCION,P' +
        'ADRE,EMAIL_OFC,EMAIL_PEC,EMAIL_ALB,EMAIL_FAC,EMAIL_OFP,EMAIL_OCP' +
        ',EMAIL_PEP,EMAIL_ALP,EMAIL_FAP,EMAIL_FCR,EXTENSION,ZONA,DEPARTAM' +
        'ENTO,ID_USUARIO_WEB)'
      'VALUES'
      
        '  (:NOTAS,:ULT_MODIFICACION,:TERCERO,:AGENTE,:ID_FORCEMANAGER,:E' +
        'NTRADA,:CONTACTO,:NOMBRE,:APELLIDOS,:MOVIL,:TELEFONO,:FAX,:CORRE' +
        'O,:DIRECCION,:PADRE,:EMAIL_OFC,:EMAIL_PEC,:EMAIL_ALB,:EMAIL_FAC,' +
        ':EMAIL_OFP,:EMAIL_OCP,:EMAIL_PEP,:EMAIL_ALP,:EMAIL_FAP,:EMAIL_FC' +
        'R,:EXTENSION,:ZONA,:DEPARTAMENTO,:ID_USUARIO_WEB)')
    ModifySQL.Strings = (
      'UPDATE SYS_TERCEROS_CONTACTOS'
      'SET'
      '  NOTAS=:NOTAS '
      '  ,ULT_MODIFICACION=:ULT_MODIFICACION '
      '  ,AGENTE=:AGENTE '
      '  ,ID_FORCEMANAGER=:ID_FORCEMANAGER '
      '  ,ENTRADA=:ENTRADA '
      '  ,NOMBRE=:NOMBRE '
      '  ,APELLIDOS=:APELLIDOS '
      '  ,MOVIL=:MOVIL '
      '  ,TELEFONO=:TELEFONO '
      '  ,FAX=:FAX '
      '  ,CORREO=:CORREO '
      '  ,DIRECCION=:DIRECCION '
      '  ,PADRE=:PADRE '
      '  ,EMAIL_OFC=:EMAIL_OFC '
      '  ,EMAIL_PEC=:EMAIL_PEC '
      '  ,EMAIL_ALB=:EMAIL_ALB '
      '  ,EMAIL_FAC=:EMAIL_FAC '
      '  ,EMAIL_OFP=:EMAIL_OFP '
      '  ,EMAIL_OCP=:EMAIL_OCP '
      '  ,EMAIL_PEP=:EMAIL_PEP '
      '  ,EMAIL_ALP=:EMAIL_ALP '
      '  ,EMAIL_FAP=:EMAIL_FAP '
      '  ,EMAIL_FCR=:EMAIL_FCR '
      '  ,EXTENSION=:EXTENSION '
      '  ,ZONA=:ZONA '
      '  ,DEPARTAMENTO=:DEPARTAMENTO '
      '  ,ID_USUARIO_WEB=:ID_USUARIO_WEB '
      'WHERE'
      '  TERCERO=:TERCERO AND '
      '  CONTACTO=:CONTACTO ')
    DeleteSQL.Strings = (
      'DELETE FROM SYS_TERCEROS_CONTACTOS'
      'WHERE'
      '  TERCERO=:old_TERCERO AND '
      '  CONTACTO=:old_CONTACTO ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM SYS_TERCEROS_CONTACTOS'
      'WHERE'
      '  TERCERO=:TERCERO AND '
      '  CONTACTO=:CONTACTO ')
    Left = 264
    Top = 360
  end
  object xLoc_D: TFDQuery
    MasterSource = DSQDirecciones
    MasterFields = 'DIR_LOCALIDAD'
    Connection = DMMain.DB
    SQL.Strings = (
      
        'SELECT LOCALIDAD, PAIS, CODPOSTAL, TITULO, PROVINCIA, C_PAIS, ID' +
        '_LOCAL'
      'FROM VER_LOCALIDADES'
      'WHERE'
      'LOCALIDAD = :DIR_LOCALIDAD')
    Left = 296
    Top = 144
    ParamData = <
      item
        Name = 'DIR_LOCALIDAD'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 8
        Value = Null
      end>
    object xLoc_DLOCALIDAD: TStringField
      FieldName = 'LOCALIDAD'
      Origin = 'LOCALIDAD'
      FixedChar = True
      Size = 8
    end
    object xLoc_DPAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'PAIS'
      Size = 60
    end
    object xLoc_DCODPOSTAL: TStringField
      FieldName = 'CODPOSTAL'
      Origin = 'CODPOSTAL'
      Size = 10
    end
    object xLoc_DTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 40
    end
    object xLoc_DPROVINCIA: TStringField
      FieldName = 'PROVINCIA'
      Origin = 'PROVINCIA'
      Size = 40
    end
    object xLoc_DC_PAIS: TStringField
      FieldName = 'C_PAIS'
      Origin = 'C_PAIS'
      FixedChar = True
      Size = 3
    end
    object xLoc_DID_LOCAL: TIntegerField
      FieldName = 'ID_LOCAL'
      Origin = 'ID_LOCAL'
    end
  end
end
