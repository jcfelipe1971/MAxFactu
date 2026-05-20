unit UDMAlbaranes;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet,
{$IFDEF FASTREPORTDESIGNER}
  frCoreClasses,
{$ENDIF}
  frxClass, frxDBSet, System.Generics.Collections;

type
  TDMAlbaranes = class(TDataModule)
    QCabecera: TFDQuery;
    DSCabecera: TDataSource;
    QDetalle: TFDQuery;
    FDUCabecera: TFDUpdateSQL;
    FDUDetalle: TFDUpdateSQL;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraSERIE: TStringField;
    QCabeceraTIPO: TStringField;
    QCabeceraRIG: TIntegerField;
    QCabeceraALMACEN: TStringField;
    QCabeceraMONEDA: TStringField;
    QCabeceraFECHA: TSQLTimeStampField;
    QCabeceraTERCERO: TIntegerField;
    QCabeceraTITULO: TStringField;
    QCabeceraDIRECCION: TSmallintField;
    QCabeceraDIR_COMPLETA: TStringField;
    QCabeceraCODIGO_POSTAL: TStringField;
    QCabeceraLOCALIDAD: TStringField;
    QCabeceraCLIENTE: TIntegerField;
    QCabeceraCONTACTO: TIntegerField;
    QCabeceraSU_REFERENCIA: TStringField;
    QCabeceraFORMA_PAGO: TStringField;
    QCabeceraBANCO: TSmallintField;
    QCabeceraCAMPANYA: TIntegerField;
    QCabeceraNOTAS: TMemoField;
    QCabeceraESTADO: TSmallintField;
    QCabeceraBULTOS: TSmallintField;
    QCabeceraLINEAS: TIntegerField;
    QCabeceraBRUTO: TFloatField;
    QCabeceraI_DTO_LINEAS: TFloatField;
    QCabeceraS_BASES: TFloatField;
    QCabeceraM_BRUTO: TFloatField;
    QCabeceraC_TOTAL: TFloatField;
    QCabeceraAGENTE: TIntegerField;
    QCabeceraS_CUOTA_IVA: TFloatField;
    QCabeceraS_CUOTA_RE: TFloatField;
    QCabeceraB_DTO_LINEAS: TFloatField;
    QCabeceraDTO_PP: TCurrencyField;
    QCabeceraDTO_CIAL: TCurrencyField;
    QCabeceraI_DTO_CIAL: TFloatField;
    QCabeceraI_DTO_PP: TFloatField;
    QCabeceraB_COMISION: TFloatField;
    QCabeceraI_COMISION: TFloatField;
    QCabeceraPOR_FINANCIACION: TCurrencyField;
    QCabeceraI_FINANCIACION: TFloatField;
    QCabeceraLIQUIDO: TFloatField;
    QCabeceraENTRADA: TIntegerField;
    QCabeceraTRANSPORTISTA: TIntegerField;
    QCabeceraI_BASE_RETENCION: TFloatField;
    QCabeceraP_RETENCION: TCurrencyField;
    QCabeceraI_RETENCION: TFloatField;
    QCabeceraTIPO_IRPF: TSmallintField;
    QCabeceraA_IRPF: TSmallintField;
    QCabeceraTOTAL_A_COBRAR: TFloatField;
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraPORTES: TSmallintField;
    QCabeceraTARIFA: TStringField;
    QCabeceraID_S: TIntegerField;
    QCabeceraBULTOS_KRI: TSmallintField;
    QCabeceraGARANTIA: TIntegerField;
    QCabeceraAGRUPACION_KRI: TIntegerField;
    QCabeceraALMACEN_DEPOSITO: TStringField;
    QCabeceraNUM_MOV_DEPOSITO: TIntegerField;
    QCabeceraDEPOSITO: TSmallintField;
    QCabeceraDEVOLUCION_DEPOSITO: TSmallintField;
    QCabeceraIDIOMA: TStringField;
    QCabeceraTIPO_PORTES: TSmallintField;
    QCabeceraPOR_PORTES: TFloatField;
    QCabeceraI_PORTES: TFloatField;
    QCabeceraI_PORTES_CANAL: TFloatField;
    QCabeceraRANGO: TIntegerField;
    QCabeceraINDICE: TIntegerField;
    QCabeceraCAMBIO_FIJO: TSmallintField;
    QCabeceraVALOR_CAMB_FIJO: TFloatField;
    QCabeceraVALOR_CAMB_FIJO_INV: TFloatField;
    QCabeceraPROYECTO: TIntegerField;
    QCabeceraNOTAS_INTERNAS_KRI: TMemoField;
    QCabeceraTIPO_LINEA_KRI: TIntegerField;
    QCabeceraTIT_CONTACTO: TStringField;
    QCabeceraMODIFICA_DOC: TIntegerField;
    QCabeceraALBARAN_VALORADO: TSmallintField;
    QCabeceraFECHA_SERVIDO: TSQLTimeStampField;
    QCabeceraZ_REF_CLIENTE: TStringField;
    QCabeceraEMPLEADO_RESPONSABLE: TIntegerField;
    QCabeceraEMPLEADO_ATENCION: TIntegerField;
    QCabeceraDOCUMENTO_MUESTRAS: TSmallintField;
    QCabeceraFACTURABLE: TSmallintField;
    QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField;
    QCabeceraENTRADA_FACTURACION: TIntegerField;
    QCabeceraCOMPRADOR_EDI: TStringField;
    QCabeceraTOTAL_ANTICIPADO: TFloatField;
    QCabeceraUNIDADES: TFloatField;
    QCabeceraFOLIO: TIntegerField;
    QCabeceraTIPO_DOC_TRIBUTARIO: TStringField;
    QCabeceraSII_FMA_PAGO: TSmallintField;
    QCabeceraTIPO_VENTA: TIntegerField;
    QCabeceraID_TIPO_DESPACHO: TIntegerField;
    QCabeceraFECHA_ENTREGA_REPARTO: TSQLTimeStampField;
    QCabeceraZ_OBSERVACION: TStringField;
    QCabeceraCOMPRADOR: TStringField;
    QCabeceraEMPAQUETADO_EMPRESA: TSmallintField;
    QCabeceraDIR_RECOGIDA_MANUAL: TMemoField;
    QCabeceraDIR_ENTREGA_MANUAL: TMemoField;
    QCabeceraEQUIPO_RECOGIDA: TStringField;
    QCabeceraEQUIPO_ENTREGA: TStringField;
    QCabeceraMATRICULA_RECOGIDA: TStringField;
    QCabeceraMATRICULA_ENTREGA: TStringField;
    QCabeceraFECHA_RECOGIDA_MANUAL: TSQLTimeStampField;
    QCabeceraFECHA_ENTREGA_MANUAL: TSQLTimeStampField;
    QCabeceraUSUARIO_CREACION: TSmallintField;
    QCabeceraID_TIPO_GIRO_CLIENTE: TIntegerField;
    QCabeceraCODIGO_GIRO_CLIENTE: TIntegerField;
    QCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField;
    QCabeceraCODIGO_GIRO_EMPRESA: TIntegerField;
    QCabeceraINDTRASLADO: TIntegerField;
    QCabeceraTPOIMPRESION: TStringField;
    QCabeceraCARTA_PORTE_TRANSPORTISTA: TIntegerField;
    QCabeceraCOD_MOTIVO_ABONO: TIntegerField;
    QCabeceraMODO_IVA: TSmallintField;
    QCabeceraID_FICHA_TECNICA: TIntegerField;
    QCabeceraDIA_PAGO_1: TSmallintField;
    QCabeceraDIA_PAGO_2: TSmallintField;
    QCabeceraDIA_PAGO_3: TSmallintField;
    QDetalleEMPRESA: TSmallintField;
    QDetalleEJERCICIO: TSmallintField;
    QDetalleCANAL: TSmallintField;
    QDetalleSERIE: TStringField;
    QDetalleTIPO: TStringField;
    QDetalleRIG: TIntegerField;
    QDetalleLINEA: TIntegerField;
    QDetalleALMACEN: TStringField;
    QDetalleARTICULO: TStringField;
    QDetalleTITULO: TStringField;
    QDetalleUNIDADES: TFloatField;
    QDetallePRECIO: TFloatField;
    QDetallePIEZAS_X_BULTO: TSmallintField;
    QDetalleBULTOS: TSmallintField;
    QDetalleDESCUENTO: TCurrencyField;
    QDetalleDESCUENTO_2: TCurrencyField;
    QDetalleDESCUENTO_3: TCurrencyField;
    QDetalleCOMISION: TCurrencyField;
    QDetalleP_COSTE: TFloatField;
    QDetalleM_MOV_STOCK: TIntegerField;
    QDetalleTIPO_IVA: TSmallintField;
    QDetalleP_IVA: TCurrencyField;
    QDetalleP_RECARGO: TCurrencyField;
    QDetalleBRUTO: TFloatField;
    QDetalleB_COMISION: TFloatField;
    QDetalleI_DESCUENTO: TFloatField;
    QDetalleB_IMPONIBLE: TFloatField;
    QDetalleB_DTO_LINEA: TFloatField;
    QDetalleI_COMISION: TFloatField;
    QDetalleC_IVA: TFloatField;
    QDetalleC_RECARGO: TFloatField;
    QDetalleT_COSTE: TFloatField;
    QDetalleM_BRUTO: TFloatField;
    QDetalleLIQUIDO: TFloatField;
    QDetalleENTRADA: TIntegerField;
    QDetalleNOTAS: TMemoField;
    QDetalleNOTAS2: TMemoField;
    QDetalleUNIDADES_EXT: TFloatField;
    QDetalleTOTAL_UNIDADES_EXT: TFloatField;
    QDetalleNSERIE: TStringField;
    QDetalleUNIDADES_SEC: TFloatField;
    QDetalleID_DETALLES_S: TIntegerField;
    QDetalleID_S: TIntegerField;
    QDetalleID_A: TIntegerField;
    QDetalleID_C_A: TIntegerField;
    QDetalleNO_FABRICACION_KRI: TStringField;
    QDetalleUNIDADES_FACTURADAS: TFloatField;
    QDetalleLINEA_SERVIDA: TSmallintField;
    QDetalleCAJA_EDI: TIntegerField;
    QDetalleTIPO_CAJA_EDI: TStringField;
    QDetalleCOMISION_LINEAL: TFloatField;
    QDetalleI_COMISION_LINEAL: TFloatField;
    QDetalleFECHA_PRE_DET: TSQLTimeStampField;
    QDetalleFECHA_REC_DET: TSQLTimeStampField;
    QDetalleTITULO_IDIOMA: TStringField;
    QDetalleTIPO_LINEA_KRI: TIntegerField;
    QDetalleORDEN: TIntegerField;
    QDetalleTIPO_LINEA: TStringField;
    QDetallePROC_PROMOCION: TSmallintField;
    QDetalleORIGEN: TIntegerField;
    QDetalleID_P: TIntegerField;
    QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField;
    QDetallePROYECTO: TIntegerField;
    QDetalleLINEA_RELACION: TSmallintField;
    QDetalleCRC_NOTAS: TStringField;
    QDetalleCRC_NOTAS2: TStringField;
    QDetallePRO_NUM_PLANO: TStringField;
    QDetalleTIPO_UNIDAD_LOGISTICA: TStringField;
    QDetalleTITULO_UNIDAD_LOGISTICA: TStringField;
    QDetalleU_POR_U_LOGISTICA: TFloatField;
    QDetalleRELACIONAR_U_LOGISTICA: TSmallintField;
    QDetalleUNIDADES_LOGISTICAS: TFloatField;
    QDetalleID_UBICACION: TIntegerField;
    QDetalleCOMPOSICION: TStringField;
    QDetalleID_A_UBICACION: TIntegerField;
    QDetalleUNIDADES_UB: TFloatField;
    QDetalleALMACEN_UB: TStringField;
    QDetalleCALLE: TStringField;
    QDetalleESTANTERIA: TStringField;
    QDetalleREPISA: TStringField;
    QDetallePOSICION: TStringField;
    QDetalleLOTE_SIMPLE: TStringField;
    QDetalleDIRECCION_ENTREGA: TSmallintField;
    QDetallePAIS: TStringField;
    QDetalleCOSTE_ADICIONAL: TFloatField;
    QDetalleID_IMAGEN: TIntegerField;
    QDetalleCODIGO_CLIENTE: TStringField;
    QDetalleTITULO_CLIENTE: TStringField;
    QDetalleMANIPULACION: TSmallintField;
    QDetalleALFA_1: TStringField;
    QDetalleALFA_2: TStringField;
    QDetalleALFA_3: TStringField;
    QDetalleALFA_4: TStringField;
    QDetalleALFA_5: TStringField;
    QDetalleALFA_6: TStringField;
    QDetalleALFA_7: TStringField;
    QDetalleALFA_8: TStringField;
    QDetalleINVERSION_SUJETO_PASIVO: TSmallintField;
    QDetalleDECIMALES_UNIDADES: TSmallintField;
    QDetalleSIGNO_UNIDADES: TStringField;
    QDetalleTIPO_IMPUESTO_ADICIONAL: TSmallintField;
    QDetalleP_IMPUESTO_ADICIONAL: TCurrencyField;
    QDetalleLOTEABLE: TSmallintField;
    QDetalleCANT_LOTE: TFloatField;
    QDetalleID_LOTE: TIntegerField;
    QDetalleLOTE: TStringField;
    QDetallePESO: TFloatField;
    QDetallePESO_TOTAL: TFloatField;
    QDetallePESO_REAL: TFloatField;
    QDetalleECOTASA: TFloatField;
    QDetalleREQUIERE_LOTE_SIMPLE: TSmallintField;
    QDetalleCONTROL_STOCK: TSmallintField;
    QCabeceraTituloMoneda: TStringField;
    QCabeceraTituloAgente: TStringField;
    QCabeceraTituloTransportista: TStringField;
    QCabeceraTituloFormaPago: TStringField;
    QCabeceraTituloTarifa: TStringField;
    QAgentes: TFDQuery;
    QAgentesEMPRESA: TSmallintField;
    QAgentesAGENTE: TIntegerField;
    QAgentesTERCERO: TIntegerField;
    QAgentesTITULO: TStringField;
    QAgentesCOMISION: TCurrencyField;
    QAgentesID_AGENTE: TIntegerField;
    QTarifa: TFDQuery;
    QFormaPago: TFDQuery;
    QFormaPagoFORMA: TStringField;
    QFormaPagoTITULO: TStringField;
    QCabeceraTituloAlmacen: TStringField;
    QAlmacen: TFDQuery;
    smlntfldFDQuery1EMPRESA: TSmallintField;
    strngfldFDQuery1ALMACEN: TStringField;
    strngfldFDQuery1TITULO: TStringField;
    strngfldFDQuery1TIPO: TStringField;
    intgrfldFDQuery1TERCERO: TIntegerField;
    smlntfldFDQuery1DIRECCION: TSmallintField;
    smlntfldFDQuery1AUTO_CONTIENE: TSmallintField;
    smlntfldFDQuery1DEPOSITO: TSmallintField;
    smlntfldFDQuery1CTROL_UBICACION: TSmallintField;
    smlntfldFDQuery1DEFECTO: TSmallintField;
    smlntfldFDQuery1ALMACEN_INTELIGENTE: TSmallintField;
    strngfldFDQuery1SERIE_MOVIMIENTOS: TStringField;
    strngfldFDQuery1CARPETA_IMPORTACION: TStringField;
    strngfldFDQuery1CARPETA_EXPORTACION: TStringField;
    strngfldFDQuery1ALMACEN_ORIGEN: TStringField;
    strngfldFDQuery1ALMACEN_DESTINO: TStringField;
    smlntfldFDQuery1ACTIVO: TSmallintField;
    QMonedas: TFDQuery;
    QMonedasMONEDA: TStringField;
    QMonedasTITULO: TStringField;
    QTransportista: TFDQuery;
    QTransportistaEMPRESA: TSmallintField;
    QTransportistaTERCERO: TIntegerField;
    QTransportistaTRANSPORTISTA: TIntegerField;
    QTransportistaTITULO: TStringField;
    QTransportistaTRANSPORTE_RAPIDO_KRI: TSmallintField;
    QTransportistaTRANSPORTISTA_CREA_RUTA: TSmallintField;
    QRangos: TFDQuery;
    QCabeceraTituloRango: TStringField;
    QCabeceraTituloIndice: TStringField;
    QIndices: TFDQuery;
    QPortes: TFDQuery;
    QCabeceraTituloPorte: TStringField;
    xDireccion_Cliente: TFDQuery;
    QTerceros: TFDQuery;
    xDatosIVA: TFDQuery;
    QSeries: TFDQuery;
    xClientes: TFDQuery;
    xClientesEMPRESA: TSmallintField;
    xClientesTERCERO: TIntegerField;
    xClientesCLIENTE: TIntegerField;
    xClientesTITULO: TStringField;
    xClientesTARIFA: TStringField;
    xClientesAGENTE: TIntegerField;
    xClientesDESCUENTO_PP: TCurrencyField;
    xClientesDESCUENTO_CIAL: TCurrencyField;
    xClientesFORMA_PAGO: TStringField;
    xClientesTIPO_IRPF: TSmallintField;
    xClientesNO_ALB_FAC: TSmallintField;
    xClientesNO_VENTA_RIESGO: TSmallintField;
    xClientesPOR_FINANCIACION: TCurrencyField;
    xClientesRIESGO_AUT: TFloatField;
    xClientesRIESGO_ACT: TFloatField;
    xClientesTRANSPORTISTA: TIntegerField;
    xClientesNOMBRE_COMERCIAL: TStringField;
    xClientesTIPO_PORTES: TSmallintField;
    xClientesPOR_PORTES: TFloatField;
    xClientesI_PORTES: TFloatField;
    xClientesRANGO: TIntegerField;
    xClientesINDICE: TIntegerField;
    xClientesIDIOMA: TStringField;
    xClientesMONEDA: TStringField;
    xClientesALBARAN_VALORADO: TSmallintField;
    xClientesNOTAS: TMemoField;
    xClientesNOTAS_FACTURACION_KRI: TMemoField;
    xClientesZONA: TStringField;
    xClientesTIPO_DOC_IDENT: TStringField;
    xClientesNIF: TStringField;
    xClientesDIAS_ENTREGA: TIntegerField;
    xClientesPEDIDO_VALORADO: TSmallintField;
    xClientesMODO_IVA: TSmallintField;
    xClientesTIPO_NCF: TSmallintField;
    xClientesRECC: TSmallintField;
    xClientesGRUPO_CUENTAS: TIntegerField;
    xClientesFECHA_ENTREGA_X_STOCK: TSmallintField;
    xClientesSU_REFERENCIA: TStringField;
    xClientesIMPORTE_MINIMO_PORTE: TFloatField;
    xClientesID_CLIENTE: TIntegerField;
    QDetalleMARGEN: TFloatField;
    QDetalleSTOCK_ALM: TFloatField;
    QDetalleSTOCK_ALM2: TFloatField;
    QDetalleSTOCK_ALM3: TFloatField;
    QDetalleSTOCKV_ALM: TFloatField;
    QDetalleSTOCKV_ALM2: TFloatField;
    QDetalleSTOCKV_ALM3: TFloatField;
    QDetalleSTOCKR_ALM: TFloatField;
    QDetalleSTOCKR_ALM2: TFloatField;
    QDetalleSTOCKR_ALM3: TFloatField;
    QDetalleSTOCKM_ALM: TFloatField;
    QDetalleSTOCKM_ALM2: TFloatField;
    QDetalleSTOCKM_ALM3: TFloatField;
    QDetalleSTOCK: TFloatField;
    QDetalleSTOCK_VIRTUAL: TFloatField;
    QDetalleSTOCK_MONTURAS: TFloatField;
    QDetalleSTOCK_REF_BASE: TFloatField;
    QDetalleSTOCK_REAL: TFloatField;
    xInfoActualizada: TFDQuery;
    xInfoActualizadaBULTOS: TSmallintField;
    xInfoActualizadaS_BASES: TFloatField;
    xInfoActualizadaS_CUOTA_IVA: TFloatField;
    xInfoActualizadaS_CUOTA_RE: TFloatField;
    xInfoActualizadaLIQUIDO: TFloatField;
    xInfoActualizadaTOTAL_A_COBRAR: TFloatField;
    xInfoActualizadaI_BASE_RETENCION: TFloatField;
    xInfoActualizadaI_RETENCION: TFloatField;
    xInfoActualizadaB_COMISION: TFloatField;
    xInfoActualizadaI_COMISION: TFloatField;
    xInfoActualizadaI_FINANCIACION: TFloatField;
    xInfoActualizadaB_DTO_LINEAS: TFloatField;
    xInfoActualizadaI_DTO_LINEAS: TFloatField;
    xInfoActualizadaESTADO: TSmallintField;
    xInfoActualizadaI_PORTES: TFloatField;
    xInfoActualizadaMODIFICA_DOC: TIntegerField;
    xInfoActualizadaSUMA_BASES: TFloatField;
    xInfoActualizadaSUMA_COSTES: TFloatField;
    xInfoActualizadaSUM_UNIDADES: TFloatField;
    xInfoActualizadaSUM_PESO: TFloatField;
    xInfoActualizadaCOUNT_LINEA: TIntegerField;
    xInfoActualizadaTOTAL_ANTICIPADO: TFloatField;
    xInfoActualizadaRIESGO_AUT: TFloatField;
    xInfoActualizadaRIESGO_EMP: TFloatField;
    xInfoActualizadaRIESGO_ACT: TFloatField;
    xInfoActualizadaNO_VENTA_RIESGO: TSmallintField;
    xInfoActualizadaRIESGO_PED: TFloatField;
    xInfoActualizadaMARGEN: TFloatField;
    xInfoActualizadaMARGEN_SIN_PORTES: TFloatField;
    xInfoActualizadaRIESGO_DISPONIBLE: TFloatField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure ActualizaTotalesDetalle;
    procedure QDetalleAfterScroll(DataSet: TDataSet);
    procedure QDetalleAfterOpen(DataSet: TDataSet);
    procedure QCabeceraCLIENTEChange(Sender: TField);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
    procedure QCabeceraPostError(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QDetalleBeforePost(DataSet: TDataSet);
    procedure RellenaDatosLinea(Linea: TStrings);
    procedure DataModuleDestroy(Sender: TObject);
    procedure RefreshCurrentRecord;
    procedure QDetalleNewRecord(DataSet: TDataSet);
    procedure QDetalleCalcFields(DataSet: TDataSet);
    procedure QDetalleAfterPost(DataSet: TDataSet);
    procedure ReiniciaStock(Articulo: string = '');
    procedure InfoActualiza;
    procedure xInfoActualizadaCalcFields(DataSet: TDataSet);
    procedure QCabeceraCONTACTOChange(Sender: TField);
  private
    { Private declarations }
    Param_SYSCONF005: integer;
    Param_DOCREFE003: boolean;
    Param_CLIREFE001: boolean;
    Param_VENULKG001: boolean;
    Param_DOCPREC002: boolean;
    Param_DOCPREC003: boolean;
    Param_VENARTU001: boolean;
    Param_MOVSTKC001: integer;
    param_VENPREC001: boolean;
    Param_ALBLSIM001: boolean;
    param_DOCPCTA001: boolean;
    param_DOCDESC001: double;
    param_ALBNOST001: boolean;
    param_VENPREC002: boolean;
    param_VENUSEC001: boolean;
    param_ALBMAXL001: integer;
    param_VENCONT001: boolean;
    AlmacenStock, AlmacenStock2, AlmacenStock3: string;
    AlmacenStockV, AlmacenStockV2, AlmacenStockV3: string;
    AlmacenStockR, AlmacenStockR2, AlmacenStockR3: string;
    AlmacenStockM, AlmacenStockM2, AlmacenStockM3: string;
    AlmacenStockActual, AlmacenStockVirtual, AlmacenStockReal, AlmacenStockMontura, AlmacenStockRefBase: boolean;
    SQLBase: string;
    TipoVenta, CodigoGiroEmpresa: integer;
    RecalculaPrecios, editando, RecalculaTarifa: boolean;
    Tarifa_old, Tarifa: string;
    LiquidoAnt: double;
    OldLinea: TStrings;
    CLIENTE, Tercero, Unidades_Old: integer;
    NumSerie: boolean;
    StockAlm, StockAlm2, StockAlm3: TStrings;
    StockAlmV, StockAlmV2, StockAlmV3: TStrings;
    StockAlmR, StockAlmR2, StockAlmR3: TStrings;
    StockAlmM, StockAlmM2, StockAlmM3: TStrings;
  public
    { Public declarations }
    procedure TraspasarAlbaranActual(TipoDestino: string);
    procedure AbreDocumentos(id_s_d: integer; destino, serie: string);
    procedure CierraAlbaran;
    procedure AbreAlbaran;
    procedure CambiaEstadoDocumento(Estado: integer);
    function DameConsultasReporte: TList<TFDQuery>;
    procedure Devuelve(SerieDestino: string);
    procedure ActualizaPorteSegunZona;
    procedure CambiaSerie(SerieVar: string);
  end;

var
  DMAlbaranes: TDMAlbaranes;
  serie: string;

implementation

uses UDMMain, UEntorno, UUtiles, Vcl.Controls, System.Threading, UFMMain, UMensajesDeError, System.Math;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMAlbaranes.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

   // PRIMERO: Inicializar todas las listas
  StockAlm := TStringList.Create;
  StockAlm2 := TStringList.Create;
  StockAlm3 := TStringList.Create;

  StockAlmV := TStringList.Create;
  StockAlmV2 := TStringList.Create;
  StockAlmV3 := TStringList.Create;

  StockAlmR := TStringList.Create;
  StockAlmR2 := TStringList.Create;
  StockAlmR3 := TStringList.Create;

  StockAlmM := TStringList.Create;
  StockAlmM2 := TStringList.Create;
  StockAlmM3 := TStringList.Create;

  OldLinea := TStringList.Create;
  AlmacenStockActual := (LeeParametro('ALBSTKA000', Serie) = 'S');
  AlmacenStockVirtual := (LeeParametro('ALBSTKV009', Serie) = 'S');
  AlmacenStockReal := (LeeParametro('ALBSTKR009', Serie) = 'S');
  AlmacenStockMontura := (LeeParametro('ALBSTKM001', Serie) = 'S');
  AlmacenStockRefBase := (LeeParametro('ALBSTKB001', Serie) = 'S');

  with QCabecera do
  begin
    SQL.Clear;
    SQL.Add(' SELECT * FROM VER_CABECERAS_ALBARAN ');
    SQL.Add(' WHERE ');
    SQL.Add(' EMPRESA = :EMPRESA AND ');
    SQL.Add(' CANAL = :CANAL AND ');
    SQL.Add(' SERIE = :SERIE AND ');
    SQL.Add(' TIPO = ''ALB'' ');
    if (DMMain.DameRestriccionAgenteUsuario(Entorno.IdUsuario)) then
      SQL.Add(' AND AGENTE = ' + IntToStr(DMMain.DameAgenteUsuario(Entorno.IdUsuario)) + ' ');
    SQL.Add(' AND ((EJERCICIO = :EJERCICIO) OR ((EJERCICIO < :EJERCICIO) AND ((ESTADO = 0) OR (ESTADO = 3)))) ');
    if (Entorno.Pais = 'CHL') then
      QCabecera.SQL.Add(' ORDER BY EJERCICIO, TIPO_DOC_TRIBUTARIO, FOLIO DESC ')
    else
      QCabecera.SQL.Add(' ORDER BY EJERCICIO, RIG ');

    Params.ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
    Params.ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
    Params.ParamByName('CANAL').AsInteger := Entorno.Canal;
    Params.ParamByName('SERIE').AsString := Entorno.serie;
    open;
  end;

  SQLBase := QCabecera.SQL.Text;

  with FDUCabecera.DeleteSQL do
  begin
    Clear;
    Add('EXECUTE PROCEDURE G_BORRA_RIG_SALIDA_LOG ');
    Add('(:OLD_EMPRESA, :OLD_EJERCICIO, :OLD_CANAL, :OLD_SERIE, :OLD_TIPO, :OLD_RIG, :OLD_ID_S, ');
    Add(IntToStr(Entorno.Entrada) + ') ');
  end;

  with FDUDetalle.DeleteSQL do
  begin
    Clear;
    Add('EXECUTE PROCEDURE G_BORRA_LINEA_SALIDA_LOG ');
    Add('(:OLD_ID_DETALLES_S, ');
    Add(IntToStr(Entorno.Entrada) + ') ');
  end;

  AsignaDisplayFormat(QCabecera, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  AsignaDisplayFormat(QDetalle, MascaraN, MascaraI, FormatSettings.ShortDateFormat);

  // Se asignan las máscaras de visualización a los campos que las requieren
  QCabeceraDTO_CIAL.DisplayFormat := MascaraP;
  QCabeceraDTO_PP.DisplayFormat := MascaraP;
  QCabeceraP_RETENCION.DisplayFormat := MascaraP;
  QCabeceraPOR_FINANCIACION.DisplayFormat := MascaraP;
  QCabeceraPOR_PORTES.DisplayFormat := MascaraP;
  // QCabeceraMARGEN.DisplayFormat := MascaraP;
  QCabeceraFECHA.DisplayFormat := Entorno.FormatSettings.ShortDateFormat + ' hh:nn';
  QCabeceraFECHA_ENTREGA_MANUAL.DisplayFormat := Entorno.FormatSettings.ShortDateFormat + ' hh:nn';
  QCabeceraFECHA_ENTREGA_REPARTO.DisplayFormat := Entorno.FormatSettings.ShortDateFormat + ' hh:nn';
  QCabeceraFECHA_RECOGIDA_MANUAL.DisplayFormat := Entorno.FormatSettings.ShortDateFormat + ' hh:nn';
  QCabeceraFECHA_SERVIDO.DisplayFormat := Entorno.FormatSettings.ShortDateFormat + ' hh:nn';

  QDetalleUNIDADES_SEC.DisplayFormat := ',0.000';
  QDetalleDESCUENTO.DisplayFormat := MascaraP;
  QDetalleDESCUENTO_2.DisplayFormat := MascaraP;
  QDetalleDESCUENTO_3.DisplayFormat := MascaraP;
  QDetalleCOMISION.DisplayFormat := MascaraP;
  QDetalleP_IVA.DisplayFormat := MascaraP;
  QDetalleP_RECARGO.DisplayFormat := MascaraP;
  // QDetalleMARGEN.DisplayFormat := MascaraP;
  // QDetalleSTOCK_ALM.DisplayFormat := MascaraI;
  QDetalleUNIDADES_LOGISTICAS.DisplayFormat := MascaraI;
  QDetalleFECHA_PRE_DET.DisplayFormat := Entorno.FormatSettings.ShortDateFormat + ' hh:nn';
  QDetalleFECHA_REC_DET.DisplayFormat := Entorno.FormatSettings.ShortDateFormat + ' hh:nn';
  // Facturacion Chile
  TipoVenta := 0;
  CodigoGiroEmpresa := 0;
  if (Entorno.Pais = 'CHL') then
  begin
    TipoVenta := 1;
    CodigoGiroEmpresa := DMMain.DameGiro('EMP', Entorno.Empresa);
  end;


end;

procedure TDMAlbaranes.DataModuleDestroy(Sender: TObject);
begin
  OldLinea.Free;
  StockAlm.Free;
  StockAlm2.Free;
  StockAlm3.Free;
  StockAlmV.Free;
  StockAlmV2.Free;
  StockAlmV3.Free;
  StockAlmR.Free;
  StockAlmR2.Free;
  StockAlmR3.Free;
  StockAlmM.Free;
  StockAlmM2.Free;
  StockAlmM3.Free;
end;

procedure TDMAlbaranes.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QDetalle.open;
  xClientes.open;
  QAgentes.open;

  with QTarifa do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    open;
  end;

  with QFormaPago do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
    ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
    open;
  end;
  QAlmacen.open;
  QMonedas.open;

  with QTransportista do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    open;
  end;
  with QRangos do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    open;
  end;
  with QIndices do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    ParamByName('RANGO').AsInteger := QCabeceraRANGO.AsInteger;
    open;
  end;
  with QPortes do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
    ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
    ParamByName('CANAL').AsInteger := Entorno.Canal;
    open;
  end;
  xDireccion_Cliente.open;
  QTerceros.open;

  xDatosIVA.open;
  QSeries.open;
  xInfoActualizada.open;
end;

procedure TDMAlbaranes.QCabeceraAfterPost(DataSet: TDataSet);
var
  RiesgoAut, RiesgoAct, RiesgoPed: double;
  pot10: extended;
begin
  RefreshCurrentRecord;
  if RecalculaTarifa then
  begin
    CambiaTarifaVentas(QCabeceraID_S.AsInteger, QCabeceraTARIFA.AsString, Tarifa_old);
    QCabecera.Refresh;
  end;

  pot10 := Power(10, Entorno.DecimalesCalculo);
  RiesgoAut := (Trunc(RiesgoAut * pot10)) / pot10;
  RiesgoPed := DMMain.DameRiesgoPedido(QCabeceraCLIENTE.AsInteger);

  if ((RiesgoAut < RiesgoAct + RiesgoPed) and ((xClientes.FieldByName('NO_VENTA_RIESGO').AsInteger = 1))) then
    MuestraMensaje('Riesgo Autorizado', Format(_('El Riesgo Autorizado para el Cliente se ha superado.' + #13#10 +
      #13#10 + 'Riesgo Autorizado: %s' + #13#10 + 'Riesgo Actual: %s'), [FormatFloat(MascaraN, RiesgoAut),
      FormatFloat(MascaraN, RiesgoAct + RiesgoPed)]), 'Cancelar', 'Aceptar', 0);
  { ------------------------------------------------------------------------------ }

end;

procedure TDMAlbaranes.QCabeceraBeforeDelete(DataSet: TDataSet);
var
  IDAnterior: integer;
begin
  if MuestraMensaje('Confirmar', '¿Desea eliminar el documento  No. ' + QCabeceraRIG.AsString + ' ?', 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end
  else
  begin
    if QCabeceraID_S.IsNull then
      Exit;

    IDAnterior := QCabeceraID_S.AsInteger;

    with DameQueryRW(nil, DMMain.DB) do
      try
        SQL.Text := 'EXECUTE PROCEDURE G_BORRA_RIG_SALIDA(' +
          ':EMPRESA, :EJERCICIO, :CANAL, :SERIE, ''ALB'', :RIG, :ID_S)';

        ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
        ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
        ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
        ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
        ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
        ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;

        ExecSQL;
        Transaction.Commit;
      finally
        Free;
      end;

    // Refrescamos todo el dataset después de borrar
    QCabecera.DisableControls;
    try
      QCabecera.Close;
      QCabecera.open;

      // Intentamos posicionarnos en el registro anterior o el primero
      if not QCabecera.Locate('ID_S', IDAnterior, []) then
        QCabecera.First;
    finally
      QCabecera.EnableControls;
    end;

    Abort; //
  end;
end;

procedure TDMAlbaranes.RefreshCurrentRecord;
var
  ID: integer;
begin
  if QCabeceraID_S.IsNull then
    Exit;

  ID := QCabeceraID_S.AsInteger;

  QCabecera.DisableControls;
  try
    QCabecera.Close;
    QCabecera.open;
    QCabecera.Locate('ID_S', ID, []);
  finally
    QCabecera.EnableControls;
  end;
end;

procedure TDMAlbaranes.QCabeceraBeforePost(DataSet: TDataSet);
var
  Documentos: string;
begin
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;

  QCabeceraSU_REFERENCIA.AsString := Trim(QCabeceraSU_REFERENCIA.AsString);
  QCabeceraZ_REF_CLIENTE.AsString := Trim(QCabeceraZ_REF_CLIENTE.AsString);
  QCabeceraZ_OBSERVACION.AsString := Trim(QCabeceraZ_OBSERVACION.AsString);

  if Param_DOCREFE003 and (QCabeceraSU_REFERENCIA.AsString <> '') then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Add(' SELECT LIST(TIPO || '' '' || EJERCICIO || ''-'' || SERIE || ''/'' || RIG, '', '') AS DOCUMENTO ');
        SQL.Add(' FROM GES_CABECERAS_S ');
        SQL.Add(' WHERE ');
        SQL.Add(' EMPRESA = :EMPRESA AND ');
        SQL.Add(' TIPO = :TIPO AND ');
        SQL.Add(' CLIENTE = :CLIENTE AND ');
        SQL.Add(' SU_REFERENCIA = :SU_REFERENCIA AND ');
        SQL.Add(' ID_S <> :ID_S ');
        ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
        ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
        ParamByName('CLIENTE').AsInteger := QCabeceraCLIENTE.AsInteger;
        ParamByName('SU_REFERENCIA').AsString := QCabeceraSU_REFERENCIA.AsString;
        ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
        open;
        Documentos := FieldByName('DOCUMENTO').AsString;
      finally
        Free;
      end;

      if (Documentos > '') then
        MuestraMensaje('Documentos', Format('Hay otro/s documento/s con la misma referencia para este cliente.'#13#10 +
          '%s', [Documentos]), '', 'Aceptar', 0);
    end;
  end;

  if (DataSet.State = dsInsert) then
    DMMain.Contador_Gen(DataSet, 'ID_GES_CABECERAS_S', 'ID_S'); // ID

  RecalculaPrecios := False;
  RecalculaTarifa := False;
  if (editando) then
  begin
    // Cambio de tarifa
    if (QCabeceraTARIFA.AsString <> Tarifa_old) then
    begin
      if (HayCambioIVATarifa(QCabeceraTARIFA.AsString, Tarifa_old)) then
      begin
        if MuestraMensaje('Confirmar', 'ATENCION! Se recalcularán los precios en función la nueva tarifa.', 'Cancelar',
          'Aceptar', 0) = mrOk then
          RecalculaTarifa := True
        else
        begin
          RecalculaTarifa := False;
          QCabeceraTARIFA.AsString := Tarifa_old;
        end;
      end
      else
      begin
        if MuestraMensaje('Confirmación', PChar(string(_('Desea recalcular los precios en función de la nueva.'))),
          'Cancelar', 'Aceptar', 0) = mrOk then
          RecalculaTarifa := True
        else
          RecalculaTarifa := False;
      end;
    end;
  end;

  // Temas de Chile
  { if (Entorno.Pais = 'CHL') then
    begin
    if (QCabecera.State = dsInsert) then
    begin
    // Si el documento es una Guia de despacho
    if ((QCabeceraTIPO_DOC_TRIBUTARIO.AsString <> 'DES') and (QCabeceraTIPO_DOC_TRIBUTARIO.AsString = '52')) then
    begin
    DMMain.CreaReferenciaDte(QCabeceraID_S.AsInteger, 0, QCabeceraID_S.AsInteger, '', QCabeceraTIPO_DOC_TRIBUTARIO.AsString, '', '', QCabeceraFECHA.AsDateTime);
    Refrescar(QMSIIDteReferencia, 'NROLINREF', QMSIIDteReferenciaNROLINREF.AsInteger);
    end;
    end;

    // Si se edita se asigna forma de pago SII por trigger
    if (QCabecera.State = dsEdit) then
    QCabeceraSII_FMA_PAGO.AsInteger := 0;
    end; }
end;

procedure TDMAlbaranes.ActualizaTotalesDetalle;
begin
  with xDatosIVA do
  begin
    Close;
    ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;;
    open;
  end;
end;

procedure TDMAlbaranes.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloMoneda.AsString := DMMain.DameTitulo('SYS_MONEDAS', 'TITULO', 'MONEDA', '', '',
    QCabeceraMONEDA.AsString);
  QCabeceraTituloAgente.AsString := DMMain.DameTitulo('VER_AGENTES', 'TITULO', 'AGENTE', '1000', '',
    QCabeceraAGENTE.AsString);
  QCabeceraTituloTransportista.AsString := DMMain.DameTitulo('VER_ACREEDORES', 'TITULO', 'ACREEDOR', '1110', '',
    QCabeceraTRANSPORTISTA.AsInteger);
  QCabeceraTituloFormaPago.AsString := DMMain.DameTitulo('CON_CUENTAS_GES_FP', 'TITULO', 'FORMA_PAGO', '1110', '',
    QCabeceraFORMA_PAGO.AsString);
  QCabeceraTituloTarifa.AsString := DMMain.DameTitulo('ART_TARIFAS_C', 'TITULO', 'TARIFA', '', '',
    QCabeceraTARIFA.AsString);
  QCabeceraTituloAlmacen.AsString := DMMain.DameTitulo('ART_ALMACENES', 'TITULO', 'ALMACEN', '', '',
    QCabeceraALMACEN.AsString);
  QCabeceraTituloRango.AsString := DMMain.DameTitulo('EMP_RANGOS', 'TITULO', 'RANGO', '', '', QCabeceraRANGO.AsInteger);
  QCabeceraTituloIndice.AsString := DMMain.DameTitulo('EMP_RANGOS_INDICES', 'TITULO', 'INDICE', '', '',
    QCabeceraINDICE.AsInteger);
  QCabeceraTituloPorte.AsString := DMMain.DameTitulo('CON_CUENTAS_GES_PORTES', 'TITULO', 'TIPO', '', '',
    QCabeceraTIPO_PORTES.AsInteger);
end;

procedure TDMAlbaranes.QCabeceraCLIENTEChange(Sender: TField);
begin
  if (not DMMain.ClienteBloqueado(QCabeceraCLIENTE.AsInteger)) then
  begin
    with xClientes do
    begin
      // Close;
      // Open;
      // Asignamos al Albaran
      QCabeceraTERCERO.AsInteger := FieldByName('TERCERO').AsInteger;
      QCabeceraAGENTE.AsInteger := FieldByName('AGENTE').AsInteger;
      QCabeceraDTO_PP.AsFloat := FieldByName('DESCUENTO_PP').AsFloat;
      QCabeceraDTO_CIAL.AsFloat := FieldByName('DESCUENTO_CIAL').AsFloat;
      QCabeceraMONEDA.AsString := FieldByName('MONEDA').AsString;
      QCabeceraIDIOMA.AsString := FieldByName('IDIOMA').AsString;
      QCabeceraTITULO.AsString := FieldByName('TITULO').AsString;
      if LeeParametro('CLIREFE001', Entorno.serie) = 'S' then
      begin
        if (Trim(FieldByName('SU_REFERENCIA').AsString) > '') then
          QCabeceraSU_REFERENCIA.AsString := FieldByName('SU_REFERENCIA').AsString;
      end
      else
        QCabeceraSU_REFERENCIA.AsString := '';

      QCabeceraFORMA_PAGO.AsString := FieldByName('FORMA_PAGO').AsString;
      QCabeceraTARIFA.AsString := FieldByName('TARIFA').AsString;
      QCabeceraDIRECCION.AsInteger := DameDireccionDefectoVentas(FieldByName('EMPRESA').AsInteger,
        FieldByName('CLIENTE').AsInteger);

      QCabeceraTIPO_IRPF.AsInteger := FieldByName('TIPO_IRPF').AsInteger;
      QCabeceraMODO_IVA.AsInteger := FieldByName('MODO_IVA').AsInteger;
      QCabeceraALBARAN_VALORADO.AsInteger := FieldByName('ALBARAN_VALORADO').AsInteger;

      QCabeceraTIPO_PORTES.AsInteger := FieldByName('TIPO_PORTES').AsInteger;
      case FieldByName('TIPO_PORTES').AsInteger of
        3:
          QCabeceraPOR_PORTES.AsFloat := FieldByName('POR_PORTES').AsFloat;
        4:
          QCabeceraI_PORTES.AsFloat := FieldByName('I_PORTES').AsFloat;
        5, 6, 7:
          begin
            QCabeceraRANGO.AsInteger := FieldByName('RANGO').AsInteger;
            QCabeceraINDICE.AsInteger := FieldByName('INDICE').AsInteger;
          end;
      end;

      // Controlamos si esta o no bloqueado y mostramos el aviso YA
      if (FieldByName('NO_ALB_FAC').AsInteger = 1) then
        MuestraMensaje('Cliente Bloqueado', 'No se pueden realizar ventas a este cliente, cliente bloqueado.', '',
          'Aceptar', 0);
    end;

    if LeeParametro('DIRCLA4002', Entorno.serie) <> 'S' then
    begin
      with DameQueryRW(nil, DMMain.DB) do
      begin
        try
          SQL.Text := 'EXECUTE PROCEDURE G_DAME_DIRECCION_ENVIO_CLI(:EMPRESA, :CLIENTE)';
          ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
          ParamByName('CLIENTE').AsInteger := Sender.AsInteger;
          ExecSQL;
          Transaction.Commit;
          open;
          QCabeceraDIRECCION.AsInteger := FieldByName('DIRECCION').AsInteger;
        finally
          Free;
        end;
      end;
    end
    else
    begin
      // Direccion por defecto es la de Clase=4 (envio por defecto) excepto si solo hay una dirección. Si hay muchas dejo vacio
      with DameQueryRO(nil, DMMain.DB) do
      begin
        try
          SQL.Add(' SELECT (SELECT FIRST 1 DIRECCION FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = T.TERCERO AND DIR_CLASE = 4 AND ACTIVO = 1 ORDER BY DIRECCION) DIRECCION_CLASE_4, ');
          SQL.Add('        (SELECT COUNT(DIRECCION) FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = T.TERCERO AND ACTIVO = 1) CANT_DIRECCIONES, ');
          SQL.Add('        (SELECT FIRST 1 DIRECCION FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = T.TERCERO AND DIR_DEFECTO = 1 AND ACTIVO = 1 ORDER BY DIRECCION) DIRECCION ');
          SQL.Add(' FROM SYS_TERCEROS T ');
          SQL.Add(' WHERE ');
          SQL.Add(' T.TERCERO = :TERCERO ');
          ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
          open;
          if (FieldByName('DIRECCION_CLASE_4').AsInteger <> 0) then
            QCabeceraDIRECCION.AsInteger := FieldByName('DIRECCION_CLASE_4').AsInteger
          else if (FieldByName('CANT_DIRECCIONES').AsInteger = 1) then
            QCabeceraDIRECCION.AsInteger := FieldByName('DIRECCION').AsInteger
          else
            QCabeceraDIRECCION.Clear;
          Free;
        finally
          Free;
        end;
      end;
    end;

    DMMain.MuestraAviso('CLI', xClientesID_CLIENTE.AsInteger, QCabeceraTIPO.AsString);

    if (xClientes.FieldByName('TIPO_PORTES').AsInteger = 0) then
      ActualizaPorteSegunZona;

    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT BANCO FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = :TERCERO AND DIRECCION = :DIRECCION';
        ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
        ParamByName('DIRECCION').AsInteger := QCabeceraDIRECCION.AsInteger;
        open;
        QCabeceraBANCO.AsInteger := FieldByName('BANCO').AsInteger;
      finally
        Free;
      end;
    end;

    // DamePorIRPF;

    if (
{$IFNDEF Debug}
      (Entorno.Pais = 'CHL') and
{$ENDIF}
      (QCabecera.State = dsInsert)) then
      QCabeceraCODIGO_GIRO_CLIENTE.AsInteger := DMMain.DameGiro('CLI', QCabeceraEMPRESA.AsInteger,
        QCabeceraCLIENTE.AsInteger);
  end
  else
    QCabecera.Cancel;
end;

procedure TDMAlbaranes.QCabeceraCONTACTOChange(Sender: TField);
begin
  if (QCabeceraCONTACTO.AsInteger <> 0) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT AGENTE, NOMBRE, APELLIDOS FROM SYS_TERCEROS_CONTACTOS WHERE TERCERO=' +
          QCabeceraTERCERO.AsString + ' AND CONTACTO=' + QCabeceraCONTACTO.AsString;
        Open;
        if QCabecera.State in [dsEdit, dsInsert] then
          if (FieldByName('AGENTE').AsInteger > 0) then
            QCabeceraAGENTE.AsInteger := FieldByName('AGENTE').AsInteger;
        if (Trim(FieldByName('NOMBRE').AsString + Trim(FieldByName('APELLIDOS').AsString)) > '') then
          QCabeceraTIT_CONTACTO.AsString := FieldByName('NOMBRE').AsString + ' ' + FieldByName('APELLIDOS').AsString;
      finally
        Free;
      end;
    end;
  end;
end;

procedure TDMAlbaranes.QCabeceraNewRecord(DataSet: TDataSet);
var
  CLIENTE: integer;
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraSERIE.AsString := Entorno.serie;
  QCabeceraTIPO.AsString := 'ALB';
  QCabeceraRIG.AsInteger := 0;
  QCabeceraFECHA.AsDateTime := Entorno.FechaTrab;
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  QCabeceraALMACEN.AsString := DMMain.DameAlmacenDocumento('ALB', Entorno.serie);
  QCabeceraCAMPANYA.AsInteger := 0;
  QCabeceraP_RETENCION.AsFloat := 0;
  QCabeceraTIPO_IRPF.AsInteger := 0;
  QCabeceraPOR_FINANCIACION.AsFloat := 0;
  QCabeceraID_S.AsInteger := 0;
  QCabeceraGARANTIA.AsInteger := 0; { dji lrk kri }
  QCabeceraALMACEN_DEPOSITO.AsString := '';
  QCabeceraNUM_MOV_DEPOSITO.AsInteger := 0;
  QCabeceraDEPOSITO.AsInteger := 0;
  QCabeceraDEVOLUCION_DEPOSITO.AsInteger := 0;
  QCabeceraTIPO_PORTES.AsInteger := 0;
  QCabeceraPOR_PORTES.AsFloat := 0;
  // QCabeceraMARGEN.AsFloat := 0;
  QCabeceraI_PORTES.AsFloat := 0;
  QCabeceraCAMBIO_FIJO.AsInteger := 0;
  QCabeceraVALOR_CAMB_FIJO.AsFloat := 0;
  QCabeceraTIPO_LINEA_KRI.AsInteger := 0; { dji lrk kri }
  QCabeceraTARIFA.AsString := Entorno.TarifaDefecto;
  QCabeceraDOCUMENTO_MUESTRAS.AsInteger := 0;
  QCabeceraFACTURABLE.AsInteger := BoolToInt(LeeParametro('ALBFACT001') = 'S');
  QCabeceraPROYECTO.AsInteger := StrToIntDef(LeeParametro('DOCVPRY001', Entorno.serie), 0);
  QCabeceraCONTACTO.AsInteger := 0;
  QCabeceraESTADO.AsInteger := 0;
  QCabeceraZ_REF_CLIENTE.AsString := '';
  QCabeceraEMPLEADO_RESPONSABLE.AsInteger := 0;
  QCabeceraEMPLEADO_ATENCION.AsInteger := 0;
  QCabeceraBULTOS_KRI.AsInteger := 0;
  QCabeceraCOD_MOTIVO_ABONO.AsInteger := 0;

  // Datos SII Chile
  QCabeceraFOLIO.AsInteger := 0;

  // Para Chile el Tipo de Documento Tributario en Alabranes es la guia de despacho
  if (Entorno.Pais = 'CHL') then
    QCabeceraTIPO_DOC_TRIBUTARIO.AsString := '52'
  else
    QCabeceraTIPO_DOC_TRIBUTARIO.AsString := 'DES';

  QCabeceraSII_FMA_PAGO.AsInteger := 0;
  QCabeceraTIPO_VENTA.AsInteger := TipoVenta;
  QCabeceraCODIGO_GIRO_EMPRESA.AsInteger := CodigoGiroEmpresa;
  QCabeceraINDTRASLADO.AsInteger := 0;
  QCabeceraTPOIMPRESION.AsString := '';

  { Editando := False;
    Tarifa_old := '';
    CancelaCarta := True; }

  CLIENTE := StrToIntDef(LeeParametro('ALBCLIE001', Entorno.serie), 0);
  if (CLIENTE <> 0) then
    QCabeceraCLIENTE.AsInteger := CLIENTE;
end;

procedure TDMAlbaranes.QCabeceraPostError(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
var
  ErrorCode: integer;
  ErrorMsg, FriendlyMsg, DetailMsg: string;
  UserCancel: boolean;

begin
  ErrorCode := 0;
  ErrorMsg := E.Message;
  FriendlyMsg := GetFriendlyErrorMessage(E);

  // Intentar extraer código de error de FireDAC
  if E is EFDException then
    ErrorCode := EFDException(E).FDCode
  else if E is EFDDBEngineException then
  begin
    if EFDDBEngineException(E).ErrorCount > 0 then
    begin
      ErrorCode := EFDDBEngineException(E).Errors[0].ErrorCode;
      ErrorMsg := EFDDBEngineException(E).Errors[0].Message;
    end;
  end;

  case ErrorCode of
    400, 312:
      begin
        MuestraMensaje('No se puede modificar', 'El registro ha sido modificado por otro usuario ', '', 'Aceptar', 0);
        if DataSet.State in [dsEdit, dsInsert] then
          DataSet.Cancel;
        Action := daAbort;
      end;
    1400:
      begin
        MuestraMensaje('No se puede Guardar', 'El cliente no debe estar vacio ', '', 'Aceptar', 0);
        Action := daAbort;
      end
  else // otros codigos de error
    begin

    end;
  end;

end;

procedure TDMAlbaranes.QDetalleAfterOpen(DataSet: TDataSet);
begin
  ActualizaTotalesDetalle
end;

procedure TDMAlbaranes.InfoActualiza;
begin
  // DMMain.Log('TDMAlbaranes.InfoActualiza');
  with xInfoActualizada do
  begin
     Close;
     // Validadmos si existe algún documento antes de actualizar informacion
     if (QCabeceraID_S.AsInteger > 0) then
        Open;
  end;
end;


procedure TDMAlbaranes.QDetalleAfterPost(DataSet: TDataSet);
var
  i, UnidadesEnteras : integer;
begin
  // DMMain.Log('TDMAlbaranes.GrabaDetalle');

  // El stock del artículo para actualizar el grid
  ReiniciaStock(QDetalleARTICULO.AsString);

  DataSet.Refresh;
  InfoActualiza;

  {if (QDetalleID_LOTE.AsInteger = 0) then
     InfoLotes;

  if ((Serializado) and (SerializadoAuto) and not (NumSerie)) then
     AbreSerializadoAuto; }

  // Abro ventana de datos fitosanitarios si el articulo está marcado.
{  if (xArticulos.Active) then
  begin
     if (xArticulos.FieldByName('TIPO_REGISTRO_FITOSANITARIO').AsString <> 'Z') then
     begin
        FMain.EjecutaAccion(FMain.ARegistroFitosanitario);
        with FMRegistroFitosanitario do
        begin
           AsignaDocumento('ALB', QDetalle.FieldByName('ID_DETALLES_S').AsInteger);
           Hide;
           ShowModal;
        end;
     end;
  end;

  if xCliente.Active and (xCliente.FieldByName('IMPORTE_MINIMO_PORTE').AsFloat <> 0) then
     AjustaPorteMinimo;

  if (QDetalleREQUIERE_LOTE_SIMPLE.AsInteger = 1) and (QDetalleUNIDADES.AsFloat > 1) then
  begin
     if ConfirmaMensaje(_('¿Desea dividir las unidades en lineas diferentes?')) then
     begin
        UnidadesEnteras := Trunc(QDetalleUNIDADES.AsFloat);

        with THYFIBQuery.Create(nil) do
        begin
           try
              Close;
              DataBase := DMMain.DataBase;
              SQL.Text := 'UPDATE GES_DETALLES_S SET UNIDADES = 1 WHERE ID_DETALLES_S = :ID_DETALLES_S';
              Params.ByName['ID_DETALLES_S'].AsInteger := QDetalleID_DETALLES_S.AsInteger;
              ExecQuery;
              FreeHandle;
           finally
              Free;
           end;
        end;
        QDetalle.Refresh;
        Dec(UnidadesEnteras);

        for i := UnidadesEnteras downto 1 do
           DuplicarLinea;
     end;
  end;

  CierraAbreDet;  }

  RellenaDatosLinea(OldLinea);
end;

procedure TDMAlbaranes.ReiniciaStock(Articulo: string = '');
var
  i : integer;
begin
  // DMMain.Log('TDMAlbaranes.ReiniciaStock');
  if (Articulo <> '') then
  begin
     with StockAlm do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlm2 do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlm3 do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlmV do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlmV2 do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlmV3 do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlmR do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlmR2 do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlmR3 do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlmM do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlmM2 do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;

     with StockAlmM3 do
     begin
        i := IndexOfName(Articulo);
        if (i >= 0) then
           Delete(i);
     end;
  end
  else
  begin
     StockAlm.Clear;
     StockAlm2.Clear;
     StockAlm3.Clear;

     StockAlmV.Clear;
     StockAlmV2.Clear;
     StockAlmV3.Clear;

     StockAlmR.Clear;
     StockAlmR2.Clear;
     StockAlmR3.Clear;

     StockAlmM.Clear;
     StockAlmM2.Clear;
     StockAlmM3.Clear;
  end;
end;

procedure TDMAlbaranes.QDetalleAfterScroll(DataSet: TDataSet);
begin
  LiquidoAnt := QDetalleLIQUIDO.AsFloat;
  RellenaDatosLinea(OldLinea);
  ActualizaTotalesDetalle;
end;

procedure TDMAlbaranes.RellenaDatosLinea(Linea: TStrings);

  procedure AddField(Linea: TStrings; Campo: string);
  begin
    if (QDetalle.FieldByName(Campo) is TDateTimeField) then
      Linea.Add(Campo + '=' + DateTimeToStr(QDetalle.FieldByName(Campo).AsDateTime))
    else
      Linea.Add(Campo + '=' + QDetalle.FieldByName(Campo).AsString);
  end;

begin
  if Linea <> nil then
    Linea.Clear;

  // Si hay lineas copio los datos de la actual.
  if (QDetalleLINEA.AsInteger > 0) then
  begin
    AddField(Linea, 'ARTICULO');
    AddField(Linea, 'TITULO');
    AddField(Linea, 'UNIDADES');
    // AddField(Linea, 'PRECIO');
    AddField(Linea, 'DESCUENTO');
    AddField(Linea, 'DESCUENTO_2');
    AddField(Linea, 'DESCUENTO_3');
    AddField(Linea, 'TIPO_IVA');
    AddField(Linea, 'NOTAS');
    AddField(Linea, 'NOTAS2');
    AddField(Linea, 'FECHA_PRE_DET');
    AddField(Linea, 'DIRECCION_ENTREGA');
    AddField(Linea, 'TITULO_IDIOMA');
    AddField(Linea, 'COSTE_ADICIONAL');
    AddField(Linea, 'TIPO_UNIDAD_LOGISTICA');
    AddField(Linea, 'ID_UBICACION');
    AddField(Linea, 'ID_LOTE');
    AddField(Linea, 'CAJA_EDI');
    AddField(Linea, 'TIPO_CAJA_EDI');
  end;
end;

procedure TDMAlbaranes.QDetalleBeforePost(DataSet: TDataSet);
var
  HayStock: integer;
  P_IVA: real;
  // NSerie : TFMNumerosDeSerieKri;
  // Lotes : TFMLotesVentaKri;
  Garantia: boolean;
  HayExistenciaEscandallo: boolean;
  { Lotes_kri, } Serializado_kri: boolean;
  // VerificaStockEscandallo : TFMVerificaStockEscandallo;
  RiesgoAut, RiesgoAct, RiesgoPed, RLinea: double;
  pot10: extended;
  MaximoDescuento: double;
  s: string;
begin
  // DMMain.Log('TDMAlbaranes.QDetalleBeforePost');

  MaximoDescuento := param_DOCDESC001;
  if (MaximoDescuento >= 0) then
  begin
    if (QDetalleDESCUENTO.AsFloat > MaximoDescuento) then
      raise Exception.Create(Format(_('El descuento no puede ser mayor a %f'), [MaximoDescuento]));
  end;

  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Add(' SELECT A.TIPO, S.UNIDADES FROM ART_ARTICULOS_UNIDAD_LOGISTICA A ');
      SQL.Add(' JOIN SYS_TIPO_UNIDAD_LOGISTICA S ');
      SQL.Add(' ON A.TIPO = S.TIPO ');
      SQL.Add(' WHERE ');
      SQL.Add(' A.EMPRESA = :EMPRESA AND ');
      SQL.Add(' A.ARTICULO = :ARTICULO AND ');
      SQL.Add(' A.DEFECTO = 1 ');
      ParamByName('EMPRESA').AsInteger := QDetalleEMPRESA.AsInteger;
      ParamByName('ARTICULO').AsString := QDetalleARTICULO.AsString;
      open;
      s := FieldByName('TIPO').AsString;
    finally
      Free;
    end;
  end;

  if (QDetalleTIPO_UNIDAD_LOGISTICA.AsString <> s) then
    MuestraMensaje('Advertencia', _('La unidad logistica de la linea no coincide con la unidad logistica del articulo'),
      '', 'Aceptar', 0);

  // Riesgo en Pedidos, Autorizado y Actual
  RiesgoPed := DMMain.DameRiesgoPedido(QCabeceraCLIENTE.AsInteger);

  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT RIESGO_AUT, RIESGO_ACT FROM EMP_CLIENTES WHERE EMPRESA = :EMPRESA AND CLIENTE = :CLIENTE';
      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('CLIENTE').AsInteger := QCabeceraCLIENTE.AsInteger;
      open;
      RiesgoAut := FieldByName('RIESGO_AUT').AsFloat;
      RiesgoAct := FieldByName('RIESGO_ACT').AsFloat;
    finally
      Free;
    end;
  end;

  pot10 := Power(10, Entorno.DecimalesCalculo);
  RiesgoAut := (Trunc(RiesgoAut * pot10)) / pot10;

  RLinea := QDetallePRECIO.AsFloat * QDetalleUNIDADES.AsFloat;
  RLinea := RLinea - (RLinea * QDetalleDESCUENTO.AsFloat / 100);
  RLinea := RLinea - (RLinea * QDetalleDESCUENTO_2.AsFloat / 100);
  RLinea := RLinea - (RLinea * QDetalleDESCUENTO_3.AsFloat / 100);

  if (QDetalle.State = dsEdit) then
  begin
    RLinea := RLinea + (RLinea * QDetalleP_IVA.AsFloat / 100);
    RLinea := RLinea - LiquidoAnt;
  end
  else
  begin
    { Busco porcentaje IVA }
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT P_IVA FROM SYS_TIPO_IVA WHERE PAIS = :PAIS AND TIPO = :TIPO';
        ParamByName('PAIS').AsString := Entorno.Pais;
        ParamByName('TIPO').AsInteger := QDetalleTIPO_IVA.AsInteger;
        open;
        P_IVA := FieldByName('P_IVA').AsFloat;
      finally
        Free;
      end;
    end;

    RLinea := RLinea + (RLinea * P_IVA / 100);
  end;

  { if (((RiesgoAut > 0) or KriConf126) and
    (RiesgoAut < RiesgoAct + RiesgoPed + RLinea)) then
    begin
    ShowMessage(
    format(_('El Riesgo Autorizado para el Cliente se ha superado.' + #13#10 +
    'Riesgo Autorizado: %s' + #13#10 +
    'Riesgo Actual: %s'), [FormatFloat(MascaraN, RiesgoAut), FormatFloat(MascaraN, RiesgoAct + RiesgoPed + RLinea)])
    );

    if (xCliente.FieldByName('NO_VENTA_RIESGO').AsInteger = 1) then
    Abort;

    InfoActualiza;
    end; }
  { ------------------------------------------------------------------------------ }

  { Calculo el CRC de las notas para poder agrupar }
  QDetalleCRC_NOTAS.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS));
  QDetalleCRC_NOTAS2.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS2));

  QDetalleENTRADA.AsInteger := Entorno.Entrada;

