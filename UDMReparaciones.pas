unit UDMReparaciones;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet, Vcl.StdCtrls,
  {$IFDEF FASTREPORTDESIGNER}
  frCoreClasses,
  {$ENDIF}
  frxClass,
  System.Generics.Collections, frxDBSet, frCoreClasses;

type
  TDMReparaciones = class(TDataModule)
    DSCabecera: TDataSource;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabecera: TFDQuery;
    QCabeceraIDCABREPARAR: TIntegerField;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCLIENTE: TIntegerField;
    QCabeceraTERCERO: TIntegerField;
    QCabeceraEQUIPO: TStringField;
    QCabeceraMARCA: TStringField;
    QCabeceraMODELO: TStringField;
    QCabeceraNUM_SERIE: TStringField;
    QCabeceraCONDICION: TStringField;
    QCabeceraOT: TStringField;
    QCabeceraTECNICO: TStringField;
    QCabeceraFECHA_AVISO: TSQLTimeStampField;
    QCabeceraFECHA_ENTRADA: TSQLTimeStampField;
    QCabeceraFECHA_SALIDA: TSQLTimeStampField;
    QCabeceraOBSERVACIONES_CLIENTE: TMemoField;
    QCabeceraTIPO_ACTUACION: TSmallintField;
    QCabeceraTRABAJO_REALIZADO: TMemoField;
    QCabeceraESTADO: TSmallintField;
    QCabeceraCARGO_COSTE: TSmallintField;
    QCabeceraID_NUM_SERIE: TIntegerField;
    QCabeceraTOTAL_COSTE: TFloatField;
    QCabeceraESTADO_REPAR: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraREPARACION: TIntegerField;
    QCabeceraID_FICHA_TECNICA: TIntegerField;
    QCabeceraID_S: TIntegerField;
    QCabeceraSERIE_DOC: TStringField;
    QCabeceraKILOMETROS: TStringField;
    QCabeceraSERIE: TStringField;
    QCabeceraFECHA_PREV_SALIDA: TSQLTimeStampField;
    QCabeceraCONTACTO_EMAIL: TStringField;
    QCabeceraCONTACTO_NOMBRE: TStringField;
    QCabeceraCONTACTO_TELEFONO: TStringField;
    QCabeceraKILOMETROS_ENTRADA: TFloatField;
    QCabeceraSITUACION: TSmallintField;
    QCabeceraID_S_ORIGEN: TIntegerField;
    QCabeceraPROYECTO: TIntegerField;
    QCabeceraTIPO: TIntegerField;
    QCabeceraCONTACTO_LATITUD: TFloatField;
    QCabeceraCONTACTO_LONGITUD: TFloatField;
    QCabeceraCONTACTO_LOCALIDAD: TStringField;
    QCabeceraCONTACTO_DIR_NOMBRE: TStringField;
    QCabeceraCONTACTO_DIR_NOMBRE_2: TStringField;
    QCabeceraHORARIO_1_DESDE: TSQLTimeStampField;
    QCabeceraHORARIO_1_HASTA: TSQLTimeStampField;
    QCabeceraHORARIO_2_DESDE: TSQLTimeStampField;
    QCabeceraHORARIO_2_HASTA: TSQLTimeStampField;
    QCabeceraDIRECCION_DOCUMENTO: TSmallintField;
    QCabeceraID_REP_RECEPCION: TIntegerField;
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraNOMBRE_R_SOCIAL: TStringField;
    QCabeceraTITULO_ESTADO: TStringField;
    QCabeceraTITULO_SITUACION: TStringField;
    QCabeceraTITULO_TIPO_REPARACION: TStringField;
    QCabeceraTITULO_TIPO_ACTUACION: TStringField;
    QCabeceraTITULO_PROYECTO: TStringField;
    QCabeceraTITULO_LOCALIDAD: TStringField;
    QCabeceraCODIGO_POSTAL: TStringField;
    QCabeceraEJERCICIO_ORIGEN: TSmallintField;
    QCabeceraCANAL_ORIGEN: TSmallintField;
    QCabeceraSERIE_ORIGEN: TStringField;
    QCabeceraTIPO_ORIGEN: TStringField;
    QCabeceraRIG_ORIGEN: TIntegerField;
    QCabeceraEJERCICIO_DESTINO: TSmallintField;
    QCabeceraCANAL_DESTINO: TSmallintField;
    QCabeceraSERIE_DESTINO: TStringField;
    QCabeceraTIPO_DESTINO: TStringField;
    QCabeceraRIG_DESTINO: TIntegerField;
    QCabeceraMATRICULA: TStringField;
    QCabeceraCOMBUSTIBLE: TFloatField;
    QCabeceraID_EMPLEADO: TIntegerField;
    QCabeceraEMPLEADO: TIntegerField;
    QCabeceraNOMBRE_EMPLEADO: TStringField;
    QCabeceraFECHA: TSQLTimeStampField;
    QCabeceraTESTIGO_AVERIA: TSmallintField;
    QCabeceraESTADO_PLACAS_MATRICULA: TSmallintField;
    QCabeceraESTADO_CRISTALES: TSmallintField;
    QCabeceraANTENA: TSmallintField;
    QCabeceraPILOTOS_Y_FAROS: TSmallintField;
    QCabeceraAPERTURA_PUERTAS_DELANTERAS: TSmallintField;
    QCabeceraAPERTURA_PUERTAS_TRASERAS: TSmallintField;
    QCabeceraELEVALUNAS_DELATEROS: TSmallintField;
    QCabeceraELEVALUNAS_TRASEROS: TSmallintField;
    QCabeceraRETROVISORES: TSmallintField;
    QCabeceraCOMENTARIO_ESTADO: TMemoField;
    QCabeceraTRABAJOS_A_REALIZAR: TMemoField;
    QCabeceraID_GALERIA_RECEPCION: TIntegerField;
    QCabeceraCOMENTARIOS_CLIENTE: TMemoField;
    QCabeceraAUTORIZA_PRESUPUESTO: TSmallintField;
    QCabeceraAUTORIZA_PRUEBAS: TSmallintField;
    QCabeceraPIEZAS_DEL_CLIENTE: TSmallintField;
    QCabeceraRECOGER_PIEZAS_SUSTITUIDAS: TSmallintField;
    QCabeceraID_FIRMA: TIntegerField;
    FDUDetalle: TFDUpdateSQL;
    FDUCabecera: TFDUpdateSQL;
    QDetalle: TFDQuery;
    QDetalleIDCABREPARAR: TIntegerField;
    QDetalleUNIDADES: TFloatField;
    QDetalleARTICULO: TStringField;
    QDetalleMATERIAL: TStringField;
    QDetallePRECIO: TFloatField;
    QDetalleTOTAL: TFloatField;
    QDetalleLINEA: TSmallintField;
    QDetallePRECIO_VENTA: TFloatField;
    QDetalleTIPO_IVA: TSmallintField;
    QDetalleEMPRESA: TSmallintField;
    QDetalleDESCUENTO: TCurrencyField;
    QDetalleTITULO_ART: TStringField;
    QDetalleEJERCICIO: TSmallintField;
    QDetalleCANAL: TSmallintField;
    QDetalleIMPORTE_DESCUENTO: TFloatField;
    QDetalleIMPORTE_IVA: TFloatField;
    QDetalleLIQUIDO: TFloatField;
    QDetallePORCENTAJE_IVA: TCurrencyField;
    QDetalleID_DETALLES_E_ORIGEN: TIntegerField;
    QDirecciones: TFDQuery;
    QDireccionesTERCERO: TIntegerField;
    QDireccionesDIRECCION: TSmallintField;
    QDireccionesDIR_TIPO: TStringField;
    QDireccionesDIR_NOMBRE: TStringField;
    QDireccionesDIR_NOMBRE_2: TStringField;
    QDireccionesDIR_NUMERO: TStringField;
    QDireccionesDIR_BLOQUE_ESCALERA: TStringField;
    QDireccionesDIR_PISO: TStringField;
    QDireccionesDIR_PUERTA: TStringField;
    QDireccionesDIR_LOCALIDAD: TStringField;
    QDireccionesDIR_CLASE: TSmallintField;
    QDireccionesDIR_TELEFONO01: TStringField;
    QDireccionesDIR_TELEFONO02: TStringField;
    QDireccionesDIR_TELEFAX: TStringField;
    QDireccionesCODIGO_EDI: TStringField;
    QDireccionesDIR_DEFECTO: TSmallintField;
    QDireccionesID_LOCAL: TIntegerField;
    QDireccionesULT_MODIFICACION: TSQLTimeStampField;
    QDireccionesDIR_TRANSPORTISTA: TIntegerField;
    QDireccionesCOLONIA: TStringField;
    QDireccionesDIR_NOMBRE_3: TStringField;
    QDireccionesACTIVO: TSmallintField;
    QDireccionesID_FORCEMANAGER: TIntegerField;
    QDireccionesBANCO: TSmallintField;
    QDireccionesDIR_COMPLETA: TStringField;
    QDireccionesDIR_COMPLETA_N: TStringField;
    QDireccionesNOTAS: TMemoField;
    QDireccionesPOBLACION: TStringField;
    QDireccionesREGION: TStringField;
    QDireccionesCODIGO_POSTAL: TStringField;
    QDireccionesID_CODIGO_POSTAL: TIntegerField;
    QDireccionesLATITUD: TFloatField;
    QDireccionesLONGITUD: TFloatField;
    QDireccionesPAIS_DIRECCION: TStringField;
    QDireccionesDIRECCION_LITERAL: TMemoField;
    QDireccionesPROVINCIA: TStringField;
    QDireccionesHORARIO: TStringField;
    QDireccionesMEDIOS: TStringField;
    QDireccionesDIR_CORREO: TStringField;
    QDireccionesDIR_CONTACTO: TStringField;
    QProyectos: TFDQuery;
    QSituacionReparacion: TFDQuery;
    QTipoReparacion: TFDQuery;
    QTipoReparacionTIPO: TIntegerField;
    QTipoReparacionTITULO: TStringField;
    QLocalidades: TFDQuery;
    QFirmas: TFDQuery;
    QFirmasID_FIRMA: TIntegerField;
    QFirmasEMPRESA: TSmallintField;
    QFirmasTIPO: TStringField;
    QFirmasID_DOC: TIntegerField;
    QFirmasNOMBRE: TStringField;
    QFirmasNIF: TStringField;
    QFirmasFECHA: TSQLTimeStampField;
    QFirmasFIRMA: TBlobField;
    QFirmasCOMENTARIO: TMemoField;
    QFirmasFORMATO: TStringField;
    QFirmasDISPOSITIVO: TStringField;
    QTipoActuacion: TFDQuery;
    QArticulos: TFDQuery;
    QArticulosEMPRESA: TSmallintField;
    QArticulosEJERCICIO: TSmallintField;
    QArticulosCANAL: TSmallintField;
    QArticulosARTICULO: TStringField;
    QArticulosTITULO: TStringField;
    QArticulosTITULO_LARGO: TStringField;
    QArticulosID_FAMILIA: TIntegerField;
    QArticulosFAMILIA: TStringField;
    QArticulosID_SUBFAMILIA: TIntegerField;
    QArticulosSUBFAMILIA: TStringField;
    QArticulosP_COSTE: TFloatField;
    QArticulosABIERTO: TSmallintField;
    QArticulosVIRTUAL: TSmallintField;
    QArticulosCONTROL_STOCK: TSmallintField;
    QArticulosPAIS: TStringField;
    QArticulosTIPO_IVA: TSmallintField;
    QArticulosCTA_COMPRAS: TStringField;
    QArticulosCTA_VENTAS: TStringField;
    QArticulosCTA_DEVOLUCION_COMPRAS: TStringField;
    QArticulosCTA_DEVOLUCION_VENTAS: TStringField;
    QArticulosCTA_ABONO_COMPRAS: TStringField;
    QArticulosCTA_ABONO_VENTAS: TStringField;
    QArticulosENTRADA: TIntegerField;
    QArticulosUNIDADES: TStringField;
    QArticulosTITULO_CORTO: TStringField;
    QArticulosNOTAS: TMemoField;
    QArticulosDISPONIBILIDAD: TSmallintField;
    QArticulosACTUALIZA_VENTA: TSmallintField;
    QArticulosPTO_VERDE: TFloatField;
    QArticulosCONTROLA_MEDIDAS: TIntegerField;
    QArticulosSERIALIZADO: TSmallintField;
    QArticulosGARANTIA: TSmallintField;
    QArticulosPRODUCCION: TSmallintField;
    QArticulosDESCUENTO: TCurrencyField;
    QArticulosDESCUENTO_2: TCurrencyField;
    QArticulosDESCUENTO_3: TCurrencyField;
    QArticulosIVA_ESCANDALLO: TSmallintField;
    QArticulosPVP_POR_UD_SECUNDARIA: TSmallintField;
    QArticulosALFA_1: TStringField;
    QArticulosALFA_2: TStringField;
    QArticulosALFA_3: TStringField;
    QArticulosALFA_4: TStringField;
    QArticulosALFA_5: TStringField;
    QArticulosALFA_6: TStringField;
    QArticulosALFA_7: TStringField;
    QArticulosALFA_8: TStringField;
    QArticulosSERIALIZADO_KRI: TSmallintField;
    QArticulosLOTES_KRI: TSmallintField;
    QArticulosLOTES: TSmallintField;
    QArticulosMULTIPLO_1: TFloatField;
    QArticulosMULTIPLO_2: TFloatField;
    QArticulosMULTIPLO_3: TFloatField;
    QArticulosMULTIPLO_4: TFloatField;
    QArticulosFACTOR_ESCALA: TFloatField;
    QArticulosUD_MINIMO_COMPRA: TFloatField;
    QArticulosUD_MINIMO_VENTA: TFloatField;
    QArticulosID_A_M_C_T: TIntegerField;
    QArticulosID_A: TIntegerField;
    QArticulosID_C_A: TIntegerField;
    QArticulosIMAGEN: TIntegerField;
    QArticulosID_GALERIA: TIntegerField;
    QArticulosCODIGO_INTRA: TStringField;
    QArticulosPESO: TFloatField;
    QArticulosUBICABLE: TSmallintField;
    QArticulosVOLUMEN_UNIT: TFloatField;
    QArticulosDIAMETRO_UNIT: TFloatField;
    QArticulosDEFECTO_UD_SECUNDARIA: TFloatField;
    QArticulosNOTAS_COMPRAS: TMemoField;
    QArticulosNOTAS_VENTAS: TMemoField;
    QArticulosNO_CALCULA_STOCKMINMAX: TSmallintField;
    QArticulosCRC_NOTAS: TStringField;
    QArticulosCRC_NOTAS_COMPRAS: TStringField;
    QArticulosCRC_NOTAS_VENTAS: TStringField;
    QArticulosANTICIPO: TSmallintField;
    QArticulosANTICIPO_CONTADO: TSmallintField;
    QArticulosANTICIPO_PREG_DATOS: TSmallintField;
    QArticulosWEB: TSmallintField;
    QArticulosFABRICANTE: TIntegerField;
    QArticulosBAJA: TSmallintField;
    QArticulosFECHA_BAJA: TSQLTimeStampField;
    QArticulosMOTIVO_BAJA: TStringField;
    QArticulosTIPO_CLAVE_ADR: TIntegerField;
    QArticulosCANTIDAD_LIMITADA: TSmallintField;
    QArticulosTIPO_ARTICULO_TYC: TStringField;
    QArticulosZ_MODELO: TStringField;
    QArticulosZ_LINEA: TFloatField;
    QArticulosZ_SALIDA: TFloatField;
    QArticulosZ_ARMAZON: TStringField;
    QArticulosZ_LONA: TStringField;
    QArticulosZ_LONA_TIPO: TStringField;
    QArticulosZ_LONA_FORMA: TStringField;
    QArticulosZ_LONA_MODELO: TStringField;
    QArticulosZ_LONA_CONFECCION: TStringField;
    QArticulosZ_LACADO: TSmallintField;
    QArticulosZ_TIPO_LACADO: TStringField;
    QArticulosZ_CORTE: TSmallintField;
    QArticulosZ_QUITAR_SI_HAY_MOTOR: TSmallintField;
    QArticulosZ_SUSTITUTO: TStringField;
    QArticulosZ_KIT_TIPO: TStringField;
    QArticulosZ_PREPARABLE: TSmallintField;
    QArticulosZ_MERMA: TCurrencyField;
    QArticulosZ_FORZAR_LACADO_SN: TSmallintField;
    QArticulosZ_TIPO_LACADO_FORZADO: TStringField;
    QArticulosCOMPONENTE_MOTOR: TSmallintField;
    QArticulosULT_MODIFICACION: TSQLTimeStampField;
    QArticulosZ_LAM_ANCHO: TFloatField;
    QArticulosZ_LAM_LARGO: TFloatField;
    QArticulosZ_LAM_COLOR: TStringField;
    QArticulosSUBTIPO_ARTICULO_TYC: TStringField;
    QArticulosEXPORTAR: TSmallintField;
    QArticulosCOSTE_ADICIONAL: TFloatField;
    QArticulosZ_QUITAR_SI_ES_MANUAL: TSmallintField;
    QArticulosID_MARCA: TIntegerField;
    QArticulosMARCA: TStringField;
    QArticulosTITULO_MARCA: TStringField;
    QArticulosPMP: TFloatField;
    QArticulosPRECIO_MERCADO: TFloatField;
    QArticulosCOD_COLOR_HILO: TStringField;
    QArticulosID_A_M: TIntegerField;
    QArticulosBLOQUEO_COMPRAS: TSmallintField;
    QArticulosMOTIVO_BLOQUEO_COMPRAS: TStringField;
    QArticulosBLOQUEO_VENTAS: TSmallintField;
    QArticulosMOTIVO_BLOQUEO_VENTAS: TStringField;
    QArticulosADR_PACKAGE: TStringField;
    QArticulosTIPO_ARTICULO: TStringField;
    QArticulosTIPO_REGISTRO_FITOSANITARIO: TStringField;
    QArticulosPREPARABLE: TSmallintField;
    QArticulosTIPO_IBAE: TSmallintField;
    QArticulosLITROS_POR_UNIDAD: TFloatField;
    QArticulosZ_RIBETE_DEFECTO: TStringField;
    QArticulosZ_LON_COLOR_1: TStringField;
    QArticulosZ_LON_COLOR_2: TStringField;
    QArticulosZ_LON_COLOR_3: TStringField;
    QArticulosFORMULA_DEFECTO: TIntegerField;
    QArticulosTIPO_IMPUESTO_ADICIONAL: TSmallintField;
    QArticulosGENERAR_PEDIDO_COMPRA_SIEMPRE: TSmallintField;
    QArticulosSECCION: TStringField;
    QArticulosFACTOR_UNIDAD: TFloatField;
    QArticulosNO_APLICA_DESC_LINEA_CLIENTE: TSmallintField;
    QArticulosALTO: TFloatField;
    QArticulosANCHO: TFloatField;
    QArticulosFONDO: TFloatField;
    QArticulosFECHA_ALTA: TSQLTimeStampField;
    QArticulosKG_PLASTICO_VIRGEN: TFloatField;
    QArticulosIMPORTE_IEPNR: TFloatField;
    QArticulosECOTASA: TFloatField;
    QArticulosTASA_DE_DESTRUCCION: TFloatField;
    QArticulosPASTADAS: TIntegerField;
    QArticulosPASTADA_CANT_ETIQUETAS: TIntegerField;
    QArticulosINFLUYE_MARGEN: TSmallintField;
    QArticulosPARETO: TStringField;
    QArticulosESTRATEGIA_COMPRA: TIntegerField;
    QArticulosIEPNR_CLAVE_PRODUCTO: TStringField;
    QArticulosIEPNR_KILOGRAMOS: TFloatField;
    QArticulosIEPNR_KILOGRAMOS_NO_RECICLADOS: TFloatField;
    QArticulosREQUIERE_LOTE_SIMPLE: TSmallintField;
    QSeries: TFDQuery;
    QTareas: TFDQuery;
    QEmpleados: TFDQuery;
    QEmpleadosIDCABREPARAR: TIntegerField;
    QEmpleadosEMPRESA: TSmallintField;
    QEmpleadosEMPLEADO: TIntegerField;
    QEmpleadosID_EMPLEADO: TIntegerField;
    QEmpleadosLINEA_TAREA: TSmallintField;
    QTareasEMPRESA: TSmallintField;
    QTareasEJERCICIO: TSmallintField;
    QTareasCANAL: TSmallintField;
    QTareasSERIE: TStringField;
    QTareasREPARACION: TIntegerField;
    QTareasIDCABREPARACION: TIntegerField;
    QTareasLINEA_TAREA: TSmallintField;
    QTareasTAREA: TStringField;
    QTareasTIPOTAREA: TStringField;
    QTareasCOMENTARIO: TMemoField;
    QTareasRECURSO: TStringField;
    QTareasCANTIDAD: TFloatField;
    QTareasPRE_COS_UNI_PRE: TFloatField;
    QTareasTOTAL_VAR_PRE: TFloatField;
    QTareasPRECIO_FIJO_PRE: TFloatField;
    QTareasTOTAL_PRE: TFloatField;
    QTareasPRE_COS_UNI_REAL: TFloatField;
    QTareasTOTAL_VAR_REAL: TFloatField;
    QTareasPRECIO_FIJO_REAL: TFloatField;
    QTareasTOTAL_REAL: TFloatField;
    QTareasESTADO: TSmallintField;
    QTareasFECHA_FIN_TAREA: TSQLTimeStampField;
    QTareasIDENTIFICADOR: TIntegerField;
    QTareasENTRADA: TIntegerField;
    QTareasCANTIDAD_UTIL: TFloatField;
    QTareasTIEMPO: TFloatField;
    QTareasTIEMPO_UTIL: TFloatField;
    QTareasTOTAL_IMP: TFloatField;
    QTareasPRECIO_IMP: TFloatField;
    QTareasTOTAL: TFloatField;
    QTareasTOTAL_HORAS: TFloatField;
    QTareasTIEMPO_PRODUCCION: TStringField;
    QTareasFECHA_INICIO_TAREA: TSQLTimeStampField;
    QTareasSECCION: TStringField;
    QTareasPRODUCIENDO: TSmallintField;
    QTareasSITUACION: TSmallintField;
    QTiposTareas: TFDQuery;
    QTiposTareasTAREA: TStringField;
    QTiposTareasTITULO: TStringField;
    QEmpleadosMostrar: TFDQuery;
    QEmpleadosTITULO: TStringField;
    QEmpleadosMostrarEMPRESA: TSmallintField;
    QEmpleadosMostrarEMPLEADO: TIntegerField;
    QEmpleadosMostrarTERCERO: TIntegerField;
    QEmpleadosMostrarTITULO: TStringField;
    QEmpleadosMostrarID_EMPLEADO: TIntegerField;
    frxReport1: TfrxReport;
    frxDBQCabecera: TfrxDBDataset;
    frxDBQDirecciones: TfrxDBDataset;
    QTerceros: TFDQuery;
    frxDBQTerceros: TfrxDBDataset;
    frxDBQDetalle: TfrxDBDataset;
    QTotales: TFDQuery;
    QEstados: TFDQuery;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QDetalleNewRecord(DataSet: TDataSet);
    procedure EstableceCondiciones(Articulo: TField);
    procedure QDetalleARTICULOChange(Sender: TField);
    function BuscaDescNumSerie(Articulo: string; Codigo: integer): string;
    procedure QEmpleadosNewRecord(DataSet: TDataSet);
    procedure QEmpleadosTITULOGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure QTareasNewRecord(DataSet: TDataSet);
    procedure QTareasTIPOTAREAChange(Sender: TField);
    procedure RefrescaTotales;
  private
    { Private declarations }
    UtilizaVehiculo: Boolean;
  public
    { Public declarations }
    procedure TraspasaDocumento(Tipo: string);
    procedure CambiaSerie(aSerie: string);
    procedure AbreArticulos;
    procedure Filtra(Filtro: string);
    function DameConsultasReporte: TList<TFDQuery>;
    procedure AbreClientes;
  end;

