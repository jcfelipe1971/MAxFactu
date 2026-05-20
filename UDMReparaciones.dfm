object DMReparaciones: TDMReparaciones
  OnCreate = DataModuleCreate
  Height = 487
  Width = 976
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 56
    Top = 64
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 872
    Top = 27
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 872
    Top = 91
  end
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforePost = QCabeceraBeforePost
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_REPAR_CAB_REPARACIONES'
      'WHERE'
      '(EMPRESA=1 AND'
      'EJERCICIO=2025 AND'
      'CANAL=1 AND tercero=9 and '
      'SERIE='#39'A'#39
      ')'
      '')
    Left = 56
    Top = 8
    object QCabeceraIDCABREPARAR: TIntegerField
      DisplayLabel = 'ID Cab. Rep.'
      FieldName = 'IDCABREPARAR'
      Origin = 'IDCABREPARAR'
    end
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
    object QCabeceraCLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object QCabeceraTERCERO: TIntegerField
      DisplayLabel = 'Tercero'
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QCabeceraEQUIPO: TStringField
      DisplayLabel = 'Equipo'
      FieldName = 'EQUIPO'
      Origin = 'EQUIPO'
      Size = 60
    end
    object QCabeceraMARCA: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'MARCA'
      Origin = 'MARCA'
      Size = 60
    end
    object QCabeceraMODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'MODELO'
      Origin = 'MODELO'
      Size = 60
    end
    object QCabeceraNUM_SERIE: TStringField
      DisplayLabel = 'Nro. Serie'
      FieldName = 'NUM_SERIE'
      Origin = 'NUM_SERIE'
      Size = 60
    end
    object QCabeceraCONDICION: TStringField
      DisplayLabel = 'Condicion'
      FieldName = 'CONDICION'
      Origin = 'CONDICION'
      Size = 60
    end
    object QCabeceraOT: TStringField
      DisplayLabel = 'O.T.'
      FieldName = 'OT'
      Origin = 'OT'
      Size = 60
    end
    object QCabeceraTECNICO: TStringField
      DisplayLabel = 'Tecnico'
      FieldName = 'TECNICO'
      Origin = 'TECNICO'
      Size = 60
    end
    object QCabeceraFECHA_AVISO: TSQLTimeStampField
      DisplayLabel = 'Fecha Aviso'
      FieldName = 'FECHA_AVISO'
      Origin = 'FECHA_AVISO'
    end
    object QCabeceraFECHA_ENTRADA: TSQLTimeStampField
      DisplayLabel = 'Fecha Entrada'
      FieldName = 'FECHA_ENTRADA'
      Origin = 'FECHA_ENTRADA'
    end
    object QCabeceraFECHA_SALIDA: TSQLTimeStampField
      DisplayLabel = 'Fecha Salida'
      FieldName = 'FECHA_SALIDA'
      Origin = 'FECHA_SALIDA'
    end
    object QCabeceraOBSERVACIONES_CLIENTE: TMemoField
      DisplayLabel = 'Observ. Cli.'
      FieldName = 'OBSERVACIONES_CLIENTE'
      Origin = 'OBSERVACIONES_CLIENTE'
      BlobType = ftMemo
    end
    object QCabeceraTIPO_ACTUACION: TSmallintField
      DisplayLabel = 'Tipo Act.'
      FieldName = 'TIPO_ACTUACION'
      Origin = 'TIPO_ACTUACION'
    end
    object QCabeceraTRABAJO_REALIZADO: TMemoField
      DisplayLabel = 'Trabajo Realizado'
      FieldName = 'TRABAJO_REALIZADO'
      Origin = 'TRABAJO_REALIZADO'
      BlobType = ftMemo
    end
    object QCabeceraESTADO: TSmallintField
      DisplayLabel = 'Estado'
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
    end
    object QCabeceraCARGO_COSTE: TSmallintField
      DisplayLabel = 'Cargo Coste'
      FieldName = 'CARGO_COSTE'
      Origin = 'CARGO_COSTE'
    end
    object QCabeceraID_NUM_SERIE: TIntegerField
      DisplayLabel = 'ID Nro. Serie'
      FieldName = 'ID_NUM_SERIE'
      Origin = 'ID_NUM_SERIE'
    end
    object QCabeceraTOTAL_COSTE: TFloatField
      DisplayLabel = 'Total Coste'
      FieldName = 'TOTAL_COSTE'
      Origin = 'TOTAL_COSTE'
    end
    object QCabeceraESTADO_REPAR: TSmallintField
      DisplayLabel = 'Estado Rep.'
      FieldName = 'ESTADO_REPAR'
      Origin = 'ESTADO_REPAR'
    end
    object QCabeceraCANAL: TSmallintField
      DisplayLabel = 'Canal'
      FieldName = 'CANAL'
      Origin = 'CANAL'
    end
    object QCabeceraREPARACION: TIntegerField
      DisplayLabel = 'Reparacion'
      FieldName = 'REPARACION'
      Origin = 'REPARACION'
    end
    object QCabeceraID_FICHA_TECNICA: TIntegerField
      DisplayLabel = 'Id Ficha Tec.'
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
    end
    object QCabeceraID_S: TIntegerField
      DisplayLabel = 'ID Doc.'
      FieldName = 'ID_S'
      Origin = 'ID_S'
    end
    object QCabeceraSERIE_DOC: TStringField
      DisplayLabel = 'Serie Doc.'
      FieldName = 'SERIE_DOC'
      Origin = 'SERIE_DOC'
      Size = 10
    end
    object QCabeceraKILOMETROS: TStringField
      DisplayLabel = 'Kilometros'
      FieldName = 'KILOMETROS'
      Origin = 'KILOMETROS'
      Size = 60
    end
    object QCabeceraSERIE: TStringField
      DisplayLabel = 'Serie'
      FieldName = 'SERIE'
      Origin = 'SERIE'
      Size = 10
    end
    object QCabeceraFECHA_PREV_SALIDA: TSQLTimeStampField
      DisplayLabel = 'Fec. prev. Salida'
      FieldName = 'FECHA_PREV_SALIDA'
      Origin = 'FECHA_PREV_SALIDA'
    end
    object QCabeceraCONTACTO_EMAIL: TStringField
      DisplayLabel = 'Email contacto'
      FieldName = 'CONTACTO_EMAIL'
      Origin = 'CONTACTO_EMAIL'
      Size = 100
    end
    object QCabeceraCONTACTO_NOMBRE: TStringField
      DisplayLabel = 'Nombre Contacto'
      FieldName = 'CONTACTO_NOMBRE'
      Origin = 'CONTACTO_NOMBRE'
      Size = 60
    end
    object QCabeceraCONTACTO_TELEFONO: TStringField
      DisplayLabel = 'Tlf. Contacto'
      FieldName = 'CONTACTO_TELEFONO'
      Origin = 'CONTACTO_TELEFONO'
    end
    object QCabeceraKILOMETROS_ENTRADA: TFloatField
      DisplayLabel = 'Kms. entrada'
      FieldName = 'KILOMETROS_ENTRADA'
      Origin = 'KILOMETROS_ENTRADA'
    end
    object QCabeceraSITUACION: TSmallintField
      DisplayLabel = 'Situacion'
      FieldName = 'SITUACION'
      Origin = 'SITUACION'
    end
    object QCabeceraID_S_ORIGEN: TIntegerField
      DisplayLabel = 'Id Doc. Origen'
      FieldName = 'ID_S_ORIGEN'
      Origin = 'ID_S_ORIGEN'
    end
    object QCabeceraPROYECTO: TIntegerField
      DisplayLabel = 'Proyecto'
      FieldName = 'PROYECTO'
      Origin = 'PROYECTO'
    end
    object QCabeceraTIPO: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Origin = 'TIPO'
    end
    object QCabeceraCONTACTO_LATITUD: TFloatField
      DisplayLabel = 'Contacto Latitud'
      FieldName = 'CONTACTO_LATITUD'
      Origin = 'CONTACTO_LATITUD'
    end
    object QCabeceraCONTACTO_LONGITUD: TFloatField
      DisplayLabel = 'Contacto Longitud'
      FieldName = 'CONTACTO_LONGITUD'
      Origin = 'CONTACTO_LONGITUD'
    end
    object QCabeceraCONTACTO_LOCALIDAD: TStringField
      DisplayLabel = 'Contacto Localidad'
      FieldName = 'CONTACTO_LOCALIDAD'
      Origin = 'CONTACTO_LOCALIDAD'
      FixedChar = True
      Size = 8
    end
    object QCabeceraCONTACTO_DIR_NOMBRE: TStringField
      DisplayLabel = 'Copntacto Direccion'
      FieldName = 'CONTACTO_DIR_NOMBRE'
      Origin = 'CONTACTO_DIR_NOMBRE'
      Size = 100
    end
    object QCabeceraCONTACTO_DIR_NOMBRE_2: TStringField
      DisplayLabel = 'Contacto Direccion 2'
      FieldName = 'CONTACTO_DIR_NOMBRE_2'
      Origin = 'CONTACTO_DIR_NOMBRE_2'
      Size = 100
    end
    object QCabeceraHORARIO_1_DESDE: TSQLTimeStampField
      DisplayLabel = 'Horario 1 Desde'
      FieldName = 'HORARIO_1_DESDE'
      Origin = 'HORARIO_1_DESDE'
    end
    object QCabeceraHORARIO_1_HASTA: TSQLTimeStampField
      DisplayLabel = 'Horario 1 Hasta'
      FieldName = 'HORARIO_1_HASTA'
      Origin = 'HORARIO_1_HASTA'
    end
    object QCabeceraHORARIO_2_DESDE: TSQLTimeStampField
      DisplayLabel = 'Horario 2 Desde'
      FieldName = 'HORARIO_2_DESDE'
      Origin = 'HORARIO_2_DESDE'
    end
    object QCabeceraHORARIO_2_HASTA: TSQLTimeStampField
      DisplayLabel = 'Horario 2 Hasta'
      FieldName = 'HORARIO_2_HASTA'
      Origin = 'HORARIO_2_HASTA'
    end
    object QCabeceraDIRECCION_DOCUMENTO: TSmallintField
      DisplayLabel = 'Direccion Doc'
      FieldName = 'DIRECCION_DOCUMENTO'
      Origin = 'DIRECCION_DOCUMENTO'
    end
    object QCabeceraID_REP_RECEPCION: TIntegerField
      DisplayLabel = 'Id Recepcion'
      FieldName = 'ID_REP_RECEPCION'
      Origin = 'ID_REP_RECEPCION'
    end
    object QCabeceraNOMBRE_COMERCIAL: TStringField
      DisplayLabel = 'Nombre Comercial'
      FieldName = 'NOMBRE_COMERCIAL'
      Origin = 'NOMBRE_COMERCIAL'
      Size = 60
    end
    object QCabeceraNOMBRE_R_SOCIAL: TStringField
      DisplayLabel = 'Nombre Social'
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
    end
    object QCabeceraTITULO_ESTADO: TStringField
      DisplayLabel = 'T'#39#237#39'tulo Estado'
      FieldName = 'TITULO_ESTADO'
      Origin = 'TITULO_ESTADO'
      Size = 40
    end
    object QCabeceraTITULO_SITUACION: TStringField
      DisplayLabel = 'Situacion Descripci'#39#243#39'n'
      FieldName = 'TITULO_SITUACION'
      Origin = 'TITULO_SITUACION'
      Size = 40
    end
    object QCabeceraTITULO_TIPO_REPARACION: TStringField
      DisplayLabel = 'Tipo Reparacion'
      FieldName = 'TITULO_TIPO_REPARACION'
      Origin = 'TITULO_TIPO_REPARACION'
      Size = 25
    end
    object QCabeceraTITULO_TIPO_ACTUACION: TStringField
      DisplayLabel = 'Tipo  Actuaci'#39#243#39'n'
      FieldName = 'TITULO_TIPO_ACTUACION'
      Origin = 'TITULO_TIPO_ACTUACION'
      Size = 25
    end
    object QCabeceraTITULO_PROYECTO: TStringField
      DisplayLabel = 'Titulo Proyecto'
      FieldName = 'TITULO_PROYECTO'
      Origin = 'TITULO_PROYECTO'
      Size = 60
    end
    object QCabeceraTITULO_LOCALIDAD: TStringField
      DisplayLabel = 'Titulo Localidad'
      FieldName = 'TITULO_LOCALIDAD'
      Origin = 'TITULO_LOCALIDAD'
      Size = 40
    end
    object QCabeceraCODIGO_POSTAL: TStringField
      DisplayLabel = 'C'#39#243#39'digo Postal'
      FieldName = 'CODIGO_POSTAL'
      Origin = 'CODIGO_POSTAL'
      Size = 10
    end
    object QCabeceraEJERCICIO_ORIGEN: TSmallintField
      DisplayLabel = 'Ejercicio Origen'
      FieldName = 'EJERCICIO_ORIGEN'
      Origin = 'EJERCICIO_ORIGEN'
    end
    object QCabeceraCANAL_ORIGEN: TSmallintField
      DisplayLabel = 'Canal Origen'
      FieldName = 'CANAL_ORIGEN'
      Origin = 'CANAL_ORIGEN'
    end
    object QCabeceraSERIE_ORIGEN: TStringField
      DisplayLabel = 'Serie Origen'
      FieldName = 'SERIE_ORIGEN'
      Origin = 'SERIE_ORIGEN'
      Size = 10
    end
    object QCabeceraTIPO_ORIGEN: TStringField
      DisplayLabel = 'Tipo Origen'
      FieldName = 'TIPO_ORIGEN'
      Origin = 'TIPO_ORIGEN'
      Size = 3
    end
    object QCabeceraRIG_ORIGEN: TIntegerField
      DisplayLabel = 'Rig Origen'
      FieldName = 'RIG_ORIGEN'
      Origin = 'RIG_ORIGEN'
    end
    object QCabeceraEJERCICIO_DESTINO: TSmallintField
      Alignment = taLeftJustify
      DisplayLabel = 'Ejercicio Destino'
      FieldName = 'EJERCICIO_DESTINO'
      Origin = 'EJERCICIO_DESTINO'
    end
    object QCabeceraCANAL_DESTINO: TSmallintField
      DisplayLabel = 'Canal Destino'
      FieldName = 'CANAL_DESTINO'
      Origin = 'CANAL_DESTINO'
    end
    object QCabeceraSERIE_DESTINO: TStringField
      DisplayLabel = 'Serie Destino'
      FieldName = 'SERIE_DESTINO'
      Origin = 'SERIE_DESTINO'
      Size = 10
    end
    object QCabeceraTIPO_DESTINO: TStringField
      DisplayLabel = 'Tipo Destino'
      FieldName = 'TIPO_DESTINO'
      Origin = 'TIPO_DESTINO'
      Size = 3
    end
    object QCabeceraRIG_DESTINO: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Rig Destino'
      FieldName = 'RIG_DESTINO'
      Origin = 'RIG_DESTINO'
    end
    object QCabeceraMATRICULA: TStringField
      DisplayLabel = 'Matricula'
      FieldName = 'MATRICULA'
      Origin = 'MATRICULA'
    end
    object QCabeceraCOMBUSTIBLE: TFloatField
      DisplayLabel = 'Combistible'
      FieldName = 'COMBUSTIBLE'
      Origin = 'COMBUSTIBLE'
    end
    object QCabeceraID_EMPLEADO: TIntegerField
      DisplayLabel = 'Id Empleado'
      FieldName = 'ID_EMPLEADO'
      Origin = 'ID_EMPLEADO'
    end
    object QCabeceraEMPLEADO: TIntegerField
      DisplayLabel = 'Cod. Empleado'
      FieldName = 'EMPLEADO'
      Origin = 'EMPLEADO'
    end
    object QCabeceraNOMBRE_EMPLEADO: TStringField
      DisplayLabel = 'Empleado'
      FieldName = 'NOMBRE_EMPLEADO'
      Origin = 'NOMBRE_EMPLEADO'
      Size = 60
    end
    object QCabeceraFECHA: TSQLTimeStampField
      DisplayLabel = 'Fecha'
      FieldName = 'FECHA'
      Origin = 'FECHA'
    end
    object QCabeceraTESTIGO_AVERIA: TSmallintField
      DisplayLabel = 'Testigo Averia'
      FieldName = 'TESTIGO_AVERIA'
      Origin = 'TESTIGO_AVERIA'
    end
    object QCabeceraESTADO_PLACAS_MATRICULA: TSmallintField
      FieldName = 'ESTADO_PLACAS_MATRICULA'
      Origin = 'ESTADO_PLACAS_MATRICULA'
    end
    object QCabeceraESTADO_CRISTALES: TSmallintField
      FieldName = 'ESTADO_CRISTALES'
      Origin = 'ESTADO_CRISTALES'
    end
    object QCabeceraANTENA: TSmallintField
      FieldName = 'ANTENA'
      Origin = 'ANTENA'
    end
    object QCabeceraPILOTOS_Y_FAROS: TSmallintField
      FieldName = 'PILOTOS_Y_FAROS'
      Origin = 'PILOTOS_Y_FAROS'
    end
    object QCabeceraAPERTURA_PUERTAS_DELANTERAS: TSmallintField
      FieldName = 'APERTURA_PUERTAS_DELANTERAS'
      Origin = 'APERTURA_PUERTAS_DELANTERAS'
    end
    object QCabeceraAPERTURA_PUERTAS_TRASERAS: TSmallintField
      FieldName = 'APERTURA_PUERTAS_TRASERAS'
      Origin = 'APERTURA_PUERTAS_TRASERAS'
    end
    object QCabeceraELEVALUNAS_DELATEROS: TSmallintField
      FieldName = 'ELEVALUNAS_DELATEROS'
      Origin = 'ELEVALUNAS_DELATEROS'
    end
    object QCabeceraELEVALUNAS_TRASEROS: TSmallintField
      FieldName = 'ELEVALUNAS_TRASEROS'
      Origin = 'ELEVALUNAS_TRASEROS'
    end
    object QCabeceraRETROVISORES: TSmallintField
      FieldName = 'RETROVISORES'
      Origin = 'RETROVISORES'
    end
    object QCabeceraCOMENTARIO_ESTADO: TMemoField
      FieldName = 'COMENTARIO_ESTADO'
      Origin = 'COMENTARIO_ESTADO'
      BlobType = ftMemo
    end
    object QCabeceraTRABAJOS_A_REALIZAR: TMemoField
      FieldName = 'TRABAJOS_A_REALIZAR'
      Origin = 'TRABAJOS_A_REALIZAR'
      BlobType = ftMemo
    end
    object QCabeceraID_GALERIA_RECEPCION: TIntegerField
      FieldName = 'ID_GALERIA_RECEPCION'
      Origin = 'ID_GALERIA_RECEPCION'
    end
    object QCabeceraCOMENTARIOS_CLIENTE: TMemoField
      FieldName = 'COMENTARIOS_CLIENTE'
      Origin = 'COMENTARIOS_CLIENTE'
      BlobType = ftMemo
    end
    object QCabeceraAUTORIZA_PRESUPUESTO: TSmallintField
      FieldName = 'AUTORIZA_PRESUPUESTO'
      Origin = 'AUTORIZA_PRESUPUESTO'
    end
    object QCabeceraAUTORIZA_PRUEBAS: TSmallintField
      FieldName = 'AUTORIZA_PRUEBAS'
      Origin = 'AUTORIZA_PRUEBAS'
    end
    object QCabeceraPIEZAS_DEL_CLIENTE: TSmallintField
      FieldName = 'PIEZAS_DEL_CLIENTE'
      Origin = 'PIEZAS_DEL_CLIENTE'
    end
    object QCabeceraRECOGER_PIEZAS_SUSTITUIDAS: TSmallintField
      FieldName = 'RECOGER_PIEZAS_SUSTITUIDAS'
      Origin = 'RECOGER_PIEZAS_SUSTITUIDAS'
    end
    object QCabeceraID_FIRMA: TIntegerField
      FieldName = 'ID_FIRMA'
      Origin = 'ID_FIRMA'
    end
  end
  object FDUDetalle: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO REPAR_DET_REPARACIONES'
      '  (IDCABREPARAR,'
      
        'UNIDADES,ARTICULO,MATERIAL,PRECIO,TOTAL,LINEA,PRECIO_VENTA,TIPO_' +
        'IVA,EMPRESA,DESCUENTO,'
      
        'TITULO_ART,EJERCICIO,CANAL,IMPORTE_DESCUENTO,IMPORTE_IVA,LIQUIDO' +
        ',PORCENTAJE_IVA,ID_DETALLES_E_ORIGEN)'
      'VALUES'
      '  (:IDCABREPARAR,'
      
        ':UNIDADES,:ARTICULO,:MATERIAL,:PRECIO,:TOTAL,:LINEA,:PRECIO_VENT' +
        'A,:TIPO_IVA,:EMPRESA,:DESCUENTO,'
      
        ':TITULO_ART,:EJERCICIO,:CANAL,:IMPORTE_DESCUENTO,:IMPORTE_IVA,:L' +
        'IQUIDO,:PORCENTAJE_IVA,:ID_DETALLES_E_ORIGEN)')
    ModifySQL.Strings = (
      'UPDATE REPAR_DET_REPARACIONES'
      'SET'
      '  UNIDADES=:UNIDADES '
      '  ,ARTICULO=:ARTICULO '
      '  ,MATERIAL=:MATERIAL '
      '  ,PRECIO=:PRECIO '
      '  ,TOTAL=:TOTAL '
      '  ,PRECIO_VENTA=:PRECIO_VENTA '
      '  ,TIPO_IVA=:TIPO_IVA '
      '  ,EMPRESA=:EMPRESA '
      '  ,DESCUENTO=:DESCUENTO '
      '  ,TITULO_ART=:TITULO_ART '
      '  ,EJERCICIO=:EJERCICIO '
      '  ,CANAL=:CANAL '
      '  ,IMPORTE_DESCUENTO=:IMPORTE_DESCUENTO '
      '  ,IMPORTE_IVA=:IMPORTE_IVA '
      '  ,LIQUIDO=:LIQUIDO '
      '  ,PORCENTAJE_IVA=:PORCENTAJE_IVA '
      '  ,ID_DETALLES_E_ORIGEN=:ID_DETALLES_E_ORIGEN '
      'WHERE'
      '  IDCABREPARAR=:IDCABREPARAR AND '
      '  LINEA=:LINEA ')
    DeleteSQL.Strings = (
      'DELETE FROM REPAR_DET_REPARACIONES'
      'WHERE'
      '  IDCABREPARAR=:old_IDCABREPARAR AND '
      '  LINEA=:old_LINEA ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM REPAR_DET_REPARACIONES'
      'WHERE'
      '  IDCABREPARAR=:IDCABREPARAR AND '
      '  LINEA=:LINEA ')
    Left = 136
    Top = 144
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_REPAR_CAB_REPARACIONES'
      '  (IDCABREPARAR,'
      
        'EMPRESA,EJERCICIO,CLIENTE,TERCERO,EQUIPO,MARCA,MODELO,NUM_SERIE,' +
        'CONDICION,OT,'
      
        'TECNICO,FECHA_AVISO,FECHA_ENTRADA,FECHA_SALIDA,OBSERVACIONES_CLI' +
        'ENTE,TIPO_ACTUACION,TRABAJO_REALIZADO,ESTADO,CARGO_COSTE,ID_NUM_' +
        'SERIE,'
      
        'TOTAL_COSTE,ESTADO_REPAR,CANAL,REPARACION,ID_FICHA_TECNICA,ID_S,' +
        'SERIE_DOC,KILOMETROS,SERIE,FECHA_PREV_SALIDA,'
      
        'CONTACTO_EMAIL,CONTACTO_NOMBRE,CONTACTO_TELEFONO,KILOMETROS_ENTR' +
        'ADA,SITUACION,ID_S_ORIGEN,PROYECTO,TIPO,CONTACTO_LATITUD,CONTACT' +
        'O_LONGITUD,'
      
        'CONTACTO_LOCALIDAD,CONTACTO_DIR_NOMBRE,CONTACTO_DIR_NOMBRE_2,HOR' +
        'ARIO_1_DESDE,HORARIO_1_HASTA,HORARIO_2_DESDE,HORARIO_2_HASTA,DIR' +
        'ECCION_DOCUMENTO,ID_REP_RECEPCION,NOMBRE_COMERCIAL,'
      
        'NOMBRE_R_SOCIAL,TITULO_ESTADO,TITULO_SITUACION,TITULO_TIPO_REPAR' +
        'ACION,TITULO_TIPO_ACTUACION,TITULO_PROYECTO,TITULO_LOCALIDAD,COD' +
        'IGO_POSTAL,EJERCICIO_ORIGEN,CANAL_ORIGEN,'
      
        'SERIE_ORIGEN,TIPO_ORIGEN,RIG_ORIGEN,EJERCICIO_DESTINO,CANAL_DEST' +
        'INO,SERIE_DESTINO,TIPO_DESTINO,RIG_DESTINO,MATRICULA)'
      'VALUES'
      '  (:IDCABREPARAR,'
      
        ':EMPRESA,:EJERCICIO,:CLIENTE,:TERCERO,:EQUIPO,:MARCA,:MODELO,:NU' +
        'M_SERIE,:CONDICION,:OT,'
      
        ':TECNICO,:FECHA_AVISO,:FECHA_ENTRADA,:FECHA_SALIDA,:OBSERVACIONE' +
        'S_CLIENTE,:TIPO_ACTUACION,:TRABAJO_REALIZADO,:ESTADO,:CARGO_COST' +
        'E,:ID_NUM_SERIE,'
      
        ':TOTAL_COSTE,:ESTADO_REPAR,:CANAL,:REPARACION,:ID_FICHA_TECNICA,' +
        ':ID_S,:SERIE_DOC,:KILOMETROS,:SERIE,:FECHA_PREV_SALIDA,'
      
        ':CONTACTO_EMAIL,:CONTACTO_NOMBRE,:CONTACTO_TELEFONO,:KILOMETROS_' +
        'ENTRADA,:SITUACION,:ID_S_ORIGEN,:PROYECTO,:TIPO,:CONTACTO_LATITU' +
        'D,:CONTACTO_LONGITUD,'
      
        ':CONTACTO_LOCALIDAD,:CONTACTO_DIR_NOMBRE,:CONTACTO_DIR_NOMBRE_2,' +
        ':HORARIO_1_DESDE,:HORARIO_1_HASTA,:HORARIO_2_DESDE,:HORARIO_2_HA' +
        'STA,:DIRECCION_DOCUMENTO,:ID_REP_RECEPCION,:NOMBRE_COMERCIAL,'
      
        ':NOMBRE_R_SOCIAL,:TITULO_ESTADO,:TITULO_SITUACION,:TITULO_TIPO_R' +
        'EPARACION,:TITULO_TIPO_ACTUACION,:TITULO_PROYECTO,:TITULO_LOCALI' +
        'DAD,:CODIGO_POSTAL,:EJERCICIO_ORIGEN,:CANAL_ORIGEN,'
      
        ':SERIE_ORIGEN,:TIPO_ORIGEN,:RIG_ORIGEN,:EJERCICIO_DESTINO,:CANAL' +
        '_DESTINO,:SERIE_DESTINO,:TIPO_DESTINO,:RIG_DESTINO,:MATRICULA)')
    ModifySQL.Strings = (
      'UPDATE VER_REPAR_CAB_REPARACIONES'
      'SET'
      '  EMPRESA=:EMPRESA '
      '  ,EJERCICIO=:EJERCICIO '
      '  ,CLIENTE=:CLIENTE '
      '  ,TERCERO=:TERCERO '
      '  ,EQUIPO=:EQUIPO '
      '  ,MARCA=:MARCA '
      '  ,MODELO=:MODELO '
      '  ,NUM_SERIE=:NUM_SERIE '
      '  ,CONDICION=:CONDICION '
      '  ,OT=:OT '
      '  ,TECNICO=:TECNICO '
      '  ,FECHA_AVISO=:FECHA_AVISO '
      '  ,FECHA_ENTRADA=:FECHA_ENTRADA '
      '  ,FECHA_SALIDA=:FECHA_SALIDA '
      '  ,OBSERVACIONES_CLIENTE=:OBSERVACIONES_CLIENTE '
      '  ,TIPO_ACTUACION=:TIPO_ACTUACION '
      '  ,TRABAJO_REALIZADO=:TRABAJO_REALIZADO '
      '  ,ESTADO=:ESTADO '
      '  ,CARGO_COSTE=:CARGO_COSTE '
      '  ,ID_NUM_SERIE=:ID_NUM_SERIE '
      '  ,TOTAL_COSTE=:TOTAL_COSTE '
      '  ,ESTADO_REPAR=:ESTADO_REPAR '
      '  ,CANAL=:CANAL '
      '  ,REPARACION=:REPARACION '
      '  ,ID_FICHA_TECNICA=:ID_FICHA_TECNICA '
      '  ,ID_S=:ID_S '
      '  ,SERIE_DOC=:SERIE_DOC '
      '  ,KILOMETROS=:KILOMETROS '
      '  ,SERIE=:SERIE '
      '  ,FECHA_PREV_SALIDA=:FECHA_PREV_SALIDA '
      '  ,CONTACTO_EMAIL=:CONTACTO_EMAIL '
      '  ,CONTACTO_NOMBRE=:CONTACTO_NOMBRE '
      '  ,CONTACTO_TELEFONO=:CONTACTO_TELEFONO '
      '  ,KILOMETROS_ENTRADA=:KILOMETROS_ENTRADA '
      '  ,SITUACION=:SITUACION '
      '  ,ID_S_ORIGEN=:ID_S_ORIGEN '
      '  ,PROYECTO=:PROYECTO '
      '  ,TIPO=:TIPO '
      '  ,CONTACTO_LATITUD=:CONTACTO_LATITUD '
      '  ,CONTACTO_LONGITUD=:CONTACTO_LONGITUD '
      '  ,CONTACTO_LOCALIDAD=:CONTACTO_LOCALIDAD '
      '  ,CONTACTO_DIR_NOMBRE=:CONTACTO_DIR_NOMBRE '
      '  ,CONTACTO_DIR_NOMBRE_2=:CONTACTO_DIR_NOMBRE_2 '
      '  ,HORARIO_1_DESDE=:HORARIO_1_DESDE '
      '  ,HORARIO_1_HASTA=:HORARIO_1_HASTA '
      '  ,HORARIO_2_DESDE=:HORARIO_2_DESDE '
      '  ,HORARIO_2_HASTA=:HORARIO_2_HASTA '
      '  ,DIRECCION_DOCUMENTO=:DIRECCION_DOCUMENTO '
      '  ,ID_REP_RECEPCION=:ID_REP_RECEPCION '
      '  ,NOMBRE_COMERCIAL=:NOMBRE_COMERCIAL '
      '  ,NOMBRE_R_SOCIAL=:NOMBRE_R_SOCIAL '
      '  ,TITULO_ESTADO=:TITULO_ESTADO '
      '  ,TITULO_SITUACION=:TITULO_SITUACION '
      '  ,TITULO_TIPO_REPARACION=:TITULO_TIPO_REPARACION '
      '  ,TITULO_TIPO_ACTUACION=:TITULO_TIPO_ACTUACION '
      '  ,TITULO_PROYECTO=:TITULO_PROYECTO '
      '  ,TITULO_LOCALIDAD=:TITULO_LOCALIDAD '
      '  ,CODIGO_POSTAL=:CODIGO_POSTAL '
      '  ,EJERCICIO_ORIGEN=:EJERCICIO_ORIGEN '
      '  ,CANAL_ORIGEN=:CANAL_ORIGEN '
      '  ,SERIE_ORIGEN=:SERIE_ORIGEN '
      '  ,TIPO_ORIGEN=:TIPO_ORIGEN '
      '  ,RIG_ORIGEN=:RIG_ORIGEN '
      '  ,EJERCICIO_DESTINO=:EJERCICIO_DESTINO '
      '  ,CANAL_DESTINO=:CANAL_DESTINO '
      '  ,SERIE_DESTINO=:SERIE_DESTINO '
      '  ,TIPO_DESTINO=:TIPO_DESTINO '
      '  ,RIG_DESTINO=:RIG_DESTINO '
      '  ,MATRICULA=:MATRICULA '
      'WHERE'
      '  IDCABREPARAR=:IDCABREPARAR ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_REPAR_CAB_REPARACIONES'
      'WHERE'
      '  IDCABREPARAR=:old_IDCABREPARAR ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_REPAR_CAB_REPARACIONES'
      'WHERE'
      '  IDCABREPARAR=:IDCABREPARAR ')
    Left = 136
    Top = 8
  end
  object QDetalle: TFDQuery
    OnNewRecord = QDetalleNewRecord
    IndexFieldNames = 'IDCABREPARAR'
    MasterSource = DSCabecera
    MasterFields = 'IDCABREPARAR'
    DetailFields = 'IDCABREPARAR'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUDetalle
    SQL.Strings = (
      'SELECT * FROM REPAR_DET_REPARACIONES'
      'WHERE'
      'IDCABREPARAR = :IDCABREPARAR'
      'ORDER BY LINEA')
    Left = 56
    Top = 144
    ParamData = <
      item
        Name = 'IDCABREPARAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1119
      end>
    object QDetalleIDCABREPARAR: TIntegerField
      DisplayLabel = 'ID Cab. Rep.'
      FieldName = 'IDCABREPARAR'
      Origin = 'IDCABREPARAR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDetalleUNIDADES: TFloatField
      DisplayLabel = 'Uds.'
      FieldName = 'UNIDADES'
      Origin = 'UNIDADES'
      Required = True
    end
    object QDetalleARTICULO: TStringField
      DisplayLabel = 'Articulo'
      FieldName = 'ARTICULO'
      Origin = 'ARTICULO'
      Required = True
      OnChange = QDetalleARTICULOChange
      Size = 15
    end
    object QDetalleMATERIAL: TStringField
      DisplayLabel = 'Material'
      FieldName = 'MATERIAL'
      Origin = 'MATERIAL'
      Required = True
      Size = 60
    end
    object QDetallePRECIO: TFloatField
      DisplayLabel = 'Precio'
      FieldName = 'PRECIO'
      Origin = 'PRECIO'
      Required = True
    end
    object QDetalleTOTAL: TFloatField
      DisplayLabel = 'Total'
      FieldName = 'TOTAL'
      Origin = 'TOTAL'
      Required = True
    end
    object QDetalleLINEA: TSmallintField
      DisplayLabel = 'Linea'
      FieldName = 'LINEA'
      Origin = 'LINEA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QDetallePRECIO_VENTA: TFloatField
      DisplayLabel = 'Precio Venta'
      FieldName = 'PRECIO_VENTA'
      Origin = 'PRECIO_VENTA'
      Required = True
    end
    object QDetalleTIPO_IVA: TSmallintField
      DisplayLabel = 'Tipo IVA'
      FieldName = 'TIPO_IVA'
      Origin = 'TIPO_IVA'
      Required = True
    end
    object QDetalleEMPRESA: TSmallintField
      DisplayLabel = 'Empresa'
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      Required = True
    end
    object QDetalleDESCUENTO: TCurrencyField
      DisplayLabel = 'Desc.'
      FieldName = 'DESCUENTO'
      Origin = 'DESCUENTO'
      Required = True
      DisplayFormat = '0.00%'
      currency = False
    end
    object QDetalleTITULO_ART: TStringField
      DisplayLabel = 'T'#39#237#39'tulo Art'#39#237#39'culo'
      FieldName = 'TITULO_ART'
      Origin = 'TITULO_ART'
      Required = True
      Size = 256
    end
    object QDetalleEJERCICIO: TSmallintField
      DisplayLabel = 'Ejercicio'
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
      Required = True
    end
    object QDetalleCANAL: TSmallintField
      DisplayLabel = 'Canal'
      FieldName = 'CANAL'
      Origin = 'CANAL'
      Required = True
    end
    object QDetalleIMPORTE_DESCUENTO: TFloatField
      DisplayLabel = 'Importe Dto.'
      FieldName = 'IMPORTE_DESCUENTO'
      Origin = 'IMPORTE_DESCUENTO'
      Required = True
    end
    object QDetalleIMPORTE_IVA: TFloatField
      DisplayLabel = 'Importe IVA'
      FieldName = 'IMPORTE_IVA'
      Origin = 'IMPORTE_IVA'
      Required = True
    end
    object QDetalleLIQUIDO: TFloatField
      FieldName = 'LIQUIDO'
      Origin = 'LIQUIDO'
      Required = True
    end
    object QDetallePORCENTAJE_IVA: TCurrencyField
      FieldName = 'PORCENTAJE_IVA'
      Origin = 'PORCENTAJE_IVA'
      Required = True
      DisplayFormat = '0.00%'
      currency = False
    end
    object QDetalleID_DETALLES_E_ORIGEN: TIntegerField
      FieldName = 'ID_DETALLES_E_ORIGEN'
      Origin = 'ID_DETALLES_E_ORIGEN'
      Required = True
    end
  end
  object QDirecciones: TFDQuery
    IndexFieldNames = 'TERCERO'
    MasterSource = DSCabecera
    MasterFields = 'TERCERO'
    DetailFields = 'TERCERO'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT *'
      'FROM SYS_TERCEROS_DIRECCIONES'
      'WHERE '
      'TERCERO=:TERCERO ')
    Left = 344
    Top = 96
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 9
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
    object QDireccionesBANCO: TSmallintField
      FieldName = 'BANCO'
      Origin = 'BANCO'
      Required = True
    end
    object QDireccionesDIR_COMPLETA: TStringField
      FieldName = 'DIR_COMPLETA'
      Origin = 'DIR_COMPLETA'
      Size = 68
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
  end
  object QProyectos: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT *'
      'FROM EMP_PROYECTOS'
      'where empresa=:empresa '
      '')
    Left = 440
    Top = 96
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
  end
  object QSituacionReparacion: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT SITUACION, TITULO FROM REPAR_SITUACIONES '
      ' ORDER BY SITUACION ')
    Left = 256
    Top = 184
  end
  object QTipoReparacion: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT TIPO,TITULO  FROM SYS_TIPO_REPARACION '
      ' ORDER BY TIPO ')
    Left = 400
    Top = 184
    object QTipoReparacionTIPO: TIntegerField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QTipoReparacionTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 25
    end
  end
  object QLocalidades: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      ' select * from VER_LOCALIDADES'
      ' where C_PAIS =:C_PAIS and IDIOMA=:IDIOMA')
    Left = 520
    Top = 184
    ParamData = <
      item
        Name = 'C_PAIS'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 3
        Value = Null
      end
      item
        Name = 'IDIOMA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 3
      end>
  end
  object QFirmas: TFDQuery
    MasterSource = DSCabecera
    MasterFields = 'IDCABREPARAR'
    DetailFields = 'ID_DOC'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT *  FROM GES_FIRMAS'
      'WHERE'
      'TIPO = '#39'REP'#39' AND'
      'ID_DOC = :IDCABREPARAR AND'
      'OCTET_LENGTH(COALESCE(FIRMA, '#39#39')) > 10'
      'ORDER BY ID_FIRMA')
    Left = 520
    Top = 112
    ParamData = <
      item
        Name = 'IDCABREPARAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object QFirmasID_FIRMA: TIntegerField
      FieldName = 'ID_FIRMA'
      Origin = 'ID_FIRMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QFirmasEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      Required = True
    end
    object QFirmasTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Required = True
      Size = 3
    end
    object QFirmasID_DOC: TIntegerField
      FieldName = 'ID_DOC'
      Origin = 'ID_DOC'
      Required = True
    end
    object QFirmasNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Required = True
      Size = 60
    end
    object QFirmasNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
      Required = True
    end
    object QFirmasFECHA: TSQLTimeStampField
      FieldName = 'FECHA'
      Origin = 'FECHA'
      Required = True
    end
    object QFirmasFIRMA: TBlobField
      FieldName = 'FIRMA'
      Origin = 'FIRMA'
    end
    object QFirmasCOMENTARIO: TMemoField
      FieldName = 'COMENTARIO'
      Origin = 'COMENTARIO'
      BlobType = ftMemo
    end
    object QFirmasFORMATO: TStringField
      FieldName = 'FORMATO'
      Origin = 'FORMATO'
      Required = True
      Size = 5
    end
    object QFirmasDISPOSITIVO: TStringField
      FieldName = 'DISPOSITIVO'
      Origin = 'DISPOSITIVO'
      Required = True
      Size = 31
    end
  end
  object QTipoActuacion: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_TIPO_ACTUACION')
    Left = 608
    Top = 120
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
    Left = 256
    Top = 257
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
  object QSeries: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_SERIES')
    Left = 336
    Top = 264
  end
  object QTareas: TFDQuery
    OnNewRecord = QTareasNewRecord
    IndexFieldNames = 'EMPRESA;EJERCICIO;CANAL;SERIE;REPARACION'
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA;EJERCICIO;CANAL;SERIE;REPARACION'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      '  SELECT'
      '  *'
      'FROM PRO_REP_TAREA'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  EJERCICIO=:EJERCICIO AND '
      '  CANAL=:CANAL AND '
      '  SERIE=:SERIE AND '
      '  REPARACION=:REPARACION'
      'ORDER BY LINEA_TAREA'
      '')
    Left = 56
    Top = 336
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
        Name = 'REPARACION'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object QTareasEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QTareasEJERCICIO: TSmallintField
      FieldName = 'EJERCICIO'
      Origin = 'EJERCICIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QTareasCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QTareasSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'SERIE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object QTareasREPARACION: TIntegerField
      FieldName = 'REPARACION'
      Origin = 'REPARACION'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QTareasIDCABREPARACION: TIntegerField
      FieldName = 'IDCABREPARACION'
      Origin = 'IDCABREPARACION'
      Required = True
    end
    object QTareasLINEA_TAREA: TSmallintField
      FieldName = 'LINEA_TAREA'
      Origin = 'LINEA_TAREA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object QTareasTAREA: TStringField
      FieldName = 'TAREA'
      Origin = 'TAREA'
      Required = True
      Size = 60
    end
    object QTareasTIPOTAREA: TStringField
      FieldName = 'TIPOTAREA'
      Origin = 'TIPOTAREA'
      Required = True
      OnChange = QTareasTIPOTAREAChange
      Size = 3
    end
    object QTareasCOMENTARIO: TMemoField
      FieldName = 'COMENTARIO'
      Origin = 'COMENTARIO'
      BlobType = ftMemo
    end
    object QTareasRECURSO: TStringField
      FieldName = 'RECURSO'
      Origin = 'RECURSO'
      Required = True
      Size = 5
    end
    object QTareasCANTIDAD: TFloatField
      FieldName = 'CANTIDAD'
      Origin = 'CANTIDAD'
    end
    object QTareasPRE_COS_UNI_PRE: TFloatField
      FieldName = 'PRE_COS_UNI_PRE'
      Origin = 'PRE_COS_UNI_PRE'
    end
    object QTareasTOTAL_VAR_PRE: TFloatField
      FieldName = 'TOTAL_VAR_PRE'
      Origin = 'TOTAL_VAR_PRE'
    end
    object QTareasPRECIO_FIJO_PRE: TFloatField
      FieldName = 'PRECIO_FIJO_PRE'
      Origin = 'PRECIO_FIJO_PRE'
    end
    object QTareasTOTAL_PRE: TFloatField
      FieldName = 'TOTAL_PRE'
      Origin = 'TOTAL_PRE'
    end
    object QTareasPRE_COS_UNI_REAL: TFloatField
      FieldName = 'PRE_COS_UNI_REAL'
      Origin = 'PRE_COS_UNI_REAL'
    end
    object QTareasTOTAL_VAR_REAL: TFloatField
      FieldName = 'TOTAL_VAR_REAL'
      Origin = 'TOTAL_VAR_REAL'
    end
    object QTareasPRECIO_FIJO_REAL: TFloatField
      FieldName = 'PRECIO_FIJO_REAL'
      Origin = 'PRECIO_FIJO_REAL'
    end
    object QTareasTOTAL_REAL: TFloatField
      FieldName = 'TOTAL_REAL'
      Origin = 'TOTAL_REAL'
    end
    object QTareasESTADO: TSmallintField
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
    end
    object QTareasFECHA_FIN_TAREA: TSQLTimeStampField
      FieldName = 'FECHA_FIN_TAREA'
      Origin = 'FECHA_FIN_TAREA'
    end
    object QTareasIDENTIFICADOR: TIntegerField
      FieldName = 'IDENTIFICADOR'
      Origin = 'IDENTIFICADOR'
    end
    object QTareasENTRADA: TIntegerField
      FieldName = 'ENTRADA'
      Origin = 'ENTRADA'
    end
    object QTareasCANTIDAD_UTIL: TFloatField
      FieldName = 'CANTIDAD_UTIL'
      Origin = 'CANTIDAD_UTIL'
    end
    object QTareasTIEMPO: TFloatField
      FieldName = 'TIEMPO'
      Origin = 'TIEMPO'
    end
    object QTareasTIEMPO_UTIL: TFloatField
      FieldName = 'TIEMPO_UTIL'
      Origin = 'TIEMPO_UTIL'
    end
    object QTareasTOTAL_IMP: TFloatField
      FieldName = 'TOTAL_IMP'
      Origin = 'TOTAL_IMP'
    end
    object QTareasPRECIO_IMP: TFloatField
      FieldName = 'PRECIO_IMP'
      Origin = 'PRECIO_IMP'
    end
    object QTareasTOTAL: TFloatField
      FieldName = 'TOTAL'
      Origin = 'TOTAL'
    end
    object QTareasTOTAL_HORAS: TFloatField
      FieldName = 'TOTAL_HORAS'
      Origin = 'TOTAL_HORAS'
    end
    object QTareasTIEMPO_PRODUCCION: TStringField
      FieldName = 'TIEMPO_PRODUCCION'
      Origin = 'TIEMPO_PRODUCCION'
    end
    object QTareasFECHA_INICIO_TAREA: TSQLTimeStampField
      FieldName = 'FECHA_INICIO_TAREA'
      Origin = 'FECHA_INICIO_TAREA'
    end
    object QTareasSECCION: TStringField
      FieldName = 'SECCION'
      Origin = 'SECCION'
      FixedChar = True
      Size = 3
    end
    object QTareasPRODUCIENDO: TSmallintField
      FieldName = 'PRODUCIENDO'
      Origin = 'PRODUCIENDO'
    end
    object QTareasSITUACION: TSmallintField
      FieldName = 'SITUACION'
      Origin = 'SITUACION'
    end
  end
  object QEmpleados: TFDQuery
    OnNewRecord = QEmpleadosNewRecord
    IndexFieldNames = 'IDCABREPARAR'
    MasterSource = DSCabecera
    MasterFields = 'IDCABREPARAR'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT'
      '  *'
      'FROM REPAR_CAB_EMPLEADOS'
      'WHERE'
      '  IDCABREPARAR = :IDCABREPARACION'
      'ORDER BY LINEA_TAREA, EMPLEADO'
      '')
    Left = 296
    Top = 352
    ParamData = <
      item
        Name = 'IDCABREPARACION'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object QEmpleadosIDCABREPARAR: TIntegerField
      FieldName = 'IDCABREPARAR'
      Origin = 'IDCABREPARAR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QEmpleadosEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      Required = True
    end
    object QEmpleadosEMPLEADO: TIntegerField
      FieldName = 'EMPLEADO'
      Origin = 'EMPLEADO'
      Required = True
    end
    object QEmpleadosID_EMPLEADO: TIntegerField
      FieldName = 'ID_EMPLEADO'
      Origin = 'ID_EMPLEADO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QEmpleadosLINEA_TAREA: TSmallintField
      FieldName = 'LINEA_TAREA'
      Origin = 'LINEA_TAREA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QEmpleadosTITULO: TStringField
      FieldKind = fkCalculated
      FieldName = 'TITULO'
      OnGetText = QEmpleadosTITULOGetText
      Calculated = True
    end
  end
  object QTiposTareas: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT TAREA,TITULO FROM PRO_SYS_TAREAS')
    Left = 392
    Top = 352
    object QTiposTareasTAREA: TStringField
      FieldName = 'TAREA'
      Origin = 'TAREA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object QTiposTareasTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Required = True
      Size = 40
    end
  end
  object QEmpleadosMostrar: TFDQuery
    IndexFieldNames = 'EMPRESA'
    MasterSource = DSCabecera
    MasterFields = 'EMPRESA'
    DetailFields = 'EMPRESA'
    Connection = DMMain.DB
    SQL.Strings = (
      
        'select EMPRESA,EMPLEADO,TERCERO,TITULO,ID_EMPLEADO from VER_EMPL' +
        'EADOS_EF'
      'where empresa=:empresa')
    Left = 496
    Top = 352
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object QEmpleadosMostrarEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QEmpleadosMostrarEMPLEADO: TIntegerField
      FieldName = 'EMPLEADO'
      Origin = 'EMPLEADO'
    end
    object QEmpleadosMostrarTERCERO: TIntegerField
      FieldName = 'TERCERO'
      Origin = 'TERCERO'
    end
    object QEmpleadosMostrarTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 60
    end
    object QEmpleadosMostrarID_EMPLEADO: TIntegerField
      FieldName = 'ID_EMPLEADO'
      Origin = 'ID_EMPLEADO'
    end
  end
  object frxReport1: TfrxReport
    Version = '2023.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45698.367992500000000000
    ReportOptions.LastChange = 45758.465054583300000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 744
    Top = 288
    Datasets = <
      item
        DataSet = DMMain.frxDBQDatosEmpresa
        DataSetName = 'frxDBQDatosEmpresa'
      end
      item
        DataSet = frxDBQCabecera
        DataSetName = 'frxDBQCabecera'
      end
      item
        DataSet = frxDBQDirecciones
        DataSetName = 'frxDBQDirecciones'
      end
      item
        DataSet = frxDBQTerceros
        DataSetName = 'frxDBQTerceros'
      end
      item
        DataSet = frxDBQDetalle
        DataSetName = 'frxDBQDetalle'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Band8: TfrxColumnHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 314.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 385.322820000000000000
          Top = 54.236240000000000000
          Width = 326.000000000000000000
          Height = 202.574830000000000000
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 20.000000000000000000
          Top = 295.677180000000000000
          Width = 71.000000000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Referencia')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 91.000000000000000000
          Top = 295.677180000000000000
          Width = 323.409400000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Concepto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 414.086580000000000000
          Top = 295.677180000000000000
          Width = 61.000000000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '% IVA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 643.000000000000000000
          Top = 295.677180000000000000
          Width = 74.000000000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 590.000000000000000000
          Top = 295.677180000000000000
          Width = 53.000000000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dto.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Picture2: TfrxPictureView
          AllowVectorExport = True
          Left = 89.000000000000000000
          Width = 211.000000000000000000
          Height = 98.000000000000000000
          OnBeforePrint = 'Picture2OnBeforePrint'
          DataField = 'IMAGEN'
          DataSet = DMMain.frxDBQDatosEmpresa
          DataSetName = 'frxDBQDatosEmpresa'
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 376.275820000000000000
          Top = -4.756030000000000000
          Width = 229.165430000000000000
          Height = 24.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            'Orden de Reparaci'#243'n')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 476.086580000000000000
          Top = 295.677180000000000000
          Width = 57.000000000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Cantidad')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 621.763760000000000000
          Top = -3.779530000000000000
          Width = 82.000000000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Color = clGray
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#193'G. [Page#]/[TotalPages#]')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDSCabeceraTITULO_EMPRESA: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 98.488250000000000000
          Width = 366.614410000000000000
          Height = 18.897650000000000000
          DataField = 'TITULO'
          DataSet = DMMain.frxDBQDatosEmpresa
          DataSetName = 'frxDBQDatosEmpresa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQDatosEmpresa."TITULO"]')
          ParentFont = False
        end
        object frxDBQFacturaCabeceraDIR_COMPLETA: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 166.299320000000000000
          Width = 366.614410000000000000
          Height = 60.472480000000000000
          DataField = 'DIR_COMPLETA'
          DataSet = frxDBQDirecciones
          DataSetName = 'frxDBQDirecciones'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQDirecciones."DIR_COMPLETA"]')
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 381.732530000000000000
          Top = 26.456710000000000000
          Width = 25.866110000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            'N'#186)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 405.189240000000000000
          Top = 26.456710000000000000
          Width = 88.070810000000000000
          Height = 20.000000000000000000
          OnBeforePrint = 'Memo13OnBeforePrint'
          DataField = 'OT'
          DataSet = frxDBQCabecera
          DataSetName = 'frxDBQCabecera'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQCabecera."OT"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBQTercerosPAIS_DIRECCION: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 391.512060000000000000
          Top = 132.283550000000000000
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          DataField = 'PAIS_DIRECCION'
          DataSet = frxDBQTerceros
          DataSetName = 'frxDBQTerceros'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQTerceros."PAIS_DIRECCION"]')
        end
        object frxDBQTercerosTELEFONO01: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 479.220780000000000000
          Top = 149.181200000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          DataField = 'TELEFONO01'
          DataSet = frxDBQTerceros
          DataSetName = 'frxDBQTerceros'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQTerceros."TELEFONO01"]')
        end
        object frxDBQTercerosTELEFONO02: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 476.661720000000000000
          Top = 168.078850000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          DataField = 'TELEFONO02'
          DataSet = frxDBQTerceros
          DataSetName = 'frxDBQTerceros'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQTerceros."TELEFONO02"]')
        end
        object frxDBQTercerosEMAIL: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 450.512060000000000000
          Top = 185.976500000000000000
          Width = 253.228509999999000000
          Height = 18.897650000000000000
          DataField = 'EMAIL'
          DataSet = frxDBQTerceros
          DataSetName = 'frxDBQTerceros'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQTerceros."EMAIL"]')
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 234.330860000000000000
          Width = 93.897650000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 491.338900000000000000
          Top = 234.330860000000000000
          Width = 182.559060000000000000
          Height = 20.000000000000000000
          OnBeforePrint = 'Memo13OnBeforePrint'
          DataField = 'CLIENTE'
          DataSet = frxDBQCabecera
          DataSetName = 'frxDBQCabecera'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQCabecera."CLIENTE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 533.031850000000000000
          Top = 294.803340000000000000
          Width = 57.000000000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Precio')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBQCabeceraNOMBRE_COMERCIAL: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 393.071120000000000000
          Top = 60.472480000000000000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          DataField = 'NOMBRE_COMERCIAL'
          DataSet = frxDBQCabecera
          DataSetName = 'frxDBQCabecera'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQCabecera."NOMBRE_COMERCIAL"]')
          ParentFont = False
        end
        object frxDBQTercerosNIF: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 449.102660000000000000
          Top = 77.370130000000000000
          Width = 241.889920000000000000
          Height = 18.897650000000000000
          DataField = 'NIF'
          DataSet = frxDBQTerceros
          DataSetName = 'frxDBQTerceros'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQTerceros."NIF"]')
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 393.850650000000000000
          Top = 75.590600000000000000
          Width = 56.102350000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            'CIF/DNI :')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBQTercerosDIR_NOMBRE: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 393.071120000000000000
          Top = 95.267780000000000000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          DataField = 'DIR_NOMBRE'
          DataSet = frxDBQTerceros
          DataSetName = 'frxDBQTerceros'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQTerceros."DIR_NOMBRE"]')
        end
        object frxDBQTercerosCODIGO_POSTAL: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 393.071120000000000000
          Top = 113.385900000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'CODIGO_POSTAL'
          DataSet = frxDBQTerceros
          DataSetName = 'frxDBQTerceros'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQTerceros."CODIGO_POSTAL"]')
        end
        object frxDBQTercerosTIT_LOCALIDAD: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 476.220780000000000000
          Top = 113.606370000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          DataField = 'TIT_LOCALIDAD'
          DataSet = frxDBQTerceros
          DataSetName = 'frxDBQTerceros'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQTerceros."TIT_LOCALIDAD"]')
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 392.071120000000000000
          Top = 147.401670000000000000
          Width = 82.559060000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            'TELEFONO :')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 393.071120000000000000
          Top = 166.299320000000000000
          Width = 82.559060000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            'TELEFONO 2:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 393.071120000000000000
          Top = 185.196970000000000000
          Width = 52.322820000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            'EMAIL:')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBQCabeceraFECHA_ENTRADA: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 28.236240000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'FECHA_ENTRADA'
          DataSet = frxDBQCabecera
          DataSetName = 'frxDBQCabecera'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQCabecera."FECHA_ENTRADA"]')
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 514.016080000000000000
          Top = 26.456710000000000000
          Width = 48.543290000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            'FECHA:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 18.897650000000000000
          Top = 113.385900000000000000
          Width = 33.425170000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            'CIF:')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBQDatosEmpresaNIF: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 55.252010000000000000
          Top = 113.944960000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          DataField = 'NIF'
          DataSet = DMMain.frxDBQDatosEmpresa
          DataSetName = 'frxDBQDatosEmpresa'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQDatosEmpresa."NIF"]')
        end
      end
      object PieDe_p_gina1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 256.000000000000000000
        Top = 506.457020000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'PieDe_p_gina1OnBeforePrint'
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 629.000000000000000000
          Top = 1.000000000000000000
          Width = 106.000000000000000000
          Height = 19.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'TOTAL '#8364)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 20.000000000000000000
          Top = 1.000000000000000000
          Width = 131.811070000000000000
          Height = 19.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'TOTAL BRUTO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 522.267780000000000000
          Top = 1.000000000000000000
          Width = 107.000000000000000000
          Height = 19.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '% IVA ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 152.440940000000000000
          Top = 1.000000000000000000
          Width = 117.133890000000000000
          Height = 19.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'DTO. APLICADO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 269.574830000000000000
          Top = 1.000000000000000000
          Width = 124.472480000000000000
          Height = 19.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'PORTES')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 394.047310000000000000
          Top = 1.000000000000000000
          Width = 128.220470000000000000
          Height = 19.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'B. IMPONIBLE')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 222.992270000000000000
          Top = 147.401670000000000000
          Width = 113.000000000000000000
          Height = 14.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Frame.Width = 1.500000000000000000
          Memo.UTF8W = (
            'Firma del Taller:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 539.370440000000000000
          Top = 147.889920000000000000
          Width = 113.000000000000000000
          Height = 14.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Color = clGray
          Frame.Typ = []
          Frame.Width = 1.500000000000000000
          Memo.UTF8W = (
            'Firma del Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 211.535560000000000000
          Width = 701.661410000000000000
          Height = 43.559060000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = -2147483640
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            
              'PROTECCI'#195#8220'N DATOS: Reglamento Europeo de Protecci'#195#179'n de Datos 20' +
              '16/679 y Ley Org'#195#161'nica 3/2018 de Protecci'#195#179'n de Datos Personales' +
              ' y Garant'#195#173'a de los Derechos Digitales: Responsable: VCV AUTOMOC' +
              'I'#195#8220'N S.L.; Finalidad: Facturaci'#195#179'n del servicio solicitado; Legi' +
              'timaci'#195#179'n: Relaci'#195#179'n contractual y/o consentimiento; Conservaci'#195 +
              #179'n: Sus datos se conservar'#195#161'n mientras se mantenga la relaci'#195#179'n ' +
              'o durante los a'#195#177'os necesarios para cumplir con las obligaciones' +
              ' legales; Destinatarios: Los datos no se ceder'#195#161'n salvo que sea ' +
              'necesario para la realizaci'#195#179'n del servicio o por obligaci'#195#179'n le' +
              'gal; Derechos: Puede ejercer d'#194#186' acceso, rectificaci'#195#179'n, supresi' +
              #195#179'n, limitaci'#195#179'n, portabilidad, oposici'#195#179'n y a presentar una rec' +
              'lamaci'#195#179'n ante la AEPD. Puede consultar informaci'#195#179'n adicional e' +
              'n nuestras instalaciones')
          ParentFont = False
        end
      end
      object Band1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 7.000000000000000000
        Top = 393.071120000000000000
        Width = 718.110700000000000000
        Columns = 1
        ColumnWidth = 200.000000000000000000
        ColumnGap = 20.000000000000000000
        DataSet = frxDBQCabecera
        DataSetName = 'frxDBQCabecera'
        RowCount = 0
        StartNewPage = True
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 37.000000000000000000
          Top = 1.000000000000000000
          Width = 96.000000000000000000
          Height = 4.000000000000000000
          OnBeforePrint = 'Memo23OnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNone
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Color = clGray
          Frame.Typ = []
          ParentFont = False
        end
      end
      object bDetalle: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 21.661410000000000000
        Top = 423.307360000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'bDetalleOnBeforePrint'
        Columns = 1
        ColumnWidth = 200.000000000000000000
        ColumnGap = 20.000000000000000000
        DataSet = frxDBQDetalle
        DataSetName = 'frxDBQDetalle'
        PrintIfDetailEmpty = True
        RowCount = 0
        Stretched = True
        object MArticulo: TfrxMemoView
          AllowVectorExport = True
          Left = 11.000000000000000000
          Top = 6.000000000000000000
          Width = 71.000000000000000000
          Height = 16.000000000000000000
          OnBeforePrint = 'MArticuloOnBeforePrint'
          DataField = 'ARTICULO'
          DataSet = frxDBQDetalle
          DataSetName = 'frxDBQDetalle'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Color = clGray
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBQDetalle."ARTICULO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 91.000000000000000000
          Top = 6.000000000000000000
          Width = 236.480210000000000000
          Height = 16.000000000000000000
          StretchMode = smActualHeight
          DataField = 'TITULO_ART'
          DataSet = frxDBQDetalle
          DataSetName = 'frxDBQDetalle'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Color = clGray
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBQDetalle."TITULO_ART"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 414.409400000000000000
          Top = 6.000000000000000000
          Width = 61.000000000000000000
          Height = 16.000000000000000000
          DataField = 'PORCENTAJE_IVA'
          DataSet = frxDBQDetalle
          DataSetName = 'frxDBQDetalle'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Color = clGray
          Frame.Typ = []
          HAlign = haCenter
          HideZeros = True
          Memo.UTF8W = (
            '[frxDBQDetalle."PORCENTAJE_IVA"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 524.661410000000000000
          Top = 6.000000000000000000
          Width = 57.000000000000000000
          Height = 16.000000000000000000
          DataField = 'PRECIO_VENTA'
          DataSet = frxDBQDetalle
          DataSetName = 'frxDBQDetalle'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Color = clGray
          Frame.Typ = []
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[frxDBQDetalle."PRECIO_VENTA"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 631.063390000000000000
          Top = 3.779530000000020000
          Width = 74.000000000000000000
          Height = 16.000000000000000000
          DataField = 'TOTAL'
          DataSet = frxDBQDetalle
          DataSetName = 'frxDBQDetalle'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Color = clGray
          Frame.Typ = []
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[frxDBQDetalle."TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 470.220780000000000000
          Top = 3.779530000000020000
          Width = 57.000000000000000000
          Height = 16.000000000000000000
          DataField = 'UNIDADES'
          DataSet = frxDBQDetalle
          DataSetName = 'frxDBQDetalle'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Color = clGray
          Frame.Typ = []
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[frxDBQDetalle."UNIDADES"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 581.606680000000000000
          Top = 3.779530000000020000
          Width = 57.000000000000000000
          Height = 16.000000000000000000
          DataField = 'DESCUENTO'
          DataSet = frxDBQDetalle
          DataSetName = 'frxDBQDetalle'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Color = clGray
          Frame.Typ = []
          HAlign = haRight
          HideZeros = True
          Memo.UTF8W = (
            '[frxDBQDetalle."DESCUENTO"]')
          ParentFont = False
          WordWrap = False
        end
      end
    end
  end
  object frxDBQCabecera: TfrxDBDataset
    UserName = 'frxDBQCabecera'
    CloseDataSource = False
    DataSet = QCabecera
    BCDToCurrency = False
    DataSetOptions = []
    Left = 136
    Top = 72
  end
  object frxDBQDirecciones: TfrxDBDataset
    UserName = 'frxDBQDirecciones'
    CloseDataSource = False
    DataSet = QDirecciones
    BCDToCurrency = False
    DataSetOptions = []
    Left = 344
    Top = 24
  end
  object QTerceros: TFDQuery
    IndexFieldNames = 'TERCERO'
    MasterSource = DSCabecera
    MasterFields = 'TERCERO'
    DetailFields = 'TERCERO'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT *'
      'FROM VER_TERCEROS_EDICION'
      'WHERE '
      'TERCERO=:TERCERO      ')
    Left = 632
    Top = 232
    ParamData = <
      item
        Name = 'TERCERO'
        DataType = ftInteger
        ParamType = ptInput
        Value = 9
      end>
  end
  object frxDBQTerceros: TfrxDBDataset
    UserName = 'frxDBQTerceros'
    CloseDataSource = False
    DataSet = QTerceros
    BCDToCurrency = False
    DataSetOptions = []
    Left = 632
    Top = 304
  end
  object frxDBQDetalle: TfrxDBDataset
    UserName = 'frxDBQDetalle'
    CloseDataSource = False
    DataSet = QDetalle
    BCDToCurrency = False
    DataSetOptions = []
    Left = 56
    Top = 216
  end
  object QTotales: TFDQuery
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    SQL.Strings = (
      'SELECT C.TOTAL_COSTE,'
      '       (SELECT SUM(UNIDADES)'
      '        FROM REPAR_DET_REPARACIONES'
      '        WHERE'
      '        IDCABREPARAR = C.IDCABREPARAR) UNIDADES,'
      '       (SELECT SUM(UNIDADES * PRECIO_VENTA)'
      '        FROM REPAR_DET_REPARACIONES'
      '        WHERE'
      '        IDCABREPARAR = C.IDCABREPARAR) TOTAL_LINEA,'
      '       (SELECT SUM(IMPORTE_DESCUENTO)'
      '        FROM REPAR_DET_REPARACIONES'
      '        WHERE'
      '        IDCABREPARAR = C.IDCABREPARAR) IMPORTE_DESCUENTO,'
      
        '       (SELECT SUM((UNIDADES * PRECIO_VENTA) - ((UNIDADES * PREC' +
        'IO_VENTA) * DESCUENTO / 100))'
      '        FROM REPAR_DET_REPARACIONES'
      '        WHERE'
      '        IDCABREPARAR = C.IDCABREPARAR) BASE_IMPONIBLE,'
      '       (SELECT SUM(IMPORTE_IVA)'
      '        FROM REPAR_DET_REPARACIONES'
      '        WHERE'
      '        IDCABREPARAR = C.IDCABREPARAR) IMPORTE_IVA,'
      '       (SELECT SUM(LIQUIDO)'
      '        FROM REPAR_DET_REPARACIONES'
      '        WHERE'
      '        IDCABREPARAR = C.IDCABREPARAR) LIQUIDO'
      'FROM REPAR_CAB_REPARACIONES C'
      'WHERE'
      'IDCABREPARAR = :IDCABREPARAR'
      '')
    Left = 152
    Top = 360
    ParamData = <
      item
        Name = 'IDCABREPARAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object QEstados: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from SYS_GES_ESTADOS_REPARACIONES')
    Left = 616
    Top = 384
  end
end