end;

procedure TDMAlbaranes.QDetalleCalcFields(DataSet: TDataSet);
var
  i: integer;
  Stock: double;
  Articulo: string;
  Canal: integer;
begin
  // DMMain.Log('TDMAlbaranes.QDetalleCalcFields');

  QDetalleMARGEN.AsFloat := DMMain.DameMargenUtilidad(QDetalleB_IMPONIBLE.AsFloat, QDetalleT_COSTE.AsFloat);

  if (QDetalleCONTROL_STOCK.AsInteger = 1) then
  begin
    Articulo := QDetalleARTICULO.AsString;
    Canal := Param_MOVSTKC001;
    if (Canal = 0) then
      Canal := Entorno.Canal;

    Stock := 0;
    if (AlmacenStock <> 'NOCALC') then
    begin
      with StockAlm do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockArticulo(Entorno.Empresa, Canal, Articulo, AlmacenStock);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCK_ALM.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStock2 <> 'NOCALC') then
    begin
      with StockAlm2 do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockArticulo(Entorno.Empresa, Canal, Articulo, AlmacenStock2);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCK_ALM2.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStock3 <> 'NOCALC') then
    begin
      with StockAlm3 do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockArticulo(Entorno.Empresa, Canal, Articulo, AlmacenStock3);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCK_ALM3.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStockV <> 'NOCALC') then
    begin
      with StockAlmV do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockVirtualArticulo(Entorno.Empresa, Canal, Articulo, AlmacenStockV);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCKV_ALM.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStockV2 <> 'NOCALC') then
    begin
      with StockAlmV2 do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockVirtualArticulo(Entorno.Empresa, Canal, Articulo, AlmacenStockV2);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCKV_ALM2.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStockV3 <> 'NOCALC') then
    begin
      with StockAlmV3 do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockVirtualArticulo(Entorno.Empresa, Canal, Articulo, AlmacenStockV3);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCKV_ALM3.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStockR <> 'NOCALC') then
    begin
      with StockAlmR do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockRealArticulo(Entorno.Empresa, Canal, Articulo, AlmacenStockR);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCKR_ALM.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStockR2 <> 'NOCALC') then
    begin
      with StockAlmR2 do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockRealArticulo(Entorno.Empresa, Canal, Articulo, AlmacenStockR2);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCKR_ALM2.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStockR3 <> 'NOCALC') then
    begin
      with StockAlmR3 do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockRealArticulo(Entorno.Empresa, Canal, Articulo, AlmacenStockR3);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCKR_ALM3.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStockM <> 'NOCALC') then
    begin
      with StockAlmM do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockMontura(Entorno.Empresa, Canal, Articulo, AlmacenStockM);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCKM_ALM.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStockM2 <> 'NOCALC') then
    begin
      with StockAlmM2 do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockMontura(Entorno.Empresa, Canal, Articulo, AlmacenStockM2);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCKM_ALM2.AsFloat := Stock;

    Stock := 0;
    if (AlmacenStockM3 <> 'NOCALC') then
    begin
      with StockAlmM3 do
      begin
        i := IndexOfName(Articulo);
        if (i < 0) then
        begin
          Stock := DMMain.DameStockMontura(Entorno.Empresa, Canal, Articulo, AlmacenStockM3);
          Values[Articulo] := FloatToStr(Stock);
        end
        else
        begin
          Stock := StrToFloat(Values[Articulo]);
        end;
      end;
    end;
    QDetalleSTOCKM_ALM3.AsFloat := Stock;

    Stock := 0;
    if AlmacenStockActual then
      Stock := DMMain.DameStockArticulo(Entorno.Empresa, Canal, Articulo, QDetalleALMACEN.AsString);
    QDetalleSTOCK.AsFloat := Stock;

    Stock := 0;
    if AlmacenStockVirtual then
      Stock := DMMain.DameStockVirtualArticulo(Entorno.Empresa, Canal, Articulo, QDetalleALMACEN.AsString);
    QDetalleSTOCK_VIRTUAL.AsFloat := Stock;

    Stock := 0;
    if AlmacenStockMontura then
      Stock := DMMain.DameStockMontura(Entorno.Empresa, Canal, Articulo, QDetalleALMACEN.AsString);
    QDetalleSTOCK_MONTURAS.AsFloat := Stock;

    Stock := 0;
    if AlmacenStockRefBase then
      Stock := DMMain.DameStockRefBase(Entorno.Empresa, Canal, Articulo, QDetalleALMACEN.AsString);
    QDetalleSTOCK_REF_BASE.AsFloat := Stock;

    Stock := 0;
    if AlmacenStockReal then
      Stock := DMMain.DameStockRealArticulo(Entorno.Empresa, Canal, Articulo, QDetalleALMACEN.AsString);
    QDetalleSTOCK_REAL.AsFloat := Stock;
  end
  else
  begin
    QDetalleSTOCK.AsFloat := 0;
    QDetalleSTOCK_ALM.AsFloat := 0;
    QDetalleSTOCK_ALM2.AsFloat := 0;
    QDetalleSTOCK_ALM3.AsFloat := 0;
    QDetalleSTOCKV_ALM.AsFloat := 0;
    QDetalleSTOCKV_ALM2.AsFloat := 0;
    QDetalleSTOCKV_ALM3.AsFloat := 0;
    QDetalleSTOCKR_ALM.AsFloat := 0;
    QDetalleSTOCKR_ALM2.AsFloat := 0;
    QDetalleSTOCKR_ALM3.AsFloat := 0;
    QDetalleSTOCKM_ALM.AsFloat := 0;
    QDetalleSTOCKM_ALM2.AsFloat := 0;
    QDetalleSTOCKM_ALM3.AsFloat := 0;
    QDetalleSTOCK_VIRTUAL.AsFloat := 0;
    QDetalleSTOCK_MONTURAS.AsFloat := 0;
    QDetalleSTOCK_REF_BASE.AsFloat := 0;
    QDetalleSTOCK_REAL.AsFloat := 0;
  end;