var
  DMReparaciones: TDMReparaciones;
  SQLBase: TStrings;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMMain, UEntorno, UUtiles, Vcl.Controls, System.Threading, Vcl.Dialogs, frxDesgn;
{$R *.dfm}

procedure TDMReparaciones.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  with SQLBase do
  begin
    Add(' SELECT * FROM VER_REPAR_CAB_REPARACIONES ');
    Add(' WHERE ');
    Add(FiltroEntorno('1110'));
  end;

  UtilizaVehiculo := (DMMain.EstadoKri(474) = 1);

  with QCabecera do
  begin
    SQL.clear;
    SQL.Add(' SELECT * FROM VER_REPAR_CAB_REPARACIONES ');
    SQL.Add(' WHERE ');
    SQL.Add(' EMPRESA=:EMPRESA AND ');
    SQL.Add(' EJERCICIO=:EJERCICIO AND ');
    SQL.Add(' CANAL=:CANAL AND ');
    SQL.Add(' SERIE=:SERIE ');
    SQL.Add(' ORDER BY IDCABREPARAR ');

    ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
    ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
    ParamByName('CANAL').AsInteger := Entorno.Canal;
    ParamByName('SERIE').AsString := Entorno.Serie;
    Open;
  end;

  AsignaDisplayFormat(QCabecera, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  AsignaDisplayFormat(QDetalle, MascaraN, MascaraI, FormatSettings.ShortDateFormat);

  RellenaNulos(QTareas,[])
end;

procedure TDMReparaciones.AbreClientes;
begin

end;

procedure TDMReparaciones.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QDetalle.Open;

  QDirecciones.Open;
  with QProyectos do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    // ParamByName('PROYECTO').AsInteger := QCabeceraPROYECTO.AsInteger;
    Open;
  end;

  QSituacionReparacion.Open;
  QTipoReparacion.Open;

  with QLocalidades do
  begin
    Close;
    ParamByName('C_PAIS').AsString := Entorno.Pais;
    ParamByName('IDIOMA').AsString := Entorno.Idioma;
    Open;
  end;

  QFirmas.Open;
  QTipoActuacion.Open;
  QSeries.Open;
  QTareas.Open;
  QEmpleados.Open;
  QTiposTareas.Open;
  QEmpleadosMostrar.Open;
  QTerceros.Open;
  QEstados.open;
  RefrescaTotales;
 
end;

procedure TDMReparaciones.RefrescaTotales;
begin
  with QTotales do
  begin
    Close;
    ParamByName('IDCABREPARAR').AsInteger := QCabeceraIDCABREPARAR.AsInteger;
    Open;
  end;
end;

procedure TDMReparaciones.AbreArticulos;
begin
  with QArticulos do
  begin
    Close;
    Params.ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    Params.ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
    Params.ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
    Open
  end;
end;

procedure TDMReparaciones.QCabeceraBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) then
  begin
    DMMain.Contador_Gen(DataSet, 'REPARAR_CAB', 'IDCABREPARAR');
    DataSet.FieldByName('REPARACION').AsInteger := DMMain.Contador_EECS(DataSet.FieldByName('SERIE').AsString, 'REP');
  end;

  // La parte fecha siempre será 01/01/200
  QCabeceraHORARIO_1_DESDE.AsDateTime := RecodeDate(QCabeceraHORARIO_1_DESDE.AsDateTime, 2000, 1, 1);
  QCabeceraHORARIO_1_HASTA.AsDateTime := RecodeDate(QCabeceraHORARIO_1_HASTA.AsDateTime, 2000, 1, 1);
  QCabeceraHORARIO_2_DESDE.AsDateTime := RecodeDate(QCabeceraHORARIO_2_DESDE.AsDateTime, 2000, 1, 1);
  QCabeceraHORARIO_2_HASTA.AsDateTime := RecodeDate(QCabeceraHORARIO_2_HASTA.AsDateTime, 2000, 1, 1);
