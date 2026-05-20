object DMRecepcionFichaTecnica: TDMRecepcionFichaTecnica
  OnCreate = DataModuleCreate
  Height = 286
  Width = 640
  object QCabecera: TFDQuery
    AfterOpen = QCabeceraAfterOpen
    BeforePost = QCabeceraBeforePost
    OnNewRecord = QCabeceraNewRecord
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VER_REP_RECEPCION'
      'WHERE'
      'EMPRESA = :EMPRESA '
      'ORDER BY ID_REP_RECEPCION')
    Left = 56
    Top = 8
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object QCabeceraEMPRESA: TSmallintField
      DisplayLabel = 'Empresa'
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QCabeceraID_REP_RECEPCION: TIntegerField
      DisplayLabel = 'Id Recepcion'
      FieldName = 'ID_REP_RECEPCION'
      Origin = 'ID_REP_RECEPCION'
    end
    object QCabeceraID_FICHA_TECNICA: TIntegerField
      DisplayLabel = 'Id Ficha Tecnica'
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
    end
    object QCabeceraMATRICULA: TStringField
      DisplayLabel = 'Matricula'
      FieldName = 'MATRICULA'
      Origin = 'MATRICULA'
    end
    object QCabeceraTITULO_VEHICULO: TStringField
      DisplayLabel = 'Tipo Vehiculo'
      FieldName = 'TITULO_VEHICULO'
      Origin = 'TITULO_VEHICULO'
      Size = 256
    end
    object QCabeceraKILOMETRAJE: TIntegerField
      DisplayLabel = 'Kilometraje'
      FieldName = 'KILOMETRAJE'
      Origin = 'KILOMETRAJE'
    end
    object QCabeceraCOMBUSTIBLE: TFloatField
      DisplayLabel = 'Combustible'
      FieldName = 'COMBUSTIBLE'
      Origin = 'COMBUSTIBLE'
    end
    object QCabeceraID_CLIENTE: TIntegerField
      DisplayLabel = 'Id Cliente'
      FieldName = 'ID_CLIENTE'
      Origin = 'ID_CLIENTE'
    end
    object QCabeceraCLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object QCabeceraNOMBRE_R_SOCIAL: TStringField
      DisplayLabel = 'Razon Social'
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
    end
    object QCabeceraID_REPARACION: TIntegerField
      DisplayLabel = 'Id Reparacion'
      FieldName = 'ID_REPARACION'
      Origin = 'ID_REPARACION'
    end
    object QCabeceraID_EMPLEADO: TIntegerField
      DisplayLabel = 'Id Empleado'
      FieldName = 'ID_EMPLEADO'
      Origin = 'ID_EMPLEADO'
    end
    object QCabeceraEMPLEADO: TIntegerField
      DisplayLabel = 'Empleado'
      FieldName = 'EMPLEADO'
      Origin = 'EMPLEADO'
    end
    object QCabeceraNOMBRE_EMPLEADO: TStringField
      DisplayLabel = 'Nombre Empleado'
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
      DisplayLabel = 'Estado Matriculas'
      FieldName = 'ESTADO_PLACAS_MATRICULA'
      Origin = 'ESTADO_PLACAS_MATRICULA'
    end
    object QCabeceraESTADO_CRISTALES: TSmallintField
      DisplayLabel = 'Estado Cristales'
      FieldName = 'ESTADO_CRISTALES'
      Origin = 'ESTADO_CRISTALES'
    end
    object QCabeceraESTADO_ESCOBILLAS: TSmallintField
      DisplayLabel = 'Estado Escobillas'
      FieldName = 'ESTADO_ESCOBILLAS'
      Origin = 'ESTADO_ESCOBILLAS'
    end
    object QCabeceraANTENA: TSmallintField
      DisplayLabel = 'Antena'
      FieldName = 'ANTENA'
      Origin = 'ANTENA'
    end
    object QCabeceraPILOTOS_Y_FAROS: TSmallintField
      DisplayLabel = 'Piltotos'
      FieldName = 'PILOTOS_Y_FAROS'
      Origin = 'PILOTOS_Y_FAROS'
    end
    object QCabeceraAPERTURA_PUERTAS_DELANTERAS: TSmallintField
      DisplayLabel = 'Apertura Puertas Delanteras'
      FieldName = 'APERTURA_PUERTAS_DELANTERAS'
      Origin = 'APERTURA_PUERTAS_DELANTERAS'
    end
    object QCabeceraAPERTURA_PUERTAS_TRASERAS: TSmallintField
      DisplayLabel = 'Apertura Puertas Traseras'
      FieldName = 'APERTURA_PUERTAS_TRASERAS'
      Origin = 'APERTURA_PUERTAS_TRASERAS'
    end
    object QCabeceraELEVALUNAS_DELATEROS: TSmallintField
      DisplayLabel = 'Elevalunas Delaterios'
      FieldName = 'ELEVALUNAS_DELATEROS'
      Origin = 'ELEVALUNAS_DELATEROS'
    end
    object QCabeceraELEVALUNAS_TRASEROS: TSmallintField
      DisplayLabel = 'Elevalunas Traseros'
      FieldName = 'ELEVALUNAS_TRASEROS'
      Origin = 'ELEVALUNAS_TRASEROS'
    end
    object QCabeceraRETROVISORES: TSmallintField
      DisplayLabel = 'Retrovisores'
      FieldName = 'RETROVISORES'
      Origin = 'RETROVISORES'
    end
    object QCabeceraCOMENTARIO_ESTADO: TMemoField
      DisplayLabel = 'Comentario Estado'
      FieldName = 'COMENTARIO_ESTADO'
      Origin = 'COMENTARIO_ESTADO'
      BlobType = ftMemo
    end
    object QCabeceraTRABAJOS_A_REALIZAR: TMemoField
      DisplayLabel = 'Trabajos a Realizar'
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
  object DSCabecera: TDataSource
    DataSet = QCabecera
    Left = 56
    Top = 64
  end
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VER_REP_RECEPCION'
      '  (EMPRESA,'
      
        'ID_REP_RECEPCION,ID_FICHA_TECNICA,MATRICULA,TITULO_VEHICULO,KILO' +
        'METRAJE,COMBUSTIBLE,ID_CLIENTE,CLIENTE,NOMBRE_R_SOCIAL,ID_REPARA' +
        'CION,'
      
        'ID_EMPLEADO,EMPLEADO,NOMBRE_EMPLEADO,FECHA,TESTIGO_AVERIA,ESTADO' +
        '_PLACAS_MATRICULA,ESTADO_CRISTALES,ESTADO_ESCOBILLAS,ANTENA,PILO' +
        'TOS_Y_FAROS,'
      
        'APERTURA_PUERTAS_DELANTERAS,APERTURA_PUERTAS_TRASERAS,ELEVALUNAS' +
        '_DELATEROS,ELEVALUNAS_TRASEROS,RETROVISORES,COMENTARIO_ESTADO,TR' +
        'ABAJOS_A_REALIZAR,ID_GALERIA_RECEPCION,COMENTARIOS_CLIENTE,AUTOR' +
        'IZA_PRESUPUESTO,'
      
        'AUTORIZA_PRUEBAS,PIEZAS_DEL_CLIENTE,RECOGER_PIEZAS_SUSTITUIDAS,I' +
        'D_FIRMA)'
      'VALUES'
      '  (:EMPRESA,'
      
        ':ID_REP_RECEPCION,:ID_FICHA_TECNICA,:MATRICULA,:TITULO_VEHICULO,' +
        ':KILOMETRAJE,:COMBUSTIBLE,:ID_CLIENTE,:CLIENTE,:NOMBRE_R_SOCIAL,' +
        ':ID_REPARACION,'
      
        ':ID_EMPLEADO,:EMPLEADO,:NOMBRE_EMPLEADO,:FECHA,:TESTIGO_AVERIA,:' +
        'ESTADO_PLACAS_MATRICULA,:ESTADO_CRISTALES,:ESTADO_ESCOBILLAS,:AN' +
        'TENA,:PILOTOS_Y_FAROS,'
      
        ':APERTURA_PUERTAS_DELANTERAS,:APERTURA_PUERTAS_TRASERAS,:ELEVALU' +
        'NAS_DELATEROS,:ELEVALUNAS_TRASEROS,:RETROVISORES,:COMENTARIO_EST' +
        'ADO,:TRABAJOS_A_REALIZAR,:ID_GALERIA_RECEPCION,:COMENTARIOS_CLIE' +
        'NTE,:AUTORIZA_PRESUPUESTO,'
      
        ':AUTORIZA_PRUEBAS,:PIEZAS_DEL_CLIENTE,:RECOGER_PIEZAS_SUSTITUIDA' +
        'S,:ID_FIRMA)')
    ModifySQL.Strings = (
      'UPDATE VER_REP_RECEPCION'
      'SET'
      '  EMPRESA=:EMPRESA '
      '  ,ID_FICHA_TECNICA=:ID_FICHA_TECNICA '
      '  ,MATRICULA=:MATRICULA '
      '  ,TITULO_VEHICULO=:TITULO_VEHICULO '
      '  ,KILOMETRAJE=:KILOMETRAJE '
      '  ,COMBUSTIBLE=:COMBUSTIBLE '
      '  ,ID_CLIENTE=:ID_CLIENTE '
      '  ,CLIENTE=:CLIENTE '
      '  ,NOMBRE_R_SOCIAL=:NOMBRE_R_SOCIAL '
      '  ,ID_REPARACION=:ID_REPARACION '
      '  ,ID_EMPLEADO=:ID_EMPLEADO '
      '  ,EMPLEADO=:EMPLEADO '
      '  ,NOMBRE_EMPLEADO=:NOMBRE_EMPLEADO '
      '  ,FECHA=:FECHA '
      '  ,TESTIGO_AVERIA=:TESTIGO_AVERIA '
      '  ,ESTADO_PLACAS_MATRICULA=:ESTADO_PLACAS_MATRICULA '
      '  ,ESTADO_CRISTALES=:ESTADO_CRISTALES '
      '  ,ESTADO_ESCOBILLAS=:ESTADO_ESCOBILLAS '
      '  ,ANTENA=:ANTENA '
      '  ,PILOTOS_Y_FAROS=:PILOTOS_Y_FAROS '
      '  ,APERTURA_PUERTAS_DELANTERAS=:APERTURA_PUERTAS_DELANTERAS '
      '  ,APERTURA_PUERTAS_TRASERAS=:APERTURA_PUERTAS_TRASERAS '
      '  ,ELEVALUNAS_DELATEROS=:ELEVALUNAS_DELATEROS '
      '  ,ELEVALUNAS_TRASEROS=:ELEVALUNAS_TRASEROS '
      '  ,RETROVISORES=:RETROVISORES '
      '  ,COMENTARIO_ESTADO=:COMENTARIO_ESTADO '
      '  ,TRABAJOS_A_REALIZAR=:TRABAJOS_A_REALIZAR '
      '  ,ID_GALERIA_RECEPCION=:ID_GALERIA_RECEPCION '
      '  ,COMENTARIOS_CLIENTE=:COMENTARIOS_CLIENTE '
      '  ,AUTORIZA_PRESUPUESTO=:AUTORIZA_PRESUPUESTO '
      '  ,AUTORIZA_PRUEBAS=:AUTORIZA_PRUEBAS '
      '  ,PIEZAS_DEL_CLIENTE=:PIEZAS_DEL_CLIENTE '
      '  ,RECOGER_PIEZAS_SUSTITUIDAS=:RECOGER_PIEZAS_SUSTITUIDAS '
      '  ,ID_FIRMA=:ID_FIRMA '
      'WHERE'
      '  ID_REP_RECEPCION=:ID_REP_RECEPCION ')
    DeleteSQL.Strings = (
      'DELETE FROM VER_REP_RECEPCION'
      'WHERE'
      '  ID_REP_RECEPCION=:old_ID_REP_RECEPCION ')
    FetchRowSQL.Strings = (
      'SELECT'
      '  *'
      'FROM VER_REP_RECEPCION'
      'WHERE'
      '  ID_REP_RECEPCION=:ID_REP_RECEPCION ')
    Left = 136
    Top = 8
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 480
    Top = 27
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 480
    Top = 91
  end
  object QFichaTecnica: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'select * from VER_FICHA_TECNICA'
      'where empresa=:empresa')
    Left = 176
    Top = 160
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
        Value = Null
      end>
    object QFichaTecnicaEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
    end
    object QFichaTecnicaID_FICHA_TECNICA: TIntegerField
      FieldName = 'ID_FICHA_TECNICA'
      Origin = 'ID_FICHA_TECNICA'
    end
    object QFichaTecnicaTITULO: TStringField
      FieldName = 'TITULO'
      Origin = 'TITULO'
      Size = 256
    end
    object QFichaTecnicaMATRICULA: TStringField
      FieldName = 'MATRICULA'
      Origin = 'MATRICULA'
    end
    object QFichaTecnicaCLIENTE: TIntegerField
      FieldName = 'CLIENTE'
      Origin = 'CLIENTE'
    end
    object QFichaTecnicaNOMBRE_R_SOCIAL: TStringField
      FieldName = 'NOMBRE_R_SOCIAL'
      Origin = 'NOMBRE_R_SOCIAL'
      Size = 60
    end
    object QFichaTecnicaID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'ID_CLIENTE'
    end
    object QFichaTecnicaMARCA: TStringField
      FieldName = 'MARCA'
      Origin = 'MARCA'
      Size = 5
    end
    object QFichaTecnicaTITULO_MARCA: TStringField
      FieldName = 'TITULO_MARCA'
      Origin = 'TITULO_MARCA'
      Size = 60
    end
    object QFichaTecnicaID_MARCA: TIntegerField
      FieldName = 'ID_MARCA'
      Origin = 'ID_MARCA'
    end
    object QFichaTecnicaMODELO: TStringField
      FieldName = 'MODELO'
      Origin = 'MODELO'
      Size = 60
    end
    object QFichaTecnicaBASTIDOR: TStringField
      FieldName = 'BASTIDOR'
      Origin = 'BASTIDOR'
      Size = 60
    end
    object QFichaTecnicaMOTOR: TStringField
      FieldName = 'MOTOR'
      Origin = 'MOTOR'
      Size = 60
    end
    object QFichaTecnicaKILOMETRAJE: TIntegerField
      FieldName = 'KILOMETRAJE'
      Origin = 'KILOMETRAJE'
    end
    object QFichaTecnicaANYO_FABRICACION: TSmallintField
      FieldName = 'ANYO_FABRICACION'
      Origin = 'ANYO_FABRICACION'
    end
    object QFichaTecnicaCOLOR: TStringField
      FieldName = 'COLOR'
      Origin = 'COLOR'
      Size = 60
    end
    object QFichaTecnicaMEDIDA_NEUMATICO: TStringField
      FieldName = 'MEDIDA_NEUMATICO'
      Origin = 'MEDIDA_NEUMATICO'
      Size = 60
    end
    object QFichaTecnicaID_IMAGEN: TIntegerField
      FieldName = 'ID_IMAGEN'
      Origin = 'ID_IMAGEN'
    end
    object QFichaTecnicaID_GALERIA: TIntegerField
      FieldName = 'ID_GALERIA'
      Origin = 'ID_GALERIA'
    end
    object QFichaTecnicaFECHA_COMPRA: TSQLTimeStampField
      FieldName = 'FECHA_COMPRA'
      Origin = 'FECHA_COMPRA'
    end
    object QFichaTecnicaFECHA_ULTIMA_ITV: TSQLTimeStampField
      FieldName = 'FECHA_ULTIMA_ITV'
      Origin = 'FECHA_ULTIMA_ITV'
    end
    object QFichaTecnicaFECHA_PROXIMA_ITV: TSQLTimeStampField
      FieldName = 'FECHA_PROXIMA_ITV'
      Origin = 'FECHA_PROXIMA_ITV'
    end
    object QFichaTecnicaRENTING: TStringField
      FieldName = 'RENTING'
      Origin = 'RENTING'
      Size = 60
    end
    object QFichaTecnicaNOTAS: TMemoField
      FieldName = 'NOTAS'
      Origin = 'NOTAS'
      BlobType = ftMemo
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
    Left = 288
    Top = 158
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
end