end;




procedure TDMAlbaranes.QDetalleNewRecord(DataSet: TDataSet);
var
  i: integer;
  Linea, Campo, Valor: string;
begin
  // Impedimos insertar mas lineas que el limite
  if (param_ALBMAXL001 > 0) then
  begin
    if (QDetalle.RecordCount >= param_ALBMAXL001) then
      raise Exception.Create(Format(_('El numero maximo de items para un albaran son %d lineas'), [param_ALBMAXL001]));
  end;

  // DMMain.Log('TDMAlbaranes.QDetalleNewRecord');
  if ((QCabecera.State = dsInsert) or (QCabecera.State = dsEdit)) then
  begin
    QCabecera.Post;
    QDetalle.Edit;
  end;

  QDetalleEMPRESA.AsInteger := QCabeceraEMPRESA.AsInteger;
  QDetalleEJERCICIO.AsInteger := QCabeceraEJERCICIO.AsInteger;
  QDetalleCANAL.AsInteger := QCabeceraCANAL.AsInteger;
  QDetalleSERIE.AsString := QCabeceraSERIE.AsString;
  QDetalleTIPO.AsString := QCabeceraTIPO.AsString;
  QDetalleRIG.AsInteger := QCabeceraRIG.AsInteger;
  QDetalleID_S.AsInteger := QCabeceraID_S.AsInteger;
  QDetalleALMACEN.AsString := QCabeceraALMACEN.AsString;
  // QDetalleCOMISION.AsFloat := ComisionAgente;
  QDetalleTITULO.AsString := '';
  QDetalleUNIDADES.AsInteger := 1;
  QDetalleENTRADA.AsInteger := Entorno.Entrada;
  QDetalleUNIDADES_EXT.AsInteger := 0;
  QDetalleUNIDADES_SEC.AsInteger := 0;
  QDetalleNSERIE.AsString := '';
  QDetalleID_DETALLES_S.AsInteger := 0;
  QDetalleTIPO_LINEA.AsString := 'NOR';
  QDetalleBULTOS.AsInteger := 0;
  QDetalleCOSTE_ADICIONAL.AsFloat := 0;

  // QDetallePIEZAS_X_BULTO.AsInteger := 0;
  // PIEZAS_X_BULTO puede tener un valor por defecto diferente a 0.
  QDetallePIEZAS_X_BULTO.AsInteger := DMMain.EstadoKri(439);

  QDetalleUNIDADES_FACTURADAS.AsInteger := 0; { dji lrk kri }
  QDetalleLINEA_SERVIDA.AsInteger := 0; { dji lrk kri }
  QDetalleCAJA_EDI.AsString := '1'; { dji lrk kri - EDI }
  QDetalleTIPO_CAJA_EDI.AsString := 'C1'; { dji lrk kri - EDI }
  QDetalleTIPO_LINEA_KRI.AsInteger := QCabeceraTIPO_LINEA_KRI.AsInteger; { dji lrk kri }
  Unidades_Old := 0;
  QDetallePROYECTO.AsInteger := QCabeceraPROYECTO.AsInteger;
  QDetalleINVERSION_SUJETO_PASIVO.AsInteger := QCabeceraINVERSION_SUJETO_PASIVO.AsInteger;

  // Obtenemos el número de línea más alto en el albarán actual
  QDetalleLINEA.AsInteger := DMMain.DameLineaSiguiente(QCabeceraTIPO.AsString, QCabeceraID_S.AsInteger);

  NumSerie := False;
  QDetallePRO_NUM_PLANO.AsString := '';
  QDetalleTIPO_UNIDAD_LOGISTICA.AsString := 'GRNL';
  QDetalleLOTE_SIMPLE.AsString := '';
  QDetalleDIRECCION_ENTREGA.AsInteger := QCabeceraDIRECCION.AsInteger;
  QDetalleMANIPULACION.AsInteger := 0;

  // Relleno los datos con lo que hay en la linea anterior
  { if (KriConf464) then
    begin
    for i := 0 to OldLinea.Count - 1 do
    begin
    Linea := OldLinea[i];
    Campo := Copy(Linea, 1, Pos('=', Linea) - 1);
    Valor := Copy(Linea, Pos('=', Linea) + 1, Length(Linea));
    with QDetalle do
    begin
    if (FieldByName(Campo) is TIntegerField) then
    FieldByName(Campo).AsInteger := StrToIntDef(Valor, 0);
    if (FieldByName(Campo) is TFloatField) then
    FieldByName(Campo).AsFloat := StrToFloat(Valor);
    if ((FieldByName(Campo) is TFIBStringField) or (FieldByName(Campo) is TBlobField)) then
    FieldByName(Campo).AsString := Valor;
    if (FieldByName(Campo) is TDateTimeField) then
    FieldByName(Campo).AsDateTime := StrToDateTime(Valor);
    end;
    end;
    end; }