end;

procedure TDMReparaciones.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraFECHA_AVISO.AsDateTime := Entorno.FechaTrab;
  QCabeceraFECHA_ENTRADA.AsDateTime := Entorno.FechaTrab;
  QCabeceraFECHA_PREV_SALIDA.AsDateTime := Entorno.FechaTrab;
  QCabeceraFECHA_SALIDA.AsDateTime := Entorno.FechaTrab;
  QCabeceraSERIE_DOC.AsString := Entorno.Serie;
  QCabeceraSERIE.AsString := Entorno.Serie;
  QCabeceraPROYECTO.AsInteger := 0;
  QCabeceraSITUACION.AsInteger := 1;
  QCabeceraESTADO.AsInteger := 3;
  QCabeceraTIPO_ACTUACION.AsInteger := 1;
  QCabeceraTIPO.AsInteger := 1;
  QCabeceraHORARIO_1_DESDE.AsDateTime := EncodeDateTime(2000, 1, 1, 0, 0, 0, 0);
  QCabeceraHORARIO_1_HASTA.AsDateTime := EncodeDateTime(2000, 1, 1, 23, 59, 59, 0);
  QCabeceraHORARIO_2_DESDE.AsDateTime := EncodeDateTime(2000, 1, 1, 0, 0, 0, 0);
  QCabeceraHORARIO_2_HASTA.AsDateTime := EncodeDateTime(2000, 1, 1, 23, 59, 59, 0);
  QCabeceraFECHA_ENTRADA.AsDateTime := Entorno.FechaTrab;
