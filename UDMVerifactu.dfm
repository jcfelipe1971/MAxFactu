object DMVerifactu: TDMVerifactu
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 480
  Width = 640
  object FDUCabecera: TFDUpdateSQL
    Connection = DMMain.DB
    InsertSQL.Strings = (
      'INSERT INTO VF_SECUENCIA'
      '  (ID_SECUENCIA,'
      
        'TIPO_REGISTRO,ENCADENAMIENTO_PRIMERREG,ENC_RA_IDEMISORFACTURA,EN' +
        'C_RA_NUMSERIEFACTURA,ENC_RA_FECHAEXPEDICIONFACTURA,ENC_RA_HUELLA' +
        ',FECHAHORAHUSOGENREGISTRO,ID_SISTEMAINFORMATICO,TIPOHUELLA,INFO_' +
        'HUELLA,'
      
        'HUELLA,ID_REMISION,EMPRESA,CANAL,ESTADO_REGISTRO,CODIGO_ERROR_RE' +
        'GISTRO,DESCRIPCIONERRORREGISTRO,ACTIVO)'
      'VALUES'
      '  (:ID_SECUENCIA,'
      
        ':TIPO_REGISTRO,:ENCADENAMIENTO_PRIMERREG,:ENC_RA_IDEMISORFACTURA' +
        ',:ENC_RA_NUMSERIEFACTURA,:ENC_RA_FECHAEXPEDICIONFACTURA,:ENC_RA_' +
        'HUELLA,:FECHAHORAHUSOGENREGISTRO,:ID_SISTEMAINFORMATICO,:TIPOHUE' +
        'LLA,:INFO_HUELLA,'
      
        ':HUELLA,:ID_REMISION,:EMPRESA,:CANAL,:ESTADO_REGISTRO,:CODIGO_ER' +
        'ROR_REGISTRO,:DESCRIPCIONERRORREGISTRO,:ACTIVO)')
    ModifySQL.Strings = (
      'UPDATE VF_SECUENCIA'
      'SET'
      '  TIPO_REGISTRO=:TIPO_REGISTRO '
      '  ,ENCADENAMIENTO_PRIMERREG=:ENCADENAMIENTO_PRIMERREG '
      '  ,ENC_RA_IDEMISORFACTURA=:ENC_RA_IDEMISORFACTURA '
      '  ,ENC_RA_NUMSERIEFACTURA=:ENC_RA_NUMSERIEFACTURA '
      '  ,ENC_RA_FECHAEXPEDICIONFACTURA=:ENC_RA_FECHAEXPEDICIONFACTURA '
      '  ,ENC_RA_HUELLA=:ENC_RA_HUELLA '
      '  ,FECHAHORAHUSOGENREGISTRO=:FECHAHORAHUSOGENREGISTRO '
      '  ,ID_SISTEMAINFORMATICO=:ID_SISTEMAINFORMATICO '
      '  ,TIPOHUELLA=:TIPOHUELLA '
      '  ,INFO_HUELLA=:INFO_HUELLA '
      '  ,HUELLA=:HUELLA '
      '  ,ID_REMISION=:ID_REMISION '
      '  ,EMPRESA=:EMPRESA '
      '  ,CANAL=:CANAL '
      '  ,ESTADO_REGISTRO=:ESTADO_REGISTRO '
      '  ,CODIGO_ERROR_REGISTRO=:CODIGO_ERROR_REGISTRO '
      '  ,DESCRIPCIONERRORREGISTRO=:DESCRIPCIONERRORREGISTRO '
      '  ,ACTIVO=:ACTIVO '
      'WHERE'
      '  ID_SECUENCIA=:ID_SECUENCIA ')
    DeleteSQL.Strings = (
      'DELETE FROM VF_SECUENCIA'
      'WHERE'
      '  ID_SECUENCIA=:old_ID_SECUENCIA ')
    Left = 144
    Top = 16
  end
  object DSxRegFacturas: TDataSource
    DataSet = xRegFacturas
    Left = 64
    Top = 80
  end
  object TLocal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Options.ReadOnly = True
    Connection = DMMain.DB
    Left = 344
    Top = 11
  end
  object TUpdate: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMMain.DB
    Left = 344
    Top = 75
  end
  object xRegFactAlta: TFDQuery
    AfterOpen = xRegFactAltaAfterOpen
    MasterSource = DSxRegFacturas
    MasterFields = 'ID_SECUENCIA'
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    FetchOptions.AssignedValues = [evRowsetSize, evAutoFetchAll]
    SQL.Strings = (
      'SELECT'
      '  *'
      'FROM VF_REGISTRO_ALTA'
      'WHERE'
      '  ID_SECUENCIA=:ID_SECUENCIA ')
    Left = 64
    Top = 176
    ParamData = <
      item
        Name = 'ID_SECUENCIA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object xRegFactAltaID_SECUENCIA: TIntegerField
      FieldName = 'ID_SECUENCIA'
      Origin = 'ID_SECUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xRegFactAltaID_I: TIntegerField
      FieldName = 'ID_I'
      Origin = 'ID_I'
      Required = True
    end
    object xRegFactAltaID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
      Required = True
    end
    object xRegFactAltaIDVERSION: TStringField
      FieldName = 'IDVERSION'
      Origin = 'IDVERSION'
      Required = True
      Size = 3
    end
    object xRegFactAltaIDFACTURA_IDEMISORFACTURA: TStringField
      FieldName = 'IDFACTURA_IDEMISORFACTURA'
      Origin = 'IDFACTURA_IDEMISORFACTURA'
      Required = True
      Size = 9
    end
    object xRegFactAltaIDFACTURA_NUMSERIEFACTURA: TStringField
      FieldName = 'IDFACTURA_NUMSERIEFACTURA'
      Origin = 'IDFACTURA_NUMSERIEFACTURA'
      Required = True
      Size = 60
    end
    object xRegFactAltaIDFACTURA_FECHAEXPEDICIONFAC: TSQLTimeStampField
      FieldName = 'IDFACTURA_FECHAEXPEDICIONFAC'
      Origin = 'IDFACTURA_FECHAEXPEDICIONFAC'
      Required = True
    end
    object xRegFactAltaREFEXTERNA: TStringField
      FieldName = 'REFEXTERNA'
      Origin = 'REFEXTERNA'
      Required = True
      Size = 60
    end
    object xRegFactAltaNOMBRERAZONEMISOR: TStringField
      FieldName = 'NOMBRERAZONEMISOR'
      Origin = 'NOMBRERAZONEMISOR'
      Required = True
      Size = 120
    end
    object xRegFactAltaSUBSANACION: TStringField
      FieldName = 'SUBSANACION'
      Origin = 'SUBSANACION'
      Required = True
      Size = 1
    end
    object xRegFactAltaRECHAZOPREVIO: TStringField
      FieldName = 'RECHAZOPREVIO'
      Origin = 'RECHAZOPREVIO'
      Required = True
      Size = 1
    end
    object xRegFactAltaTIPOFACTURA: TStringField
      FieldName = 'TIPOFACTURA'
      Origin = 'TIPOFACTURA'
      Required = True
      Size = 2
    end
    object xRegFactAltaTIPORECTIFICATIVA: TStringField
      FieldName = 'TIPORECTIFICATIVA'
      Origin = 'TIPORECTIFICATIVA'
      Required = True
      Size = 1
    end
    object xRegFactAltaFR_IDFR_IDEMISORFACTURA: TStringField
      FieldName = 'FR_IDFR_IDEMISORFACTURA'
      Origin = 'FR_IDFR_IDEMISORFACTURA'
      Required = True
      Size = 9
    end
    object xRegFactAltaFR_IDFR_NUMSERIEFACTURA: TStringField
      FieldName = 'FR_IDFR_NUMSERIEFACTURA'
      Origin = 'FR_IDFR_NUMSERIEFACTURA'
      Required = True
      Size = 60
    end
    object xRegFactAltaFR_IDFR_FECHAEXPEDICIONFAC: TSQLTimeStampField
      FieldName = 'FR_IDFR_FECHAEXPEDICIONFAC'
      Origin = 'FR_IDFR_FECHAEXPEDICIONFAC'
      Required = True
    end
    object xRegFactAltaFS_IDFS_IDEMISORFACTURA: TStringField
      FieldName = 'FS_IDFS_IDEMISORFACTURA'
      Origin = 'FS_IDFS_IDEMISORFACTURA'
      Required = True
      Size = 9
    end
    object xRegFactAltaFS_IDFS_NUMSERIEFACTURA: TStringField
      FieldName = 'FS_IDFS_NUMSERIEFACTURA'
      Origin = 'FS_IDFS_NUMSERIEFACTURA'
      Required = True
      Size = 60
    end
    object xRegFactAltaFS_IDFS_FECHAEXPEDICIONFAC: TSQLTimeStampField
      FieldName = 'FS_IDFS_FECHAEXPEDICIONFAC'
      Origin = 'FS_IDFS_FECHAEXPEDICIONFAC'
      Required = True
    end
    object xRegFactAltaIMPORTERECT_BASERECTIFICADA: TFloatField
      FieldName = 'IMPORTERECT_BASERECTIFICADA'
      Origin = 'IMPORTERECT_BASERECTIFICADA'
      Required = True
    end
    object xRegFactAltaIMPORTERECT_CUOTARECTIFICADA: TFloatField
      FieldName = 'IMPORTERECT_CUOTARECTIFICADA'
      Origin = 'IMPORTERECT_CUOTARECTIFICADA'
      Required = True
    end
    object xRegFactAltaIMPORTERECT_CUOTARECARGORECT: TFloatField
      FieldName = 'IMPORTERECT_CUOTARECARGORECT'
      Origin = 'IMPORTERECT_CUOTARECARGORECT'
      Required = True
    end
    object xRegFactAltaFECHAOPERACION: TSQLTimeStampField
      FieldName = 'FECHAOPERACION'
      Origin = 'FECHAOPERACION'
      Required = True
    end
    object xRegFactAltaDESCRIPCIONOPERACION: TStringField
      FieldName = 'DESCRIPCIONOPERACION'
      Origin = 'DESCRIPCIONOPERACION'
      Required = True
      Size = 500
    end
    object xRegFactAltaFACTURASIMPLIFICADAART7273: TStringField
      FieldName = 'FACTURASIMPLIFICADAART7273'
      Origin = 'FACTURASIMPLIFICADAART7273'
      Required = True
      Size = 1
    end
    object xRegFactAltaFACTURASINIDENTIFDEST: TStringField
      FieldName = 'FACTURASINIDENTIFDEST'
      Origin = 'FACTURASINIDENTIFDEST'
      Required = True
      Size = 1
    end
    object xRegFactAltaMACRODATO: TStringField
      FieldName = 'MACRODATO'
      Origin = 'MACRODATO'
      Required = True
      Size = 1
    end
    object xRegFactAltaEMITIDAPORTERCEROODEST: TStringField
      FieldName = 'EMITIDAPORTERCEROODEST'
      Origin = 'EMITIDAPORTERCEROODEST'
      Required = True
      Size = 1
    end
    object xRegFactAltaTERCERO_NOMBRERAZON: TStringField
      FieldName = 'TERCERO_NOMBRERAZON'
      Origin = 'TERCERO_NOMBRERAZON'
      Required = True
      Size = 120
    end
    object xRegFactAltaTERCERO_NIF: TStringField
      FieldName = 'TERCERO_NIF'
      Origin = 'TERCERO_NIF'
      Required = True
      Size = 9
    end
    object xRegFactAltaTERCERO_IDOTRO_CODIGOPAIS: TStringField
      FieldName = 'TERCERO_IDOTRO_CODIGOPAIS'
      Origin = 'TERCERO_IDOTRO_CODIGOPAIS'
      Required = True
      Size = 2
    end
    object xRegFactAltaTERCERO_IDOTRO_IDTYPE: TStringField
      FieldName = 'TERCERO_IDOTRO_IDTYPE'
      Origin = 'TERCERO_IDOTRO_IDTYPE'
      Required = True
      Size = 2
    end
    object xRegFactAltaTERCERO_IDOTRO_ID: TStringField
      FieldName = 'TERCERO_IDOTRO_ID'
      Origin = 'TERCERO_IDOTRO_ID'
      Required = True
    end
    object xRegFactAltaDEST_IDD_NOMBRERAZON: TStringField
      FieldName = 'DEST_IDD_NOMBRERAZON'
      Origin = 'DEST_IDD_NOMBRERAZON'
      Required = True
      Size = 120
    end
    object xRegFactAltaDEST_IDD_NIF: TStringField
      FieldName = 'DEST_IDD_NIF'
      Origin = 'DEST_IDD_NIF'
      Required = True
      Size = 9
    end
    object xRegFactAltaDEST_IDD_IDOTRO_CODIGOPAIS: TStringField
      FieldName = 'DEST_IDD_IDOTRO_CODIGOPAIS'
      Origin = 'DEST_IDD_IDOTRO_CODIGOPAIS'
      Required = True
      Size = 2
    end
    object xRegFactAltaDEST_IDD_IDOTRO_IDTYPE: TStringField
      FieldName = 'DEST_IDD_IDOTRO_IDTYPE'
      Origin = 'DEST_IDD_IDOTRO_IDTYPE'
      Required = True
      Size = 2
    end
    object xRegFactAltaDEST_IDD_IDOTRO_ID: TStringField
      FieldName = 'DEST_IDD_IDOTRO_ID'
      Origin = 'DEST_IDD_IDOTRO_ID'
      Required = True
    end
    object xRegFactAltaCUPON: TStringField
      FieldName = 'CUPON'
      Origin = 'CUPON'
      Required = True
      Size = 1
    end
    object xRegFactAltaCUOTATOTAL: TFloatField
      FieldName = 'CUOTATOTAL'
      Origin = 'CUOTATOTAL'
      Required = True
    end
    object xRegFactAltaIMPORTETOTAL: TFloatField
      FieldName = 'IMPORTETOTAL'
      Origin = 'IMPORTETOTAL'
      Required = True
    end
    object xRegFactAltaNUMREGISTROACUERDOFACTURACION: TStringField
      FieldName = 'NUMREGISTROACUERDOFACTURACION'
      Origin = 'NUMREGISTROACUERDOFACTURACION'
      Required = True
    end
    object xRegFactAltaIDACUERDOSISTEMAINFORMATICO: TStringField
      FieldName = 'IDACUERDOSISTEMAINFORMATICO'
      Origin = 'IDACUERDOSISTEMAINFORMATICO'
      Required = True
    end
    object xRegFactAltaINFO_QR: TStringField
      FieldName = 'INFO_QR'
      Origin = 'INFO_QR'
      Required = True
      Size = 500
    end
    object xRegFactAltaEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      Required = True
    end
    object xRegFactAltaCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      Required = True
    end
  end
  object xRegFactAltaDesg: TFDQuery
    MasterSource = DSxRegFacturas
    MasterFields = 'ID_SECUENCIA'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VF_REGISTRO_ALTA_DESGLOSE'
      'WHERE'
      'ID_SECUENCIA = :ID_SECUENCIA')
    Left = 240
    Top = 256
    ParamData = <
      item
        Name = 'ID_SECUENCIA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object xRegFactAltaDesgID_SECUENCIA: TIntegerField
      FieldName = 'ID_SECUENCIA'
      Origin = 'ID_SECUENCIA'
      Required = True
    end
    object xRegFactAltaDesgIMPUESTO: TStringField
      FieldName = 'IMPUESTO'
      Origin = 'IMPUESTO'
      Size = 2
    end
    object xRegFactAltaDesgCLAVEREGIMEN: TStringField
      FieldName = 'CLAVEREGIMEN'
      Origin = 'CLAVEREGIMEN'
      Size = 2
    end
    object xRegFactAltaDesgCALIFICACIONOPERACION: TStringField
      FieldName = 'CALIFICACIONOPERACION'
      Origin = 'CALIFICACIONOPERACION'
      Size = 2
    end
    object xRegFactAltaDesgOPERACIONEXENTA: TStringField
      FieldName = 'OPERACIONEXENTA'
      Origin = 'OPERACIONEXENTA'
      Size = 2
    end
    object xRegFactAltaDesgTIPOIMPOSITIVO: TFloatField
      FieldName = 'TIPOIMPOSITIVO'
      Origin = 'TIPOIMPOSITIVO'
      Required = True
    end
    object xRegFactAltaDesgBASEIMPONIBLEOIMPORTENOSUJETO: TFloatField
      FieldName = 'BASEIMPONIBLEOIMPORTENOSUJETO'
      Origin = 'BASEIMPONIBLEOIMPORTENOSUJETO'
      Required = True
    end
    object xRegFactAltaDesgBASEIMPONIBLEACOSTE: TFloatField
      FieldName = 'BASEIMPONIBLEACOSTE'
      Origin = 'BASEIMPONIBLEACOSTE'
      Required = True
    end
    object xRegFactAltaDesgCUOTAREPERCUTIDA: TFloatField
      FieldName = 'CUOTAREPERCUTIDA'
      Origin = 'CUOTAREPERCUTIDA'
      Required = True
    end
    object xRegFactAltaDesgTIPORECARGOEQUIVALENCIA: TFloatField
      FieldName = 'TIPORECARGOEQUIVALENCIA'
      Origin = 'TIPORECARGOEQUIVALENCIA'
      Required = True
    end
    object xRegFactAltaDesgCUOTARECARGOEQUIVALENCIA: TFloatField
      FieldName = 'CUOTARECARGOEQUIVALENCIA'
      Origin = 'CUOTARECARGOEQUIVALENCIA'
      Required = True
    end
  end
  object xRegFactAnulacion: TFDQuery
    MasterSource = DSxRegFacturas
    MasterFields = 'ID_SECUENCIA'
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT'
      '  *'
      'FROM VF_REGISTRO_ANULACION'
      'WHERE'
      '  ID_SECUENCIA=:ID_SECUENCIA ')
    Left = 64
    Top = 248
    ParamData = <
      item
        Name = 'ID_SECUENCIA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object xRegFactAnulacionID_SECUENCIA: TIntegerField
      FieldName = 'ID_SECUENCIA'
      Origin = 'ID_SECUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xRegFactAnulacionID_I: TIntegerField
      FieldName = 'ID_I'
      Origin = 'ID_I'
      Required = True
    end
    object xRegFactAnulacionID_S: TIntegerField
      FieldName = 'ID_S'
      Origin = 'ID_S'
      Required = True
    end
    object xRegFactAnulacionIDVERSION: TStringField
      FieldName = 'IDVERSION'
      Origin = 'IDVERSION'
      Required = True
      Size = 3
    end
    object xRegFactAnulacionIDEMISORFACTURAANULADA: TStringField
      FieldName = 'IDEMISORFACTURAANULADA'
      Origin = 'IDEMISORFACTURAANULADA'
      Required = True
      Size = 9
    end
    object xRegFactAnulacionNUMSERIEFACTURAANULADA: TStringField
      FieldName = 'NUMSERIEFACTURAANULADA'
      Origin = 'NUMSERIEFACTURAANULADA'
      Required = True
      Size = 60
    end
    object xRegFactAnulacionFECHAEXPEDICIONFACTURAANULADA: TSQLTimeStampField
      FieldName = 'FECHAEXPEDICIONFACTURAANULADA'
      Origin = 'FECHAEXPEDICIONFACTURAANULADA'
      Required = True
    end
    object xRegFactAnulacionREFEXTERNA: TStringField
      FieldName = 'REFEXTERNA'
      Origin = 'REFEXTERNA'
      Required = True
      Size = 60
    end
    object xRegFactAnulacionSINREGISTROPREVIO: TStringField
      FieldName = 'SINREGISTROPREVIO'
      Origin = 'SINREGISTROPREVIO'
      Required = True
      Size = 1
    end
    object xRegFactAnulacionRECHAZOPREVIO: TStringField
      FieldName = 'RECHAZOPREVIO'
      Origin = 'RECHAZOPREVIO'
      Required = True
      Size = 1
    end
    object xRegFactAnulacionGENERADOPOR: TStringField
      FieldName = 'GENERADOPOR'
      Origin = 'GENERADOPOR'
      Required = True
      Size = 1
    end
    object xRegFactAnulacionGENERADOR_NOMBRERAZON: TStringField
      FieldName = 'GENERADOR_NOMBRERAZON'
      Origin = 'GENERADOR_NOMBRERAZON'
      Required = True
      Size = 120
    end
    object xRegFactAnulacionGENERADOR_NIF: TStringField
      FieldName = 'GENERADOR_NIF'
      Origin = 'GENERADOR_NIF'
      Required = True
      Size = 9
    end
    object xRegFactAnulacionGENERADOR_IDOTRO_CODIGOPAIS: TStringField
      FieldName = 'GENERADOR_IDOTRO_CODIGOPAIS'
      Origin = 'GENERADOR_IDOTRO_CODIGOPAIS'
      Required = True
      Size = 2
    end
    object xRegFactAnulacionGENERADOR_IDOTRO_IDTYPE: TStringField
      FieldName = 'GENERADOR_IDOTRO_IDTYPE'
      Origin = 'GENERADOR_IDOTRO_IDTYPE'
      Required = True
      Size = 2
    end
    object xRegFactAnulacionGENERADOR_IDOTRO_ID: TStringField
      FieldName = 'GENERADOR_IDOTRO_ID'
      Origin = 'GENERADOR_IDOTRO_ID'
      Required = True
    end
    object xRegFactAnulacionEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      Required = True
    end
    object xRegFactAnulacionCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      Required = True
    end
  end
  object xRemision: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT'
      '  *'
      'FROM VF_REMISION'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'CANAL = :CANAL'
      'ORDER BY ID_REMISION'
      '')
    Left = 240
    Top = 192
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
      end>
    object xRemisionEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      Required = True
    end
    object xRemisionCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      Required = True
    end
    object xRemisionTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'TIPO'
      Required = True
      Size = 3
    end
    object xRemisionID_REMISION: TIntegerField
      FieldName = 'ID_REMISION'
      Origin = 'ID_REMISION'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xRemisionOBLIGADOEMISION_NOMBRERAZON: TStringField
      FieldName = 'OBLIGADOEMISION_NOMBRERAZON'
      Origin = 'OBLIGADOEMISION_NOMBRERAZON'
      Required = True
      Size = 120
    end
    object xRemisionOBLIGADOEMISION_NIF: TStringField
      FieldName = 'OBLIGADOEMISION_NIF'
      Origin = 'OBLIGADOEMISION_NIF'
      Required = True
      Size = 9
    end
    object xRemisionREPRESENTANTE_NOMBRERAZON: TStringField
      FieldName = 'REPRESENTANTE_NOMBRERAZON'
      Origin = 'REPRESENTANTE_NOMBRERAZON'
      Required = True
      Size = 120
    end
    object xRemisionREPRESENTANTE_NIF: TStringField
      FieldName = 'REPRESENTANTE_NIF'
      Origin = 'REPRESENTANTE_NIF'
      Required = True
      Size = 9
    end
    object xRemisionREMISIONVOL_FECHAFINVERIFACTU: TSQLTimeStampField
      FieldName = 'REMISIONVOL_FECHAFINVERIFACTU'
      Origin = 'REMISIONVOL_FECHAFINVERIFACTU'
    end
    object xRemisionREMISIONVOL_INCIDENCIA: TStringField
      FieldName = 'REMISIONVOL_INCIDENCIA'
      Origin = 'REMISIONVOL_INCIDENCIA'
      Required = True
      Size = 1
    end
    object xRemisionREMISIONREQUERIMIENTO_REFREQ: TStringField
      FieldName = 'REMISIONREQUERIMIENTO_REFREQ'
      Origin = 'REMISIONREQUERIMIENTO_REFREQ'
      Required = True
    end
    object xRemisionREMISIONREQUERIMIENTO_FINREQ: TStringField
      FieldName = 'REMISIONREQUERIMIENTO_FINREQ'
      Origin = 'REMISIONREQUERIMIENTO_FINREQ'
      Required = True
      Size = 1
    end
    object xRemisionSOAP_REQUEST: TMemoField
      FieldName = 'SOAP_REQUEST'
      Origin = 'SOAP_REQUEST'
      BlobType = ftMemo
    end
    object xRemisionSOAP_RESPONSE: TMemoField
      FieldName = 'SOAP_RESPONSE'
      Origin = 'SOAP_RESPONSE'
      BlobType = ftMemo
    end
    object xRemisionCSV: TStringField
      FieldName = 'CSV'
      Origin = 'CSV'
      Required = True
    end
    object xRemisionTIMESTAMPPRESENTACION: TStringField
      FieldName = 'TIMESTAMPPRESENTACION'
      Origin = 'TIMESTAMPPRESENTACION'
      Required = True
      Size = 34
    end
    object xRemisionESTADO_ENVIO: TStringField
      FieldName = 'ESTADO_ENVIO'
      Origin = 'ESTADO_ENVIO'
      Required = True
    end
  end
  object xRegFacturas: TFDQuery
    AfterOpen = xRegFacturasAfterOpen
    BeforeClose = xRegFacturasBeforeClose
    Connection = DMMain.DB
    Transaction = TLocal
    UpdateTransaction = TUpdate
    UpdateObject = FDUCabecera
    SQL.Strings = (
      'SELECT * FROM VF_SECUENCIA'
      'WHERE'
      'EMPRESA = :EMPRESA AND'
      'CANAL = :CANAL AND'
      'ID_REMISION = 0'
      'ORDER BY ID_SECUENCIA'
      '')
    Left = 64
    Top = 16
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end>
    object xRegFacturasID_SECUENCIA: TIntegerField
      FieldName = 'ID_SECUENCIA'
      Origin = 'ID_SECUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xRegFacturasTIPO_REGISTRO: TStringField
      FieldName = 'TIPO_REGISTRO'
      Origin = 'TIPO_REGISTRO'
      Required = True
      Size = 3
    end
    object xRegFacturasENCADENAMIENTO_PRIMERREG: TStringField
      FieldName = 'ENCADENAMIENTO_PRIMERREG'
      Origin = 'ENCADENAMIENTO_PRIMERREG'
      Required = True
      Size = 1
    end
    object xRegFacturasENC_RA_IDEMISORFACTURA: TStringField
      FieldName = 'ENC_RA_IDEMISORFACTURA'
      Origin = 'ENC_RA_IDEMISORFACTURA'
      Required = True
      Size = 9
    end
    object xRegFacturasENC_RA_NUMSERIEFACTURA: TStringField
      FieldName = 'ENC_RA_NUMSERIEFACTURA'
      Origin = 'ENC_RA_NUMSERIEFACTURA'
      Required = True
      Size = 60
    end
    object xRegFacturasENC_RA_FECHAEXPEDICIONFACTURA: TSQLTimeStampField
      FieldName = 'ENC_RA_FECHAEXPEDICIONFACTURA'
      Origin = 'ENC_RA_FECHAEXPEDICIONFACTURA'
      Required = True
    end
    object xRegFacturasENC_RA_HUELLA: TStringField
      FieldName = 'ENC_RA_HUELLA'
      Origin = 'ENC_RA_HUELLA'
      Required = True
      Size = 65
    end
    object xRegFacturasFECHAHORAHUSOGENREGISTRO: TStringField
      FieldName = 'FECHAHORAHUSOGENREGISTRO'
      Origin = 'FECHAHORAHUSOGENREGISTRO'
      Required = True
      Size = 34
    end
    object xRegFacturasID_SISTEMAINFORMATICO: TIntegerField
      FieldName = 'ID_SISTEMAINFORMATICO'
      Origin = 'ID_SISTEMAINFORMATICO'
      Required = True
    end
    object xRegFacturasTIPOHUELLA: TStringField
      FieldName = 'TIPOHUELLA'
      Origin = 'TIPOHUELLA'
      Size = 2
    end
    object xRegFacturasINFO_HUELLA: TStringField
      FieldName = 'INFO_HUELLA'
      Origin = 'INFO_HUELLA'
      Required = True
      Size = 500
    end
    object xRegFacturasHUELLA: TStringField
      FieldName = 'HUELLA'
      Origin = 'HUELLA'
      Required = True
      Size = 65
    end
    object xRegFacturasID_REMISION: TIntegerField
      FieldName = 'ID_REMISION'
      Origin = 'ID_REMISION'
      Required = True
    end
    object xRegFacturasEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      Required = True
    end
    object xRegFacturasCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      Required = True
    end
    object xRegFacturasESTADO_REGISTRO: TStringField
      FieldName = 'ESTADO_REGISTRO'
      Origin = 'ESTADO_REGISTRO'
      Required = True
    end
    object xRegFacturasCODIGO_ERROR_REGISTRO: TStringField
      FieldName = 'CODIGO_ERROR_REGISTRO'
      Origin = 'CODIGO_ERROR_REGISTRO'
      Required = True
    end
    object xRegFacturasDESCRIPCIONERRORREGISTRO: TStringField
      FieldName = 'DESCRIPCIONERRORREGISTRO'
      Origin = 'DESCRIPCIONERRORREGISTRO'
      Required = True
      Size = 500
    end
    object xRegFacturasACTIVO: TSmallintField
      FieldName = 'ACTIVO'
      Origin = 'ACTIVO'
      Required = True
    end
  end
  object MTTipoFactura: TFDMemTable
    Active = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvPersistent, rvSilentMode]
    ResourceOptions.Persistent = True
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 376
    Top = 224
    Content = {
      4144425310000000BD030000FF00010001FF02FF0304001A0000004D00540054
      00690070006F00460061006300740075007200610005001A0000004D00540054
      00690070006F0046006100630074007500720061000600000000000700000800
      32000000090000FF0AFF0B0400160000005400490050004F0046004100430054
      005500520041000500160000005400490050004F004600410043005400550052
      0041000C00010000000E000D000F000200000010000111000112000113000114
      00011500011600160000005400490050004F0046004100430054005500520041
      00170002000000FEFF0B04001600000044004500530043005200490050004300
      49004F004E000500160000004400450053004300520049005000430049004F00
      4E000C00020000000E000D000F00640000001000011100011200011300011400
      011500011600160000004400450053004300520049005000430049004F004E00
      170064000000FEFEFF18FEFF19FEFF1AFF1B1C00010000001E001D00FF1F0000
      02000000523501002F0000004661637475726120526563746966696361746976
      6120656E2066616374757261732073696D706C6966696361646173FEFEFF1B1C
      00020000001E001D00FF1F000002000000523401001D00000046616374757261
      20526563746966696361746976612028526573746F29FEFEFF1B1C0003000000
      1E001D00FF1F0000020000005233010021000000466163747572612052656374
      69666963617469766120284172742E2038302E3429FEFEFF1B1C00040000001E
      001D00FF1F000002000000523201002100000046616374757261205265637469
      666963617469766120284172742E2038302E3329FEFEFF1B1C00050000001E00
      1D00FF1F00000200000052310100480000004661637475726120526563746966
      6963617469766120284172742038302E3120792038302E322C2038302E362079
      206572726F722066756E6461646F20656E206465726563686F29FEFEFF1B1C00
      060000001E001D00FF1F00000200000046330100500000004661637475726120
      656D697469646120656E207375737469747563696F6E20646520666163747572
      61732073696D706C696669636164617320666163747572616461732079206465
      636C617261646173FEFEFF1B1C00070000001E001D00FF1F0000020000004632
      01001D000000466163747572612053696D706C6966696361646120287469636B
      657429FEFEFF1B1C00080000001E001D00FF1F00000200000046310100070000
      0046616374757261FEFEFEFEFEFF20FEFF21220013000000FF23FEFEFE0E004D
      0061006E0061006700650072001E005500700064006100740065007300520065
      0067006900730074007200790012005400610062006C0065004C006900730074
      000A005400610062006C00650008004E0061006D006500140053006F00750072
      00630065004E0061006D0065000A0054006100620049004400240045006E0066
      006F0072006300650043006F006E00730074007200610069006E00740073001E
      004D0069006E0069006D0075006D004300610070006100630069007400790018
      0043006800650063006B004E006F0074004E0075006C006C00140043006F006C
      0075006D006E004C006900730074000C0043006F006C0075006D006E00100053
      006F0075007200630065004900440018006400740041006E0073006900530074
      00720069006E0067001000440061007400610054007900700065000800530069
      007A0065001400530065006100720063006800610062006C006500120041006C
      006C006F0077004E0075006C006C000800420061007300650014004F0041006C
      006C006F0077004E0075006C006C0012004F0049006E00550070006400610074
      00650010004F0049006E00570068006500720065001A004F0072006900670069
      006E0043006F006C004E0061006D006500140053006F00750072006300650053
      0069007A0065001C0043006F006E00730074007200610069006E0074004C0069
      0073007400100056006900650077004C006900730074000E0052006F0077004C
      00690073007400060052006F0077000A0052006F007700490044001600720073
      0055006E006300680061006E006700650064001A0052006F0077005000720069
      006F0072005300740061007400650010004F0072006900670069006E0061006C
      001800520065006C006100740069006F006E004C006900730074001C00550070
      00640061007400650073004A006F00750072006E0061006C0012005300610076
      00650050006F0069006E0074000E004300680061006E00670065007300}
    object MTTipoFacturaTIPOFACTURA: TStringField
      FieldName = 'TIPOFACTURA'
      Size = 2
    end
    object MTTipoFacturaDESCRIPCION: TStringField
      FieldName = 'DESCRIPCION'
      Size = 100
    end
  end
  object MTTipoRectificativa: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'TIPORECTIFICATIVA'
        DataType = ftString
        Size = 1
      end
      item
        Name = 'DESCRIPCION'
        DataType = ftString
        Size = 100
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvPersistent, rvSilentMode]
    ResourceOptions.Persistent = True
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 376
    Top = 296
    Content = {
      414442531000000011020000FF00010001FF02FF030400260000004D00540054
      00690070006F0052006500630074006900660069006300610074006900760061
      000500260000004D0054005400690070006F0052006500630074006900660069
      00630061007400690076006100060000000000070000080032000000090000FF
      0AFF0B0400220000005400490050004F00520045004300540049004600490043
      00410054004900560041000500220000005400490050004F0052004500430054
      004900460049004300410054004900560041000C00010000000E000D000F0001
      0000001000011100011200011300011400011500011600220000005400490050
      004F005200450043005400490046004900430041005400490056004100170001
      000000FEFF0B0400160000004400450053004300520049005000430049004F00
      4E000500160000004400450053004300520049005000430049004F004E000C00
      020000000E000D000F0064000000100001110001120001130001140001150001
      1600160000004400450053004300520049005000430049004F004E0017006400
      0000FEFEFF18FEFF19FEFF1AFF1B1C0000000000FF1D0000010000004901000F
      000000506F72206469666572656E63696173FEFEFF1B1C0001000000FF1D0000
      01000000530100110000000D0A506F72207375737469747563696F6EFEFEFEFE
      FEFF1EFEFF1F200021000000FF21FEFEFE0E004D0061006E0061006700650072
      001E005500700064006100740065007300520065006700690073007400720079
      0012005400610062006C0065004C006900730074000A005400610062006C0065
      0008004E0061006D006500140053006F0075007200630065004E0061006D0065
      000A0054006100620049004400240045006E0066006F0072006300650043006F
      006E00730074007200610069006E00740073001E004D0069006E0069006D0075
      006D0043006100700061006300690074007900180043006800650063006B004E
      006F0074004E0075006C006C00140043006F006C0075006D006E004C00690073
      0074000C0043006F006C0075006D006E00100053006F00750072006300650049
      00440018006400740041006E007300690053007400720069006E006700100044
      0061007400610054007900700065000800530069007A00650014005300650061
      00720063006800610062006C006500120041006C006C006F0077004E0075006C
      006C000800420061007300650014004F0041006C006C006F0077004E0075006C
      006C0012004F0049006E0055007000640061007400650010004F0049006E0057
      0068006500720065001A004F0072006900670069006E0043006F006C004E0061
      006D006500140053006F007500720063006500530069007A0065001C0043006F
      006E00730074007200610069006E0074004C0069007300740010005600690065
      0077004C006900730074000E0052006F0077004C00690073007400060052006F
      0077000A0052006F0077004900440010004F0072006900670069006E0061006C
      001800520065006C006100740069006F006E004C006900730074001C00550070
      00640061007400650073004A006F00750072006E0061006C0012005300610076
      00650050006F0069006E0074000E004300680061006E00670065007300}
    object StringField1: TStringField
      DisplayWidth = 1
      FieldName = 'TIPORECTIFICATIVA'
      Size = 1
    end
    object StringField2: TStringField
      FieldName = 'DESCRIPCION'
      Size = 100
    end
  end
  object MTEmitidaTerceroDestinatario: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'EMITIDAPORTERCEROODEST'
        DataType = ftString
        Size = 1
      end
      item
        Name = 'DESCRIPCION'
        DataType = ftString
        Size = 100
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvPersistent, rvSilentMode]
    ResourceOptions.Persistent = True
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 376
    Top = 360
    Content = {
      414442531000000002020000FF00010001FF02FF03040016000000460044004D
      0065006D005400610062006C0065003100050016000000460044004D0065006D
      005400610062006C0065003100060000000000070000080032000000090000FF
      0AFF0B04002C00000045004D004900540049004400410050004F005200540045
      0052004300450052004F004F00440045005300540005002C00000045004D0049
      00540049004400410050004F0052005400450052004300450052004F004F0044
      004500530054000C00010000000E000D000F0001000000100001110001120001
      13000114000115000116002C00000045004D004900540049004400410050004F
      0052005400450052004300450052004F004F0044004500530054001700010000
      00FEFF0B0400160000004400450053004300520049005000430049004F004E00
      0500160000004400450053004300520049005000430049004F004E000C000200
      00000E000D000F00640000001000011100011200011300011400011500011600
      160000004400450053004300520049005000430049004F004E00170064000000
      FEFEFF18FEFF19FEFF1AFF1B1C0000000000FF1D0000010000004401000C0000
      0044657374696E61746172696FFEFEFF1B1C0001000000FF1D00000100000054
      0100070000005465726365726FFEFEFEFEFEFF1EFEFF1F200023000000FF21FE
      FEFE0E004D0061006E0061006700650072001E00550070006400610074006500
      73005200650067006900730074007200790012005400610062006C0065004C00
      6900730074000A005400610062006C00650008004E0061006D00650014005300
      6F0075007200630065004E0061006D0065000A00540061006200490044002400
      45006E0066006F0072006300650043006F006E00730074007200610069006E00
      740073001E004D0069006E0069006D0075006D00430061007000610063006900
      74007900180043006800650063006B004E006F0074004E0075006C006C001400
      43006F006C0075006D006E004C006900730074000C0043006F006C0075006D00
      6E00100053006F0075007200630065004900440018006400740041006E007300
      690053007400720069006E006700100044006100740061005400790070006500
      0800530069007A0065001400530065006100720063006800610062006C006500
      120041006C006C006F0077004E0075006C006C00080042006100730065001400
      4F0041006C006C006F0077004E0075006C006C0012004F0049006E0055007000
      640061007400650010004F0049006E00570068006500720065001A004F007200
      6900670069006E0043006F006C004E0061006D006500140053006F0075007200
      63006500530069007A0065001C0043006F006E00730074007200610069006E00
      74004C00690073007400100056006900650077004C006900730074000E005200
      6F0077004C00690073007400060052006F0077000A0052006F00770049004400
      10004F0072006900670069006E0061006C001800520065006C00610074006900
      6F006E004C006900730074001C0055007000640061007400650073004A006F00
      750072006E0061006C001200530061007600650050006F0069006E0074000E00
      4300680061006E00670065007300}
    object StringField3: TStringField
      DisplayWidth = 1
      FieldName = 'EMITIDAPORTERCEROODEST'
      Size = 1
    end
    object StringField4: TStringField
      FieldName = 'DESCRIPCION'
      Size = 100
    end
  end
  object xRemisionSOAP: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT'
      '  SOAP_REQUEST, SOAP_RESPONSE'
      'FROM VF_REMISION'
      'WHERE'
      'ID_REMISION = :ID_REMISION'
      '')
    Left = 504
    Top = 208
    ParamData = <
      item
        Name = 'ID_REMISION'
        ParamType = ptInput
      end>
  end
  object DSRemision: TDataSource
    DataSet = xRemision
    Left = 312
    Top = 176
  end
  object xConfiguracion: TFDQuery
    Connection = DMMain.DB
    SQL.Strings = (
      'SELECT * FROM VF_CONFIGURACION'
      'WHERE'
      '  EMPRESA=:EMPRESA AND '
      '  CANAL=:CANAL ')
    Left = 64
    Top = 336
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftSmallint
        ParamType = ptInput
      end
      item
        Name = 'CANAL'
        DataType = ftSmallint
        ParamType = ptInput
      end>
    object xConfiguracionEMPRESA: TSmallintField
      FieldName = 'EMPRESA'
      Origin = 'EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xConfiguracionCANAL: TSmallintField
      FieldName = 'CANAL'
      Origin = 'CANAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object xConfiguracionCERTIFICADO: TBlobField
      FieldName = 'CERTIFICADO'
      Origin = 'CERTIFICADO'
    end
    object xConfiguracionCLAVE: TStringField
      FieldName = 'CLAVE'
      Origin = 'CLAVE'
      Required = True
      Size = 60
    end
    object xConfiguracionNOMBRERAZON: TStringField
      FieldName = 'NOMBRERAZON'
      Origin = 'NOMBRERAZON'
      Required = True
      Size = 120
    end
    object xConfiguracionNIF: TStringField
      FieldName = 'NIF'
      Origin = 'NIF'
      Required = True
      Size = 9
    end
    object xConfiguracionIDOTRO_CODIGOPAIS: TStringField
      FieldName = 'IDOTRO_CODIGOPAIS'
      Origin = 'IDOTRO_CODIGOPAIS'
      Required = True
      Size = 2
    end
    object xConfiguracionIDOTRO_IDTYPE: TStringField
      FieldName = 'IDOTRO_IDTYPE'
      Origin = 'IDOTRO_IDTYPE'
      Required = True
      Size = 2
    end
    object xConfiguracionIDOTRO_ID: TStringField
      FieldName = 'IDOTRO_ID'
      Origin = 'IDOTRO_ID'
      Required = True
    end
    object xConfiguracionNOMBRESISTEMAINFORMATICO: TStringField
      FieldName = 'NOMBRESISTEMAINFORMATICO'
      Origin = 'NOMBRESISTEMAINFORMATICO'
      Required = True
      Size = 34
    end
    object xConfiguracionIDSISTEMAINFORMATICO: TStringField
      FieldName = 'IDSISTEMAINFORMATICO'
      Origin = 'IDSISTEMAINFORMATICO'
      Size = 2
    end
    object xConfiguracionNUMEROINSTALACION: TStringField
      FieldName = 'NUMEROINSTALACION'
      Origin = 'NUMEROINSTALACION'
      Required = True
      Size = 100
    end
    object xConfiguracionTIPOUSOPOSIBLESOLOVERIFACTU: TStringField
      FieldName = 'TIPOUSOPOSIBLESOLOVERIFACTU'
      Origin = 'TIPOUSOPOSIBLESOLOVERIFACTU'
      Required = True
      Size = 1
    end
    object xConfiguracionTIPOUSOPOSIBLEMULTIOT: TStringField
      FieldName = 'TIPOUSOPOSIBLEMULTIOT'
      Origin = 'TIPOUSOPOSIBLEMULTIOT'
      Required = True
      Size = 1
    end
    object xConfiguracionINDICADORMULTIPLESOT: TStringField
      FieldName = 'INDICADORMULTIPLESOT'
      Origin = 'INDICADORMULTIPLESOT'
      Required = True
      Size = 1
    end
    object xConfiguracionENTORNO_PREUBAS: TSmallintField
      FieldName = 'ENTORNO_PREUBAS'
      Origin = 'ENTORNO_PREUBAS'
      Required = True
    end
    object xConfiguracionINTERVALO_REFRESCO: TIntegerField
      FieldName = 'INTERVALO_REFRESCO'
      Origin = 'INTERVALO_REFRESCO'
      Required = True
    end
  end
end