end;

procedure TDMAlbaranes.TraspasarAlbaranActual(TipoDestino: string);
var
  id_s_d, EjercicioDestino: integer;
  Fecha: TDateTime;
  s: string;
begin
  if (QCabeceraGARANTIA.AsInteger = 1) then
    raise Exception.Create(_('El albarán es una garantía y no se puede facturar'))
  else
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Add(' SELECT FIRST 1 D_ID_S, D_TIPO || ''-'' || D_EJERCICIO || ''-'' || D_SERIE || ''/'' || D_RIG AS DESTINO ');
        SQL.Add(' FROM GES_CABECERAS_RELACIONES ');
        SQL.Add(' WHERE ');
        SQL.Add(' O_ID_S = :ID_S AND ');
        SQL.Add(' O_TIPO = :TIPO AND ');
        SQL.Add(' D_TIPO = ''FAC'' ');
        SQL.Add(' ORDER BY D_ID_S ');
        ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
        ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
        open;
        id_s_d := FieldByName('D_ID_S').AsInteger;
        s := FieldByName('DESTINO').AsString;
      finally
        Free;
      end;
    end;

    if (id_s_d > 0) then
      raise Exception.Create(Format(_('El documento ha sido traspasado a %s'), [s]));
  end;
  begin
    if (QCabeceraFACTURABLE.AsInteger = 1) or
      (MuestraMensaje('Facturable', 'El albaran no esta marcado como facturable' + #13#10 +
      '¿Desea facturarlo de todos modos?', 'Cancelar', 'Aceptar', 0) = mrOk) then
    begin
      if (Entorno.Pais = 'CHL') then
        DMMain.ReNumerarOrdenDetalleVenta(QCabeceraID_S.AsInteger);

      if DMMain.EstadoKri(4) = 1 then
        Fecha := QCabeceraFECHA.AsDateTime
      else
        Fecha := Entorno.FechaTrab;

      EjercicioDestino := DMMain.DameEjercicio(Entorno.Empresa, Fecha);

      with DameQueryRW(nil, DMMain.DB) do
      begin
        try
          SQL.Add(' EXECUTE PROCEDURE G_TRASPASO_ALBARAN_A_OTRO_MUL ');
          SQL.Add(' (:EMPRESA, :EJERCICIO, :CANAL, :SERIE, :TIPO, :RIG, ');
          SQL.Add(' :D_TIPO, :ENTRADA, :FECHA, :TRANSPORTISTA, ');
          SQL.Add(' :D_EJERCICIO, :D_CANAL, :D_SERIE, :ID_S, 0, 0, 0, 0, 0) ');
          ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
          ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
          ParamByName('CANAL').AsInteger := Entorno.Canal;
          ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
          ParamByName('TIPO').AsString := 'ALB';
          ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
          ParamByName('D_TIPO').AsString := TipoDestino;
          ParamByName('ENTRADA').AsInteger := Entorno.Entrada;
          ParamByName('FECHA').AsDateTime := Fecha;
          ParamByName('TRANSPORTISTA').AsInteger := QCabeceraTRANSPORTISTA.AsInteger;
          ParamByName('D_EJERCICIO').AsInteger := EjercicioDestino;
          ParamByName('D_CANAL').AsInteger := QCabeceraCANAL.AsInteger;
          ParamByName('D_SERIE').AsString := QCabeceraSERIE.AsString;
          ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
          ExecSQL;
          open;
          Transaction.Commit;
          id_s_d := FieldByName('ID_S_D').AsInteger;
        finally
          Free;
        end;
      end;

      if (Entorno.Ejercicio >= EjercicioDestino) then
      begin
        QCabecera.Refresh;
        AbreDocumentos(id_s_d, TipoDestino, QCabeceraSERIE.AsString);
      end
      else
      begin
        QCabecera.Close;
        QCabecera.open;
      end;
    end;
  end;