end;

procedure TDMReparaciones.QDetalleARTICULOChange(Sender: TField);
begin
  QDetalleTITULO_ART.AsString := DMMain.DameTitulo('ART_ARTICULOS', 'TITULO_LARGO', 'ARTICULO', '1000', '',
    QDetalleARTICULO.AsString);
end;

procedure TDMReparaciones.QDetalleNewRecord(DataSet: TDataSet);
begin
  QDetalleEMPRESA.AsInteger := QCabeceraEMPRESA.AsInteger;
  QDetalleEJERCICIO.AsInteger := QCabeceraEJERCICIO.AsInteger;
  QDetalleCANAL.AsInteger := QCabeceraCANAL.AsInteger;

  QDetalleIDCABREPARAR.AsInteger := QCabeceraIDCABREPARAR.AsInteger;

  // Num. Linea siguiente
  QDetalleLINEA.AsInteger := DMMain.DameLineaSiguiente('REP', QCabeceraIDCABREPARAR.AsInteger);
  QDetalleUNIDADES.AsFloat := 1;
  EstableceCondiciones(QDetalleARTICULO);
  QDetalleMATERIAL.AsString := '';
  RellenaNulos(QDetalle,[]);
end;

procedure TDMReparaciones.QEmpleadosNewRecord(DataSet: TDataSet);
begin
  QEmpleadosEMPRESA.AsInteger := QTareasEMPRESA.AsInteger;
  QEmpleadosIDCABREPARAR.AsInteger := QTareasIDCABREPARACION.AsInteger;
  QEmpleadosLINEA_TAREA.AsInteger := QTareasLINEA_TAREA.AsInteger;
