object DMUsuarios: TDMUsuarios
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 48
    Top = 88
  end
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
    OnCalcFields = QCabeceraCalcFields
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM SYS_USUARIOS'
      'WHERE ACTIVO = 1'
      'ORDER BY USUARIO')
    Left = 48
    Top = 27
    object QCabeceraUSUARIO: TSmallintField
      FieldName = 'USUARIO'
      Origin = 'USUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QCabeceraNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Required = True
      Size = 31
    end
    object QCabeceraCLAVE: TStringField
      FieldName = 'CLAVE'
      Origin = 'CLAVE'
      Required = True
      Size = 31
    end
    object QCabeceraNIVEL: TSmallintField
      FieldName = 'NIVEL'
      Origin = 'NIVEL'
      Required = True
    end
    object QCabeceraEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      Required = True
    end
    object QCabeceraCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      Required = True
    end
    object QCabeceraEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
      Required = True
    end
    object QCabeceraICONOS_SIMPLES: TSmallintField
      FieldName = 'ICONOS_SIMPLES'
      Origin = 'ICONOS_SIMPLES'
      Required = True
    end
    object QCabeceraFECHA_TRABAJO: TSQLTimeStampField
      FieldName = 'FECHA_TRABAJO'
      Origin = 'FECHA_TRABAJO'
    end
    object QCabeceraMEMORIZAR_FECHA: TSmallintField
      FieldName = 'MEMORIZAR_FECHA'
      Origin = 'MEMORIZAR_FECHA'
      Required = True
    end
    object QCabeceraLENGUA: TStringField
      FieldName = 'LENGUA'
      Origin = 'LENGUA'
      Required = True
      FixedChar = True
      Size = 3
    end
    object QCabeceraACTIVO: TSmallintField
      FieldName = 'ACTIVO'
      Origin = 'ACTIVO'
      Required = True
    end
    object QCabeceraMENU_LEFT: TSmallintField
      FieldName = 'MENU_LEFT'
      Origin = 'MENU_LEFT'
      Required = True
    end
    object QCabeceraMENU_TOP: TSmallintField
      FieldName = 'MENU_TOP'
      Origin = 'MENU_TOP'
      Required = True
    end
    object QCabeceraPERFIL: TSmallintField
      FieldName = 'PERFIL'
      Origin = 'PERFIL'
      Required = True
    end
    object QCabeceraMODO_CIERRA_FORM: TSmallintField
      FieldName = 'MODO_CIERRA_FORM'
      Origin = 'MODO_CIERRA_FORM'
      Required = True
    end
    object QCabeceraMODO_ENTER: TSmallintField
      FieldName = 'MODO_ENTER'
      Origin = 'MODO_ENTER'
      Required = True
    end
    object QCabeceraCOLOR_NAV_ACTIVO: TFloatField
      FieldName = 'COLOR_NAV_ACTIVO'
      Origin = 'COLOR_NAV_ACTIVO'
      Required = True
    end
    object QCabeceraCOLOR_NAV_INACTIVO: TFloatField
      FieldName = 'COLOR_NAV_INACTIVO'
      Origin = 'COLOR_NAV_INACTIVO'
      Required = True
    end
    object QCabeceraCOLOR_MENU_1_ON: TFloatField
      FieldName = 'COLOR_MENU_1_ON'
      Origin = 'COLOR_MENU_1_ON'
      Required = True
    end
    object QCabeceraCOLOR_MENU_1_OFF: TFloatField
      FieldName = 'COLOR_MENU_1_OFF'
      Origin = 'COLOR_MENU_1_OFF'
      Required = True
    end
    object QCabeceraCOLOR_MENU_2_ON: TFloatField
      FieldName = 'COLOR_MENU_2_ON'
      Origin = 'COLOR_MENU_2_ON'
      Required = True
    end
    object QCabeceraCOLOR_MENU_2_OFF: TFloatField
      FieldName = 'COLOR_MENU_2_OFF'
      Origin = 'COLOR_MENU_2_OFF'
      Required = True
    end
    object QCabeceraNOMBRE_CORREO: TStringField
      FieldName = 'NOMBRE_CORREO'
      Origin = 'NOMBRE_CORREO'
      Required = True
      Size = 60
    end
    object QCabeceraDIR_CORREO: TStringField
      FieldName = 'DIR_CORREO'
      Origin = 'DIR_CORREO'
      Required = True
      Size = 100
    end
    object QCabeceraCOLOR_ENLACE_ACTIVO: TFloatField
      FieldName = 'COLOR_ENLACE_ACTIVO'
      Origin = 'COLOR_ENLACE_ACTIVO'
      Required = True
    end
    object QCabeceraDELEGACION: TSmallintField
      FieldName = 'DELEGACION'
      Origin = 'DELEGACION'
      Required = True
    end
    object QCabeceraEDI_HABILIDADO: TSmallintField
      FieldName = 'EDI_HABILIDADO'
      Origin = 'EDI_HABILIDADO'
      Required = True
    end
    object QCabeceraAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
      Required = True
    end
    object QCabeceraMODIFICA_DOC: TIntegerField
      FieldName = 'MODIFICA_DOC'
      Origin = 'MODIFICA_DOC'
      Required = True
    end
    object QCabeceraCONTABILIDAD_RESTRINGIDA: TSmallintField
      FieldName = 'CONTABILIDAD_RESTRINGIDA'
      Origin = 'CONTABILIDAD_RESTRINGIDA'
      Required = True
    end
    object QCabeceraALBARAN_RESTRINGIDO: TSmallintField
      FieldName = 'ALBARAN_RESTRINGIDO'
      Origin = 'ALBARAN_RESTRINGIDO'
      Required = True
    end
    object QCabeceraCUENTA_NUNCA_CADUCA: TSmallintField
      FieldName = 'CUENTA_NUNCA_CADUCA'
      Origin = 'CUENTA_NUNCA_CADUCA'
      Required = True
    end
    object QCabeceraCUENTA_DESHABILITADA: TSmallintField
      FieldName = 'CUENTA_DESHABILITADA'
      Origin = 'CUENTA_DESHABILITADA'
      Required = True
    end
    object QCabeceraFECHA_CAMBIO_PASSW: TSQLTimeStampField
      FieldName = 'FECHA_CAMBIO_PASSW'
      Origin = 'FECHA_CAMBIO_PASSW'
      Required = True
    end
    object QCabeceraDIAS_CADUCIDAD: TSmallintField
      FieldName = 'DIAS_CADUCIDAD'
      Origin = 'DIAS_CADUCIDAD'
      Required = True
    end
    object QCabeceraTACTIL: TSmallintField
      FieldName = 'TACTIL'
      Origin = 'TACTIL'
      Required = True
    end
    object QCabeceraRESTRINGIR_IMPORTE_MAX_PEP: TSmallintField
      FieldName = 'RESTRINGIR_IMPORTE_MAX_PEP'
      Origin = 'RESTRINGIR_IMPORTE_MAX_PEP'
      Required = True
    end
    object QCabeceraEMPLEADO: TIntegerField
      FieldName = 'EMPLEADO'
      Origin = 'EMPLEADO'
      Required = True
    end
    object QCabeceraULT_MODIFICACION: TSQLTimeStampField
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
      Required = True
    end
    object QCabeceraRESTRINGIR_AGENTE: TSmallintField
      FieldName = 'RESTRINGIR_AGENTE'
      Origin = 'RESTRINGIR_AGENTE'
      Required = True
    end
    object QCabeceraFICHERO_FIRMA: TBlobField
      FieldName = 'FICHERO_FIRMA'
      Origin = 'FICHERO_FIRMA'
    end
    object QCabeceraCLAVE_FIRMA: TStringField
      FieldName = 'CLAVE_FIRMA'
      Origin = 'CLAVE_FIRMA'
      Required = True
      Size = 31
    end
    object QCabeceraPUEDE_FIRMAR: TSmallintField
      FieldName = 'PUEDE_FIRMAR'
      Origin = 'PUEDE_FIRMAR'
      Required = True
    end
    object QCabeceraSMTP_SERVIDOR: TStringField
      FieldName = 'SMTP_SERVIDOR'
      Origin = 'SMTP_SERVIDOR'
      Required = True
      Size = 100
    end
    object QCabeceraSMTP_USUARIO: TStringField
      FieldName = 'SMTP_USUARIO'
      Origin = 'SMTP_USUARIO'
      Required = True
      Size = 100
    end
    object QCabeceraSMTP_PASSWORD: TStringField
      FieldName = 'SMTP_PASSWORD'
      Origin = 'SMTP_PASSWORD'
      Required = True
      Size = 100
    end
    object QCabeceraSMTP_AUTENTIFICAR: TSmallintField
      FieldName = 'SMTP_AUTENTIFICAR'
      Origin = 'SMTP_AUTENTIFICAR'
      Required = True
    end
    object QCabeceraSMTP_TSL: TSmallintField
      FieldName = 'SMTP_TSL'
      Origin = 'SMTP_TSL'
      Required = True
    end
    object QCabeceraVER_SOLO_ART_DISPONIBLE: TSmallintField
      FieldName = 'VER_SOLO_ART_DISPONIBLE'
      Origin = 'VER_SOLO_ART_DISPONIBLE'
      Required = True
    end
    object QCabeceraGUARDA_FILTROS: TSmallintField
      FieldName = 'GUARDA_FILTROS'
      Origin = 'GUARDA_FILTROS'
      Required = True
    end
    object QCabeceraDATOS_ABIERTOS: TSmallintField
      FieldName = 'DATOS_ABIERTOS'
      Origin = 'DATOS_ABIERTOS'
      Required = True
    end
    object QCabeceraACCION_INICIO: TStringField
      FieldName = 'ACCION_INICIO'
      Origin = 'ACCION_INICIO'
      Required = True
      Size = 100
    end
    object QCabeceraALMACEN: TStringField
      FieldName = 'ALMACEN'
      Origin = 'ALMACEN'
      FixedChar = True
      Size = 3
    end
    object QCabeceraSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'SERIE'
      Size = 10
    end
    object QCabeceraSMTP_PUERTO: TSmallintField
      FieldName = 'SMTP_PUERTO'
      Origin = 'SMTP_PUERTO'
      Required = True
    end
    object QCabeceraCOLOR_CAMPO_ID: TFloatField
      FieldName = 'COLOR_CAMPO_ID'
      Origin = 'COLOR_CAMPO_ID'
      Required = True
    end
    object QCabeceraNET2PHONE_EXTENSION: TIntegerField
      FieldName = 'NET2PHONE_EXTENSION'
      Origin = 'NET2PHONE_EXTENSION'
      Required = True
    end
    object QCabeceraNET2PHONE_TOKEN: TStringField
      FieldName = 'NET2PHONE_TOKEN'
      Origin = 'NET2PHONE_TOKEN'
      Required = True
      Size = 512
    end
    object QCabeceraTituloPerfil: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloPerfil'
      Calculated = True
    end
    object QCabeceraTituloAgente: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloAgente'
      Calculated = True
    end
    object QCabeceraTituloEmpresa: TStringField
      FieldKind = fkCalculated
      FieldName = 'TituloEmpresa'
      Calculated = True
    end
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO SYS_USUARIOS'
      
        '  (FECHA_TRABAJO,COLOR_NAV_ACTIVO,COLOR_NAV_INACTIVO,COLOR_MENU_' +
        '1_ON,COLOR_MENU_1_OFF,COLOR_MENU_2_ON,COLOR_MENU_2_OFF,COLOR_ENL' +
        'ACE_ACTIVO,FECHA_CAMBIO_PASSW,ULT_MODIFICACION,FICHERO_FIRMA,SER' +
        'IE,COLOR_CAMPO_ID,AGENTE,MODIFICA_DOC,EMPLEADO,USUARIO,NIVEL,EMP' +
        'RESA,CANAL,EJERCICIO,ICONOS_SIMPLES,MEMORIZAR_FECHA,ACTIVO,MENU_' +
        'LEFT,MENU_TOP,PERFIL,MODO_CIERRA_FORM,MODO_ENTER,NOMBRE_CORREO,D' +
        'IR_CORREO,DELEGACION,EDI_HABILIDADO,CONTABILIDAD_RESTRINGIDA,ALB' +
        'ARAN_RESTRINGIDO,CUENTA_NUNCA_CADUCA,CUENTA_DESHABILITADA,DIAS_C' +
        'ADUCIDAD,TACTIL,RESTRINGIR_IMPORTE_MAX_PEP,RESTRINGIR_AGENTE,PUE' +
        'DE_FIRMAR,SMTP_SERVIDOR,SMTP_USUARIO,SMTP_PASSWORD,SMTP_AUTENTIF' +
        'ICAR,SMTP_TSL,VER_SOLO_ART_DISPONIBLE,GUARDA_FILTROS,DATOS_ABIER' +
        'TOS,ACCION_INICIO,SMTP_PUERTO,NOMBRE,CLAVE,LENGUA,CLAVE_FIRMA,AL' +
        'MACEN,NET2PHONE_EXTENSION,NET2PHONE_TOKEN)'
      'VALUES'
      
        '  (:FECHA_TRABAJO,:COLOR_NAV_ACTIVO,:COLOR_NAV_INACTIVO,:COLOR_M' +
        'ENU_1_ON,:COLOR_MENU_1_OFF,:COLOR_MENU_2_ON,:COLOR_MENU_2_OFF,:C' +
        'OLOR_ENLACE_ACTIVO,:FECHA_CAMBIO_PASSW,:ULT_MODIFICACION,:FICHER' +
        'O_FIRMA,:SERIE,:COLOR_CAMPO_ID,:AGENTE,:MODIFICA_DOC,:EMPLEADO,:' +
        'USUARIO,:NIVEL,:EMPRESA,:CANAL,:EJERCICIO,:ICONOS_SIMPLES,:MEMOR' +
        'IZAR_FECHA,:ACTIVO,:MENU_LEFT,:MENU_TOP,:PERFIL,:MODO_CIERRA_FOR' +
        'M,:MODO_ENTER,:NOMBRE_CORREO,:DIR_CORREO,:DELEGACION,:EDI_HABILI' +
        'DADO,:CONTABILIDAD_RESTRINGIDA,:ALBARAN_RESTRINGIDO,:CUENTA_NUNC' +
        'A_CADUCA,:CUENTA_DESHABILITADA,:DIAS_CADUCIDAD,:TACTIL,:RESTRING' +
        'IR_IMPORTE_MAX_PEP,:RESTRINGIR_AGENTE,:PUEDE_FIRMAR,:SMTP_SERVID' +
        'OR,:SMTP_USUARIO,:SMTP_PASSWORD,:SMTP_AUTENTIFICAR,:SMTP_TSL,:VE' +
        'R_SOLO_ART_DISPONIBLE,:GUARDA_FILTROS,:DATOS_ABIERTOS,:ACCION_IN' +
        'ICIO,:SMTP_PUERTO,:NOMBRE,:CLAVE,:LENGUA,:CLAVE_FIRMA,:ALMACEN,:' +
        'NET2PHONE_EXTENSION,:NET2PHONE_TOKEN)')
    ModifySQL.Strings = (
      'UPDATE SYS_USUARIOS'
      'SET'
      '  FECHA_TRABAJO=:FECHA_TRABAJO '
      '  ,COLOR_NAV_ACTIVO=:COLOR_NAV_ACTIVO '
      '  ,COLOR_NAV_INACTIVO=:COLOR_NAV_INACTIVO '
      '  ,COLOR_MENU_1_ON=:COLOR_MENU_1_ON '
      '  ,COLOR_MENU_1_OFF=:COLOR_MENU_1_OFF '
      '  ,COLOR_MENU_2_ON=:COLOR_MENU_2_ON '
      '  ,COLOR_MENU_2_OFF=:COLOR_MENU_2_OFF '
      '  ,COLOR_ENLACE_ACTIVO=:COLOR_ENLACE_ACTIVO '
      '  ,FECHA_CAMBIO_PASSW=:FECHA_CAMBIO_PASSW '
      '  ,ULT_MODIFICACION=:ULT_MODIFICACION '
      '  ,FICHERO_FIRMA=:FICHERO_FIRMA '
      '  ,SERIE=:SERIE '
      '  ,COLOR_CAMPO_ID=:COLOR_CAMPO_ID '
      '  ,AGENTE=:AGENTE '
      '  ,MODIFICA_DOC=:MODIFICA_DOC '
      '  ,EMPLEADO=:EMPLEADO '
      '  ,NIVEL=:NIVEL '
      '  ,EMPRESA=:EMPRESA '
      '  ,CANAL=:CANAL '
      '  ,EJERCICIO=:EJERCICIO '
      '  ,ICONOS_SIMPLES=:ICONOS_SIMPLES '
      '  ,MEMORIZAR_FECHA=:MEMORIZAR_FECHA '
      '  ,ACTIVO=:ACTIVO '
      '  ,MENU_LEFT=:MENU_LEFT '
      '  ,MENU_TOP=:MENU_TOP '
      '  ,PERFIL=:PERFIL '
      '  ,MODO_CIERRA_FORM=:MODO_CIERRA_FORM '
      '  ,MODO_ENTER=:MODO_ENTER '
      '  ,NOMBRE_CORREO=:NOMBRE_CORREO '
      '  ,DIR_CORREO=:DIR_CORREO '
      '  ,DELEGACION=:DELEGACION '
      '  ,EDI_HABILIDADO=:EDI_HABILIDADO '
      '  ,CONTABILIDAD_RESTRINGIDA=:CONTABILIDAD_RESTRINGIDA '
      '  ,ALBARAN_RESTRINGIDO=:ALBARAN_RESTRINGIDO '
      '  ,CUENTA_NUNCA_CADUCA=:CUENTA_NUNCA_CADUCA '
      '  ,CUENTA_DESHABILITADA=:CUENTA_DESHABILITADA '
      '  ,DIAS_CADUCIDAD=:DIAS_CADUCIDAD '
      '  ,TACTIL=:TACTIL '
      '  ,RESTRINGIR_IMPORTE_MAX_PEP=:RESTRINGIR_IMPORTE_MAX_PEP '
      '  ,RESTRINGIR_AGENTE=:RESTRINGIR_AGENTE '
      '  ,PUEDE_FIRMAR=:PUEDE_FIRMAR '
      '  ,SMTP_SERVIDOR=:SMTP_SERVIDOR '
      '  ,SMTP_USUARIO=:SMTP_USUARIO '
      '  ,SMTP_PASSWORD=:SMTP_PASSWORD '
      '  ,SMTP_AUTENTIFICAR=:SMTP_AUTENTIFICAR '
      '  ,SMTP_TSL=:SMTP_TSL '
      '  ,VER_SOLO_ART_DISPONIBLE=:VER_SOLO_ART_DISPONIBLE '
      '  ,GUARDA_FILTROS=:GUARDA_FILTROS '
      '  ,DATOS_ABIERTOS=:DATOS_ABIERTOS '
      '  ,ACCION_INICIO=:ACCION_INICIO '
      '  ,SMTP_PUERTO=:SMTP_PUERTO '
      '  ,NOMBRE=:NOMBRE '
      '  ,CLAVE=:CLAVE '
      '  ,LENGUA=:LENGUA '
      '  ,CLAVE_FIRMA=:CLAVE_FIRMA '
      '  ,ALMACEN=:ALMACEN '
      '  ,NET2PHONE_EXTENSION=:NET2PHONE_EXTENSION '
      '  ,NET2PHONE_TOKEN=:NET2PHONE_TOKEN '
      'WHERE'
      '  USUARIO=:USUARIO ')
    DeleteSQL.Strings = (
      'DELETE FROM SYS_USUARIOS'
      'WHERE'
      '  USUARIO=:old_USUARIO ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM SYS_USUARIOS'
      'WHERE'
      '  USUARIO=:USUARIO ')
    Left = 136
    Top = 27
  end
  object QPerfiles: TFDQuery
    Connection = DMMain.DB
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    SQL.Strings = (
      'SELECT * FROM SYS_USUARIOS_PERFIL')
    Left = 48
    Top = 195
    object QPerfilesPERFIL: TSmallintField
      FieldName = 'PERFIL'
      Origin = 'PERFIL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QPerfilesTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 35
    end
    object QPerfilesPROTECCION: TMemoField
      FieldName = 'PROTECCION'
      Origin = 'PROTECCION'
      BlobType = ftMemo
    end
    object QPerfilesPERFIL_DE_AGENTE: TSmallintField
      FieldName = 'PERFIL_DE_AGENTE'
      Origin = 'PERFIL_DE_AGENTE'
      Required = True
    end
    object QPerfilesAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
      Required = True
    end
    object QPerfilesSUPERIOR: TSmallintField
      FieldName = 'SUPERIOR'
      Origin = 'SUPERIOR'
      Required = True
    end
    object QPerfilesCONTABILIDAD_ANALITICA: TSmallintField
      FieldName = 'CONTABILIDAD_ANALITICA'
      Origin = 'CONTABILIDAD_ANALITICA'
      Required = True
    end
    object QPerfilesTACTIL: TSmallintField
      FieldName = 'TACTIL'
      Origin = 'TACTIL'
      Required = True
    end
    object QPerfilesULT_MODIFICACION: TSQLTimeStampField
      FieldName = 'ULT_MODIFICACION'
      Origin = 'ULT_MODIFICACION'
      Required = True
    end
    object QPerfilesPUEDE_ABRIR_FACTURA_VENTA: TSmallintField
      FieldName = 'PUEDE_ABRIR_FACTURA_VENTA'
      Origin = 'PUEDE_ABRIR_FACTURA_VENTA'
    end
  end
  object QAgentes: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      '         select * from VER_AGENTES                    ')
    Left = 48
    Top = 280
    object QAgentesEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QAgentesAGENTE: TIntegerField
      FieldName = 'AGENTE'
      Origin = 'AGENTE'
    end
    object QAgentesTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QAgentesTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QAgentesCOMISION: TCurrencyField
      FieldName = 'COMISION'
      Origin = 'COMISION'
    end
    object QAgentesID_AGENTE: TIntegerField
      FieldName = 'ID_AGENTE'
      Origin = 'ID_AGENTE'
    end
  end
end