end;

procedure TDMAlbaranes.AbreDocumentos(id_s_d: integer; destino, serie: string);
begin
  // DMMain.Log('TDMAlbaranes.AbreDocumentos');
  if (destino = 'FAC') then
  begin
    FMMain.EjecutaAccionFiltro(FMMain.AFacturasVenta, ' SERIE= ' + serie);
    FMMain.TraspasoDeDocumentosSalida(id_s_d);
  end;

end;

procedure TDMAlbaranes.CierraAlbaran;
begin
  // DMMain.Log('TDMAlbaranes.CierraAlbaran');
  if (Entorno.Pais = 'CHL') then
    DMMain.ReNumerarOrdenDetalleVenta(QCabeceraID_S.AsInteger);

  CambiaEstadoDocumento(5);
end;

procedure TDMAlbaranes.AbreAlbaran;
begin
  // DMMain.Log('TDMAlbaranes.AbreAlbaran');
  CambiaEstadoDocumento(0);
end;

procedure TDMAlbaranes.CambiaEstadoDocumento(Estado: integer);
begin
  // DMMain.Log('TDMAlbaranes.CambiaEstadoDocumento');
  with DameQueryRW(nil, DMMain.DB) do
  begin
    try
      SQL.Text := 'UPDATE GES_CABECERAS_S SET ESTADO = :ESTADO WHERE ID_S = :ID_S';
      ParamByName('ESTADO').AsInteger := Estado;
      ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
      ExecSQL;
      Transaction.Commit;
    finally
      Free;
    end;
  end;

  QCabecera.Refresh;