end;

procedure TDMReparaciones.QEmpleadosTITULOGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
  Text := DMMain.DameTituloEmpleado(QEmpleadosEMPLEADO.AsInteger);
end;

procedure TDMReparaciones.QTareasNewRecord(DataSet: TDataSet);
begin
  QTareasEMPRESA.AsInteger := QCabeceraEMPRESA.AsInteger;
  QTareasEJERCICIO.AsInteger := QCabeceraEJERCICIO.AsInteger;
  QTareasCANAL.AsInteger := QCabeceraCANAL.AsInteger;
  QTareasSERIE.AsString := QCabeceraSERIE.AsString;
  QTareasREPARACION.AsInteger := QCabeceraREPARACION.AsInteger;
  QTareasIDCABREPARACION.AsInteger := QCabeceraIDCABREPARAR.AsInteger;

  QTareasTIPOTAREA.AsString := LeeParametro('REPTARE001');
  QTareasSECCION.AsString := 'DES';
  QTareasRECURSO.AsString := 'MO';
end;

procedure TDMReparaciones.QTareasTIPOTAREAChange(Sender: TField);
begin
  if QTareas.State in [dsEdit, dsInsert] then
    QTareasTAREA.Text := DMMain.DameTitulo('PRO_SYS_TAREAS', 'TITULO', 'TAREA', '', '', QTareasTIPOTAREA.AsString);
