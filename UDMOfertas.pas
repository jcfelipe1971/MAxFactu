unit UDMOfertas;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMOfertas = class(TDataModule)
    QCabecera: TFDQuery;
    DSCabecera: TDataSource;
    FDUCabecera: TFDUpdateSQL;
    FDUDetalle: TFDUpdateSQL;
    QDetalle: TFDQuery;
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
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraTARIFA: TStringField;
    QCabeceraID_S: TIntegerField;
    QCabeceraIDIOMA: TStringField;
    QCabeceraPRESUPUESTO: TSmallintField;
    QCabeceraADJUNTO: TStringField;
    QCabeceraTIPO_PORTES: TSmallintField;
    QCabeceraPOR_PORTES: TFloatField;
    QCabeceraI_PORTES: TFloatField;
    QCabeceraI_PORTES_CANAL: TFloatField;
    QCabeceraCAMBIO_FIJO: TSmallintField;
    QCabeceraVALOR_CAMB_FIJO: TFloatField;
    QCabeceraVALOR_CAMB_FIJO_INV: TFloatField;
    QCabeceraPROYECTO: TIntegerField;
    QCabeceraNOTAS_INTERNAS_KRI: TMemoField;
    QCabeceraTIPO_LINEA_KRI: TIntegerField;
    QCabeceraTIT_CONTACTO: TStringField;
    QCabeceraZ_CONTACTO: TSmallintField;
    QCabeceraZ_OBSERVACION: TStringField;
    QCabeceraZ_REF_CLIENTE: TStringField;
    QCabeceraRANGO: TIntegerField;
    QCabeceraINDICE: TIntegerField;
    QCabeceraPORTES: TSmallintField;
    QCabeceraUSUARIO: TSmallintField;
    QCabeceraNOMBRE: TStringField;
    QCabeceraFECHA_VALIDEZ: TSQLTimeStampField;
    QCabeceraPLAZO_ENTREGA: TIntegerField;
    QCabeceraMODIFICA_DOC: TIntegerField;
    QCabeceraFECHA_ENTREGA_PREV: TSQLTimeStampField;
    QCabeceraEMPLEADO_RESPONSABLE: TIntegerField;
    QCabeceraEMPLEADO_ATENCION: TIntegerField;
    QCabeceraTRANSPORTISTA: TIntegerField;
    QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField;
    QCabeceraAUTORIZADO: TSmallintField;
    QCabeceraDOCUMENTO_MUESTRAS: TSmallintField;
    QCabeceraTOTAL_ANTICIPADO: TFloatField;
    QCabeceraUNIDADES: TFloatField;
    QCabeceraPREPARADO: TSmallintField;
    QCabeceraEMPAQUETADO_EMPRESA: TSmallintField;
    QCabeceraDIR_RECOGIDA_MANUAL: TMemoField;
    QCabeceraDIR_ENTREGA_MANUAL: TMemoField;
    QCabeceraEQUIPO_RECOGIDA: TStringField;
    QCabeceraEQUIPO_ENTREGA: TStringField;
    QCabeceraMATRICULA_RECOGIDA: TStringField;
    QCabeceraMATRICULA_ENTREGA: TStringField;
    QCabeceraFECHA_RECOGIDA_MANUAL: TSQLTimeStampField;
    QCabeceraFECHA_ENTREGA_MANUAL: TSQLTimeStampField;
    QCabeceraACEPTADA: TSmallintField;
    QCabeceraUSUARIO_CREACION: TSmallintField;
    QCabeceraMODO_IVA: TSmallintField;
    QCabeceraID_FICHA_TECNICA: TIntegerField;
    QCabeceraMATRICULA: TStringField;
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
    QDetalleUNIDADES_SERVIDAS: TFloatField;
    QDetalleUNIDADES_PENDIENTES: TFloatField;
    QDetalleUNIDADES_RESERVADAS: TFloatField;
    QDetalleSERVIDO: TSmallintField;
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
    QDetalleUNIDADES_EXT: TFloatField;
    QDetalleTOTAL_UNIDADES_EXT: TFloatField;
    QDetalleUNIDADES_SEC: TFloatField;
    QDetalleID_DETALLES_S: TIntegerField;
    QDetalleID_S: TIntegerField;
    QDetalleID_A: TIntegerField;
    QDetalleID_C_A: TIntegerField;
    QDetalleCOMISION_LINEAL: TFloatField;
    QDetalleI_COMISION_LINEAL: TFloatField;
    QDetalleTITULO_IDIOMA: TStringField;
    QDetalleTIPO_LINEA_KRI: TIntegerField;
    QDetalleORDEN: TIntegerField;
    QDetalleTIPO_LINEA: TStringField;
    QDetalleORIGEN: TIntegerField;
    QDetallePROC_PROMOCION: TSmallintField;
    QDetalleID_P: TIntegerField;
    QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField;
    QDetallePROYECTO: TIntegerField;
    QDetalleNOTAS2: TMemoField;
    QDetalleCRC_NOTAS: TStringField;
    QDetalleCRC_NOTAS2: TStringField;
    QDetallePRO_NUM_PLANO: TStringField;
    QDetalleTIPO_UNIDAD_LOGISTICA: TStringField;
    QDetalleTITULO_UNIDAD_LOGISTICA: TStringField;
    QDetalleU_POR_U_LOGISTICA: TFloatField;
    QDetalleRELACIONAR_U_LOGISTICA: TSmallintField;
    QDetalleUNIDADES_LOGISTICAS: TFloatField;
    QDetalleU_LOGISTICAS_RESERVADAS: TFloatField;
    QDetalleID_OFERTA_ESC: TIntegerField;
    QDetalleTIPO_ID_ESC: TStringField;
    QDetalleID_ESC: TIntegerField;
    QDetalleID_ESC_2: TIntegerField;
    QDetalleID_DESPIECE: TIntegerField;
    QDetalleCOSTE_ADICIONAL: TFloatField;
    QDetalleID_IMAGEN: TIntegerField;
    QDetalleFECHA_ENTREGA_PREV: TSQLTimeStampField;
    QDetalleDIRECCION_ENTREGA: TSmallintField;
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
    QDetallePESO: TFloatField;
    QDetallePESO_TOTAL: TFloatField;
    QDetallePESO_REAL: TFloatField;
    QDetalleENTRADA_AGRUPACION: TIntegerField;
    QDetalleECOTASA: TFloatField;
    QDetalleREQUIERE_LOTE_SIMPLE: TSmallintField;
    QDetalleCONTROL_STOCK: TSmallintField;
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
    QFormaPago: TFDQuery;
    QFormaPagoFORMA: TStringField;
    QFormaPagoTITULO: TStringField;
    QTarifa: TFDQuery;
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
    xDireccion_Cliente: TFDQuery;
    QPortes: TFDQuery;
    QIndices: TFDQuery;
    QRangos: TFDQuery;
    QTerceros: TFDQuery;
    xDatosIVA: TFDQuery;
    QCabeceraTituloPorte: TStringField;
    QCabeceraTituloIndice: TStringField;
    QCabeceraTituloRango: TStringField;
    QCabeceraTituloAlmacen: TStringField;
    QCabeceraTituloTarifa: TStringField;
    QCabeceraTituloMoneda: TStringField;
    QCabeceraTituloAgente: TStringField;
    QCabeceraTituloTransportista: TStringField;
    QCabeceraTituloFormaPago: TStringField;
    QCabeceraTituloContacto: TStringField;
    QDirecciones: TFDQuery;
    DSQDetalle: TDataSource;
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
    QClientes: TFDQuery;
    QCabeceraTituloCliente: TStringField;
    QSeries: TFDQuery;
    QCabeceraTituloFichaTecnica: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QCabeceraDIRECCIONChange(Sender: TField);
    procedure QCabeceraCLIENTEChange(Sender: TField);
    procedure QCabeceraVALOR_CAMB_FIJOChange(Sender: TField);
    procedure QCabeceraVALOR_CAMB_FIJO_INVChange(Sender: TField);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QDetalleNewRecord(DataSet: TDataSet);
    procedure QDetalleAfterOpen(DataSet: TDataSet);
    procedure QDetalleAfterPost(DataSet: TDataSet);
    procedure RellenaDatosLinea(Linea: TStrings);
    procedure DataModuleDestroy(Sender: TObject);
    procedure AjustaPorteMinimo;
    procedure DuplicarLinea;
    procedure RellenaDatosOldLinea;
    procedure QDetalleBeforePost(DataSet: TDataSet);
    procedure QDetalleARTICULOChange(Sender: TField);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    ModificandoCambioFijo: Boolean;
    Unidades_Old: Integer;
    Kriconf462: Boolean;
    OldLinea: TStrings;
    IdDocEliminaPorte: integer;
    RespuestaEliminaPorte: Boolean;
    Z_MedidasToldo: boolean;
    BookmarkCabecera:TBookmark;
  public
    { Public declarations }
    procedure ActualizaPorteSegunZona;
    procedure CambiaSerie(aSerie: string);
    procedure AbrirCerrar(Estado: integer);
    function  EstadoDocumento: integer;
    function GeneraReparacion(Serie: string; Fecha: TDateTime): integer;
  end;