end;

function TDMAlbaranes.DameConsultasReporte: TList<TFDQuery>;
begin
  Result := TList<TFDQuery>.Create;
  Result.Add(QCabecera);
  Result.Add(QDetalle);
  Result.Add(xClientes);
  Result.Add(QAgentes);
  Result.Add(xDireccion_Cliente);
  Result.Add(QTerceros);
  Result.Add(QFormaPago);
  Result.Add(xDatosIVA);
end;

procedure TDMAlbaranes.Devuelve(SerieDestino: string);
var
  IdDevolucion: integer;
begin
  with DameQueryRW(Self, DMMain.DB) do
  begin
    try
      SQL.Text :=
        'EXECUTE PROCEDURE G_ALB_S_DEVUELVE (:EMPRESA, :EJERCICIO, :CANAL, :SERIE, ''ALB'', :RIG, :ENTRADA, :FECHA, :ID_S)';
      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
      ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
      ParamByName('SERIE').AsString := SerieDestino;
      ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
      ParamByName('ENTRADA').AsInteger := Entorno.Entrada;
      ParamByName('FECHA').AsDateTime := Entorno.FechaTrab;
      ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
      ExecSQL;
      open;
      Transaction.Commit;
      IdDevolucion := FieldByName('ID_S_DEVOLUCION').AsInteger;
    finally
      Free;
    end;
  end;

  // Posicionando := True;
  try
    Refrescar(QCabecera, 'ID_S', IdDevolucion);
  finally
    // Posicionando := False;
  end;