end;

procedure TDMReparaciones.TraspasaDocumento(Tipo: string);
var
  info_raparar: string;
  EmpresaDestino, EmpresaOrigen: string;
  Seguir: Boolean;
  SerieDestino, Consulta, SerieOut, DatoTitulo: string;
  FechaOut: TDateTime;
begin
  EmpresaOrigen := Entorno.Empresa.ToString;
  EmpresaDestino := '';
  if (Trim(QCabeceraSERIE_DOC.AsString) <> '') then
    SerieDestino := Trim(QCabeceraSERIE_DOC.AsString)
  else
    SerieDestino := Entorno.Serie;

  Seguir := True;
  // Pido empresa destino
  if (LeeParametro('REPTRAS001') = 'S') then
  begin
    Consulta := ' SELECT EMPRESA, TITULO FROM SYS_EMPRESAS ';

    PideDatos('Entre la Empresa Destino', Consulta, 'EMPRESA;TITULO', 'EMPRESA', EmpresaOrigen, 'TITULO', 0, 0,
      EmpresaDestino, DatoTitulo, FechaOut);
    Seguir := EmpresaDestino <> EmpresaOrigen;
  end;

  // Pido serie destino
  if (Seguir) then
  begin
    Consulta := ' SELECT SERIE, TITULO FROM VER_CANALES_SERIES ' + ' WHERE EMPRESA = ' + Entorno.Empresa.ToString +
      ' AND EJERCICIO = ' + Entorno.Ejercicio.ToString + ' AND CANAL = ' + Entorno.Canal.ToString + ' ORDER BY SERIE ';

    PideDatos('Entre la serie', Consulta, 'SERIE;TITULO', 'SERIE', SerieDestino, 'TITULO', 0, 0, SerieOut, DatoTitulo,
      FechaOut);
    Seguir := SerieDestino <> Entorno.Serie;
  end;

  if (Seguir) then
  begin
    info_raparar := '';
    if (LeeParametro('REPTRAS006') <> 'S') then
    begin
      // Es posa en un string totes les dades a traspassar a l'albarà al camp notas
      if (UtilizaVehiculo) then
      begin
        with DameQueryRO(Self, DMMain.DB) do
        begin
          try
            SQL.Add(' SELECT R.MATRICULA, R.MARCA, R.MODELO, R.BASTIDOR, M.TITULO ');
            SQL.Add(' FROM REP_FICHA_TECNICA R ');
            SQL.Add(' LEFT JOIN SYS_MARCA M ');
            SQL.Add(' ON R.MARCA = M.MARCA ');
            SQL.Add(' WHERE ');
            SQL.Add(' ID_FICHA_TECNICA = :ID_FICHA_TECNICA ');
            ParamByName('ID_FICHA_TECNICA').AsInteger := QCabeceraID_FICHA_TECNICA.AsInteger;
            Open;
            info_raparar := Format(_('Reparacion %s (Id: %s) de fecha %s' + #13#10 + 'Vehiculo: %s' + #13#10 +
              'Marca: %s Modelo: %s' + #13#10 + 'Kilometros: %.0f' + #13#10 + 'Bastidor: %s'),
              [QCabeceraREPARACION.AsString, QCabeceraIDCABREPARAR.AsString,
              FormatDateTime(Entorno.FormatSettings.ShortDateFormat, QCabeceraFECHA_ENTRADA.AsDateTime),
              FieldByName('MATRICULA').AsString, FieldByName('TITULO').AsString, FieldByName('MODELO').AsString,
              QCabeceraKILOMETROS_ENTRADA.AsFloat, FieldByName('BASTIDOR').AsString]);
          finally
            Free;
          end;
        end;
      end
      else
      begin
        info_raparar := Format(_('Reparacion %s (Id: %s) de fecha %s'),
          [QCabeceraREPARACION.AsString, QCabeceraIDCABREPARAR.AsString,
          FormatDateTime(Entorno.FormatSettings.ShortDateFormat, QCabeceraFECHA_ENTRADA.AsDateTime)]);
        if (Trim(QCabeceraEQUIPO.AsString) <> '') then
          info_raparar := info_raparar + Format(#13#10 + _('Equipo %s'), [QCabeceraEQUIPO.AsString]);
        if (Trim(QCabeceraMARCA.AsString) <> '') then
          info_raparar := info_raparar + Format(#13#10 + _('Marca %s Modelo %s'),
            [QCabeceraMARCA.AsString, QCabeceraMODELO.AsString]);
        if (Trim(QCabeceraNUM_SERIE.AsString) <> '') then
          info_raparar := info_raparar + Format(#13#10 + _('Nro. Serie %s'), [QCabeceraNUM_SERIE.AsString]);
        if (QCabeceraID_NUM_SERIE.AsInteger <> 0) then
          info_raparar := info_raparar + Format(#13#10 + _('Nro. Serie %s'),
            [BuscaDescNumSerie(QCabeceraEQUIPO.AsString, QCabeceraID_NUM_SERIE.AsInteger)]);
      end;
    end;

    with DameQueryRO(Self, DMMain.DB) do
    begin
      try
        SQL.Text :=
          'SELECT ID_S FROM REP_GENERA_DOCUMENTO(:EMPRESA, :EJERCICIO, :CANAL, :SERIE, :TIPO, :ID_REPARAR, :ENTRADA, :INFO_REPARAR, :EMPRESA_DST)';
        ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
        ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
        ParamByName('CANAL').AsInteger := Entorno.Canal;
        ParamByName('SERIE').AsString := SerieDestino;
        ParamByName('TIPO').AsString := Tipo;
        ParamByName('ID_REPARAR').AsInteger := QCabeceraIDCABREPARAR.AsInteger;
        ParamByName('ENTRADA').AsInteger := Entorno.Entrada;
        ParamByName('INFO_REPARAR').AsString := info_raparar;
        ParamByName('EMPRESA_DST').AsInteger := StrToInt(EmpresaDestino);
        Open;
      finally
        Free;
      end;
    end;

    QCabecera.Refresh;
  end;
end;

function TDMReparaciones.BuscaDescNumSerie(Articulo: string; Codigo: integer): string;
begin
  Result := '';
  if (Codigo <> 0) then
  begin
    with DameQueryRO(Self, DMMain.DB) do
    begin
      try
        SQL.Add(' SELECT NSERIE FROM ART_ARTICULOS_SERIALIZACION ');
        SQL.Add(' WHERE ');
        SQL.Add(' EMPRESA = :EMPRESA AND ');
        SQL.Add(' CANAL = :CANAL AND ');
        SQL.Add(' ARTICULO = :ARTICULO AND ');
        SQL.Add(' CODIGO = :CODIGO ');
        SQL.Add(' ORDER BY NSERIE ');
        ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
        ParamByName('CANAL').AsInteger := Entorno.Canal;
        ParamByName('ARTICULO').AsString := Articulo;
        ParamByName('CODIGO').AsInteger := Codigo;
        Open;
        Result := FieldByName('NSERIE').AsString;
      finally
        Free;
      end;
    end;
  end;
end;

procedure TDMReparaciones.EstableceCondiciones(Articulo: TField);
var
  Modo: integer;
  Tarifa: string;
begin
  // Busco la tarifa del cliente
  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Add(' SELECT TARIFA FROM EMP_CLIENTES ');
      SQL.Add(' WHERE ');
      SQL.Add(' EMPRESA = :EMPRESA AND ');
      SQL.Add(' CLIENTE = :CLIENTE ');
      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('CLIENTE').AsInteger := QCabeceraCLIENTE.AsInteger;
      Open;
      Tarifa := FieldByName('TARIFA').AsString;
    finally
      Free;
    end;
  end;

  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Add(' SELECT * FROM G_PRECIO_VENTA_MONEDA(:EMPRESA, :CLIENTE, :ARTICULO, :TARIFA, :FECHA, :EJERCICIO, :CANAL, ');
      SQL.Add(' :UNIDADES_EXT, :PRECIOP, :UNIDADES, :MONEDA, :ID_A, :UNIDADES_OLD, :IDIOMA, :TIPO_LINEA, :ID_P_OLD, :ALMACEN, :FACTOR) ');
      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('CLIENTE').AsInteger := QCabeceraCLIENTE.AsInteger;
      ParamByName('ARTICULO').AsString := QDetalleARTICULO.AsString;
      ParamByName('TARIFA').AsString := Tarifa;
      ParamByName('FECHA').AsDateTime := QCabeceraFECHA_ENTRADA.AsDateTime;
      ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
      ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
      ParamByName('UNIDADES_EXT').AsFloat := 0;
      ParamByName('PRECIOP').AsFloat := 0; // Precio;
      ParamByName('UNIDADES').AsFloat := QDetalleUNIDADES.AsFloat;
      ParamByName('MONEDA').AsString := Entorno.Moneda;
      ParamByName('ID_A').AsInteger := DMMain.DameIdArticulo(QDetalleARTICULO.AsString);
      ParamByName('UNIDADES_OLD').AsFloat := 0; // Unidades_Old;
      ParamByName('IDIOMA').AsString := Entorno.Idioma;
      ParamByName('TIPO_LINEA').AsString := 'NOR';
      ParamByName('ID_P_OLD').AsInteger := 0;
      // ParamByName('ALMACEN').AsString := Entorno.AlmacenDefecto;
      ParamByName('FACTOR').AsFloat := 1;
      Open;

      // 0: Precio de Tarifa; 1-11: Precio de condiciones
      Modo := FieldByName('MODO').AsInteger;

      {
        if (Trim(QMDetalleTITULO_IDIOMA.AsString) = '') then
        QMDetalleTITULO_IDIOMA.AsString := FieldByName['TITULO_IDIOMA'].AsString;
      }
      if (Trim(QDetalleTITULO_ART.AsString) = '') then
        QDetalleTITULO_ART.AsString := FieldByName('TITULO').AsString;

      // if ((FieldByName['PRECIO_ANT'].AsInteger = 0) or Forzar) then
      // begin
      QDetallePRECIO_VENTA.AsFloat := FieldByName('PRECIO').AsFloat;
      QDetalleDESCUENTO.AsFloat := FieldByName('DESCUENTO').AsFloat;
      QDetallePRECIO.AsFloat := FieldByName('PRECIO_COSTE').AsFloat;

      // QMDetalleDESCUENTO_2.AsFloat := FieldByName['DESCUENTO_2'].AsFloat;
      // QMDetalleDESCUENTO_3.AsFloat := FieldByName['DESCUENTO_3'].AsFloat;
      // QMDetalleID_P.AsInteger := FieldByName['ID_P'].AsInteger;
      // Utiliza precio coste de art_tarifas_precios
      // end;
    finally
      Free;
    end;
  end;
end;

procedure TDMReparaciones.CambiaSerie(aSerie: string);
begin
  with QCabecera do
  begin
    Close;
    ParamByName('SERIE').AsString := aSerie;
    Open;
  end;
end;

procedure TDMReparaciones.Filtra(Filtro: string);
begin
  if (Filtro <> '') then
    with QCabecera do
    begin
      begin
        Close;
        SQL.clear;
        SQL.Text := SQLBase.Text;
        SQL.Add(' AND ' + Filtro);
      end;
      Open;
    end;
end;

function TDMReparaciones.DameConsultasReporte: TList<TFDQuery>;
begin
  Result := TList<TFDQuery>.Create;
  Result.Add(QCabecera);
  Result.Add(QDetalle);
  Result.Add(QTerceros);
  Result.Add(QDirecciones);
  Result.Add(DMMain.QDatosEmpresa);
end;

end.
