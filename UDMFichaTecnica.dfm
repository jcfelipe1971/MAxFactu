object DMFichaTecnica: TDMFichaTecnica
  OnCreate = DataModuleCreate
  Height = 354
  Width = 640
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    AfterClose = QCabeceraAfterClose
    BeforePost = QCabeceraBeforePost
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    SQL.Strings = (
      'SELECT * FROM VER_FICHA_TECNICA'
      'WHERE '
      'EMPRESA = :EMPRESA '
      'ORDER BY MATRICULA')
    Left = 64
    Top = 40
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object QCabeceraEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      DisplayLabel = 'Empresa'
    end
    object QCabeceraID_FICHA_TECNICA: TIntegerField
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
      DisplayLabel = 'Id. Ficha Tec.'
    end
    object QCabeceraTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 256
      DisplayLabel = 'Titulo'
    end
    object QCabeceraMATRICULA: TStringField
      FieldName = 'MATRICULA'
      Origin = 'MATRICULA'
      DisplayLabel = 'Matricula'
    end
    object QCabeceraCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
      DisplayLabel = 'Cliente'
    end
    object QCabeceraNOMBRE_R_SOCIAL: TStringField
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
      DisplayLabel = 'Nombre R. Social'
    end
    object QCabeceraID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'ID_CLIENTE'
      DisplayLabel = 'Id. Cliente'
    end
    object QCabeceraMARCA: TStringField
      FieldName = 'MARCA'
      Origin = 'MARCA'
      Size = 5
      DisplayLabel = 'Marca'
    end
    object QCabeceraTITULO_MARCA: TStringField
      FieldName = 'TITULO_MARCA'
      Origin = 'TITULO_MARCA'
      Size = 60
      DisplayLabel = 'Titulo Marca'
    end
    object QCabeceraID_MARCA: TIntegerField
      FieldName = 'ID_MARCA'
      Origin = 'ID_MARCA'
      DisplayLabel = 'Id Marca'
    end
    object QCabeceraMODELO: TStringField
      FieldName = 'MODELO'
      Origin = 'MODELO'
      Size = 60
      DisplayLabel = 'Modelo'
    end
    object QCabeceraBASTIDOR: TStringField
      FieldName = 'BASTIDOR'
      Origin = 'BASTIDOR'
      Size = 60
      DisplayLabel = 'Bastidor'
    end
    object QCabeceraMOTOR: TStringField
      FieldName = 'MOTOR'
      Origin = 'MOTOR'
      Size = 60
      DisplayLabel = 'Motor'
    end
    object QCabeceraKILOMETRAJE: TIntegerField
      FieldName = 'KILOMETRAJE'
      Origin = 'KILOMETRAJE'
      DisplayLabel = 'Kilomentraje'
    end
    object QCabeceraANYO_FABRICACION: TSmallintField
      FieldName = 'ANYO_FABRICACION'
      Origin = 'ANYO_FABRICACION'
      DisplayLabel = 'A''ñ''o Fabricacion'
    end
    object QCabeceraCOLOR: TStringField
      FieldName = 'COLOR'
      Origin = 'COLOR'
      Size = 60
      DisplayLabel = 'Color'
    end
    object QCabeceraMEDIDA_NEUMATICO: TStringField
      FieldName = 'MEDIDA_NEUMATICO'
      Origin = 'MEDIDA_NEUMATICO'
      Size = 60
      DisplayLabel = 'Medida Neumatico'
    end
    object QCabeceraID_IMAGEN: TIntegerField
      FieldName = 'ID_IMAGEN'
      Origin = 'ID_IMAGEN'
      DisplayLabel = 'Id. Imagen'
    end
    object QCabeceraID_GALERIA: TIntegerField
      FieldName = 'ID_GALERIA'
      Origin = 'ID_GALERIA'
      DisplayLabel = 'Id. Galeria'
    end
    object QCabeceraFECHA_COMPRA: TSQLTimeStampField
      FieldName = 'FECHA_COMPRA'
      Origin = 'FECHA_COMPRA'
    end
    object QCabeceraFECHA_ULTIMA_ITV: TSQLTimeStampField
      FieldName = 'FECHA_ULTIMA_ITV'
      Origin = 'FECHA_ULTIMA_ITV'
    end
    object QCabeceraFECHA_PROXIMA_ITV: TSQLTimeStampField
      FieldName = 'FECHA_PROXIMA_ITV'
      Origin = 'FECHA_PROXIMA_ITV'
    end
    object QCabeceraRENTING: TStringField
      FieldName = 'RENTING'
      Origin = 'RENTING'
      Size = 60
    end
    object QCabeceraNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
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
      'INSERT INTO VER_FICHA_TECNICA'
      '  (EMPRESA,'
      
        'ID_FICHA_TECNICA,TITULO,MATRICULA,CLIENTE,NOMBRE_R_SOCIAL,ID_CLI' +
        'ENTE,MARCA,TITULO_MARCA,ID_MARCA,MODELO,'
      
        'BASTIDOR,MOTOR,KILOMETRAJE,ANYO_FABRICACION,COLOR,MEDIDA_NEUMATI' +
        'CO,ID_IMAGEN,ID_GALERIA,FECHA_COMPRA,FECHA_ULTIMA_ITV,'
      'FECHA_PROXIMA_ITV,RENTING,NOTAS)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':ID_FICHA_TECNICA,:TITULO,:MATRICULA,:CLIENTE,:NOMBRE_R_SOCIAL,:' +
        'ID_CLIENTE,:MARCA,:TITULO_MARCA,:ID_MARCA,:MODELO,'
      
        ':BASTIDOR,:MOTOR,:KILOMETRAJE,:ANYO_FABRICACION,:COLOR,:MEDIDA_N' +
        'EUMATICO,:ID_IMAGEN,:ID_GALERIA,:FECHA_COMPRA,:FECHA_ULTIMA_ITV,'
      ':FECHA_PROXIMA_ITV,:RENTING,:NOTAS)')
    ModifySQL.Strings = (
      'UPDATE VER_FICHA_TECNICA'
      'SET'
      '  EMPRESA=:EMPRESA '
      '  ,TITULO=:TITULO '
      '  ,MATRICULA=:MATRICULA '
      '  ,CLIENTE=:CLIENTE '
      '  ,NOMBRE_R_SOCIAL=:NOMBRE_R_SOCIAL '
      '  ,ID_CLIENTE=:ID_CLIENTE '
      '  ,MARCA=:MARCA '
      '  ,TITULO_MARCA=:TITULO_MARCA '
      '  ,ID_MARCA=:ID_MARCA '
      '  ,MODELO=:MODELO '
      '  ,BASTIDOR=:BASTIDOR '
      '  ,MOTOR=:MOTOR '
      '  ,KILOMETRAJE=:KILOMETRAJE '
      '  ,ANYO_FABRICACION=:ANYO_FABRICACION '
      '  ,COLOR=:COLOR '
      '  ,MEDIDA_NEUMATICO=:MEDIDA_NEUMATICO '
      '  ,ID_IMAGEN=:ID_IMAGEN '
      '  ,ID_GALERIA=:ID_GALERIA '
      '  ,FECHA_COMPRA=:FECHA_COMPRA '
      '  ,FECHA_ULTIMA_ITV=:FECHA_ULTIMA_ITV '
      '  ,FECHA_PROXIMA_ITV=:FECHA_PROXIMA_ITV '
      '  ,RENTING=:RENTING '
      '  ,NOTAS=:NOTAS '
      'WHERE'
      '  ID_FICHA_TECNICA=:ID_FICHA_TECNICA ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_FICHA_TECNICA'
      'WHERE'
      '  ID_FICHA_TECNICA=:old_ID_FICHA_TECNICA  '
      '')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_FICHA_TECNICA'
      'WHERE'
      '  ID_FICHA_TECNICA=:ID_FICHA_TECNICA ')
    Left = 152
    Top = 40
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 448
    Top = 123
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 448
    Top = 43
  end
  object QMCabReparar: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'ID_FICHA_TECNICA'
    DetailFields = 'ID_FICHA_TECNICA'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT *'
      'FROM VER_REPAR_CAB_REPARACIONES'
      'WHERE'
      'ID_FICHA_TECNICA = :ID_FICHA_TECNICA'
      'ORDER BY IDCABREPARAR DESC'
      '')
    Left = 64
    Top = 216
    ParamData = <
      item
        Name = 'ID_FICHA_TECNICA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object QMCabRepararIDCABREPARAR: TIntegerField
      FieldName = 'IDCABREPARAR'
      Origin = 'IDCABREPARAR'
      DisplayLabel = 'Id Rep.'
    end
    object QMCabRepararEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      DisplayLabel = 'Empresa'
    end
    object QMCabRepararEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
      DisplayLabel = 'Ejercicio'
    end
    object QMCabRepararCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
      DisplayLabel = 'Cliente'
    end
    object QMCabRepararTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
      DisplayLabel = 'Tercero'
    end
    object QMCabRepararEQUIPO: TStringField
      FieldName = 'EQUIPO'
      Origin = 'EQUIPO'
      Size = 60
      DisplayLabel = 'Equipo'
    end
    object QMCabRepararMARCA: TStringField
      FieldName = 'MARCA'
      Origin = 'MARCA'
      Size = 60
      DisplayLabel = 'Marca'
    end
    object QMCabRepararMODELO: TStringField
      FieldName = 'MODELO'
      Origin = 'MODELO'
      Size = 60
      DisplayLabel = 'Modelo'
    end
    object QMCabRepararNUM_SERIE: TStringField
      FieldName = 'NUM_SERIE'
      Origin = 'NUM_SERIE'
      Size = 60
      DisplayLabel = 'Nro. Serie'
    end
    object QMCabRepararCONDICION: TStringField
      FieldName = 'CONDICION'
      Origin = 'CONDICION'
      Size = 60
      DisplayLabel = 'Condicion'
    end
    object QMCabRepararOT: TStringField
      FieldName = 'OT'
      Origin = 'OT'
      Size = 60
      DisplayLabel = 'O.T.'
    end
    object QMCabRepararTECNICO: TStringField
      FieldName = 'TECNICO'
      Origin = 'TECNICO'
      Size = 60
      DisplayLabel = 'Tecnico'
    end
    object QMCabRepararFECHA_AVISO: TSQLTimeStampField
      FieldName = 'FECHA_AVISO'
      Origin = 'FECHA_AVISO'
      DisplayLabel = 'Fec. Aviso'
    end
    object QMCabRepararFECHA_ENTRADA: TSQLTimeStampField
      FieldName = 'FECHA_ENTRADA'
      Origin = 'FECHA_ENTRADA'
      DisplayLabel = 'Fec. Entrada'
    end
    object QMCabRepararFECHA_SALIDA: TSQLTimeStampField
      FieldName = 'FECHA_SALIDA'
      Origin = 'FECHA_SALIDA'
      DisplayLabel = 'Fec. Salida'
    end
    object QMCabRepararOBSERVACIONES_CLIENTE: TMemoField
      FieldName = 'OBSERVACIONES_CLIENTE'
      Origin = 'OBSERVACIONES_CLIENTE'
      BlobType = ftMemo
      DisplayLabel = 'Observaciones Cli.'
    end
    object QMCabRepararTIPO_ACTUACION: TSmallintField
      FieldName = 'TIPO_ACTUACION'
      Origin = 'TIPO_ACTUACION'
      DisplayLabel = 'Tipo Actuacion'
    end
    object QMCabRepararTRABAJO_REALIZADO: TMemoField
      FieldName = 'TRABAJO_REALIZADO'
      Origin = 'TRABAJO_REALIZADO'
      BlobType = ftMemo
      DisplayLabel = 'Trab. Realizado'
    end
    object QMCabRepararESTADO: TSmallintField
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
      DisplayLabel = 'Estado'
    end
    object QMCabRepararCARGO_COSTE: TSmallintField
      FieldName = 'CARGO_COSTE'
      Origin = 'CARGO_COSTE'
      DisplayLabel = 'Cargo Coste'
    end
    object QMCabRepararID_NUM_SERIE: TIntegerField
      FieldName = 'ID_NUM_SERIE'
      Origin = 'ID_NUM_SERIE'
      DisplayLabel = 'Id Nro. Serie'
    end
    object QMCabRepararTOTAL_COSTE: TFloatField
      FieldName = 'TOTAL_COSTE'
      Origin = 'TOTAL_COSTE'
      DisplayLabel = 'Total Coste'
    end
    object QMCabRepararESTADO_REPAR: TSmallintField
      FieldName = 'ESTADO_REPAR'
      Origin = 'ESTADO_REPAR'
      DisplayLabel = 'Estado Rep.'
    end
    object QMCabRepararCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      DisplayLabel = 'Canal'
    end
    object QMCabRepararREPARACION: TIntegerField
      FieldName = 'REPARACION'
      Origin = 'REPARACION'
      DisplayLabel = 'Reparacion'
    end
    object QMCabRepararID_FICHA_TECNICA: TIntegerField
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
      DisplayLabel = 'Id Fic. Tecnica'
    end
    object QMCabRepararID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
      DisplayLabel = 'Id Doc.'
    end
    object QMCabRepararSERIE_DOC: TStringField
      FieldName = 'SERIE_DOC'
      Origin = 'SERIE_DOC'
      Size = 10
      DisplayLabel = 'Serie Doc.'
    end
    object QMCabRepararKILOMETROS: TStringField
      FieldName = 'KILOMETROS'
      Origin = 'KILOMETROS'
      Size = 60
      DisplayLabel = 'Km'
    end
    object QMCabRepararSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'SERIE'
      Size = 10
      DisplayLabel = 'Serie'
    end
    object QMCabRepararFECHA_PREV_SALIDA: TSQLTimeStampField
      FieldName = 'FECHA_PREV_SALIDA'
      Origin = 'FECHA_PREV_SALIDA'
      DisplayLabel = 'Fec. Prev. Salida'
    end
    object QMCabRepararCONTACTO_EMAIL: TStringField
      FieldName = 'CONTACTO_EMAIL'
      Origin = 'CONTACTO_EMAIL'
      Size = 100
      DisplayLabel = 'Contacto Email'
    end
    object QMCabRepararCONTACTO_NOMBRE: TStringField
      FieldName = 'CONTACTO_NOMBRE'
      Origin = 'CONTACTO_NOMBRE'
      Size = 60
      DisplayLabel = 'Contacto Nombre'
    end
    object QMCabRepararCONTACTO_TELEFONO: TStringField
      FieldName = 'CONTACTO_TELEFONO'
      Origin = 'CONTACTO_TELEFONO'
      DisplayLabel = 'Contacto Tel.'
    end
    object QMCabRepararKILOMETROS_ENTRADA: TFloatField
      FieldName = 'KILOMETROS_ENTRADA'
      Origin = 'KILOMETROS_ENTRADA'
      DisplayLabel = 'Km Entrada'
    end
    object QMCabRepararSITUACION: TSmallintField
      FieldName = 'SITUACION'
      Origin = 'SITUACION'
      DisplayLabel = 'Situacion'
    end
    object QMCabRepararID_S_ORIGEN: TIntegerField
      FieldName = 'ID_S_ORIGEN'
      Origin = 'ID_S_ORIGEN'
      DisplayLabel = 'Id Doc. Origen'
    end
    object QMCabRepararPROYECTO: TIntegerField
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
      DisplayLabel = 'Proyecto'
    end
    object QMCabRepararTIPO: TIntegerField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      DisplayLabel = 'Tipo'
    end
    object QMCabRepararCONTACTO_LATITUD: TFloatField
      FieldName = 'CONTACTO_LATITUD'
      Origin = 'CONTACTO_LATITUD'
      DisplayLabel = 'Contacto Latitud'
    end
    object QMCabRepararCONTACTO_LONGITUD: TFloatField
      FieldName = 'CONTACTO_LONGITUD'
      Origin = 'CONTACTO_LONGITUD'
      DisplayLabel = 'Contacto Longitud'
    end
    object QMCabRepararCONTACTO_LOCALIDAD: TStringField
      FieldName = 'CONTACTO_LOCALIDAD'
      Origin = 'CONTACTO_LOCALIDAD'
      FixedChar = True
      Size = 8
      DisplayLabel = 'Contacto Localidad'
    end
    object QMCabRepararCONTACTO_DIR_NOMBRE: TStringField
      FieldName = 'CONTACTO_DIR_NOMBRE'
      Origin = 'CONTACTO_DIR_NOMBRE'
      Size = 100
      DisplayLabel = 'Contacto Direccion'
    end
    object QMCabRepararCONTACTO_DIR_NOMBRE_2: TStringField
      FieldName = 'CONTACTO_DIR_NOMBRE_2'
      Origin = 'CONTACTO_DIR_NOMBRE_2'
      Size = 100
      DisplayLabel = 'Contacto Direccion 2'
    end
    object QMCabRepararHORARIO_1_DESDE: TSQLTimeStampField
      FieldName = 'HORARIO_1_DESDE'
      Origin = 'HORARIO_1_DESDE'
      DisplayLabel = 'Horario 1 Desde'
    end
    object QMCabRepararHORARIO_1_HASTA: TSQLTimeStampField
      FieldName = 'HORARIO_1_HASTA'
      Origin = 'HORARIO_1_HASTA'
      DisplayLabel = 'Horario 1 Hasta'
    end
    object QMCabRepararHORARIO_2_DESDE: TSQLTimeStampField
      FieldName = 'HORARIO_2_DESDE'
      Origin = 'HORARIO_2_DESDE'
      DisplayLabel = 'Horario 2 Desde'
    end
    object QMCabRepararHORARIO_2_HASTA: TSQLTimeStampField
      FieldName = 'HORARIO_2_HASTA'
      Origin = 'HORARIO_2_HASTA'
      DisplayLabel = 'Horario 2 Hasta'
    end
    object QMCabRepararDIRECCION_DOCUMENTO: TSmallintField
      FieldName = 'DIRECCION_DOCUMENTO'
      Origin = 'DIRECCION_DOCUMENTO'
      DisplayLabel = 'Dir. Documento'
    end
    object QMCabRepararID_REP_RECEPCION: TIntegerField
      FieldName = 'ID_REP_RECEPCION'
      Origin = 'ID_REP_RECEPCION'
      DisplayLabel = 'Id Recep.'
    end
    object QMCabRepararNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
      DisplayLabel = 'Nombre Comercial'
    end
    object QMCabRepararNOMBRE_R_SOCIAL: TStringField
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
      DisplayLabel = 'Razon Social'
    end
    object QMCabRepararTITULO_ESTADO: TStringField
      FieldName = 'TITULO_ESTADO'
      Origin = 'TITULO_ESTADO'
      Size = 40
      DisplayLabel = 'Desc. Estado'
    end
    object QMCabRepararTITULO_SITUACION: TStringField
      FieldName = 'TITULO_SITUACION'
      Origin = 'TITULO_SITUACION'
      Size = 40
      DisplayLabel = 'Desc. Situacion'
    end
    object QMCabRepararTITULO_TIPO_REPARACION: TStringField
      FieldName = 'TITULO_TIPO_REPARACION'
      Origin = 'TITULO_TIPO_REPARACION'
      Size = 25
      DisplayLabel = 'Desc. Tipo Rep.'
    end
    object QMCabRepararTITULO_TIPO_ACTUACION: TStringField
      FieldName = 'TITULO_TIPO_ACTUACION'
      Origin = 'TITULO_TIPO_ACTUACION'
      Size = 25
      DisplayLabel = 'Desc. Tipo Actuacion'
    end
    object QMCabRepararTITULO_PROYECTO: TStringField
      FieldName = 'TITULO_PROYECTO'
      Origin = 'TITULO_PROYECTO'
      Size = 60
      DisplayLabel = 'Desc. Proyecto'
    end
    object QMCabRepararTITULO_LOCALIDAD: TStringField
      FieldName = 'TITULO_LOCALIDAD'
      Origin = 'TITULO_LOCALIDAD'
      Size = 40
      DisplayLabel = 'Localidad'
    end
    object QMCabRepararCODIGO_POSTAL: TStringField
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
      DisplayLabel = 'Cod. Postal'
    end
    object QMCabRepararEJERCICIO_ORIGEN: TSmallintField
      FieldName = 'EJERCICIO_ORIGEN'
      Origin = 'EJERCICIO_ORIGEN'
      DisplayLabel = 'Ejercicio Orig.'
    end
    object QMCabRepararCANAL_ORIGEN: TSmallintField
      FieldName = 'CANAL_ORIGEN'
      Origin = 'CANAL_ORIGEN'
      DisplayLabel = 'Canal Orig.'
    end
    object QMCabRepararSERIE_ORIGEN: TStringField
      FieldName = 'SERIE_ORIGEN'
      Origin = 'SERIE_ORIGEN'
      Size = 10
      DisplayLabel = 'Serie Orig.'
    end
    object QMCabRepararTIPO_ORIGEN: TStringField
      FieldName = 'TIPO_ORIGEN'
      Origin = 'TIPO_ORIGEN'
      Size = 3
      DisplayLabel = 'Tipo Orig.'
    end
    object QMCabRepararRIG_ORIGEN: TIntegerField
      FieldName = 'RIG_ORIGEN'
      Origin = 'RIG_ORIGEN'
      DisplayLabel = 'RIG Orig.'
    end
    object QMCabRepararEJERCICIO_DESTINO: TSmallintField
      FieldName = 'EJERCICIO_DESTINO'
      Origin = 'EJERCICIO_DESTINO'
      DisplayLabel = 'Ejer. Dest.'
    end
    object QMCabRepararCANAL_DESTINO: TSmallintField
      FieldName = 'CANAL_DESTINO'
      Origin = 'CANAL_DESTINO'
      DisplayLabel = 'Canal Dest.'
    end
    object QMCabRepararSERIE_DESTINO: TStringField
      FieldName = 'SERIE_DESTINO'
      Origin = 'SERIE_DESTINO'
      Size = 10
      DisplayLabel = 'Serie Dest.'
    end
    object QMCabRepararTIPO_DESTINO: TStringField
      FieldName = 'TIPO_DESTINO'
      Origin = 'TIPO_DESTINO'
      Size = 3
      DisplayLabel = 'Tipo Dest.'
    end
    object QMCabRepararRIG_DESTINO: TIntegerField
      FieldName = 'RIG_DESTINO'
      Origin = 'RIG_DESTINO'
      DisplayLabel = 'RIG Dest.'
    end
    object QMCabRepararMATRICULA: TStringField
      FieldName = 'MATRICULA'
      Origin = 'MATRICULA'
    end
    object QMCabRepararCOMBUSTIBLE: TFloatField
      FieldName = 'COMBUSTIBLE'
      Origin = 'COMBUSTIBLE'
    end
    object QMCabRepararID_EMPLEADO: TIntegerField
      FieldName = 'ID_EMPLEADO'
      Origin = 'ID_EMPLEADO'
    end
    object QMCabRepararEMPLEADO: TIntegerField
      FieldName = 'EMPLEADO'
      Origin = 'EMPLEADO'
    end
    object QMCabRepararNOMBRE_EMPLEADO: TStringField
      FieldName = 'NOMBRE_EMPLEADO'
      Origin = 'NOMBRE_EMPLEADO'
      Size = 60
    end
    object QMCabRepararFECHA: TSQLTimeStampField
      FieldName = 'FECHA'
      Origin = 'FECHA'
    end
    object QMCabRepararTESTIGO_AVERIA: TSmallintField
      FieldName = 'TESTIGO_AVERIA'
      Origin = 'TESTIGO_AVERIA'
    end
    object QMCabRepararESTADO_PLACAS_MATRICULA: TSmallintField
      FieldName = 'ESTADO_PLACAS_MATRICULA'
      Origin = 'ESTADO_PLACAS_MATRICULA'
    end
    object QMCabRepararESTADO_CRISTALES: TSmallintField
      FieldName = 'ESTADO_CRISTALES'
      Origin = 'ESTADO_CRISTALES'
    end
    object QMCabRepararANTENA: TSmallintField
      FieldName = 'ANTENA'
      Origin = 'ANTENA'
    end
    object QMCabRepararPILOTOS_Y_FAROS: TSmallintField
      FieldName = 'PILOTOS_Y_FAROS'
      Origin = 'PILOTOS_Y_FAROS'
    end
    object QMCabRepararAPERTURA_PUERTAS_DELANTERAS: TSmallintField
      FieldName = 'APERTURA_PUERTAS_DELANTERAS'
      Origin = 'APERTURA_PUERTAS_DELANTERAS'
    end
    object QMCabRepararAPERTURA_PUERTAS_TRASERAS: TSmallintField
      FieldName = 'APERTURA_PUERTAS_TRASERAS'
      Origin = 'APERTURA_PUERTAS_TRASERAS'
    end
    object QMCabRepararELEVALUNAS_DELATEROS: TSmallintField
      FieldName = 'ELEVALUNAS_DELATEROS'
      Origin = 'ELEVALUNAS_DELATEROS'
    end
    object QMCabRepararELEVALUNAS_TRASEROS: TSmallintField
      FieldName = 'ELEVALUNAS_TRASEROS'
      Origin = 'ELEVALUNAS_TRASEROS'
    end
    object QMCabRepararRETROVISORES: TSmallintField
      FieldName = 'RETROVISORES'
      Origin = 'RETROVISORES'
    end
    object QMCabRepararCOMENTARIO_ESTADO: TMemoField
      FieldName = 'COMENTARIO_ESTADO'
      Origin = 'COMENTARIO_ESTADO'
      BlobType = ftMemo
    end
    object QMCabRepararTRABAJOS_A_REALIZAR: TMemoField
      FieldName = 'TRABAJOS_A_REALIZAR'
      Origin = 'TRABAJOS_A_REALIZAR'
      BlobType = ftMemo
    end
    object QMCabRepararID_GALERIA_RECEPCION: TIntegerField
      FieldName = 'ID_GALERIA_RECEPCION'
      Origin = 'ID_GALERIA_RECEPCION'
    end
    object QMCabRepararCOMENTARIOS_CLIENTE: TMemoField
      FieldName = 'COMENTARIOS_CLIENTE'
      Origin = 'COMENTARIOS_CLIENTE'
      BlobType = ftMemo
    end
    object QMCabRepararAUTORIZA_PRESUPUESTO: TSmallintField
      FieldName = 'AUTORIZA_PRESUPUESTO'
      Origin = 'AUTORIZA_PRESUPUESTO'
    end
    object QMCabRepararAUTORIZA_PRUEBAS: TSmallintField
      FieldName = 'AUTORIZA_PRUEBAS'
      Origin = 'AUTORIZA_PRUEBAS'
    end
    object QMCabRepararPIEZAS_DEL_CLIENTE: TSmallintField
      FieldName = 'PIEZAS_DEL_CLIENTE'
      Origin = 'PIEZAS_DEL_CLIENTE'
    end
    object QMCabRepararRECOGER_PIEZAS_SUSTITUIDAS: TSmallintField
      FieldName = 'RECOGER_PIEZAS_SUSTITUIDAS'
      Origin = 'RECOGER_PIEZAS_SUSTITUIDAS'
    end
    object QMCabRepararID_FIRMA: TIntegerField
      FieldName = 'ID_FIRMA'
      Origin = 'ID_FIRMA'
    end
  end
  object QMarca: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_MARCA')
    Left = 200
    Top = 216
  end
  object Qimagenes: TFDQuery
    IndexFieldNames = 'CODIGO'
    MasterSource = DSCabecera
    MasterFields = 'ID_IMAGEN'
    DetailFields = 'CODIGO'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT * FROM SYS_IMAGENES')
    Left = 201
    Top = 282
  end
  object QClientes: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VER_CLIENTES_SIMPLE '
      'WHERE'
      'EMPRESA=:EMPRESA ')
    Left = 200
    Top = 153
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object QClientesEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QClientesCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object QClientesNOMBRE_COMERCIAL: TStringField
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
  end
end