end;

procedure TDMAlbaranes.xInfoActualizadaCalcFields(DataSet: TDataSet);
begin
  xInfoActualizadaRIESGO_DISPONIBLE.AsFloat := (xInfoActualizadaRIESGO_AUT.AsFloat) - (xInfoActualizadaRIESGO_ACT.AsFloat + xInfoActualizadaRIESGO_PED.AsFloat);
end;

procedure TDMAlbaranes.ActualizaPorteSegunZona;
var
  Zona: string;
  CodigoPostal: string;
  Importe, ImporteReembolso: double;
  TipoEfectoFacturae: integer;
begin
  // DMMain.Log('TDMAlbaranes.ActualizaPorteSegunZona');
  // Obtengo codigo postal de direccion
  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Add(' SELECT L.CODIGO_POSTAL FROM SYS_TERCEROS_DIRECCIONES D ');
      SQL.Add(' JOIN SYS_LOCALIDADES L ON D.ID_LOCAL = L.ID_LOCAL ');
      SQL.Add(' WHERE ');
      SQL.Add(' D.TERCERO = :TERCERO AND ');
      SQL.Add(' D.DIRECCION = :DIRECCION ');

      ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
      ParamByName('DIRECCION').AsInteger := QCabeceraDIRECCION.AsInteger;
      open;
      CodigoPostal := FieldByName('CODIGO_POSTAL').AsString;
    finally
      Free;
    end;
  end;

  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Add(' SELECT ZONA, IMPORTE, IMPORTE_RMB ');
      SQL.Add(' FROM CON_CUENTAS_GES_TAR_PORTES ');
      SQL.Add(' WHERE ');
      SQL.Add(' EMPRESA = :EMPRESA AND ');
      SQL.Add(' EJERCICIO = :EJERCICIO AND ');
      SQL.Add(' CANAL = :CANAL AND ');
      SQL.Add(' ACREEDOR = :ACREEDOR AND ');
      SQL.Add(' ((ZONA = :ZONA) OR ');
      SQL.Add('  (CODIGO_POSTAL_INI <= :CODIGO_POSTAL) AND (CODIGO_POSTAL_FIN >= :CODIGO_POSTAL)) ');
      SQL.Add(' ORDER BY ZONA, CODIGO_POSTAL_INI ');

      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
      ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
      ParamByName('ACREEDOR').AsInteger := QCabeceraTRANSPORTISTA.AsInteger;
      ParamByName('ZONA').AsString := xClientes.FieldByName('ZONA').AsString;
      ParamByName('CODIGO_POSTAL').AsString := CodigoPostal;
      open;
      Zona := Trim(FieldByName('ZONA').AsString);
      Importe := FieldByName('IMPORTE').AsFloat;

      ImporteReembolso := FieldByName('IMPORTE_RMB').AsFloat;
    finally
      Free;
    end;
  end;

  if ((Importe <> 0) or (ImporteReembolso <> 0)) then
  begin
    with DameQueryRO(Self, DMMain.DB) do
    begin
      try
        SQL.Add(' SELECT E.TIPO_EFECTO_FACTURAE ');
        SQL.Add(' FROM CON_CUENTAS_GES_FP F ');
        SQL.Add(' JOIN SYS_TIPO_EFECTO E ON F.TIPO_EFECTO = E.TIPO ');
        SQL.Add(' WHERE ');
        SQL.Add(' F.EMPRESA = :EMPRESA AND ');
        SQL.Add(' F.EJERCICIO = :EJERCICIO AND ');
        SQL.Add(' F.CANAL = :CANAL AND ');
        SQL.Add(' F.FORMA_PAGO = :FORMA_PAGO ');

        ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
        ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
        ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
        ParamByName('FORMA_PAGO').AsString := QCabeceraFORMA_PAGO.AsString;
        open;
        TipoEfectoFacturae := FieldByName('TIPO_EFECTO_FACTURAE').AsInteger;
      finally
        Free;
      end;
    end;

    if (TipoEfectoFacturae = 18) then
    begin
      QCabeceraTIPO_PORTES.AsInteger := 4;
      QCabeceraI_PORTES.AsFloat := ImporteReembolso;
    end
    else
    begin
      QCabeceraTIPO_PORTES.AsInteger := 4;
      QCabeceraI_PORTES.AsFloat := Importe;
    end;
  end;