var
  DMOfertas: TDMOfertas;
  SQLBase: TStringList;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMMain, UEntorno, UUtiles, UFMMain,vcl.Dialogs;
{$R *.dfm}

procedure TDMOfertas.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;
  SQLBase := TStringList.Create;

  with SQLBase do
  begin
    Clear;
    Add(' SELECT * FROM VER_CABECERAS_OFERTA_C ');
    Add(' WHERE  ');
    Add(' EMPRESA=:EMPRESA AND ');
    Add(' EJERCICIO=:EJERCICIO AND ');
    Add(' CANAL=:CANAL AND ');
    Add(' SERIE=:SERIE AND ');
    Add(' TIPO = ''OFC'' ');
    if (DMMain.DameRestriccionAgenteUsuario(Entorno.IDUsuario)) then
      Add(' AND AGENTE = ' + IntToStr(DMMain.DameAgenteUsuario(Entorno.IDUsuario)) + ' ');

  end;

   with QCabecera do
  begin
     sql := SQLBase;
     ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
     ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
     ParamByName('CANAL').AsInteger := Entorno.Canal;
     ParamByName('SERIE').AsString := Entorno.Serie;
     open;
  end;

  AsignaDisplayFormat(QCabecera, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  AsignaDisplayFormat(QDetalle, MascaraN, MascaraI, FormatSettings.ShortDateFormat);

  with FDUDetalle.DeleteSQL do
  begin
    Clear;
    Add('EXECUTE PROCEDURE G_BORRA_LINEA_SALIDA_LOG ');
    Add('(:OLD_ID_DETALLES_S, ');
    Add(IntToStr(Entorno.Entrada) + ') ');
  end;

  ModificandoCambioFijo := False;
  Kriconf462 := (DMMain.EstadoKri(462) = 1);
  OldLinea := TStringList.Create;
end;

procedure TDMOfertas.DataModuleDestroy(Sender: TObject);
begin
  OldLinea.Free;
end;

procedure TDMOfertas.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QDetalle.open;
  QClientes.Open;
  QTarifa.Open;
  QAlmacen.open;
  QMonedas.open;
  QTransportista.Open;
  QRangos.Open;
  QIndices.Open;
  QPortes.Open;
  xDireccion_Cliente.open;
  QTerceros.open;
  xDatosIVA.open;
  QDirecciones.Open;
  QFormaPago.open;
  QSeries.open;
end;

procedure TDMOfertas.CambiaSerie(aSerie: string);
begin
  with QCabecera do
  begin
    Close;
    ParamByName('SERIE').AsString := aSerie;
    Open;
  end;
end;




procedure TDMOfertas.QCabeceraAfterPost(DataSet: TDataSet);
begin
  if QCabecera.BookmarkValid(BookmarkCabecera) then
            QCabecera.GotoBookmark(BookmarkCabecera);
end;



procedure TDMOfertas.QCabeceraBeforePost(DataSet: TDataSet);
var
  Documentos: string;
begin
  BookmarkCabecera := QCabecera.GetBookmark;
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;

  QCabeceraSU_REFERENCIA.AsString := Trim(QCabeceraSU_REFERENCIA.AsString);
  QCabeceraZ_REF_CLIENTE.AsString := Trim(QCabeceraZ_REF_CLIENTE.AsString);
  QCabeceraZ_OBSERVACION.AsString := Trim(QCabeceraZ_OBSERVACION.AsString);

  if (LeeParametro('DOCREFE001', Entorno.Serie) = 'S') and (QCabeceraSU_REFERENCIA.AsString <> '') then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        sql.Add(' SELECT LIST(TIPO || '' '' || EJERCICIO || ''-'' || SERIE || ''/'' || RIG, '', '') AS DOCUMENTO ');
        sql.Add(' FROM GES_CABECERAS_S ');
        sql.Add(' WHERE ');
        sql.Add(' EMPRESA = :EMPRESA AND ');
        sql.Add(' TIPO = :TIPO AND ');
        sql.Add(' CLIENTE = :CLIENTE AND ');
        sql.Add(' SU_REFERENCIA = :SU_REFERENCIA AND ');
        sql.Add(' ID_S <> :ID_S ');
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
        MuestraMensaje('Documentos', format('Hay otro/s documento/s con la misma referencia para este cliente.'#13#10 +
          '%s', [Documentos]), '', 'Aceptar', 0);
    end;
  end;

  if (QCabeceraZ_REF_CLIENTE.AsString <> '') then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        sql.Add(' SELECT LIST(TIPO || '' '' || EJERCICIO || ''-'' || SERIE || ''/'' || RIG, '', '') AS DOCUMENTO ');
        sql.Add(' FROM GES_CABECERAS_S ');
        sql.Add(' WHERE ');
        sql.Add(' EMPRESA = :EMPRESA AND ');
        sql.Add(' TIPO = :TIPO AND ');
        sql.Add(' CLIENTE = :CLIENTE AND ');
        sql.Add(' Z_REF_CLIENTE = :Z_REF_CLIENTE AND ');
        sql.Add(' ID_S <> :ID_S ');
        ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
        ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
        ParamByName('CLIENTE').AsInteger := QCabeceraCLIENTE.AsInteger;
        ParamByName('Z_REF_CLIENTE').AsString := QCabeceraZ_REF_CLIENTE.AsString;
        ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
        open;
        Documentos := FieldByName('DOCUMENTO').AsString;
      finally
        Free;
      end;

      if (Documentos > '') then
        MuestraMensaje('Documentos', format('Hay otro/s documento/s con la misma referencia para este cliente.'#13#10 +
          '%s', [Documentos]), '', 'Aceptar', 0);
    end;
  end;

  if (DataSet.State = dsInsert) then
  begin
    DMMain.Contador_Gen(DataSet, 'ID_GES_CABECERAS_S', 'ID_S'); // ID

    { dji lrk kri - Tomo las notas segun idioma - Iberfluid }

  end;

  { RecalculaPrecios := False;
    RecalculaTarifa := False;
    if (editando) then
    begin
    //Cambio de Moneda
    {
    dji lrk kri - No recalculo precios si cambia la moneda o la fecha
    if ( QCabeceraMONEDA.AsString <> REntorno.MonedaEmpresa) then
    if (FechaOld <> QCabeceraFECHA.AsDateTime) then
    if (Application.MessageBox('ATENCION! Se recalcularán los precios en función del cambio de moneda.',
    'Confirmación', MB_OKCANCEL + MB_ICONINFORMATION) = idOk) then
    RecalculaPrecios := True;
    else
    QCabeceraFECHA.AsDateTime := FechaOld;
  }
  // Cambio de tarifa
  { if (QCabeceraTARIFA.AsString <> Tarifa_old) then
    begin
    if (HayCambioIVATarifa(QCabeceraTARIFA.AsString, Tarifa_old)) then
    begin
    if (Application.MessageBox(PChar(string(_('ATENCION! Se recalcularán los precios en función la nueva tarifa.'))),
    PChar(string(_('Confirmación'))), MB_OKCANCEL + MB_ICONINFORMATION) = idOk) then
    RecalculaTarifa := True
    else
    begin
    RecalculaTarifa := False;
    QCabeceraTARIFA.AsString := Tarifa_old;
    end;
    end
    else
    begin
    if (Application.MessageBox(PChar(string(_('Desea recalcular los precios en función de la nueva.'))),
    PChar(string(_('Confirmación'))), MB_OKCANCEL + MB_ICONINFORMATION) = idOk) then
    RecalculaTarifa := True
    else
    RecalculaTarifa := False;
    end;
    end;
    end; }
end;

procedure TDMOfertas.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloAgente.AsString := DMMain.DameTitulo('VER_AGENTES', 'TITULO', 'AGENTE', '1000', '',
    QCabeceraAGENTE.AsString);
  QCabeceraTituloMoneda.AsString := DMMain.DameTitulo('SYS_MONEDAS', 'TITULO', 'MONEDA', '', '', QCabeceraMONEDA.AsString);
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
  QCabeceraTituloCliente.AsString :=  DMMain.DameTitulo('VER_CLIENTES_EF', 'TITULO', 'CLIENTE', '1110', '', QCabeceraCLIENTE.AsString);
  QCabeceraTituloFichaTecnica.AsString :=  DMMain.DameTituloFichaTecnica(QCabeceraID_FICHA_TECNICA.AsInteger);
end;

procedure TDMOfertas.QCabeceraCLIENTEChange(Sender: TField);
begin
  if (not DMMain.ClienteBloqueado(QCabeceraCLIENTE.AsInteger)) then
  begin
    with QClientes do
    begin
      Close;
      open;

      // Asignamos a la Oferta
      QCabeceraTERCERO.AsInteger := FieldByName('TERCERO').AsInteger;
      QCabeceraAGENTE.AsInteger := FieldByName('AGENTE').AsInteger;
      QCabeceraDTO_PP.AsFloat := FieldByName('DESCUENTO_PP').AsFloat;
      QCabeceraDTO_CIAL.AsFloat := FieldByName('DESCUENTO_CIAL').AsFloat;
      QCabeceraMONEDA.AsString := FieldByName('MONEDA').AsString;
      QCabeceraIDIOMA.AsString := FieldByName('IDIOMA').AsString;
      QCabeceraTITULO.AsString := FieldByName('TITULO').AsString;
      if LeeParametro('CLIREFE001', Entorno.Serie) = 'S' then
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

      QCabeceraMODO_IVA.AsInteger := FieldByName('MODO_IVA').AsInteger;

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
    end;

    // Direccion por defecto es la de Clase=4 (envio por defecto) excepto si solo hay una dirección. Si hay muchas dejo vacio
    if LeeParametro('DIRCLA4002', Entorno.Serie) = 'S' then
    begin
      with DameQueryRO(nil, DMMain.DB) do
      begin
        try
          sql.Add(' SELECT (SELECT FIRST 1 DIRECCION FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = T.TERCERO AND DIR_CLASE = 4 AND ACTIVO = 1 ORDER BY DIRECCION) DIRECCION_CLASE_4, ');
          sql.Add('        (SELECT COUNT(DIRECCION) FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = T.TERCERO AND ACTIVO = 1) CANT_DIRECCIONES, ');
          sql.Add('        (SELECT FIRST 1 DIRECCION FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = T.TERCERO AND DIR_DEFECTO = 1 AND ACTIVO = 1 ORDER BY DIRECCION) DIRECCION ');
          sql.Add(' FROM SYS_TERCEROS T ');
          sql.Add(' WHERE ');
          sql.Add(' T.TERCERO = :TERCERO ');
          ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
          open;
          if (FieldByName('DIRECCION_CLASE_4').AsInteger <> 0) then
            QCabeceraDIRECCION.AsInteger := FieldByName('DIRECCION_CLASE_4').AsInteger
          else if (FieldByName('CANT_DIRECCIONES').AsInteger = 1) then
            QCabeceraDIRECCION.AsInteger := FieldByName('DIRECCION').AsInteger
          else
            QCabeceraDIRECCION.Clear;
        finally
          Free;
        end;
      end;
    end;

    { TOLYCOR }
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        sql.Text := 'SELECT FIRST 1 CONTACTO FROM SYS_TERCEROS_CONTACTOS WHERE TERCERO = :TERCERO ORDER BY CONTACTO';
        ParamByName('TERCERO').AsInteger := QClientes.FieldByName('TERCERO').AsInteger;
        open;
        QCabeceraCONTACTO.AsInteger := FieldByName('CONTACTO').AsInteger;
      finally
        Free;
      end;
    end;

    DMMain.MuestraAviso('CLI', QClientes.FieldByName('ID_CLIENTE').AsInteger, QCabeceraTIPO.AsString);

    if (QClientes.FieldByName('TIPO_PORTES').AsInteger = 0) then
      ActualizaPorteSegunZona;

    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        sql.Text := 'SELECT BANCO FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = :TERCERO AND DIRECCION = :DIRECCION';
        ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
        ParamByName('DIRECCION').AsInteger := QCabeceraDIRECCION.AsInteger;
        open;
        QCabeceraBANCO.AsInteger := FieldByName('BANCO').AsInteger;
      finally
        Free;
      end;
    end;
  end
  else
    QCabecera.Cancel;
end;

procedure TDMOfertas.QCabeceraDIRECCIONChange(Sender: TField);
begin
  with QDirecciones do
  begin
    Close;
    ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
    ParamByName('DIRECCION').AsInteger := QCabeceraDIRECCION.AsInteger;
    open;
  end;

  if (QDirecciones.FieldByName('DIR_TRANSPORTISTA').AsInteger <> 0) then
    QCabeceraTRANSPORTISTA.AsInteger := QDirecciones.FieldByName('DIR_TRANSPORTISTA').AsInteger
  else
    QCabeceraTRANSPORTISTA.AsInteger := QClientes.FieldByName('TRANSPORTISTA').AsInteger;

  if (QClientes.FieldByName('TIPO_PORTES').AsInteger = 0) then
  begin
    QCabeceraTIPO_PORTES.AsInteger := 0;
    ActualizaPorteSegunZona;
  end;

  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      sql.Text := 'SELECT BANCO FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = :TERCERO AND DIRECCION = :DIRECCION';
      ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
      ParamByName('DIRECCION').AsInteger := QCabeceraDIRECCION.AsInteger;
      open;
      QCabeceraBANCO.AsInteger := FieldByName('BANCO').AsInteger;
    finally
      Free;
    end;
  end;
end;

procedure TDMOfertas.ActualizaPorteSegunZona;
var
  Zona: string;
  CodigoPostal: string;
  Importe, ImporteReembolso: double;
  TipoEfectoFacturae: Integer;
begin
  // Obtengo codigo postal de direccion
  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      sql.Add(' SELECT L.CODIGO_POSTAL FROM SYS_TERCEROS_DIRECCIONES D ');
      sql.Add(' JOIN SYS_LOCALIDADES L ON D.ID_LOCAL = L.ID_LOCAL ');
      sql.Add(' WHERE ');
      sql.Add(' D.TERCERO = :TERCERO AND ');
      sql.Add(' D.DIRECCION = :DIRECCION ');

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
      sql.Add(' SELECT ZONA, IMPORTE, IMPORTE_RMB ');
      sql.Add(' FROM CON_CUENTAS_GES_TAR_PORTES ');
      sql.Add(' WHERE ');
      sql.Add(' EMPRESA = :EMPRESA AND ');
      sql.Add(' EJERCICIO = :EJERCICIO AND ');
      sql.Add(' CANAL = :CANAL AND ');
      sql.Add(' ACREEDOR = :ACREEDOR AND ');
      sql.Add(' ((ZONA = :ZONA) OR ');
      sql.Add('  (CODIGO_POSTAL_INI <= :CODIGO_POSTAL) AND (CODIGO_POSTAL_FIN >= :CODIGO_POSTAL)) ');
      sql.Add(' ORDER BY ZONA, CODIGO_POSTAL_INI ');

      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
      ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
      ParamByName('ACREEDOR').AsInteger := QCabeceraTRANSPORTISTA.AsInteger;
      ParamByName('ZONA').AsString := QClientes.FieldByName('ZONA').AsString;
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
        sql.Add(' SELECT E.TIPO_EFECTO_FACTURAE ');
        sql.Add(' FROM CON_CUENTAS_GES_FP F ');
        sql.Add(' JOIN SYS_TIPO_EFECTO E ON F.TIPO_EFECTO = E.TIPO ');
        sql.Add(' WHERE ');
        sql.Add(' F.EMPRESA = :EMPRESA AND ');
        sql.Add(' F.EJERCICIO = :EJERCICIO AND ');
        sql.Add(' F.CANAL = :CANAL AND ');
        sql.Add(' F.FORMA_PAGO = :FORMA_PAGO ');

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

procedure TDMOfertas.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraSERIE.AsString := Entorno.Serie;
  QCabeceraTIPO.AsString := 'OFC';
  QCabeceraFECHA.AsDateTime := Entorno.FechaTrab;
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  QCabeceraALMACEN.AsString := DMMain.DameAlmacenDocumento('OFC', Entorno.Serie);
  QCabeceraCAMPANYA.AsInteger := 0;
  QCabeceraTARIFA.AsString := Entorno.TarifaDefecto;
  QCabeceraPOR_FINANCIACION.AsFloat := 0;
  QCabeceraID_S.AsInteger := 0;
  QCabeceraCONTACTO.AsInteger := 0; { dji lrk kri }
  QCabeceraTIPO_LINEA_KRI.AsInteger := 0; { dji lrk kri }
  QCabeceraID_S.AsInteger := 0;
  QCabeceraCAMBIO_FIJO.AsInteger := 0;
  QCabeceraPORTES.AsInteger := 0;
  QCabeceraTIPO_PORTES.AsInteger := 0;
  QCabeceraPOR_PORTES.AsFloat := 0;
  // QCabeceraMARGEN.AsFloat := 0;
  QCabeceraI_PORTES.AsFloat := 0;
  QCabeceraRANGO.AsInteger := 0;
  QCabeceraINDICE.AsInteger := 0;
  QCabeceraZ_OBSERVACION.AsString := '';
  QCabeceraFECHA_ENTREGA_PREV.AsDateTime := QCabeceraFECHA.AsDateTime;
  QCabeceraAUTORIZADO.AsInteger := 0;
  QCabeceraDOCUMENTO_MUESTRAS.AsInteger := 0;
  QCabeceraZ_REF_CLIENTE.AsString := '';
  QCabeceraPROYECTO.AsInteger := StrToIntDef(LeeParametro('DOCVPRY001', Entorno.Serie), 0);
  QCabeceraPREPARADO.AsInteger := 0;
  QCabeceraACEPTADA.AsInteger := BoolToInt(LeeParametro('OFCACEP001', Entorno.Serie) = 'S');
  QCabeceraESTADO.AsInteger := 0;

  // Editando := False;
  // Tarifa_old := '';

  if (StrToIntDef(LeeParametro('OFCCLIE001', Entorno.Serie), 0) <> 0) then
    QCabeceraCLIENTE.AsInteger := StrToIntDef(LeeParametro('OFCCLIE001', Entorno.Serie), 0);

  QCabeceraVALOR_CAMB_FIJO_INV.AsFloat := 1;
  QCabeceraZ_CONTACTO.AsInteger := 1;
  QCabeceraRIG.AsInteger := 0;
  QCabeceraPLAZO_ENTREGA.AsInteger := 0;
  QCabeceraEMPLEADO_RESPONSABLE.AsInteger := 0;
  QCabeceraEMPLEADO_ATENCION.AsInteger := 0;
  RellenaNulos(QCabecera,[]);
end;

procedure TDMOfertas.QCabeceraVALOR_CAMB_FIJOChange(Sender: TField);
begin
  if (not ModificandoCambioFijo) then
  begin
    ModificandoCambioFijo := True;
    try
      if (QCabeceraVALOR_CAMB_FIJO.AsFloat <> 0) then
        QCabeceraVALOR_CAMB_FIJO_INV.AsFloat := 1 / QCabeceraVALOR_CAMB_FIJO.AsFloat
      else
        QCabeceraVALOR_CAMB_FIJO_INV.AsFloat := 1;
    finally
      ModificandoCambioFijo := False;
    end;
  end;
end;

procedure TDMOfertas.QCabeceraVALOR_CAMB_FIJO_INVChange(Sender: TField);
begin
  if (not ModificandoCambioFijo) then
  begin
    ModificandoCambioFijo := True;
    try
      if (QCabeceraVALOR_CAMB_FIJO_INV.AsFloat <> 0) then
        QCabeceraVALOR_CAMB_FIJO.AsFloat := 1 / QCabeceraVALOR_CAMB_FIJO_INV.AsFloat
      else
        QCabeceraVALOR_CAMB_FIJO.AsFloat := 1;
    finally
      ModificandoCambioFijo := False;
    end;
  end;
end;

procedure TDMOfertas.QDetalleAfterOpen(DataSet: TDataSet);
begin
 // QArticulos.open;
 // RellenaDatosLinea(OldLinea);
end;

procedure TDMOfertas.RellenaDatosLinea(Linea: TStrings);

  procedure AddField(Linea: TStrings; Campo: string);
  begin
     if (QDetalle.FieldByName(Campo) is TDateTimeField) then
        TStringList(Linea).Add(Campo + '=' + DateTimeToStr(QDetalle.FieldByName(Campo).AsDateTime))
     else
        TStringList(Linea).Add(Campo + '=' + QDetalle.FieldByName(Campo).AsString);
  end;

begin
  TStringList(Linea).Clear;

  // Si hay lineas copio los datos de la actual.
  if (QDetalleLINEA.AsInteger > 0) then
  begin
     AddField(Linea, 'ARTICULO');
     AddField(Linea, 'TITULO');
     AddField(Linea, 'UNIDADES');
     AddField(Linea, 'TIPO_IVA');
     AddField(Linea, 'NOTAS');
     AddField(Linea, 'TIPO_UNIDAD_LOGISTICA');
     AddField(Linea, 'PRECIO');
     AddField(Linea, 'DESCUENTO');
     AddField(Linea, 'DESCUENTO_2');
     AddField(Linea, 'DESCUENTO_3');
     AddField(Linea, 'ID_ESC');
  end;
end;

procedure TDMOfertas.QDetalleAfterPost(DataSet: TDataSet);
var
  i, UnidadesEnteras : integer;
begin
   if (QDetalleID_DESPIECE.AsInteger <> 0) then
  begin
     with DameQueryRW(nil,DMMain.DB) do
     begin
        try
           SQL.Text := 'UPDATE PRO_DESPIECE_CAB SET ID_DETALLE = :ID_DETALLES_S WHERE ID_DESPIECE_CAB =  :ID_DESPIECE_CAB AND ID_DETALLE = 0';
           ParamByName('ID_DESPIECE_CAB').AsInteger := QDetalleID_DESPIECE.AsInteger;
           ParamByName('ID_DETALLES_S').AsInteger := QDetalleID_DETALLES_S.AsInteger;
           ExecSQL;
              Transaction.Commit;
        finally
           Free;
        end;
     end;
  end;

  if QClientes.Active and (QClientes.FieldByName('IMPORTE_MINIMO_PORTE').AsFloat <> 0) then
     AjustaPorteMinimo;

  if (QDetalleREQUIERE_LOTE_SIMPLE.AsInteger = 1) and (QDetalleUNIDADES.AsFloat > 1) then
  begin
     if MuestraMensaje('Confirmar',_('¿Desea dividir las unidades en lineas diferentes?'),'','Aceptar',0)= 1 then
     begin
        UnidadesEnteras := Trunc(QDetalleUNIDADES.AsFloat);

        with DameQueryRW(nil,DMMain.DB) do
        begin
           try
              SQL.Text := 'UPDATE GES_DETALLES_S SET UNIDADES = 1 WHERE ID_DETALLES_S = :ID_DETALLES_S';
              ParamByName('ID_DETALLES_S').AsInteger := QDetalleID_DETALLES_S.AsInteger;
              ExecSQL;
              Transaction.Commit;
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

  RellenaDatosLinea(OldLinea);
end;


procedure TDMOfertas.QDetalleARTICULOChange(Sender: TField);
begin
  QDetalleTITULO.AsString := DMMain.DameTitulo('ART_ARTICULOS', 'TITULO_LARGO', 'ARTICULO', '1000', '',
    QDetalleARTICULO.AsString);
end;

procedure TDMOfertas.QDetalleBeforePost(DataSet: TDataSet);
var
  s : string;
  MaximoDescuento : double;
  HayStock : integer;
begin
  MaximoDescuento := StrToFloatDef(LeeParametro('DOCDESC001', Entorno.Serie), -1);
  if (MaximoDescuento >= 0) then
  begin
     if (QDetalleDESCUENTO.AsFloat > MaximoDescuento) then
        raise Exception.Create(Format(_('El descuento no puede ser mayor a %f'), [MaximoDescuento]));
  end;

  with DameQueryRO(nil,DMMain.DB) do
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
        Open;
        s := FieldByName('TIPO').AsString;
     finally
        Free;
     end;
  end;
  if (QDetalleTIPO_UNIDAD_LOGISTICA.AsString <> s) then
     MuestraMensaje('Información',_('La unidad logistica de la linea no coincide con la unidad logistica del articulo'),'','Aceptar',0);

  if (LeeParametro('OFCNOST001', Entorno.Serie) = 'S') then
  begin
     with DameQueryRO(nil,DMMain.DB) do
     begin
        try
           SQL.Text := 'SELECT HAY_STOCK FROM G_VENTAS_CONTROLA_STOCK_NEG(:EMPRESA, :CANAL, :ALMACEN, :ARTICULO, :UNIDADES)';
           ParamByName('EMPRESA').AsInteger := QDetalleEMPRESA.AsInteger;
           ParamByName('CANAL').AsInteger := QDetalleCANAL.AsInteger;
           ParamByName('ALMACEN').AsString := QDetalleALMACEN.AsString;
           ParamByName('ARTICULO').AsString := QDetalleARTICULO.AsString;
           ParamByName('UNIDADES').AsFloat := QDetalleUNIDADES.AsFloat;
           Open;
           HayStock := Fields[0].AsInteger;
        finally
           Free;
        end;
     end;

     if (HayStock < 0) then
        raise Exception.Create(_('No hay existencias suficientes.'));
  end;

  QDetalleENTRADA.AsInteger := Entorno.Entrada;

  // ID
  if (DataSet.State = dsInsert) then
     DMMain.Contador_Gen(DataSet, 'ID_GES_DETALLES_S', 'ID_DETALLES_S');

  {dji lrk kri - Que muestre las notas del articulo cuando se inserta.}
  if ((DataSet.State = dsInsert) and (DataSet.Name = 'QDetalle')) then
  begin
     if (DMMain.EstadoKri(168) = 1) then
     begin
        if (Trim(QDetalleARTICULO.AsString) > '') then
        begin
           with DameQueryRO(nil,DMMain.DB) do
           begin
              try
                 SQL.Text := 'SELECT NOTAS FROM ART_ARTICULOS WHERE EMPRESA=' + Entorno.Empresa.ToString + ' AND ARTICULO=''' + QDetalleARTICULO.AsString + '''';
                 Open;
                 s := FieldByName('NOTAS').AsString;
              finally
                 Free;
                 if (Trim(s) > '') then
                  MuestraMensaje('Notas', s, '','Aceptar',0);
              end;
           end;

        end;
     end;
  end;

  {Calculo el CRC de las notas para poder agrupar}
  QDetalleCRC_NOTAS.AsString :=  CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS));
  QDetalleCRC_NOTAS2.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS2));

  // Unidades Logisticas
  if (StrToIntDef(LeeParametro('SYSCONF005',Entorno.Serie), 0) = 1) then
  begin
     with DameQueryRO(nil,DMMain.DB) do
     begin
        try
           SQL.Text := 'SELECT UNIDADES, RELACIONAR_CON_UNIDADES FROM SYS_TIPO_UNIDAD_LOGISTICA WHERE TIPO=:TIPO';
           ParamByName('TIPO').AsString := QDetalleTIPO_UNIDAD_LOGISTICA.AsString;
           Open;
           if ((QDetalleUNIDADES.AsFloat <> QDetalleUNIDADES_LOGISTICAS.AsFloat * FieldByName('UNIDADES').AsFloat) and
              (FieldByName('RELACIONAR_CON_UNIDADES').AsInteger = 1)) then
              MuestraMensaje('Unidades',_('ATENCION! Las Unidades Logísticas no coinciden exactamente con las unidades del artículo'),'','Aceptar',0);
        finally
           Free;
        end;
     end;
  end;

  {TOLYCOR}
  if ((DataSet.State = dsInsert) and (LeeParametro('MODREST015') = 'S')) then
  begin
     if ((QArticulos.FieldByName('TIPO_ARTICULO_TYC').AsString = 'T') or (QArticulos.FieldByName('TIPO_ARTICULO_TYC').AsString = 'A')) then
        Z_MedidasToldo := True;
  end;
end;

procedure TDMOfertas.RellenaDatosOldLinea;
begin
  RellenaDatosLinea(OldLinea);
end;

procedure TDMOfertas.DuplicarLinea;
var
  old_KriConf462 : boolean;
  IdDetallesS, NuevaLinea : integer;
begin
  old_KriConf462 := KriConf462;
  try
     KriConf462 := True;
     IdDetallesS := QDetalleID_DETALLES_S.AsInteger;

     // Guardo los datos con lo que hay en la linea si KriConf462 estaba deshabilidatdo
     RellenaDatosOldLinea;

     with QDetalle do
     begin
        Insert;
        Post;
     end;
     NuevaLinea := QDetalleLINEA.AsInteger;

     with DameQueryRO(nil,DMMain.DB) do
     begin
        try
           SQL.Add(' INSERT INTO GES_DETALLES_S_DETALLES ( ');
           SQL.Add(' EMPRESA, EJERCICIO, CANAL, SERIE, TIPO, RIG, LINEA, ID_S, ID_DETALLES_S, REFERENCIA, SOPORTE, UNIDADES, ACABADO, ');
           SQL.Add(' EMBALAJE, FECHA_INSTALACION, LUGAR_INSTALACION, ENTRADA, ENTREGA_AAFF, ALTO_AREA_VISIBLE, ANCHO_AREA_VISIBLE, ');
           SQL.Add(' ALTO_MEDIDA_TOTAL, ANCHO_MEDIDA_TOTAL, FECHA_INSTALACION_PEND, ENTREGA_AAFF_PEND, HORA_INSTALACION_PEND) ');
           SQL.Add(' SELECT EMPRESA, EJERCICIO, CANAL, SERIE, TIPO, RIG, :NUEVA_LINEA, ID_S, 0, REFERENCIA, SOPORTE, UNIDADES, ACABADO, EMBALAJE, ');
           SQL.Add('        FECHA_INSTALACION, LUGAR_INSTALACION, :ENTRADA, ENTREGA_AAFF, ALTO_AREA_VISIBLE, ANCHO_AREA_VISIBLE, ');
           SQL.Add('        ALTO_MEDIDA_TOTAL, ANCHO_MEDIDA_TOTAL, FECHA_INSTALACION_PEND, ENTREGA_AAFF_PEND, HORA_INSTALACION_PEND ');
           SQL.Add(' FROM GES_DETALLES_S_DETALLES ');
           SQL.Add(' WHERE ');
           SQL.Add(' ID_DETALLES_S = :ID_DETALLES_S ');
           ParamByName('NUEVA_LINEA').AsInteger := NuevaLinea;
           ParamByName('ID_DETALLES_S').AsInteger := IdDetallesS;
           ExecSQL;
           Transaction.Commit;
        finally
           Free;
        end;
     end;

     QDetalle.Last;
  finally
     KriConf462 := old_KriConf462;
  end;
end;


procedure TDMOfertas.AjustaPorteMinimo;
var
  BaseImponible : double;
begin
  with DameQueryRO(nil,DMMain.DB) do
  begin
     try
        SQL.Add(' SELECT SUM(D.B_IMPONIBLE) FROM GES_DETALLES_S D ');
        SQL.Add(' JOIN ART_ARTICULOS A ON D.ID_A = A.ID_A ');
        SQL.Add(' WHERE ');
        SQL.Add(' D.ID_S = :ID_S AND ');
        SQL.Add(' A.TIPO_ARTICULO <> ''POR'' ');
        ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
        Open;
        BaseImponible := FieldByName('SUM').AsFloat;
     finally
        Free;
     end;
  end;

  if (BaseImponible > QClientes.FieldByName('IMPORTE_MINIMO_PORTE').AsFloat) then
  begin
     if (IdDocEliminaPorte <> QCabeceraID_S.AsInteger) then
     begin
        RespuestaEliminaPorte := MuestraMensaje('Confirmar',_('Se ha superado el importe minimo para portes gratis. Desea quitarlos?'),'No','Si',0)=1;
        IdDocEliminaPorte := QCabeceraID_S.AsInteger;
     end;

     if RespuestaEliminaPorte then
        with DameQueryRW(nil,DMMain.DB) do
        begin
           try
              SQL.Add(' UPDATE GES_DETALLES_S D ');
              SQL.Add(' SET ');
              SQL.Add(' UNIDADES = 0 ');
              SQL.Add(' WHERE ');
              SQL.Add(' D.ID_S = :ID_S AND ');
              SQL.Add(' (SELECT TIPO_ARTICULO ');
              SQL.Add('  FROM ART_ARTICULOS ');
              SQL.Add('  WHERE ');
              SQL.Add('  ID_A = D.ID_A) = ''POR'' ');
              ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
              ExecSQL;
              Transaction.Commit;
           finally
              Free;
           end;
        end;
  end;
end;

procedure TDMOfertas.QDetalleNewRecord(DataSet: TDataSet);
var
  i: Integer;
  Linea, Campo, Valor: string;

begin
  if ((QCabecera.State = dsInsert) or (QCabecera.State = dsEdit)) then
  begin
    QCabecera.Post;
    QDetalle.Edit;
  end;

  QDetalleEMPRESA.AsInteger := QCabeceraEMPRESA.AsInteger;
  QDetalleEJERCICIO.AsInteger := QCabeceraEJERCICIO.AsInteger;
  QDetalleCANAL.AsInteger := QCabeceraCANAL.AsInteger;
  QDetalleALMACEN.AsString := QCabeceraALMACEN.AsString;
  QDetalleTIPO.AsString := QCabeceraTIPO.AsString;
  QDetalleSERIE.AsString := QCabeceraSERIE.AsString;
  QDetalleRIG.AsInteger := QCabeceraRIG.AsInteger;
  // QDetalleCOMISION.AsFloat := ComisionAgente;
  QDetalleTITULO.AsString := '';
  QDetalleUNIDADES.AsInteger := 1;
  QDetalleENTRADA.AsInteger := Entorno.Entrada;
  QDetalleUNIDADES_EXT.AsInteger := 0;
  QDetalleUNIDADES_SEC.AsInteger := 0;
  QDetalleID_S.AsInteger := QCabeceraID_S.AsInteger;
  QDetalleID_DETALLES_S.AsInteger := 0;
  QDetalleTIPO_LINEA.AsString := 'NOR';
  QDetalleBULTOS.AsInteger := 0;
  QDetalleCOSTE_ADICIONAL.AsFloat := 0;

  QDetallePIEZAS_X_BULTO.AsInteger := DMMain.EstadoKri(439);

  QDetallePROYECTO.AsInteger := QCabeceraPROYECTO.AsInteger;
  QDetalleTIPO_LINEA_KRI.AsInteger := QCabeceraTIPO_LINEA_KRI.AsInteger; { dji lrk kri }
  QDetalleINVERSION_SUJETO_PASIVO.AsInteger := QCabeceraINVERSION_SUJETO_PASIVO.AsInteger;

  Unidades_Old := 0;

  QDetalleLINEA.AsInteger := DMMain.DameLineaSiguiente(QCabeceraTIPO.AsString, QCabeceraID_S.AsInteger);
  QDetallePRO_NUM_PLANO.AsString := '';
  QDetalleTIPO_UNIDAD_LOGISTICA.AsString := 'GRNL';

  QDetalleDIRECCION_ENTREGA.AsInteger := QCabeceraDIRECCION.AsInteger;
  QDetalleFECHA_ENTREGA_PREV.AsDateTime := QCabeceraFECHA_ENTREGA_PREV.AsDateTime;
  QDetalleID_IMAGEN.AsInteger := 0;
  QDetalleMANIPULACION.AsInteger := 0;

  // Relleno los datos con lo que hay en la linea anterior
  if (Kriconf462) then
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
        if ((FieldByName(Campo) is TStringField) or (FieldByName(Campo) is TBlobField)) then
          FieldByName(Campo).AsString := Valor;
        if (FieldByName(Campo) is TDateTimeField) then
          FieldByName(Campo).AsDateTime := StrToDateTime(Valor);
      end;
    end;
  end;
end;


procedure TDMOfertas.AbrirCerrar(Estado: integer);
begin
  with DameQueryRW(nil,DMMain.DB) do
  begin
     try
        SQL.Text := 'UPDATE VER_CABECERAS_OFERTA_C SET ESTADO=:ESTADO WHERE ID_S=:ID_S AND ESTADO<>:ESTADO';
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

function TDMOfertas.EstadoDocumento: integer;
begin
  Result := -1;
  if QCabecera.Active then
     Result := QCabecera.FieldByName('ESTADO').AsInteger;
end;

function TDMOfertas.GeneraReparacion(Serie: string; Fecha: TDateTime): integer;
begin
  // Genera Documento de Reparacion desde oferta

  with DameQueryRW(nil,DMMain.DB) do
  begin
     try
        SQL.Text := 'EXECUTE PROCEDURE G_TRASPASO_DOC_A_REPARACION(:ID_S, :SERIE_DST, :FECHA_DST)';
        ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
        ParamByName('SERIE_DST').AsString := Serie;
        ParamByName('FECHA_DST').AsDateTime := Fecha;
        ExecSQL;
        Transaction.Commit;
        Open;
        Result := FieldByName('IDCABREPARAR').AsInteger;
     finally
        Free;
     end;
  end;
end;

end.