end;

procedure TDMAlbaranes.CambiaSerie(SerieVar: string);
begin
  // DMMain.Log('TDMAlbaranes.CambiaSerie');
  serie := SerieVar;

  AlmacenStock := LeeParametro('ALBSTKA001', serie);
  if (AlmacenStock = '') then
    AlmacenStock := 'NOCALC';
  if (AlmacenStock <> 'NOCALC') then
    AlmacenStock := Copy(AlmacenStock, 1, 3);

  AlmacenStock2 := LeeParametro('ALBSTKA002', serie);
  if (AlmacenStock2 = '') then
    AlmacenStock2 := 'NOCALC';
  if (AlmacenStock2 <> 'NOCALC') then
    AlmacenStock2 := Copy(AlmacenStock2, 1, 3);

  AlmacenStock3 := LeeParametro('ALBSTKA003', serie);
  if (AlmacenStock3 = '') then
    AlmacenStock3 := 'NOCALC';
  if (AlmacenStock3 <> 'NOCALC') then
    AlmacenStock3 := Copy(AlmacenStock3, 1, 3);

  AlmacenStockV := LeeParametro('ALBSTKV001', serie);
  if (AlmacenStockV = '') then
    AlmacenStockV := 'NOCALC';
  if (AlmacenStockV <> 'NOCALC') then
    AlmacenStockV := Copy(AlmacenStockV, 1, 3);

  AlmacenStockV2 := LeeParametro('ALBSTKV002', serie);
  if (AlmacenStockV2 = '') then
    AlmacenStockV2 := 'NOCALC';
  if (AlmacenStockV2 <> 'NOCALC') then
    AlmacenStockV2 := Copy(AlmacenStockV2, 1, 3);

  AlmacenStockV3 := LeeParametro('ALBSTKV003', serie);
  if (AlmacenStockV3 = '') then
    AlmacenStockV3 := 'NOCALC';
  if (AlmacenStockV3 <> 'NOCALC') then
    AlmacenStockV3 := Copy(AlmacenStockV3, 1, 3);

  AlmacenStockR := LeeParametro('ALBSTKR001', serie);
  if (AlmacenStockR = '') then
    AlmacenStockR := 'NOCALC';
  if (AlmacenStockR <> 'NOCALC') then
    AlmacenStockR := Copy(AlmacenStockR, 1, 3);

  AlmacenStockR2 := LeeParametro('ALBSTKR002', serie);
  if (AlmacenStockR2 = '') then
    AlmacenStockR2 := 'NOCALC';
  if (AlmacenStockR2 <> 'NOCALC') then
    AlmacenStockR2 := Copy(AlmacenStockR2, 1, 3);

  AlmacenStockR3 := LeeParametro('ALBSTKR003', serie);
  if (AlmacenStockR3 = '') then
    AlmacenStockR3 := 'NOCALC';
  if (AlmacenStockR3 <> 'NOCALC') then
    AlmacenStockR3 := Copy(AlmacenStockR3, 1, 3);

  AlmacenStockM := LeeParametro('ALBSTKM002', serie);
  if (AlmacenStockM = '') then
    AlmacenStockM := 'NOCALC';
  if (AlmacenStockM <> 'NOCALC') then
    AlmacenStockM := Copy(AlmacenStockM, 1, 3);

  AlmacenStockM2 := LeeParametro('ALBSTKM003', serie);
  if (AlmacenStockM2 = '') then
    AlmacenStockM2 := 'NOCALC';
  if (AlmacenStockM2 <> 'NOCALC') then
    AlmacenStockM2 := Copy(AlmacenStockM2, 1, 3);

  AlmacenStockM3 := LeeParametro('ALBSTKM004', serie);
  if (AlmacenStockM3 = '') then
    AlmacenStockM3 := 'NOCALC';
  if (AlmacenStockM3 <> 'NOCALC') then
    AlmacenStockM3 := Copy(AlmacenStockM3, 1, 3);

  AlmacenStockActual := (LeeParametro('ALBSTKA000', serie) = 'S');
  AlmacenStockVirtual := (LeeParametro('ALBSTKV009', serie) = 'S');
  AlmacenStockMontura := (LeeParametro('ALBSTKM001', serie) = 'S');
  AlmacenStockRefBase := (LeeParametro('ALBSTKB001', serie) = 'S');

  Param_SYSCONF005 := StrToIntDef(LeeParametro('SYSCONF005', serie), 0);
  Param_DOCREFE003 := (LeeParametro('DOCREFE003', serie) = 'S');
  Param_CLIREFE001 := (LeeParametro('CLIREFE001', serie) = 'S');
  Param_VENULKG001 := (LeeParametro('VENULKG001', serie) = 'S');
  Param_DOCPREC002 := (LeeParametro('DOCPREC002', serie) = 'S');
  Param_DOCPREC003 := (LeeParametro('DOCPREC003', serie) = 'S');
  Param_VENARTU001 := (LeeParametro('VENARTU001', serie) = 'S');
  Param_MOVSTKC001 := StrToIntDef(LeeParametro('MOVSTKC001', serie), 0);
  param_VENPREC001 := (LeeParametro('VENPREC001', serie) = 'S');
  param_VENPREC002 := (LeeParametro('VENPREC002', serie) = 'S');
  param_VENUSEC001 := (LeeParametro('VENUSEC001', serie) = 'S');
  Param_ALBLSIM001 := (LeeParametro('ALBLSIM001', serie) = 'S');
  param_DOCDESC001 := StrToFloatDef(LeeParametro('DOCDESC001', serie), -1);
  param_ALBNOST001 := (LeeParametro('ALBNOST001', serie) = 'S');
  param_ALBMAXL001 := StrToIntDef(LeeParametro('ALBMAXL001', serie), 0);
  param_VENCONT001 := (LeeParametro('VENCONT001', serie) = 'S');

  with QCabecera do
  begin
    Close;
    ParamByName('SERIE').AsString := serie;
    open;

    if (LeeParametro('ALBULTD001', serie) = 'S') then
      Last;
  end;
end;

end.
