unit UDMFacturas;
{*******************************************************************************
 Unidad   : UDMFacturas
 Propósito: Módulo de datos para la gestión integral de facturas de venta.
            Centraliza consultas, procedimientos almacenados, validaciones
            comerciales/fiscales y lógica de cálculo (descuentos, IRPF, portes,
            riesgos, anticipos). Incluye soporte multi-país:
            - España: VeriFactu, TBAI, RECC
            - Chile: SII, DGII, Tipo Doc. Tributario
            - Bolivia: SFV (Código de Control, Dosificación)
 Menú/Contexto: Se consume desde los formularios de:
                • Ventas > Facturas

 Notas      :   • Impresión y Envío Electrónico
                • Importación masiva (Excel)
*******************************************************************************}
interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.Client,
  FireDAC.Comp.DataSet, frxClass, frxDBSet, System.Generics.Collections,
  frCoreClasses
{$IFDEF FASTREPORTDESIGNER}
    , frCoreClasses
{$ENDIF};

type
  TDMFacturas = class(TDataModule)
    TUpdate: TFDTransaction;
    TLocal: TFDTransaction;
    DSCabecera: TDataSource;
    QCabecera: TFDQuery;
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
    QCabeceraFUERZA_VENCIMIENTOS: TSmallintField;
    QCabeceraRIC: TIntegerField;
    QCabeceraTIPO_IRPF: TSmallintField;
    QCabeceraA_IRPF: TSmallintField;
    QCabeceraTOTAL_A_COBRAR: TFloatField;
    QCabeceraDEVOLUCION: TSmallintField;
    QCabeceraSIN_DETALLE: TSmallintField;
    QCabeceraASIENTO: TIntegerField;
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraREGISTRO: TIntegerField;
    QCabeceraPORTES: TSmallintField;
    QCabeceraI_FINANCIACION_CANAL: TFloatField;
    QCabeceraTARIFA: TStringField;
    QCabeceraCENTRO_COSTE: TSmallintField;
    QCabeceraID_S: TIntegerField;
    QCabeceraPROCESO_AUTO: TIntegerField;
    QCabeceraFECHA_ENTREGA: TSQLTimeStampField;
    QCabeceraIDIOMA: TStringField;
    QCabeceraRECT: TSmallintField;
    QCabeceraID_RECT: TIntegerField;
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
    QCabeceraREGISTRO_CARTERA: TIntegerField;
    QCabeceraTIT_CONTACTO: TStringField;
    QCabeceraMODO_IVA: TSmallintField;
    QCabeceraZ_PREFIJO_NCF: TStringField;
    QCabeceraZ_CONTADOR_NCF: TStringField;
    QCabeceraZ_TIPO_NCF: TSmallintField;
    QCabeceraCADENA_ORIGINAL: TBlobField;
    QCabeceraSELLO_DIGITAL: TBlobField;
    QCabeceraCERTIFICADO: TBlobField;
    QCabeceraFICHERO: TBlobField;
    QCabeceraMODIFICA_DOC: TIntegerField;
    QCabeceraNIF: TStringField;
    QCabeceraRECC: TSmallintField;
    QCabeceraIMPORTE_ANTICIPO: TFloatField;
    QCabeceraSALDO_ANTICIPO_A_CIERRE_FAC: TFloatField;
    QCabeceraUSUARIO: TSmallintField;
    QCabeceraEMPLEADO_RESPONSABLE: TIntegerField;
    QCabeceraEMPLEADO_ATENCION: TIntegerField;
    QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField;
    QCabeceraTOTAL_ANTICIPADO: TFloatField;
    QCabeceraUNIDADES: TFloatField;
    QCabeceraPOR_PROPINA: TCurrencyField;
    QCabeceraSFV_AUTORIZACION: TStringField;
    QCabeceraSFV_NUM_DOSIFICACION: TIntegerField;
    QCabeceraSFV_CODIGO_CONTROL: TStringField;
    QCabeceraSFV_CODIGO_RESPUESTA_RAPIDA: TStringField;
    QCabeceraPOR_RETENCION_GARANTIA: TCurrencyField;
    QCabeceraI_RETENCION_GARANTIA: TFloatField;
    QCabeceraFECHA_RETENCION_GARANTIA: TSQLTimeStampField;
    QCabeceraID_DEV: TIntegerField;
    QCabeceraID_TIPO_GIRO_CLIENTE: TIntegerField;
    QCabeceraCODIGO_GIRO_CLIENTE: TIntegerField;
    QCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField;
    QCabeceraCODIGO_GIRO_EMPRESA: TIntegerField;
    QCabeceraTIPO_VENTA: TIntegerField;
    QCabeceraCODIGO_RESPUESTA_SII: TMemoField;
    QCabeceraFOLIO: TIntegerField;
    QCabeceraTIPO_DOC_TRIBUTARIO: TStringField;
    QCabeceraID_TIPO_DESPACHO: TIntegerField;
    QCabeceraSII_FMA_PAGO: TSmallintField;
    QCabeceraSIN_RECIBOS: TSmallintField;
    QCabeceraFECHA_CON: TSQLTimeStampField;
    QCabeceraFECHA_ENTREGA_REPARTO: TSQLTimeStampField;
    QCabeceraZ_OBSERVACION: TStringField;
    QCabeceraENTRADA_FACTURACION: TIntegerField;
    QCabeceraZ_REF_CLIENTE: TStringField;
    QCabeceraEMPAQUETADO_EMPRESA: TSmallintField;
    QCabeceraDIR_RECOGIDA_MANUAL: TMemoField;
    QCabeceraDIR_ENTREGA_MANUAL: TMemoField;
    QCabeceraEQUIPO_RECOGIDA: TStringField;
    QCabeceraEQUIPO_ENTREGA: TStringField;
    QCabeceraMATRICULA_RECOGIDA: TStringField;
    QCabeceraMATRICULA_ENTREGA: TStringField;
    QCabeceraFECHA_RECOGIDA_MANUAL: TSQLTimeStampField;
    QCabeceraFECHA_ENTREGA_MANUAL: TSQLTimeStampField;
    QCabeceraSII_ID_DOC_REF: TIntegerField;
    QCabeceraUSUARIO_CREACION: TSmallintField;
    QCabeceraVALOR_UNIDAD_FOMENTO: TFloatField;
    QCabeceraPERIODO_FACTURACION_INI: TSQLTimeStampField;
    QCabeceraPERIODO_FACTURACION_FIN: TSQLTimeStampField;
    QCabeceraINDSERVICIO: TIntegerField;
    QCabeceraRECIBO_PAGADO: TIntegerField;
    QCabeceraLEGAL_LITERALS: TMemoField;
    QCabeceraCOD_MOTIVO_ABONO: TIntegerField;
    QCabeceraEMITIDA_POR_TERCEROS: TSmallintField;
    QCabeceraID_FICHA_TECNICA: TIntegerField;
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
    QClientesMostrar: TFDQuery;
    QClientesMostrarEMPRESA: TSmallintField;
    QClientesMostrarEJERCICIO: TSmallintField;
    QClientesMostrarCANAL: TSmallintField;
    QClientesMostrarCLIENTE: TIntegerField;
    QClientesMostrarTERCERO: TIntegerField;
    QClientesMostrarTARIFA: TStringField;
    QClientesMostrarFORMA_PAGO: TStringField;
    QClientesMostrarRIESGO_EMP: TFloatField;
    QClientesMostrarRIESGO_CYC: TFloatField;
    QClientesMostrarRIESGO_FACTOR: TFloatField;
    QClientesMostrarRIESGO_AUT: TFloatField;
    QClientesMostrarRIESGO_ACT: TFloatField;
    QClientesMostrarMODO_IVA: TSmallintField;
    QClientesMostrarDIA_PAGO_1: TSmallintField;
    QClientesMostrarDIA_PAGO_2: TSmallintField;
    QClientesMostrarDIA_PAGO_3: TSmallintField;
    QClientesMostrarDESCUENTO_PP: TCurrencyField;
    QClientesMostrarDESCUENTO_CIAL: TCurrencyField;
    QClientesMostrarAGENTE: TIntegerField;
    QClientesMostrarNOTAS: TMemoField;
    QClientesMostrarCUENTA: TStringField;
    QClientesMostrarTITULO: TStringField;
    QClientesMostrarPERFIL: TStringField;
    QClientesMostrarTIPO_IRPF: TSmallintField;
    QClientesMostrarPAIS: TStringField;
    QClientesMostrarTIPO: TSmallintField;
    QClientesMostrarPORTES: TSmallintField;
    QClientesMostrarNOMBRE_COMERCIAL: TStringField;
    QClientesMostrarUSAR_ANTICIPOS: TSmallintField;
    QClientesMostrarSU_PROVEEDOR: TStringField;
    QClientesMostrarEVAL_FEB: TSmallintField;
    QClientesMostrarEVAL_FEB_SI: TSmallintField;
    QClientesMostrarMONEDA: TStringField;
    QClientesMostrarFINANCIACION: TSmallintField;
    QClientesMostrarFACTURAR_AGENTE: TSmallintField;
    QClientesMostrarFACTURAR_TRANSPORTISTA: TSmallintField;
    QClientesMostrarFACTURAR_REFERENCIA: TSmallintField;
    QClientesMostrarFACTURAR_DIRECCION: TSmallintField;
    QClientesMostrarFACTURAR_SERIE: TSmallintField;
    QClientesMostrarSERIE_A_FACTURAR: TStringField;
    QClientesMostrarALBARANAR_SERIE: TSmallintField;
    QClientesMostrarSERIE_A_ALBARANAR: TStringField;
    QClientesMostrarFACTURAR_ALMACEN: TSmallintField;
    QClientesMostrarTRANSPORTISTA: TIntegerField;
    QClientesMostrarFACTURA_DIRECCION_ADMTVA: TSmallintField;
    QClientesMostrarALBARAN_DIRECCION_ENVIO: TSmallintField;
    QClientesMostrarPOR_FINANCIACION: TCurrencyField;
    QClientesMostrarNO_ALB_FAC: TSmallintField;
    QClientesMostrarNO_VENTA_RIESGO: TSmallintField;
    QClientesMostrarSU_REFERENCIA: TStringField;
    QClientesMostrarRIESGO_FAC: TFloatField;
    QClientesMostrarRIESGO_ALB: TFloatField;
    QClientesMostrarRIESGO_CAR: TFloatField;
    QClientesMostrarRIESGO_REM: TFloatField;
    QClientesMostrarMOROSO: TSmallintField;
    QClientesMostrarCREDITO_Y_CAUCION: TSmallintField;
    QClientesMostrarNRO_EMPLEADOS: TIntegerField;
    QClientesMostrarFACTURACION_TOTAL: TFloatField;
    QClientesMostrarCONSUMO_MATERIAL: TFloatField;
    QClientesMostrarPROVEEDORES_HABITUALES: TStringField;
    QClientesMostrarRUTA: TIntegerField;
    QClientesMostrarRUTA_ORDEN: TIntegerField;
    QClientesMostrarCLIENTE_POTENCIAL: TSmallintField;
    QClientesMostrarTIPO_CLIENTE: TStringField;
    QClientesMostrarNO_CALC_DESC_KRI: TSmallintField;
    QClientesMostrarNO_AGRUPAR_PED_KRI: TSmallintField;
    QClientesMostrarPOTENCIAL_DE_COMPRA: TFloatField;
    QClientesMostrarNOTAS_FACTURACION_KRI: TMemoField;
    QClientesMostrarINTRA: TSmallintField;
    QClientesMostrarINTRA_TRANS: TSmallintField;
    QClientesMostrarFACTURAR_TARIFA: TSmallintField;
    QClientesMostrarPAIS_C2: TStringField;
    QClientesMostrarTIT_LOCALIDAD: TStringField;
    QClientesMostrarCODIGO_POSTAL: TStringField;
    QClientesMostrarCUENTA_DTOPP: TStringField;
    QClientesMostrarCUENTA_DTOCIAL: TStringField;
    QClientesMostrarCUENTA_IRPF: TStringField;
    QClientesMostrarDIAS_ENTREGA: TIntegerField;
    QClientesMostrarIDIOMA: TStringField;
    QClientesMostrarAPLICAR_PTO_VERDE: TSmallintField;
    QClientesMostrarCOD_CREDITO_Y_CAUCION: TIntegerField;
    QClientesMostrarFACTURAS_POR_EMAIL_KRI: TSmallintField;
    QClientesMostrarTIPO_PORTES: TSmallintField;
    QClientesMostrarPOR_PORTES: TFloatField;
    QClientesMostrarI_PORTES: TFloatField;
    QClientesMostrarRANGO: TIntegerField;
    QClientesMostrarINDICE: TIntegerField;
    QClientesMostrarFRECUENCIA: TIntegerField;
    QClientesMostrarZONA: TStringField;
    QClientesMostrarTITULO_ZONA: TStringField;
    QClientesMostrarPROTOCOLO: TStringField;
    QClientesMostrarBLOQUEO: TSmallintField;
    QClientesMostrarMOTIVO_BLOQUEO: TStringField;
    QClientesMostrarCODIGO_INCOTERM: TStringField;
    QClientesMostrarDIR_DEFECTO_VENTAS: TSmallintField;
    QClientesMostrarDIRECCION_DEFECTO: TSmallintField;
    QClientesMostrarDIR_COMPLETA_N: TStringField;
    QClientesMostrarFECHA_ENTREGA_X_STOCK: TSmallintField;
    QClientesMostrarSIN_DESCUENTOS: TSmallintField;
    QClientesMostrarUTILIZA_F_PAGO_ALTERNATIVA: TSmallintField;
    QClientesMostrarBAJA: TSmallintField;
    QClientesMostrarFECHA_BAJA: TSQLTimeStampField;
    QClientesMostrarMOTIVO_BAJA: TStringField;
    QClientesMostrarTELEFONO: TStringField;
    QClientesMostrarTELEFONO02: TStringField;
    QClientesMostrarTELEFAX: TStringField;
    QClientesMostrarTIPO_NCF: TSmallintField;
    QClientesMostrarCUENTA_COMPRA: TStringField;
    QClientesMostrarCUENTA_VENTA: TStringField;
    QClientesMostrarDTO_CIAL_LINEA: TCurrencyField;
    QClientesMostrarDTO_CIAL_LINEA_2: TCurrencyField;
    QClientesMostrarDTO_CIAL_LINEA_3: TCurrencyField;
    QClientesMostrarFEC_PROP_CREDITO_Y_CAUCION: TSQLTimeStampField;
    QClientesMostrarRECC: TSmallintField;
    QClientesMostrarEXPORTAR: TSmallintField;
    QClientesMostrarBANCO_PAGOS: TIntegerField;
    QClientesMostrarPEDIDO_VALORADO: TSmallintField;
    QClientesMostrarALBARAN_VALORADO: TSmallintField;
    QClientesMostrarPERIODO_FACTURACION: TStringField;
    QClientesMostrarCLIENTE_PADRE: TIntegerField;
    QClientesMostrarGRUPO_CUENTAS: TIntegerField;
    QClientesMostrarTIPO_DOC_IDENT: TStringField;
    QClientesMostrarNIF: TStringField;
    QClientesMostrarSEPARAR_DTO_CIAL: TSmallintField;
    QClientesMostrarID_CLIENTE: TIntegerField;
    QClientesMostrarDIA_SEMANA_PAGO: TStringField;
    QClientesMostrarCATEGORIA: TStringField;
    QClientesMostrarCANAL_DST_PEC: TSmallintField;
    QClientesMostrarSERIE_DST_PEC: TStringField;
    QClientesMostrarTIPO_DST_PEC: TStringField;
    QClientesMostrarIMPORTE_MINIMO_PORTE: TFloatField;
    QClientesMostrarFECHA_ALTA: TSQLTimeStampField;
    QClientesMostrarNO_AGRUPAR_ALBARANES: TSmallintField;
    QClientesMostrarEMAIL: TStringField;
    QClientesMostrarALFA_1: TStringField;
    QClientesMostrarALFA_2: TStringField;
    QClientesMostrarALFA_3: TStringField;
    QClientesMostrarALFA_4: TStringField;
    QClientesMostrarALFA_5: TStringField;
    QClientesMostrarALFA_6: TStringField;
    QClientesMostrarALFA_7: TStringField;
    QClientesMostrarALFA_8: TStringField;
    QClientesMostrarTITULO_REGION: TStringField;
    QClientesMostrarTITULO_PROVINCIA: TStringField;
    QClientesMostrarTITULO_POBLACION: TStringField;
    QClientesMostrarTITULO_CODIGO_POSTAL: TStringField;
    xInfoActualizada: TFDQuery;
    xInfoActualizadaBULTOS: TSmallintField;
    xInfoActualizadaS_BASES: TFloatField;
    xInfoActualizadaS_CUOTA_IVA: TFloatField;
    xInfoActualizadaS_CUOTA_RE: TFloatField;
    xInfoActualizadaLIQUIDO: TFloatField;
    xInfoActualizadaB_COMISION: TFloatField;
    xInfoActualizadaI_COMISION: TFloatField;
    xInfoActualizadaI_FINANCIACION: TFloatField;
    xInfoActualizadaB_DTO_LINEAS: TFloatField;
    xInfoActualizadaI_DTO_LINEAS: TFloatField;
    xInfoActualizadaESTADO: TSmallintField;
    xInfoActualizadaI_PORTES: TFloatField;
    xInfoActualizadaMODIFICA_DOC: TIntegerField;
    xInfoActualizadaI_BASE_RETENCION: TFloatField;
    xInfoActualizadaI_RETENCION: TFloatField;
    xInfoActualizadaTOTAL_A_COBRAR: TFloatField;
    xInfoActualizadaID_S: TIntegerField;
    xInfoActualizadaC_TOTAL: TFloatField;
    xInfoActualizadaMARGEN: TFloatField;
    xInfoActualizadaMARGEN_SIN_PORTES: TFloatField;
    xInfoActualizadaSUM_UNIDADES: TFloatField;
    xInfoActualizadaSUM_PESO: TFloatField;
    xInfoActualizadaCOUNT_LINEA: TIntegerField;
    xInfoActualizadaRIESGO_AUT: TFloatField;
    xInfoActualizadaRIESGO_EMP: TFloatField;
    xInfoActualizadaRIESGO_ACT: TFloatField;
    xInfoActualizadaNO_VENTA_RIESGO: TSmallintField;
    xInfoActualizadaRIESGO_PED: TFloatField;
    QMNIF: TFDQuery;
    QMNIFEMPRESA: TSmallintField;
    QMNIFEJERCICIO: TSmallintField;
    QMNIFCANAL: TSmallintField;
    QMNIFSERIE: TStringField;
    QMNIFTIPO: TStringField;
    QMNIFRIG: TIntegerField;
    QMNIFNOMBRE: TStringField;
    QMNIFNIF: TStringField;
    QMNIFDIRECCION: TStringField;
    QMNIFC_POSTAL: TStringField;
    QMNIFPROVINCIA: TStringField;
    QMNIFID_S: TIntegerField;
    QMNIFPAIS: TStringField;
    QMNIFLOCALIDAD: TStringField;
    QMNIFTELEFONO01: TStringField;
    QMNIFTELEFONO02: TStringField;
    QMNIFTELEFAX: TStringField;
    QMNIFEMAIL: TStringField;
    QMNIFNOTAS: TMemoField;
    QMNIFCOLONIA: TStringField;
    QMNIFTERCERO: TIntegerField;
    QMNIFCARNET_APLICADOR: TStringField;
    QMNIFNOMBRE_CONTACTO: TStringField;
    QTarifa: TFDQuery;
    QFormaPago: TFDQuery;
    QFormaPagoFORMA: TStringField;
    QFormaPagoTITULO: TStringField;
    QTransportista: TFDQuery;
    QTransportistaEMPRESA: TSmallintField;
    QTransportistaTERCERO: TIntegerField;
    QTransportistaTRANSPORTISTA: TIntegerField;
    QTransportistaTITULO: TStringField;
    QTransportistaTRANSPORTE_RAPIDO_KRI: TSmallintField;
    QTransportistaTRANSPORTISTA_CREA_RUTA: TSmallintField;
    QDetalle: TFDQuery;
    QDetalleEMPRESA: TSmallintField;
    QDetalleEJERCICIO: TSmallintField;
    QDetalleCANAL: TSmallintField;
    QDetalleSERIE: TStringField;
    QDetalleTIPO: TStringField;
    QDetalleRIG: TIntegerField;
    QDetalleLINEA: TIntegerField;
    QDetalleCLIENTE: TIntegerField;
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
    QDetalleCENTRO_COSTE: TSmallintField;
    QDetalleID_DETALLES_S: TIntegerField;
    QDetalleID_S: TIntegerField;
    QDetalleID_A: TIntegerField;
    QDetalleID_C_A: TIntegerField;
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
    QDetalleFECHA_ANTICIPO: TSQLTimeStampField;
    QDetalleCTA_PAGO_ANTICIPO: TStringField;
    QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField;
    QDetallePROYECTO: TIntegerField;
    QDetalleLINEA_RELACION: TSmallintField;
    QDetalleCERTIFICADO: TSmallintField;
    QDetalleCERT_NEGATIVO: TSmallintField;
    QDetalleCRC_NOTAS: TStringField;
    QDetalleCRC_NOTAS2: TStringField;
    QDetallePRO_NUM_PLANO: TStringField;
    QDetalleTIPO_UNIDAD_LOGISTICA: TStringField;
    QDetalleTITULO_UNIDAD_LOGISTICA: TStringField;
    QDetalleU_POR_U_LOGISTICA: TFloatField;
    QDetalleRELACIONAR_U_LOGISTICA: TSmallintField;
    QDetalleUNIDADES_LOGISTICAS: TFloatField;
    QDetalleCUENTA: TStringField;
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
    QDetalleUNIDAD_FOMENTO: TFloatField;
    QDetalleECOTASA: TFloatField;
    QDetalleREQUIERE_LOTE_SIMPLE: TSmallintField;
    QMonedas: TFDQuery;
    QMonedasMONEDA: TStringField;
    QMonedasTITULO: TStringField;
    QCabeceraTituloMoneda: TStringField;
    QCabeceraTituloContacto: TStringField;
    QCabeceraVENCIMIENTO: TSQLTimeStampField;
    QCabeceraTituloAgente: TStringField;
    QCabeceraTituloTransportista: TStringField;
    QCabeceraTituloFormaPago: TStringField;
    QCabeceraTituloTarifa: TStringField;
    QVerifactu: TFDQuery;
    QVerifactuID_SECUENCIA: TIntegerField;
    QVerifactuID_I: TIntegerField;
    QVerifactuID_S: TIntegerField;
    QVerifactuIDVERSION: TStringField;
    QVerifactuIDFACTURA_IDEMISORFACTURA: TStringField;
    QVerifactuIDFACTURA_NUMSERIEFACTURA: TStringField;
    QVerifactuIDFACTURA_FECHAEXPEDICIONFAC: TSQLTimeStampField;
    QVerifactuREFEXTERNA: TStringField;
    QVerifactuNOMBRERAZONEMISOR: TStringField;
    QVerifactuSUBSANACION: TStringField;
    QVerifactuRECHAZOPREVIO: TStringField;
    QVerifactuTIPOFACTURA: TStringField;
    QVerifactuTIPORECTIFICATIVA: TStringField;
    QVerifactuFR_IDFR_IDEMISORFACTURA: TStringField;
    QVerifactuFR_IDFR_NUMSERIEFACTURA: TStringField;
    QVerifactuFR_IDFR_FECHAEXPEDICIONFAC: TSQLTimeStampField;
    QVerifactuFS_IDFS_IDEMISORFACTURA: TStringField;
    QVerifactuFS_IDFS_NUMSERIEFACTURA: TStringField;
    QVerifactuFS_IDFS_FECHAEXPEDICIONFAC: TSQLTimeStampField;
    QVerifactuIMPORTERECT_BASERECTIFICADA: TFloatField;
    QVerifactuIMPORTERECT_CUOTARECTIFICADA: TFloatField;
    QVerifactuIMPORTERECT_CUOTARECARGORECT: TFloatField;
    QVerifactuFECHAOPERACION: TSQLTimeStampField;
    QVerifactuDESCRIPCIONOPERACION: TStringField;
    QVerifactuFACTURASIMPLIFICADAART7273: TStringField;
    QVerifactuFACTURASINIDENTIFDEST: TStringField;
    QVerifactuMACRODATO: TStringField;
    QVerifactuEMITIDAPORTERCEROODEST: TStringField;
    QVerifactuTERCERO_NOMBRERAZON: TStringField;
    QVerifactuTERCERO_NIF: TStringField;
    QVerifactuTERCERO_IDOTRO_CODIGOPAIS: TStringField;
    QVerifactuTERCERO_IDOTRO_IDTYPE: TStringField;
    QVerifactuTERCERO_IDOTRO_ID: TStringField;
    QVerifactuDEST_IDD_NOMBRERAZON: TStringField;
    QVerifactuDEST_IDD_NIF: TStringField;
    QVerifactuDEST_IDD_IDOTRO_CODIGOPAIS: TStringField;
    QVerifactuDEST_IDD_IDOTRO_IDTYPE: TStringField;
    QVerifactuDEST_IDD_IDOTRO_ID: TStringField;
    QVerifactuCUPON: TStringField;
    QVerifactuCUOTATOTAL: TFloatField;
    QVerifactuIMPORTETOTAL: TFloatField;
    QVerifactuNUMREGISTROACUERDOFACTURACION: TStringField;
    QVerifactuIDACUERDOSISTEMAINFORMATICO: TStringField;
    QVerifactuINFO_QR: TStringField;
    QVerifactuENC_RA_IDEMISORFACTURA: TStringField;
    QVerifactuENC_RA_NUMSERIEFACTURA: TStringField;
    QVerifactuENC_RA_FECHAEXPEDICIONFACTURA: TSQLTimeStampField;
    QVerifactuENC_RA_HUELLA: TStringField;
    QVerifactuHUELLA: TStringField;
    QDetalleTIPO_IVA_ART: TIntegerField;
    FDUCabecera: TFDUpdateSQL;
    FDUDetalle: TFDUpdateSQL;
    QCabeceraRIC_FAC: TStringField;
    xDatosBancarios: TFDQuery;
    xDireccion_Cliente: TFDQuery;
    xDireccionFiscal: TFDQuery;
    xEntidad: TFDQuery;
    xLstFirmas: TFDQuery;
    xTransportistas: TFDQuery;
    DSQFacturaCabecera: TDataSource;
    DSxDatosBancarios: TDataSource;
    xDireccionLiteral: TFDQuery;
    xDireccionLiteralDIRECCION_LITERAL: TMemoField;
    xDireccionLiteralTELEFONO_CORREO: TStringField;
    QFPProcedencia: TFDQuery;
    QFPProcedenciaPROCEDENCIA: TStringField;
    DSQFacturaDetalle: TDataSource;
    QFacturaDetalle: TFDQuery;
    QFacturaDetalleEMPRESA: TSmallintField;
    QFacturaDetalleEJERCICIO: TSmallintField;
    QFacturaDetalleCANAL: TSmallintField;
    QFacturaDetalleSERIE: TStringField;
    QFacturaDetalleTIPO: TStringField;
    QFacturaDetalleRIG: TIntegerField;
    QFacturaDetalleLINEA: TIntegerField;
    QFacturaDetalleCLIENTE: TIntegerField;
    QFacturaDetalleALMACEN: TStringField;
    QFacturaDetalleARTICULO: TStringField;
    QFacturaDetalleTITULO: TStringField;
    QFacturaDetalleUNIDADES: TFloatField;
    QFacturaDetallePRECIO: TFloatField;
    QFacturaDetallePIEZAS_X_BULTO: TSmallintField;
    QFacturaDetalleBULTOS: TSmallintField;
    QFacturaDetalleDESCUENTO: TCurrencyField;
    QFacturaDetalleDESCUENTO_2: TCurrencyField;
    QFacturaDetalleDESCUENTO_3: TCurrencyField;
    QFacturaDetalleCOMISION: TCurrencyField;
    QFacturaDetalleP_COSTE: TFloatField;
    QFacturaDetalleM_MOV_STOCK: TIntegerField;
    QFacturaDetalleTIPO_IVA: TSmallintField;
    QFacturaDetalleP_IVA: TCurrencyField;
    QFacturaDetalleP_RECARGO: TCurrencyField;
    QFacturaDetalleBRUTO: TFloatField;
    QFacturaDetalleB_COMISION: TFloatField;
    QFacturaDetalleI_DESCUENTO: TFloatField;
    QFacturaDetalleB_IMPONIBLE: TFloatField;
    QFacturaDetalleB_DTO_LINEA: TFloatField;
    QFacturaDetalleI_COMISION: TFloatField;
    QFacturaDetalleC_IVA: TFloatField;
    QFacturaDetalleC_RECARGO: TFloatField;
    QFacturaDetalleT_COSTE: TFloatField;
    QFacturaDetalleM_BRUTO: TFloatField;
    QFacturaDetalleLIQUIDO: TFloatField;
    QFacturaDetalleENTRADA: TIntegerField;
    QFacturaDetalleNOTAS: TMemoField;
    QFacturaDetalleNOTAS2: TMemoField;
    QFacturaDetalleUNIDADES_EXT: TFloatField;
    QFacturaDetalleTOTAL_UNIDADES_EXT: TFloatField;
    QFacturaDetalleNSERIE: TStringField;
    QFacturaDetalleUNIDADES_SEC: TFloatField;
    QFacturaDetalleCENTRO_COSTE: TSmallintField;
    QFacturaDetalleID_DETALLES_S: TIntegerField;
    QFacturaDetalleID_S: TIntegerField;
    QFacturaDetalleID_A: TIntegerField;
    QFacturaDetalleID_C_A: TIntegerField;
    QFacturaDetalleCOMISION_LINEAL: TFloatField;
    QFacturaDetalleI_COMISION_LINEAL: TFloatField;
    QFacturaDetalleFECHA_PRE_DET: TSQLTimeStampField;
    QFacturaDetalleFECHA_REC_DET: TSQLTimeStampField;
    QFacturaDetalleTITULO_IDIOMA: TStringField;
    QFacturaDetalleTIPO_LINEA_KRI: TIntegerField;
    QFacturaDetalleORDEN: TIntegerField;
    QFacturaDetalleTIPO_LINEA: TStringField;
    QFacturaDetallePROC_PROMOCION: TSmallintField;
    QFacturaDetalleORIGEN: TIntegerField;
    QFacturaDetalleID_P: TIntegerField;
    QFacturaDetalleFECHA_ANTICIPO: TSQLTimeStampField;
    QFacturaDetalleCTA_PAGO_ANTICIPO: TStringField;
    QFacturaDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField;
    QFacturaDetallePROYECTO: TIntegerField;
    QFacturaDetalleLINEA_RELACION: TSmallintField;
    QFacturaDetalleCERTIFICADO: TSmallintField;
    QFacturaDetalleCERT_NEGATIVO: TSmallintField;
    QFacturaDetalleCRC_NOTAS: TStringField;
    QFacturaDetalleCRC_NOTAS2: TStringField;
    QFacturaDetallePRO_NUM_PLANO: TStringField;
    QFacturaDetalleTIPO_UNIDAD_LOGISTICA: TStringField;
    QFacturaDetalleTITULO_UNIDAD_LOGISTICA: TStringField;
    QFacturaDetalleU_POR_U_LOGISTICA: TFloatField;
    QFacturaDetalleRELACIONAR_U_LOGISTICA: TSmallintField;
    QFacturaDetalleUNIDADES_LOGISTICAS: TFloatField;
    QFacturaDetalleCUENTA: TStringField;
    QFacturaDetalleLOTE_SIMPLE: TStringField;
    QFacturaDetalleDIRECCION_ENTREGA: TSmallintField;
    QFacturaDetallePAIS: TStringField;
    QFacturaDetalleCOSTE_ADICIONAL: TFloatField;
    QFacturaDetalleID_IMAGEN: TIntegerField;
    QFacturaDetalleCODIGO_CLIENTE: TStringField;
    QFacturaDetalleTITULO_CLIENTE: TStringField;
    QFacturaDetalleMANIPULACION: TSmallintField;
    QFacturaDetalleALFA_1: TStringField;
    QFacturaDetalleALFA_2: TStringField;
    QFacturaDetalleALFA_3: TStringField;
    QFacturaDetalleALFA_4: TStringField;
    QFacturaDetalleALFA_5: TStringField;
    QFacturaDetalleALFA_6: TStringField;
    QFacturaDetalleALFA_7: TStringField;
    QFacturaDetalleALFA_8: TStringField;
    QFacturaDetalleINVERSION_SUJETO_PASIVO: TSmallintField;
    QFacturaDetalleDECIMALES_UNIDADES: TSmallintField;
    QFacturaDetalleSIGNO_UNIDADES: TStringField;
    QFacturaDetalleTIPO_IMPUESTO_ADICIONAL: TSmallintField;
    QFacturaDetalleP_IMPUESTO_ADICIONAL: TCurrencyField;
    QFacturaDetalleLOTEABLE: TSmallintField;
    QFacturaDetalleCANT_LOTE: TFloatField;
    QFacturaDetalleID_LOTE: TIntegerField;
    QFacturaDetalleLOTE: TStringField;
    QFacturaDetallePESO: TFloatField;
    QFacturaDetallePESO_TOTAL: TFloatField;
    QFacturaDetallePESO_REAL: TFloatField;
    QFacturaDetalleUNIDAD_FOMENTO: TFloatField;
    QFacturaDetalleECOTASA: TFloatField;
    QFacturaDetalleREQUIERE_LOTE_SIMPLE: TSmallintField;
    QFacturaDetalleCONTROL_STOCK: TSmallintField;
    QFacturaCabecera: TFDQuery;
    QFacturaCabeceraEMPRESA: TSmallintField;
    QFacturaCabeceraEJERCICIO: TSmallintField;
    QFacturaCabeceraCANAL: TSmallintField;
    QFacturaCabeceraSERIE: TStringField;
    QFacturaCabeceraTIPO: TStringField;
    QFacturaCabeceraRIG: TIntegerField;
    QFacturaCabeceraALMACEN: TStringField;
    QFacturaCabeceraMONEDA: TStringField;
    QFacturaCabeceraFECHA: TSQLTimeStampField;
    QFacturaCabeceraTERCERO: TIntegerField;
    QFacturaCabeceraTITULO: TStringField;
    QFacturaCabeceraDIRECCION: TSmallintField;
    QFacturaCabeceraDIR_COMPLETA: TStringField;
    QFacturaCabeceraCODIGO_POSTAL: TStringField;
    QFacturaCabeceraLOCALIDAD: TStringField;
    QFacturaCabeceraCLIENTE: TIntegerField;
    QFacturaCabeceraCONTACTO: TIntegerField;
    QFacturaCabeceraSU_REFERENCIA: TStringField;
    QFacturaCabeceraFORMA_PAGO: TStringField;
    QFacturaCabeceraBANCO: TSmallintField;
    QFacturaCabeceraCAMPANYA: TIntegerField;
    QFacturaCabeceraNOTAS: TMemoField;
    QFacturaCabeceraESTADO: TSmallintField;
    QFacturaCabeceraBULTOS: TSmallintField;
    QFacturaCabeceraLINEAS: TIntegerField;
    QFacturaCabeceraBRUTO: TFloatField;
    QFacturaCabeceraI_DTO_LINEAS: TFloatField;
    QFacturaCabeceraS_BASES: TFloatField;
    QFacturaCabeceraM_BRUTO: TFloatField;
    QFacturaCabeceraC_TOTAL: TFloatField;
    QFacturaCabeceraAGENTE: TIntegerField;
    QFacturaCabeceraS_CUOTA_IVA: TFloatField;
    QFacturaCabeceraS_CUOTA_RE: TFloatField;
    QFacturaCabeceraB_DTO_LINEAS: TFloatField;
    QFacturaCabeceraDTO_PP: TCurrencyField;
    QFacturaCabeceraDTO_CIAL: TCurrencyField;
    QFacturaCabeceraI_DTO_CIAL: TFloatField;
    QFacturaCabeceraI_DTO_PP: TFloatField;
    QFacturaCabeceraB_COMISION: TFloatField;
    QFacturaCabeceraI_COMISION: TFloatField;
    QFacturaCabeceraPOR_FINANCIACION: TCurrencyField;
    QFacturaCabeceraI_FINANCIACION: TFloatField;
    QFacturaCabeceraLIQUIDO: TFloatField;
    QFacturaCabeceraENTRADA: TIntegerField;
    QFacturaCabeceraTRANSPORTISTA: TIntegerField;
    QFacturaCabeceraI_BASE_RETENCION: TFloatField;
    QFacturaCabeceraP_RETENCION: TCurrencyField;
    QFacturaCabeceraI_RETENCION: TFloatField;
    QFacturaCabeceraFUERZA_VENCIMIENTOS: TSmallintField;
    QFacturaCabeceraRIC: TIntegerField;
    QFacturaCabeceraTIPO_IRPF: TSmallintField;
    QFacturaCabeceraA_IRPF: TSmallintField;
    QFacturaCabeceraTOTAL_A_COBRAR: TFloatField;
    QFacturaCabeceraDEVOLUCION: TSmallintField;
    QFacturaCabeceraSIN_DETALLE: TSmallintField;
    QFacturaCabeceraASIENTO: TIntegerField;
    QFacturaCabeceraNOMBRE_COMERCIAL: TStringField;
    QFacturaCabeceraREGISTRO: TIntegerField;
    QFacturaCabeceraPORTES: TSmallintField;
    QFacturaCabeceraI_FINANCIACION_CANAL: TFloatField;
    QFacturaCabeceraTARIFA: TStringField;
    QFacturaCabeceraCENTRO_COSTE: TSmallintField;
    QFacturaCabeceraID_S: TIntegerField;
    QFacturaCabeceraPROCESO_AUTO: TIntegerField;
    QFacturaCabeceraFECHA_ENTREGA: TSQLTimeStampField;
    QFacturaCabeceraIDIOMA: TStringField;
    QFacturaCabeceraRECT: TSmallintField;
    QFacturaCabeceraID_RECT: TIntegerField;
    QFacturaCabeceraTIPO_PORTES: TSmallintField;
    QFacturaCabeceraPOR_PORTES: TFloatField;
    QFacturaCabeceraI_PORTES: TFloatField;
    QFacturaCabeceraI_PORTES_CANAL: TFloatField;
    QFacturaCabeceraRANGO: TIntegerField;
    QFacturaCabeceraINDICE: TIntegerField;
    QFacturaCabeceraCAMBIO_FIJO: TSmallintField;
    QFacturaCabeceraVALOR_CAMB_FIJO: TFloatField;
    QFacturaCabeceraVALOR_CAMB_FIJO_INV: TFloatField;
    QFacturaCabeceraPROYECTO: TIntegerField;
    QFacturaCabeceraNOTAS_INTERNAS_KRI: TMemoField;
    QFacturaCabeceraTIPO_LINEA_KRI: TIntegerField;
    QFacturaCabeceraREGISTRO_CARTERA: TIntegerField;
    QFacturaCabeceraTIT_CONTACTO: TStringField;
    QFacturaCabeceraMODO_IVA: TSmallintField;
    QFacturaCabeceraZ_PREFIJO_NCF: TStringField;
    QFacturaCabeceraZ_CONTADOR_NCF: TStringField;
    QFacturaCabeceraZ_TIPO_NCF: TSmallintField;
    QFacturaCabeceraCADENA_ORIGINAL: TBlobField;
    QFacturaCabeceraSELLO_DIGITAL: TBlobField;
    QFacturaCabeceraCERTIFICADO: TBlobField;
    QFacturaCabeceraFICHERO: TBlobField;
    QFacturaCabeceraMODIFICA_DOC: TIntegerField;
    QFacturaCabeceraNIF: TStringField;
    QFacturaCabeceraRECC: TSmallintField;
    QFacturaCabeceraIMPORTE_ANTICIPO: TFloatField;
    QFacturaCabeceraSALDO_ANTICIPO_A_CIERRE_FAC: TFloatField;
    QFacturaCabeceraUSUARIO: TSmallintField;
    QFacturaCabeceraEMPLEADO_RESPONSABLE: TIntegerField;
    QFacturaCabeceraEMPLEADO_ATENCION: TIntegerField;
    QFacturaCabeceraINVERSION_SUJETO_PASIVO: TSmallintField;
    QFacturaCabeceraTOTAL_ANTICIPADO: TFloatField;
    QFacturaCabeceraUNIDADES: TFloatField;
    QFacturaCabeceraPOR_PROPINA: TCurrencyField;
    QFacturaCabeceraSFV_AUTORIZACION: TStringField;
    QFacturaCabeceraSFV_NUM_DOSIFICACION: TIntegerField;
    QFacturaCabeceraSFV_CODIGO_CONTROL: TStringField;
    QFacturaCabeceraSFV_CODIGO_RESPUESTA_RAPIDA: TStringField;
    QFacturaCabeceraPOR_RETENCION_GARANTIA: TCurrencyField;
    QFacturaCabeceraI_RETENCION_GARANTIA: TFloatField;
    QFacturaCabeceraFECHA_RETENCION_GARANTIA: TSQLTimeStampField;
    QFacturaCabeceraID_DEV: TIntegerField;
    QFacturaCabeceraID_TIPO_GIRO_CLIENTE: TIntegerField;
    QFacturaCabeceraCODIGO_GIRO_CLIENTE: TIntegerField;
    QFacturaCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField;
    QFacturaCabeceraCODIGO_GIRO_EMPRESA: TIntegerField;
    QFacturaCabeceraTIPO_VENTA: TIntegerField;
    QFacturaCabeceraCODIGO_RESPUESTA_SII: TMemoField;
    QFacturaCabeceraFOLIO: TIntegerField;
    QFacturaCabeceraTIPO_DOC_TRIBUTARIO: TStringField;
    QFacturaCabeceraID_TIPO_DESPACHO: TIntegerField;
    QFacturaCabeceraSII_FMA_PAGO: TSmallintField;
    QFacturaCabeceraSIN_RECIBOS: TSmallintField;
    QFacturaCabeceraFECHA_CON: TSQLTimeStampField;
    QFacturaCabeceraFECHA_ENTREGA_REPARTO: TSQLTimeStampField;
    QFacturaCabeceraZ_OBSERVACION: TStringField;
    QFacturaCabeceraENTRADA_FACTURACION: TIntegerField;
    QFacturaCabeceraZ_REF_CLIENTE: TStringField;
    QFacturaCabeceraEMPAQUETADO_EMPRESA: TSmallintField;
    QFacturaCabeceraDIR_RECOGIDA_MANUAL: TMemoField;
    QFacturaCabeceraDIR_ENTREGA_MANUAL: TMemoField;
    QFacturaCabeceraEQUIPO_RECOGIDA: TStringField;
    QFacturaCabeceraEQUIPO_ENTREGA: TStringField;
    QFacturaCabeceraMATRICULA_RECOGIDA: TStringField;
    QFacturaCabeceraMATRICULA_ENTREGA: TStringField;
    QFacturaCabeceraFECHA_RECOGIDA_MANUAL: TSQLTimeStampField;
    QFacturaCabeceraFECHA_ENTREGA_MANUAL: TSQLTimeStampField;
    QFacturaCabeceraSII_ID_DOC_REF: TIntegerField;
    QFacturaCabeceraUSUARIO_CREACION: TSmallintField;
    QFacturaCabeceraVALOR_UNIDAD_FOMENTO: TFloatField;
    QFacturaCabeceraPERIODO_FACTURACION_INI: TSQLTimeStampField;
    QFacturaCabeceraPERIODO_FACTURACION_FIN: TSQLTimeStampField;
    QFacturaCabeceraINDSERVICIO: TIntegerField;
    QFacturaCabeceraRECIBO_PAGADO: TIntegerField;
    QFacturaCabeceraLEGAL_LITERALS: TMemoField;
    QFacturaCabeceraCOD_MOTIVO_ABONO: TIntegerField;
    QFacturaCabeceraEMITIDA_POR_TERCEROS: TSmallintField;
    QFacturaCabeceraID_FICHA_TECNICA: TIntegerField;
    QFacturaCabeceraPESO_REAL: TFloatField;
    QFacturaCabeceraIMAGEN: TBlobField;
    QFacturaCabeceraTITULO_EMPRESA: TStringField;
    xFacturaDGII: TFDQuery;
    QSeries: TFDQuery;
    QDetallesCostes: TFDQuery;
    DSQDetalle: TDataSource;
    xCuentaArticulo: TFDQuery;
    xArticulos: TFDQuery;
    xCuentaArticuloCTA_VENTAS: TStringField;
    xCuentaArticuloCENTRO_COSTE: TSmallintField;
    QDetalleMARGEN: TFloatField;
    QDetalleCONTROL_STOCK: TIntegerField;
    xTipoIRPF: TFDQuery;
    xTipoIRPFTITULO: TStringField;
    xTipoIRPFP_IRPF: TCurrencyField;
    xTipoIRPFBASE: TSmallintField;
    DSxTipoIRPF: TDataSource;
    QCabeceraAPLICA_IRPF: TStringField;
    xCliente: TFDQuery;
    QCabeceraTituloAlmacen: TStringField;
    xAvisos: TFDQuery;
    xAvisosMENSAJE: TMemoField;
    xAvisosNOTAS: TMemoField;
    DSxCliente: TDataSource;
    xClienteEMPRESA: TSmallintField;
    xClienteTERCERO: TIntegerField;
    xClienteCLIENTE: TIntegerField;
    xClienteTITULO: TStringField;
    xClienteTARIFA: TStringField;
    xClienteAGENTE: TIntegerField;
    xClienteDESCUENTO_PP: TCurrencyField;
    xClienteDESCUENTO_CIAL: TCurrencyField;
    xClienteFORMA_PAGO: TStringField;
    xClienteTIPO_IRPF: TSmallintField;
    xClienteNO_ALB_FAC: TSmallintField;
    xClienteNO_VENTA_RIESGO: TSmallintField;
    xClientePOR_FINANCIACION: TCurrencyField;
    xClienteRIESGO_AUT: TFloatField;
    xClienteRIESGO_ACT: TFloatField;
    xClienteTRANSPORTISTA: TIntegerField;
    xClienteNOMBRE_COMERCIAL: TStringField;
    xClienteTIPO_PORTES: TSmallintField;
    xClientePOR_PORTES: TFloatField;
    xClienteI_PORTES: TFloatField;
    xClienteRANGO: TIntegerField;
    xClienteINDICE: TIntegerField;
    xClienteIDIOMA: TStringField;
    xClienteMONEDA: TStringField;
    xClienteALBARAN_VALORADO: TSmallintField;
    xClienteNOTAS: TMemoField;
    xClienteNOTAS_FACTURACION_KRI: TMemoField;
    xClienteZONA: TStringField;
    xClientePAIS_TERCERO: TStringField;
    xClienteTIPO_DOC_IDENT: TStringField;
    xClienteNIF: TStringField;
    xClienteDIAS_ENTREGA: TIntegerField;
    xClientePEDIDO_VALORADO: TSmallintField;
    xClienteMODO_IVA: TSmallintField;
    xClienteTIPO_NCF: TSmallintField;
    xClienteRECC: TSmallintField;
    xClienteGRUPO_CUENTAS: TIntegerField;
    xClienteFECHA_ENTREGA_X_STOCK: TSmallintField;
    xClienteSU_REFERENCIA: TStringField;
    xClientePAIS_C2: TStringField;
    xClienteIMPORTE_MINIMO_PORTE: TFloatField;
    xClienteID_CLIENTE: TIntegerField;
    xClienteGIRO_CLIENTE: TStringField;
    QCabeceraTituloPorte: TStringField;
    xDirecciones: TFDQuery;
    xDireccionesTERCERO: TIntegerField;
    xDireccionesDIRECCION: TSmallintField;
    xDireccionesTITULO: TStringField;
    xDireccionesDIR_NOMBRE_2: TStringField;
    xDireccionesDIR_NOMBRE_3: TStringField;
    xDireccionesLOCALIDAD: TStringField;
    xDireccionesCOD_POSTAL: TStringField;
    xDireccionesDIR_TRANSPORTISTA: TIntegerField;
    xDireccionesCLASE: TSmallintField;
    QPortes: TFDQuery;
    QCabeceraAvisosMensajes: TStringField;
    QCabeceraAvisosNotas: TStringField;
    xDatosBancariosTERCERO: TIntegerField;
    xDatosBancariosBANCO: TSmallintField;
    xDatosBancariosTITULO: TStringField;
    xDatosBancariosENTIDAD: TStringField;
    xDatosBancariosSUCURSAL: TStringField;
    xDatosBancariosCONTROL: TStringField;
    xDatosBancariosCUENTA: TStringField;
    xDatosBancariosACTIVA: TSmallintField;
    xDatosBancariosMODO: TSmallintField;
    xDatosBancariosORDEN: TSmallintField;
    xDatosBancariosNOTAS: TMemoField;
    xDatosBancariosIBAN: TStringField;
    xDatosBancariosBIC: TStringField;
    xDatosBancariosTIPO_ADEUDO_SEPA: TStringField;
    xDatosBancariosFIRMA: TStringField;
    xDatosBancariosFECHA_FIRMA: TSQLTimeStampField;
    xDatosBancariosTIPO_CONTRATO_SEPA: TStringField;
    xDatosBancariosTIPO_CUENTA: TIntegerField;
    xDatosBancariosPAIS: TStringField;
    xTicketBAI: TFDQuery;
    xTicketBAIID_S: TIntegerField;
    xTicketBAICODIGO_IDENTIFICATIVO: TStringField;
    spDuplicaFactura: TFDStoredProc;
    spActualizaCondiciones: TFDStoredProc;
    qActualizaAnticipo: TFDQuery;
    spCierraFactura: TFDStoredProc;
    qActualizaSFVBolivia: TFDQuery;
    spAbreFactura: TFDStoredProc;
    spRefrescaDetalle: TFDStoredProc;
    spInsertaFactura: TFDStoredProc;
    spInsertaFacturaIndumotor: TFDStoredProc;
    spAnulaDocumento: TFDStoredProc;
    spDevuelveFactura: TFDStoredProc;
    spTraspasaCentroCoste: TFDStoredProc;
    qActualizaUnidades: TFDQuery;
    spComisionAgente: TFDStoredProc;
    spExtraeArticulos: TFDStoredProc;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraAfterScroll(DataSet: TDataSet);
    function DameCodigoControl(NumeroAutorizacion, NumeroFactura, NIT, LlaveDosificacion: string;
      FechaTransaccion: TDateTime; MontoTransaccion: double; LogString: TStrings = nil): string;
    function DameDigitosVerhoeff(Numero: string; CantidadDigitos: integer): string;
    function GenCheckDigit(s: string): char;
    function RC4(Mensaje, Key: string; Formateado: Boolean = False): string;
    function Base64(Valor: integer): string;
    procedure QDetalleNewRecord(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QDetalleARTICULOChange(Sender: TField);
    procedure CierraAbreDet;
    procedure QDetalleAfterPost(DataSet: TDataSet);
    procedure QDetalleCalcFields(DataSet: TDataSet);
    procedure QDetalleAfterScroll(DataSet: TDataSet);
    procedure QCabeceraASIENTOGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure QCabeceraRIC_FACGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure QCabeceraDTO_PPChange(Sender: TField);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QFacturaCabeceraAfterOpen(DataSet: TDataSet);
    procedure QFacturaDetalleAfterOpen(DataSet: TDataSet);
    procedure DataModuleDestroy(Sender: TObject);
    procedure QCabeceraAfterDelete(DataSet: TDataSet);
    procedure QDetalleAfterDelete(DataSet: TDataSet);
    procedure QDetalleBeforeDelete(DataSet: TDataSet);
    procedure QDetalleAfterOpen(DataSet: TDataSet);
    procedure RellenaDatosLinea(Linea: TStrings);
    procedure RellenaDatosOldLinea;
    procedure PedirCentroCoste;
    procedure BusquedaArticulo(Descripcion: string);
    procedure QDetalleBeforeClose(DataSet: TDataSet);
    procedure QDetalleBeforeEdit(DataSet: TDataSet);
    procedure QDetalleBeforeInsert(DataSet: TDataSet);
    procedure QDetalleBeforePost(DataSet: TDataSet);
    procedure QCabeceraCLIENTEChange(Sender: TField);
    procedure ActualizaPorteSegunZona;
    procedure DamePorIRPF;
    procedure RefrescaIRPF;
    procedure QCabeceraTIPO_IRPFChange(Sender: TField);
    procedure QCabeceraAPLICA_IRPFGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure xClienteAfterOpen(DataSet: TDataSet);
    procedure QCabeceraDIRECCIONChange(Sender: TField);
    procedure RefrescaDireccion;
    procedure RefrescaPortes;
    procedure RefrescaAvisos;
    procedure RefrescaxCliente;
    procedure xClienteID_CLIENTEChange(Sender: TField);
    procedure QCabeceraAfterInsert(DataSet: TDataSet);
    procedure DameAvisos(CLIENTE: integer; var Mensajes, Notas: string);
    procedure QCabeceraCONTACTOChange(Sender: TField);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
    procedure RefrescaTarifa;
    procedure QCabeceraBeforeEdit(DataSet: TDataSet);
    procedure QDetallePostError(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
    procedure QCabeceraREGISTROGetText(Sender: TField; var Text: string; DisplayText: Boolean);
  private
    { Private declarations }
    Param_SYSCONF005: integer;
    Param_DOCREFE004: Boolean;
    Param_CLIREFE001: Boolean;
    Param_CERLIMP001: Boolean;
    Param_VENULKG001: Boolean;
    Param_DOCPREC002: Boolean;
    Param_DOCPREC003: Boolean;
    Param_VENARTU001: Boolean;
    param_VENPREC001: Boolean;
    Param_FACLSIM001: Boolean;
    param_DOCDESC001: double;
    param_FACNOST001: Boolean;
    param_VENPREC002: Boolean;
    param_VENUSEC001: Boolean;
    param_FACMAXL001: integer;
    param_VENCONT001: Boolean;
    RecalculaPrecios, RecalculaTarifa, Editando: Boolean;
    Tarifa_old: string;
    ConPromociones: Boolean;
    OldLinea: TStrings;
    FechaOld: TDateTime;
    Articulo_old: string;
    LiquidoAnt, unidades_old: double;
    AlmacenDefecto, Tarifa, Almacen, MonedaOld: string;
    CLIENTE, Tercero: integer;
    Empresa, Ejercicio, Canal: integer;
    Pais: string;
  public
    { Public declarations }
  var
    Filtrado, Calcula_Unidades, NumSerie, Muestra_InfoStock: Boolean;
    procedure CierraFactura;
    procedure ActualizaDatosSFVBolivia;
    procedure AbreFactura(ID_S: integer);
    function ObtieneRegistroIVA: string;
    procedure Duplica(Relaciona, GeneraDte: integer; FechaDestino: TDateTime);
    procedure ActualizaCondicionesCli(CrearCondicionModelo: Boolean);
    procedure InfoActualiza;
    procedure GrabaDetalle(DataSet: TDataSet);
    procedure ComprobarFecha(FechaNueva: TDateTime);
    function HayCambioIVATarifa(Tarifa_new, Tarifa_old: string): Boolean;
    function DameConsultasReporte: TList<TFDQuery>;
    procedure FiltraFactura(Filtro: string);
    function DocumentoEcfValido: Boolean;
    procedure CambiaSerie(SerieVar: string);
    procedure Devuelve(SerieDestino: string);
    procedure AnulaDocumento;
    procedure RefrescaDetalle;
    procedure InsertaFactura(NumFactura: integer; NIF, Serie, RazonSocial, CodigoPostal, Direccion, TituloProvincia,
      SuReferencia: string; FechaDocumento: TDateTime; BaseImponible: double);
    procedure InsertaFacturaIndumotor(CLIENTE, Folio: integer; RUT, Serie, TipoDoc, TipoVenta, Razon: string;
      FechaDoc, FechaContable: TDate; MontoNeto: double);
    procedure ImportarExcelFacturasIndumotor(const ExcelFile, Serie: string);
    procedure ImportarExcelFacturas(const ExcelFile, Serie: string);
    procedure EnvioTBAI(aTipo: string);
    procedure FiltraSerie;
    procedure FiltraDocumento(Filtro: string);
    procedure ExtraeArticulos;
  end;

var
  DMFacturas: TDMFacturas;
  SQLBase: TStrings;
  Serie: string;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMMain, UEntorno, UUtiles, Vcl.Controls, System.Threading, Vcl.Dialogs, frxDesgn, UFMMain, Math, Data.Win.ADODB,
  System.Variants, UFMProgreso, ULog, UTicketBAI;

{$R *.dfm}

procedure TDMFacturas.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;
  OldLinea := TStringList.Create;

  with SQLBase do
  begin
    Add(' SELECT * FROM VER_CABECERAS_FACTURA ');
    Add(' WHERE ');
    Add(FiltroEntorno('1110'));
  end;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM VER_CABECERAS_FACTURA ');
    SQL.Add(' WHERE ');
    SQL.Add(' EMPRESA = :EMPRESA AND ');
    SQL.Add(' EJERCICIO = :EJERCICIO AND ');
    SQL.Add(' CANAL = :CANAL AND ');
    SQL.Add(' SERIE = :SERIE AND ');
    SQL.Add(' TIPO = ''FAC''  ');
    SQL.Add(' AND (EJERCICIO=:EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND ((ESTADO = 0) OR (ESTADO = 3)))) ');
    SQL.Add(' ORDER BY  RIG ');
    Params.ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
    Params.ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
    Params.ParamByName('CANAL').AsInteger := Entorno.Canal;
    Params.ParamByName('SERIE').AsString := Entorno.Serie;
    Open;
  end;

  AsignaDisplayFormat(QCabecera, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  AsignaDisplayFormat(QDetalle, MascaraN, MascaraI, FormatSettings.ShortDateFormat);

  QCabeceraBRUTO.DisplayFormat := '#,0.00';
  QCabeceraI_DTO_LINEAS.DisplayFormat := '#,0.00';
  QCabeceraS_BASES.DisplayFormat := '#,0.00';
  QCabeceraM_BRUTO.DisplayFormat := '#,0.00';
  QCabeceraC_TOTAL.DisplayFormat := '#,0.00';
  QCabeceraS_CUOTA_IVA.DisplayFormat := '#,0.00';
  QCabeceraS_CUOTA_RE.DisplayFormat := '#,0.00';
  QCabeceraB_DTO_LINEAS.DisplayFormat := '#,0.00';
  QCabeceraDTO_PP.DisplayFormat := '##0.00%';
  QCabeceraDTO_CIAL.DisplayFormat := '##0.00%';
  QCabeceraI_DTO_CIAL.DisplayFormat := '#,0.00';
  QCabeceraI_DTO_PP.DisplayFormat := '#,0.00';
  QCabeceraB_COMISION.DisplayFormat := '#,0.00';
  QCabeceraI_COMISION.DisplayFormat := '#,0.00';
  QCabeceraPOR_FINANCIACION.DisplayFormat := '##0.00%';
  QCabeceraLIQUIDO.DisplayFormat := '#,0.00';
  QCabeceraI_BASE_RETENCION.DisplayFormat := '#,0.00';
  QCabeceraP_RETENCION.DisplayFormat := '##0.00%';
  QCabeceraI_RETENCION.DisplayFormat := '#,0.00';
  QCabeceraTOTAL_A_COBRAR.DisplayFormat := '#,0.00';
  QCabeceraI_FINANCIACION.DisplayFormat := '#,0.00';
  QCabeceraTOTAL_A_COBRAR.DisplayFormat := '#,0.00';
  QCabeceraI_FINANCIACION_CANAL.DisplayFormat := '#,0.00';
  QCabeceraPOR_PORTES.DisplayFormat := '##0.00%';
  QCabeceraI_PORTES.DisplayFormat := '#,0.00';
  QCabeceraI_PORTES_CANAL.DisplayFormat := '#,0.00';
  QCabeceraVALOR_CAMB_FIJO.DisplayFormat := '0.000000';
  QCabeceraVALOR_CAMB_FIJO_INV.DisplayFormat := '0.000000';
  QCabeceraIMPORTE_ANTICIPO.DisplayFormat := '#,0.00';
  QCabeceraUNIDADES.DisplayFormat := '#,0.00';
  QCabeceraPOR_PROPINA.DisplayFormat := '##0.00%';
  QCabeceraPOR_RETENCION_GARANTIA.DisplayFormat := '##0.00%';
  QCabeceraI_RETENCION_GARANTIA.DisplayFormat := '#,0.00';
  QCabeceraTOTAL_ANTICIPADO.DisplayFormat := '#,0.00';
  QCabeceraVALOR_UNIDAD_FOMENTO.DisplayFormat := '#,0.00';

  QDetalleUNIDADES.DisplayFormat := '#,0.00';
  QDetallePRECIO.DisplayFormat := '#,0.000';
  QDetalleDESCUENTO.DisplayFormat := '##0.00%';
  QDetalleCOMISION.DisplayFormat := '##0.00%';
  QDetalleP_COSTE.DisplayFormat := '#,0.00';
  QDetalleP_IVA.DisplayFormat := '##0.00%';
  QDetalleP_RECARGO.DisplayFormat := '##0.00%';
  QDetalleBRUTO.DisplayFormat := '#,0.00';
  QDetalleB_COMISION.DisplayFormat := '#,0.000';
  QDetalleI_DESCUENTO.DisplayFormat := '#,0.000';
  QDetalleB_IMPONIBLE.DisplayFormat := '#,0.00';
  QDetalleB_DTO_LINEA.DisplayFormat := '#,0.000';
  QDetalleI_COMISION.DisplayFormat := '#,0.000';
  QDetalleC_IVA.DisplayFormat := '#,0.00';
  QDetalleC_RECARGO.DisplayFormat := '#,0.00';
  QDetalleT_COSTE.DisplayFormat := '#,0.00';
  QDetalleM_BRUTO.DisplayFormat := '#,0.00';
  QDetalleLIQUIDO.DisplayFormat := '#,0.00';
  QDetalleUNIDADES_EXT.DisplayFormat := '#,0.00';
  QDetalleDESCUENTO_2.DisplayFormat := '##0.00%';
  QDetalleDESCUENTO_3.DisplayFormat := '##0.00%';
  QDetalleUNIDADES_SEC.DisplayFormat := ',0.000';
  QDetalleCOMISION_LINEAL.DisplayFormat := '#,0.00';
  QDetalleI_COMISION_LINEAL.DisplayFormat := '#,0.00';
  QDetalleUNIDADES_LOGISTICAS.DisplayFormat := ',##0.###';
  QDetalleCOSTE_ADICIONAL.DisplayFormat := '#,0.00';
  QDetalleTOTAL_UNIDADES_EXT.DisplayFormat := '#,0.00';
  QDetalleMARGEN.DisplayFormat := '##0.00%';
  QDetalleP_IMPUESTO_ADICIONAL.DisplayFormat := '#,0.00';
  QDetalleCANT_LOTE.DisplayFormat := '#,0.00';
  QDetallePESO.DisplayFormat := '#,0.00';
  QDetallePESO_TOTAL.DisplayFormat := '#,0.00';
  QDetallePESO_REAL.DisplayFormat := '#,0.00';
  QDetalleUNIDAD_FOMENTO.DisplayFormat := '#,0.00';
  QDetalleU_POR_U_LOGISTICA.DisplayFormat := '#,0.00';
  QDetalleECOTASA.DisplayFormat := '#,0.00';

  Serie := Entorno.Serie;
end;

procedure TDMFacturas.DataModuleDestroy(Sender: TObject);
begin
  SQLBase.Free;
  OldLinea.Free;
end;

//Para usar en el Codigo de Control para Bolivia
const
  verhoeff_d: array [0 .. 9, 0 .. 9] of integer = ((0, 1, 2, 3, 4, 5, 6, 7, 8, 9), (1, 2, 3, 4, 0, 6, 7, 8, 9, 5),
    (2, 3, 4, 0, 1, 7, 8, 9, 5, 6), (3, 4, 0, 1, 2, 8, 9, 5, 6, 7), (4, 0, 1, 2, 3, 9, 5, 6, 7, 8),
    (5, 9, 8, 7, 6, 0, 4, 3, 2, 1), (6, 5, 9, 8, 7, 1, 0, 4, 3, 2), (7, 6, 5, 9, 8, 2, 1, 0, 4, 3),
    (8, 7, 6, 5, 9, 3, 2, 1, 0, 4), (9, 8, 7, 6, 5, 4, 3, 2, 1, 0));

  // Tabla de permutaciones
  verhoeff_p: array [0 .. 7, 0 .. 9] of integer = ((0, 1, 2, 3, 4, 5, 6, 7, 8, 9), (1, 5, 7, 6, 2, 8, 3, 0, 9, 4),
    (5, 8, 0, 3, 7, 9, 6, 1, 4, 2), (8, 9, 1, 6, 0, 4, 3, 5, 2, 7), (9, 4, 5, 3, 1, 2, 6, 8, 7, 0),
    (4, 2, 8, 6, 5, 7, 3, 9, 0, 1), (2, 7, 9, 3, 8, 0, 6, 4, 1, 5), (7, 0, 4, 6, 9, 1, 3, 2, 5, 8));

  // Tabla inversa
  verhoeff_inv: array [0 .. 9] of char = ('0', '4', '3', '2', '1', '5', '6', '7', '8', '9');

//Convierte un número entero a una cadena de texto en base 64 personalizada.
function TDMFacturas.Base64(Valor: integer): string;
const
  Diccionario: array [0 .. 63] of char = ('0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E',
    'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', 'a', 'b',
    'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y',
    'z', '+', '/');
var
  Cociente, Resto: integer;
begin
  Result := '';
  Cociente := 1;

  while (Cociente > 0) do
  begin
    Cociente := Valor div 64;
    Resto := Valor mod 64;
    Result := Diccionario[Resto] + Result;
    Valor := Cociente;
  end;
end;

procedure TDMFacturas.RefrescaTarifa;
begin
  with xCliente do
  begin
    Close;
    Open;
    Tarifa := QCabeceraTARIFA.AsString;
    CLIENTE := QCabeceraCLIENTE.AsInteger;
  end;
end;

procedure TDMFacturas.RefrescaDetalle;
begin
  if (QCabecera.RecordCount <> 0) then
  begin
    RefrescaTarifa;
    with spRefrescaDetalle do
    begin
      ParamByName('EMPRESA').Value := QCabeceraEMPRESA.Value;
      ParamByName('EJERCICIO').Value := QCabeceraEJERCICIO.Value;
      ParamByName('CANAL').Value := QCabeceraCANAL.Value;
      ParamByName('SERIE').Value := QCabeceraSERIE.Value;
      ParamByName('TIPO').Value := 'FAC';
      ParamByName('RIG').Value := QCabeceraRIG.Value;
      ParamByName('CLIENTE').Value := QCabeceraCLIENTE.Value;
      ParamByName('TARIFA').Value := Tarifa;
      ParamByName('FECHA').Value := Entorno.FechaTrab;
      ParamByName('MONEDA').Value := QCabeceraMONEDA.Value;
      try
        ExecProc;
        if Transaction.Active then
          Transaction.Commit;
      except
        on E: Exception do
          MuestraMensaje('Error', _('Error al Refrescar Detalles ') + #13#10 + E.Message,'', 'Aceptar',  0);
      end;
    end;
    QCabecera.Refresh;
  end;
end;

//Importa Facturas desde excel las inserta usando el sp G_GENERA_DOC_VENTA_ESP de Firebird
procedure TDMFacturas.ImportarExcelFacturas(const ExcelFile, Serie: string);
var
  ConnExcel: TADOConnection;
  SchemaDataSet: TADODataSet;
  QExcel: TADOQuery;
  SheetName: string;
  NIF, RazonSocial, CodigoPostal, Direccion, TituloProvincia, SuReferencia: string;
  BaseImponible: double;
  NumFactura: integer;
  FechaDocumento: TDateTime;
  FProgreso: TFMProgreso;
  TotalRegistros, Indice: integer;
begin
  ConnExcel := TADOConnection.Create(nil);
  SchemaDataSet := TADODataSet.Create(nil);
  QExcel := TADOQuery.Create(nil);
  try
    FProgreso := MuestraProgreso('Importando facturas...', 0);
    ConnExcel.LoginPrompt := False;
    ConnExcel.ConnectionString := 'Provider=Microsoft.ACE.OLEDB.12.0;' + 'Data Source=' + ExcelFile +
      ';Extended Properties="Excel 12.0 Xml;HDR=YES";';
    ConnExcel.Open;

    SchemaDataSet.Connection := ConnExcel;
    ConnExcel.OpenSchema(siTables, EmptyParam, EmptyParam, SchemaDataSet);
    if not SchemaDataSet.EOF then
      SheetName := SchemaDataSet.FieldByName('TABLE_NAME').AsString;
    SchemaDataSet.Close;

    QExcel.Connection := ConnExcel;
    QExcel.SQL.Text := 'SELECT * FROM [' + SheetName + ']';
    QExcel.Open;

    // contar registros para el progreso
    QExcel.Last;
    TotalRegistros := QExcel.RecordCount;
    QExcel.First;

    try
      Indice := 0;
      while not QExcel.EOF do
      begin
        Inc(Indice);

        NumFactura := QExcel.Fields[0].AsInteger;
        FechaDocumento := QExcel.Fields[1].AsDateTime;
        NIF := QExcel.Fields[2].AsString;
        BaseImponible := QExcel.Fields[3].AsFloat;
        RazonSocial := QExcel.Fields[4].AsString;
        CodigoPostal := QExcel.Fields[5].AsString;
        Direccion := QExcel.Fields[6].AsString;
        TituloProvincia := QExcel.Fields[7].AsString;
        SuReferencia := QExcel.Fields[8].AsString;

        InsertaFactura(NumFactura, NIF, Serie, RazonSocial, CodigoPostal, Direccion, TituloProvincia, SuReferencia,
          FechaDocumento, BaseImponible);

        // actualizar progreso
        FProgreso.MostrarProgreso(Indice, TotalRegistros, 'Importando facturas...');
        QExcel.Next;
      end;
    finally
      FProgreso.Close;
      FProgreso.Free;
    end;
  finally
    QExcel.Free;
    SchemaDataSet.Free;
    ConnExcel.Free;
  end;
  MuestraMensaje('Terminado',_('Proceso concluido'),'','Aceptar',-1);
end;

//Importa Facturas desde excel las inserta usando el sp G_GENERA_DOC_VENTA_ESP de Firebird
procedure TDMFacturas.ImportarExcelFacturasIndumotor(const ExcelFile, Serie: string);
var
  ConnExcel: TADOConnection;
  SchemaDataSet: TADODataSet;
  QExcel: TADOQuery;
  SheetName: string;
  TipoDoc, TipoVenta, RUT, RazonSocial: string;
  MontoNeto: double;
  CLIENTE, Folio: integer;
  FechaDoc, FechaContable: TDateTime;
begin
  ConnExcel := TADOConnection.Create(nil);
  SchemaDataSet := TADODataSet.Create(nil);
  QExcel := TADOQuery.Create(nil);
  try
    // Conexión al archivo Excel (.xlsx)
    ConnExcel.LoginPrompt := False;
    ConnExcel.ConnectionString := 'Provider=Microsoft.ACE.OLEDB.12.0;' + 'Data Source=' + ExcelFile + ';' +
      'Extended Properties="Excel 12.0 Xml;HDR=YES";';
    ConnExcel.Open;

    // Obtener nombre de la primera hoja usando los 4 parámetros
    SchemaDataSet.Connection := ConnExcel;
    ConnExcel.OpenSchema(siTables, EmptyParam, EmptyParam, SchemaDataSet);
    if not SchemaDataSet.EOF then
      SheetName := SchemaDataSet.FieldByName('TABLE_NAME').AsString;
    SchemaDataSet.Close;

    // Leer datos desde la hoja
    QExcel.Connection := ConnExcel;
    QExcel.SQL.Text := 'SELECT * FROM [' + SheetName + ']';
    QExcel.Open;

    while not QExcel.EOF do
    begin
      TipoDoc := QExcel.Fields[0].AsString; // Tipo Doc
      TipoVenta := QExcel.Fields[1].AsString; // Tipo Venta
      RUT := QExcel.Fields[2].AsString; // Rut cliente
      RazonSocial := QExcel.Fields[3].AsString; // Razon Social
      Folio := QExcel.Fields[4].AsInteger; // Folio
      FechaDoc := QExcel.Fields[5].AsDateTime; // Fecha Docto
      MontoNeto := QExcel.Fields[7].AsFloat; // Monto Neto
      FechaContable := QExcel.Fields[10].AsDateTime; // Fecha Gestion

      CLIENTE := DMMain.DameClientePorNIF(RUT);

      InsertaFacturaIndumotor(CLIENTE, Folio, RUT, Serie, TipoDoc, TipoVenta, RazonSocial, FechaDoc, FechaContable,
        MontoNeto);

      QExcel.Next;
    end;
  finally
    QExcel.Free;
    SchemaDataSet.Free;
    ConnExcel.Free;
  end;
  MuestraMensaje('Terminado',_('Proceso concluido'),'','Aceptar',-1);
end;

// Inserta documento usando el sp G_GENERA_DOC_VENTA_ESP de Firebird
procedure TDMFacturas.InsertaFactura(NumFactura: integer; NIF, Serie, RazonSocial, CodigoPostal, Direccion,
  TituloProvincia, SuReferencia: string; FechaDocumento: TDateTime; BaseImponible: double);
begin
  with spInsertaFactura do
  begin
    ParamByName('ENTRADA').Value := Entorno.Entrada;
    ParamByName('EMPRESA').Value := Entorno.Empresa;
    ParamByName('EJERCICIO').Value := Entorno.Ejercicio;
    ParamByName('CANAL').Value := Entorno.Canal;
    ParamByName('SERIE').Value := Serie;
    ParamByName('TIPO').Value := 'FAC';
    ParamByName('RIG').Value := NumFactura;
    ParamByName('FECHA').Value := FechaDocumento;
    ParamByName('NIF').Value := NIF;
    ParamByName('BASE_IMPONIBLE').Value := BaseImponible;
    ParamByName('TIPO_IVA').Value := 1;
    ParamByName('RAZON_SOCIAL').Value := RazonSocial;
    ParamByName('CODIGO_POSTAL').Value := CodigoPostal;
    ParamByName('DIRECCION').Value := Direccion;
    ParamByName('TITULO_PROVINCIA').Value := TituloProvincia;
    ParamByName('SU_REFERENCIA').Value := SuReferencia;
    try
      ExecProc;
      if Transaction.Active then
        Transaction.Commit;
    except
      on E: Exception do
        MuestraMensaje('Error', _('Error al Insertar Factura ') + #13#10 + E.Message, '', 'Aceptar', 0);
    end;
  end;
end;

// Inserta documento usando el sp G_GENERA_DOCUMENTO_INDUMOTOR de Firebird
procedure TDMFacturas.InsertaFacturaIndumotor(CLIENTE, Folio: integer; RUT, Serie, TipoDoc, TipoVenta, Razon: string;
  FechaDoc, FechaContable: TDate; MontoNeto: double);
begin
  with spInsertaFacturaIndumotor do
  begin
    ParamByName('EMPRESA').Value := Entorno.Empresa;
    ParamByName('SERIE').Value := Serie;
    ParamByName('CANAL').Value := Entorno.Canal;
    ParamByName('CLIENTE_PROVEEDOR').Value := CLIENTE;
    ParamByName('RUT').Value := RUT;
    ParamByName('TIPO').Value := 'FAC';
    ParamByName('TIPO_DOC_TRIBUTARIO').Value := TipoDoc;
    ParamByName('TIPO_VENTA_TEXTO').Value := TipoVenta;
    ParamByName('RAZON_SOCIAL').Value := Razon;
    ParamByName('FECHA_DOCUMENTO').Value := FechaDoc;
    ParamByName('FECHA_CONTABLE').Value := FechaContable;
    ParamByName('FOLIO').Value := Folio;
    ParamByName('MONTO_NETO').Value := MontoNeto;
    try
      ExecProc;
      if Transaction.Active then
        Transaction.Commit;
    except
      on E: Exception do
        MuestraMensaje('Error', _('Error al Insertar Factura Indumotor') + #13#10 + E.Message, '', 'Aceptar', 0);
    end;
  end;
end;

//Anula Documento usando el sp G_ANULA_DOCUMENTO_S de firebird
procedure TDMFacturas.AnulaDocumento;
begin
  with spAnulaDocumento do
  begin
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
    ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
    ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
    ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
    ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
    ParamByName('ENTRADA').AsInteger := Entorno.Entrada;
    try
      ExecProc;
      if Transaction.Active then
        Transaction.Commit;
    except
      on E: Exception do
        MuestraMensaje('Error', _('Error al Tratar de Anular el Documento ') + #13#10 + E.Message, '', 'Aceptar', 0);
    end;
  end;
  QCabecera.Refresh;
end;

procedure TDMFacturas.CierraAbreDet;
var
  Mark: TBookmark;
begin
  with QDetalle do
  begin
    Mark := GetBookmark;
    try
      DisableControls;
      Close;
      Open;
      Last;
      GotoBookmark(Mark);
    finally
      EnableControls;
      FreeBookmark(Mark);
    end;
  end;
  InfoActualiza;
end;

procedure TDMFacturas.QCabeceraAfterDelete(DataSet: TDataSet);
begin
  InfoActualiza;
end;

procedure TDMFacturas.QCabeceraAfterInsert(DataSet: TDataSet);
begin
  RefrescaxCliente;
end;

procedure TDMFacturas.QCabeceraAfterOpen(DataSet: TDataSet);
begin

  xCliente.Open;

  with QVerifactu do
  begin
    Close;
    Params.ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
    Open
  end;

  QDetalle.Open;

  xInfoActualizada.Open;

  with QMNIF do
  begin
    Close;
    SQL.Text := ' SELECT * FROM GES_CABECERAS_S_FAC_NIF WHERE TIPO =:TIPO AND ID_S=:ID_S ';
    ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
    ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
    Open;
  end;

  with QTarifa do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    Open;
  end;

  with QFormaPago do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
    ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
    Open;
  end;

  with QTransportista do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    Open;
  end;

  QMonedas.Open;
  InfoActualiza;
  xDatosBancarios.Open;
  QFacturaCabecera.Open;
  FiltraSerie;
  RefrescaDireccion;
  RefrescaPortes;
  RefrescaxCliente;
  QVerifactu.Open;
end;

procedure TDMFacturas.QCabeceraAfterPost(DataSet: TDataSet);
begin
  DataSet.Refresh;
  InfoActualiza;
  if RecalculaTarifa then
  begin
    DMMain.CambiaTarifaVentas(QCabeceraID_S.AsInteger, QCabeceraTARIFA.AsString, Tarifa_old);
    QCabecera.Refresh;
  end;
  QDetalle.Refresh;
end;

procedure TDMFacturas.QCabeceraAfterScroll(DataSet: TDataSet);
begin
  InfoActualiza;
  RefrescaxCliente;
end;

procedure TDMFacturas.QCabeceraAPLICA_IRPFGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
  if QCabeceraA_IRPF.AsInteger = 0 then
    Text := _('Aplicable a la Base Imponible')
  else
    Text := _('Aplicable al Total con IVA');
end;

procedure TDMFacturas.QCabeceraASIENTOGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
  if QCabeceraESTADO.AsInteger = 0 then
    Text := ''
  else
    Text := IntToStr(QCabeceraASIENTO.AsInteger);
end;

//Interceptar el borrado de registros para esto debe estar NavMain.ConfirminDelete = False
procedure TDMFacturas.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
  if MuestraMensaje('Confirmar', '¿Desea eliminar la factura No. ' + QCabeceraRIG.AsString + ' ?', 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end

end;

procedure TDMFacturas.QCabeceraBeforeEdit(DataSet: TDataSet);
begin
  DMMain.RestingeEdicion(DataSet, QCabeceraESTADO.AsInteger);

  if ((QCabecera.State = dsInsert) or (QCabecera.State = dsEdit)) then
  begin
    QDetalle.Cancel;
    QCabecera.Post;
    QCabecera.Refresh;
    QDetalle.Edit;
  end;

  Empresa := Entorno.Empresa;
  Ejercicio := Entorno.Ejercicio;
  Canal := Entorno.Canal;
  Pais := Entorno.Pais;
  Tarifa := QCabeceraTARIFA.AsString;
  Tercero := xCliente.FieldByName('TERCERO').AsInteger;
  CLIENTE := xCliente.FieldByName('CLIENTE').AsInteger;
  Almacen := QCabeceraALMACEN.AsString;

  MonedaOld := QCabeceraMONEDA.AsString;
  unidades_old := QDetalleUNIDADES.AsFloat;
  FechaOld := QCabeceraFECHA.AsDateTime;
  Editando := True;
  Tarifa_old := QCabeceraTARIFA.AsString;
  Articulo_old := QDetalleARTICULO.AsString;
end;

procedure TDMFacturas.QCabeceraBeforePost(DataSet: TDataSet);
var
  Documentos: string;
begin
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;

  QCabeceraSU_REFERENCIA.AsString := Trim(QCabeceraSU_REFERENCIA.AsString);
  QCabeceraZ_REF_CLIENTE.AsString := Trim(QCabeceraZ_REF_CLIENTE.AsString);
  QCabeceraZ_OBSERVACION.AsString := Trim(QCabeceraZ_OBSERVACION.AsString);

  if (LeeParametro('DOCREFE004', QCabeceraSERIE.AsString) = 'S') and (Trim(QCabeceraSU_REFERENCIA.AsString) <> '') then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT LISTAGG(TIPO || '' '' || EJERCICIO || ''-'' || SERIE || ''/'' || RIG, '','') ' +
          'WITHIN GROUP (ORDER BY RIG) AS DOCUMENTO ' + 'FROM GES_CABECERAS_S ' +
          'WHERE EMPRESA = :EMPRESA AND TIPO = :TIPO AND CLIENTE = :CLIENTE ' +
          'AND SU_REFERENCIA = :SU_REFERENCIA AND ID_S <> :ID_S';

        ParamByName('EMPRESA').Value := QCabeceraEMPRESA.Value;
        ParamByName('TIPO').Value := QCabeceraTIPO.Value;
        ParamByName('CLIENTE').Value := QCabeceraCLIENTE.Value;
        ParamByName('SU_REFERENCIA').Value := QCabeceraSU_REFERENCIA.Value;
        ParamByName('ID_S').Value := QCabeceraID_S.Value;
        Open;
        Documentos := FieldByName('DOCUMENTO').AsString;
      finally
        Free;
      end;

      if (Documentos > '') then
        MuestraMensaje('Documentos', format('Hay otro/s documento/s con la misma referencia para este cliente.'#13#10 +
          '%s', [Documentos]), '', 'Aceptar', 0)
    end;
  end;

  if (DataSet.State = dsInsert) then
    DMMain.Contador_Gen(DataSet, 'ID_GES_CABECERAS_S', 'ID_S'); // ID

  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Text := ' SELECT FIRST 1 EMPRESA FROM GES_CABECERAS_S ' +
        ' WHERE  EMPRESA = :EMPRESA AND EJERCICIO = :EJERCICIO AND ' +
        ' CANAL = :CANAL AND SERIE = :SERIE AND TIPO = :TIPO AND RIG < :RIG AND FECHA > :FECHA ';

      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
      ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
      ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
      ParamByName('TIPO').AsString := 'FAC';
      ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
      ParamByName('FECHA').AsDateTime := Trunc(QCabeceraFECHA.AsDateTime) + 1;
      Open;
      if (FieldByName('EMPRESA').AsInteger > 0) then
        MuestraMensaje('Advertencia', 'CUIDADO. La fecha de la factura es incorrecta', '', 'Aceptar', 0)
    finally
      Free;
    end;
  end;

  if (QCabeceraFECHA_ENTREGA.AsDateTime < QCabeceraFECHA.AsDateTime) then
    ShowMessage(_('CUIDADO. La fecha de entrega de la última factura es menor que la actual.'));

  ComprobarFecha(QCabeceraFECHA_ENTREGA.AsDateTime);

  RecalculaPrecios := False;
  RecalculaTarifa := False;

  if (Editando) then
  begin
    if (QCabeceraTARIFA.AsString <> Tarifa_old) then
    begin
      if (HayCambioIVATarifa(QCabeceraTARIFA.AsString, Tarifa_old)) then
      begin
        if MuestraMensaje('Confirmar', _('ATENCION! Se recalcularán los precios en función la nueva tarifa.'), '',
          'Aceptar', 0) = 1 then
          RecalculaTarifa := True;
      end
      else
      begin
        if MuestraMensaje('Confirmar', _('Desea recalcular los precios en función de la nueva.'), 'Cancelar', 'Aceptar',
          0) = 1 then
          RecalculaTarifa := True;
      end;
    end;
  end;

  // Si se edita se asigna forma de pago SII por trigger
  if ((Entorno.Pais = 'CHL') and (QCabecera.State = dsEdit)) then
    QCabeceraSII_FMA_PAGO.AsInteger := 0;
end;

procedure TDMFacturas.QCabeceraCalcFields(DataSet: TDataSet);
var
  AvisosMensajes, AvisosNotas: string;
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
  QCabeceraTituloAlmacen.AsString := DMMain.DameTitulo('ART_ALMACENES', 'TITULO', 'ALMACEN', '1000', '',
    QCabeceraALMACEN.AsString);
  QCabeceraTituloPorte.AsString := DMMain.DameTitulo('CON_CUENTAS_GES_PORTES', 'TITULO', 'TIPO', '', '',
    QCabeceraTIPO_PORTES.AsInteger);
  DameAvisos(QCabeceraCLIENTE.AsInteger, AvisosMensajes, AvisosNotas);
  QCabeceraAvisosMensajes.AsString := AvisosMensajes;
  QCabeceraAvisosNotas.AsString := AvisosNotas;

  QCabeceraTituloAgente.AsString := DMMain.DameTitulo('VER_AGENTES', 'TITULO', 'AGENTE', '1000', '',
    QCabeceraAGENTE.AsInteger);
end;

procedure TDMFacturas.DameAvisos(CLIENTE: integer; var Mensajes, Notas: string);
var
  ID_CLIENTE: integer;
begin
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      Close;
      SQL.Text := 'SELECT ID_CLIENTE FROM EMP_CLIENTES WHERE CLIENTE=:CLIENTE';
      ParamByName('CLIENTE').AsInteger := CLIENTE;
      Open;
      ID_CLIENTE := FieldByName('ID_CLIENTE').AsInteger;
    finally
      Free;
    end;
  end;

  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      Close;
      SQL.Text := 'SELECT (SELECT MENSAJE ' + ' FROM EMP_AVISOS ' + '  WHERE ' + ' TIPO_OBJETO = ' + QuotedStr('CLI') +
        ' AND  ' + '  ID_OBJETO = :ID_CLIENTE AND ' + ' TIPO_DOCUMENTO = ' + QuotedStr('FAC') + ' AND ' +
        ' ACTIVO = 1), ' + ' (SELECT NOTAS ' + '  FROM EMP_CLIENTES ' + '  WHERE ' + ' ID_CLIENTE = :ID_CLIENTE) ' +
        ' FROM RDB$DATABASE';

      ParamByName('ID_CLIENTE').AsInteger := ID_CLIENTE;
      Open;
      Mensajes := FieldByName('MENSAJE').AsString;
      Notas := FieldByName('NOTAS').AsString;
    finally
      Free;
    end;
  end;
end;

procedure TDMFacturas.QCabeceraCLIENTEChange(Sender: TField);
var
  Saldo: double;
  moneda: string;
begin
  if (not DMMain.ClienteBloqueado(QCabeceraCLIENTE.AsInteger)) then
  begin
    with xCliente do
    begin
      Close;
      Open;
      // Asignamos a EntornoDoc
      Tercero := FieldByName('TERCERO').AsInteger;
      Tarifa := FieldByName('TARIFA').AsString;
      CLIENTE := Sender.AsInteger;
      // Asignamos a la Factura
      QCabeceraTERCERO.Value := Tercero;
      QCabeceraAGENTE.Value := FieldByName('AGENTE').AsInteger;
      QCabeceraDTO_PP.Value := FieldByName('DESCUENTO_PP').AsFloat;
      QCabeceraDTO_CIAL.Value := FieldByName('DESCUENTO_CIAL').AsFloat;
      QCabeceraMONEDA.Value := FieldByName('MONEDA').AsString;
      QCabeceraIDIOMA.Value := FieldByName('IDIOMA').AsString;
      QCabeceraTITULO.Value := FieldByName('TITULO').AsString;
      QCabeceraNOMBRE_COMERCIAL.Value := FieldByName('NOMBRE_COMERCIAL').AsString;
      if (Param_CLIREFE001) then
      begin
        if (Trim(FieldByName('SU_REFERENCIA').AsString) > '') then
          QCabeceraSU_REFERENCIA.AsString := FieldByName('SU_REFERENCIA').AsString;
      end
      else
        QCabeceraSU_REFERENCIA.AsString := '';
      QCabeceraFORMA_PAGO.AsString := FieldByName('FORMA_PAGO').AsString;
      QCabeceraTARIFA.AsString := Tarifa;
      QCabeceraDIRECCION.AsInteger := DameDireccionDefectoVentas(FieldByName('EMPRESA').AsInteger,
        FieldByName('CLIENTE').AsInteger);

      QCabeceraTIPO_IRPF.AsInteger := FieldByName('TIPO_IRPF').AsInteger;
      QCabeceraMODO_IVA.AsInteger := FieldByName('MODO_IVA').AsInteger;
      QCabeceraZ_TIPO_NCF.AsInteger := FieldByName('TIPO_NCF').AsInteger;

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
      if (Entorno.Ejercicio >= 2014) then
        QCabeceraRECC.AsInteger := FieldByName('RECC').AsInteger
      else
        QCabeceraRECC.AsInteger := 0;

      // Controlamos si esta o no bloqueado y mostramos el aviso YA
      if (FieldByName('NO_ALB_FAC').AsInteger = 1) then
        MuestraMensaje('Cliente Bloqueado', _('No se pueden realizar ventas a este cliente, cliente bloqueado.'), '',
          'Aceptar', 0)
    end;

    DMMain.MuestraAviso('CLI', xCliente.FieldByName('ID_CLIENTE').AsInteger, QCabeceraTIPO.AsString);

    if (xCliente.FieldByName('TIPO_PORTES').AsInteger = 0) then
      ActualizaPorteSegunZona;

    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT BANCO FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = :TERCERO AND DIRECCION = :DIRECCION';
        ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
        ParamByName('DIRECCION').AsInteger := QCabeceraDIRECCION.AsInteger;
        Open;
        QCabeceraBANCO.AsInteger := FieldByName('BANCO').AsInteger;
      finally
        Free;
      end;
    end;

    DamePorIRPF;

    DMMain.SaldoAnticipo('CLI', QCabeceraCLIENTE.AsInteger, Entorno.FechaTrabSH, Saldo, moneda);
    if (Saldo > 0) then
      ShowMessage(_('El cliente tiene anticipos por liquidar.'));

{$IFNDEF Debug}
    // Si el pais es Chile asignamos el tipo de giro por defecto
    if ((Entorno.Pais = 'CHL') and (QCabecera.State = dsInsert)) then
    begin
      QCabeceraCODIGO_GIRO_CLIENTE.AsInteger := DMMain.DameGiro('CLI', QCabeceraEMPRESA.AsInteger,
        QCabeceraCLIENTE.AsInteger);
      // if (QCabeceraCODIGO_GIRO_CLIENTE.AsInteger > 0) then
      // QCabeceraTITULO_GIRO_CLIENTE.AsString := DMMain.DameTituloCodigoGiro(QCabeceraCODIGO_GIRO_CLIENTE.AsInteger);
    end;
{$ENDIF}
  end
  else
    QCabecera.Cancel;

  RefrescaDireccion;
  RefrescaPortes;
  RefrescaxCliente;
end;

procedure TDMFacturas.QCabeceraCONTACTOChange(Sender: TField);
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

procedure TDMFacturas.Devuelve(SerieDestino: string);
var
  IdDevolucion: integer;
begin
  if (QCabeceraESTADO.AsInteger = 6) then
    ShowMessage(_('No se puede devoler una autofactura'))
  else
  begin
    with spDevuelveFactura do
    begin
      ParamByName('EMPRESA').Value := QCabeceraEMPRESA.Value;
      ParamByName('EJERCICIO').Value := QCabeceraEJERCICIO.Value;
      ParamByName('CANAL').Value := QCabeceraCANAL.Value;
      ParamByName('SERIE').Value := SerieDestino;
      ParamByName('RIG').Value := QCabeceraRIG.Value;
      ParamByName('ENTRADA').Value := Entorno.Entrada;
      ParamByName('FECHA').Value := Entorno.FechaTrab;
      ParamByName('ID_S').Value := QCabeceraID_S.Value;
      try
        ExecProc;
        IdDevolucion := ParamByName('ID_S_DEVOLUCION').AsInteger;
        if Transaction.Active then
          Transaction.Commit;
      except
        on E: Exception do
          MuestraMensaje('Error', _('Error al Tratar de devolver la Factura ') + #13#10 + E.Message, '', 'Aceptar', 0);
      end;
    end;

    if IdDevolucion > 0 then
      Refrescar(QCabecera, 'ID_S', IdDevolucion);
  end;
end;

procedure TDMFacturas.DamePorIRPF;
var
  base: byte;
begin
  with xTipoIRPF do
  begin
    QCabeceraP_RETENCION.AsFloat := FieldByName('P_IRPF').AsFloat;
    base := FieldByName('BASE').AsInteger;
  end;

  if (base = 0) then
    QCabeceraAPLICA_IRPF.AsString := _('Aplicable a la Base Imponible')
  else
    QCabeceraAPLICA_IRPF.AsString := _('Aplicable al Total con IVA');
end;

procedure TDMFacturas.RefrescaDireccion;
begin
  with xDirecciones do
  begin
    Close;
    ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
    ParamByName('DIRECCION').AsInteger := QCabeceraDIRECCION.AsInteger;
    Open;
  end;
end;

procedure TDMFacturas.RefrescaxCliente;
begin
  with xCliente do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
    ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
    ParamByName('CLIENTE').AsInteger := QCabeceraCLIENTE.AsInteger;
    Open;
  end;
end;

procedure TDMFacturas.RefrescaAvisos;
begin
  with xAvisos do
  begin
    Close;
    ParamByName('ID_CLIENTE').AsInteger := xClienteID_CLIENTE.AsInteger;
    Open;
  end;
end;

procedure TDMFacturas.RefrescaPortes;
begin
  with QPortes do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
    ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
    Open;
  end;
end;

procedure TDMFacturas.RefrescaIRPF;
begin
  with xTipoIRPF do
  begin
    Close;
    ParamByName('PAIS').AsString := Entorno.Pais;
    ParamByName('TIPO_IRPF').AsInteger := QCabeceraTIPO_IRPF.AsInteger;
    Open;
  end;

  DamePorIRPF;
end;

procedure TDMFacturas.ActualizaPorteSegunZona;
var
  Zona: string;
  CodigoPostal: string;
  Importe, ImporteReembolso: double;
  TipoEfectoFacturae: integer;
begin
  // Obtengo codigo postal de direccion
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Text := ' SELECT L.CODIGO_POSTAL FROM SYS_TERCEROS_DIRECCIONES D ' +
        ' JOIN SYS_LOCALIDADES L ON D.ID_LOCAL = L.ID_LOCAL  WHERE D.TERCERO = :TERCERO AND ' +
        ' D.DIRECCION = :DIRECCION ';

      ParamByName('TERCERO').Value := QCabeceraTERCERO.Value;
      ParamByName('DIRECCION').Value := QCabeceraDIRECCION.Value;
      Open;
      CodigoPostal := FieldByName('CODIGO_POSTAL').AsString;
    finally
      Free;
    end;
  end;

  with DameQueryRO(nil, DMMain.DB) do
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
      ParamByName('ZONA').AsString := xCliente.FieldByName('ZONA').AsString;
      ParamByName('CODIGO_POSTAL').AsString := CodigoPostal;
      Open;
      Zona := Trim(FieldByName('ZONA').AsString);
      Importe := FieldByName('IMPORTE').AsFloat;
      ImporteReembolso := FieldByName('IMPORTE_RMB').AsFloat;
    finally
      Free;
    end;
  end;

  if ((Importe <> 0) or (ImporteReembolso <> 0)) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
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
        Open;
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

procedure TDMFacturas.QCabeceraDIRECCIONChange(Sender: TField);
begin
  if not(QCabeceraTERCERO.IsNull) then
  begin
    with xDirecciones do
    begin
      Close;
      Open;
    end;

    if (xDirecciones.FieldByName('DIR_TRANSPORTISTA').AsInteger <> 0) then
      QCabeceraTRANSPORTISTA.AsInteger := xDirecciones.FieldByName('DIR_TRANSPORTISTA').AsInteger
    else
      QCabeceraTRANSPORTISTA.AsInteger := xCliente.FieldByName('TRANSPORTISTA').AsInteger;
  end;

  if (xCliente.FieldByName('TIPO_PORTES').AsInteger = 0) then
  begin
    QCabeceraTIPO_PORTES.AsInteger := 0;
    ActualizaPorteSegunZona;
  end;

  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT BANCO FROM SYS_TERCEROS_DIRECCIONES WHERE TERCERO = :TERCERO AND DIRECCION = :DIRECCION';
      ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
      ParamByName('DIRECCION').AsInteger := QCabeceraDIRECCION.AsInteger;
      Open;
      QCabeceraBANCO.AsInteger := FieldByName('BANCO').AsInteger;
    finally
      Free;
    end;
  end;

  if (QCabecera.State = dsInsert) and param_VENCONT001 then
  begin
    // Seleccino de contacto
    // El primero de la direccion o el primero sin direccino asignada.
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Add(' SELECT 1 ORDEN, C.CONTACTO, C.DIRECCION, D.DIRECCION ');
        SQL.Add(' FROM SYS_TERCEROS_CONTACTOS C ');
        SQL.Add(' JOIN SYS_TERCEROS_DIRECCIONES D ON C.TERCERO = D.TERCERO AND C.DIRECCION = D.DIRECCION ');
        SQL.Add(' WHERE ');
        SQL.Add(' C.TERCERO = :TERCERO AND ');
        SQL.Add(' C.DIRECCION = :DIRECCION ');
        SQL.Add(' UNION ');
        SQL.Add(' SELECT 2 ORDEN, C.CONTACTO, C.DIRECCION, 0 ');
        SQL.Add(' FROM SYS_TERCEROS_CONTACTOS C ');
        SQL.Add(' WHERE ');
        SQL.Add(' C.TERCERO = :TERCERO AND ');
        SQL.Add(' C.DIRECCION = 0 ');
        ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
        ParamByName('DIRECCION').AsInteger := QCabeceraDIRECCION.AsInteger;
        Open;
        QCabeceraCONTACTO.AsInteger := FieldByName('CONTACTO').AsInteger;
      finally
        Free;
      end;
    end;
  end;
end;

procedure TDMFacturas.QCabeceraDTO_PPChange(Sender: TField);
begin
  if ((QCabeceraDTO_PP.AsFloat <> 0) and (Trim(QCabeceraFORMA_PAGO.AsString) > '')) then
    if DMMain.DameTitulo('CON_CUENTAS_GES_FP', 'PRONTO_PAGO', 'FORMA_PAGO', '1110', '', QCabeceraFORMA_PAGO.AsString) = '0'
    then
    begin
      QCabecera.Cancel;
      MuestraMensaje('Advertencia', 'La forma de pago no admite descuento pronto pago', '', 'Aceptar', 0);
    end;
end;

procedure TDMFacturas.QCabeceraNewRecord(DataSet: TDataSet);
var
  CLIENTE: integer;
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraSERIE.AsString := Serie;
  QCabeceraTIPO.AsString := 'FAC';
  QCabeceraFECHA.AsDateTime := Entorno.FechaTrab;
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;
  QCabeceraMONEDA.AsString := Entorno.moneda;
  QCabeceraALMACEN.AsString := DMMain.DameAlmacenDocumento('FAC', Entorno.Serie);
  QCabeceraCAMPANYA.AsInteger := 0;
  QCabeceraDEVOLUCION.AsInteger := 0;
  QCabeceraSIN_DETALLE.AsInteger := 0;
  QCabeceraTARIFA.AsString := Entorno.TarifaDefecto;
  QCabeceraPOR_FINANCIACION.AsFloat := 0;
  QCabeceraP_RETENCION.AsFloat := 0;
  QCabeceraID_S.AsInteger := 0;
  QCabeceraFECHA_ENTREGA.AsDateTime := Entorno.FechaTrab;
  QCabeceraTIPO_PORTES.AsInteger := 0;
  QCabeceraPOR_PORTES.AsFloat := 0;
  QCabeceraI_PORTES.AsFloat := 0;
  QCabeceraCAMBIO_FIJO.AsInteger := 0;
  QCabeceraTIPO_LINEA_KRI.AsInteger := 0; { dji lrk kri }
  QCabeceraRECC.AsInteger := 0;
  QCabeceraPORTES.AsInteger := 0;
  QCabeceraINVERSION_SUJETO_PASIVO.AsInteger := 0;
  QCabeceraPOR_PROPINA.AsFloat := 0;
  QCabeceraPROYECTO.AsInteger := StrToIntDef(LeeParametro('DOCVPRY001', Entorno.Serie), 0);
  QCabeceraID_DEV.AsInteger := 0;
  QCabeceraSIN_RECIBOS.AsInteger := 0;
  QCabeceraFECHA_CON.AsDateTime := Entorno.FechaTrab;
  QCabeceraCOD_MOTIVO_ABONO.AsInteger := 0;

  // Datos SII Chile
  QCabeceraFOLIO.AsInteger := 0;
  QCabeceraTIPO_DOC_TRIBUTARIO.AsString := LeeParametro('FACDTED001', Entorno.Serie);
  QCabeceraSII_FMA_PAGO.AsInteger := 0;
  // QCabeceraTIPO_VENTA.AsInteger := TipoVenta;
  // QCabeceraCODIGO_GIRO_EMPRESA.AsInteger := CodigoGiroEmpresa;
  QCabeceraINDSERVICIO.AsInteger := 0;
  // El tipo documento referencia es obligatorio y ponemos por defecto el de la factura electronica
  QCabeceraVALOR_UNIDAD_FOMENTO.AsFloat := 0;

  // Facturacion Bolivia
  QCabeceraSFV_AUTORIZACION.AsString := '';
  QCabeceraSFV_CODIGO_CONTROL.AsString := '';

  CLIENTE := StrToIntDef(LeeParametro('FACCLIE001', Entorno.Serie), 0);
  if (CLIENTE <> 0) then
    QCabeceraCLIENTE.AsInteger := CLIENTE;
  QCabeceraDTO_PP.AsFloat := 0;
  QCabeceraDTO_CIAL.AsFloat := 0;
  QCabeceraVALOR_CAMB_FIJO.AsFloat := 0;

  Editando := False;
  Tarifa_old := '';

end;

procedure TDMFacturas.QCabeceraREGISTROGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
  if QCabeceraESTADO.AsInteger = 0 then
    Text := ' '
  else
    Text := IntToStr(QCabeceraREGISTRO.AsInteger);
end;

procedure TDMFacturas.QCabeceraRIC_FACGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
  if QCabeceraESTADO.AsInteger = 0 then
    Text := ' '
  else
    Text := IntToStr(QCabeceraASIENTO.AsInteger);
end;

procedure TDMFacturas.QCabeceraTIPO_IRPFChange(Sender: TField);
begin
  RefrescaIRPF;
end;

procedure TDMFacturas.QDetalleAfterDelete(DataSet: TDataSet);
begin
  Graba(DataSet);
  if (HayDatosDetalle(QCabeceraID_S.AsInteger)) then
  begin
    if (ConPromociones) then
    begin
      CierraAbreDet;
    end
    else
      QDetalle.Refresh;
  end
  else
  begin
    QDetalle.Close;
    QDetalle.Open;
  end;
end;

procedure TDMFacturas.QDetalleAfterOpen(DataSet: TDataSet);
begin
  QDetallesCostes.Open;
  xCuentaArticulo.Open;
  RellenaDatosLinea(OldLinea);
end;



procedure TDMFacturas.RellenaDatosOldLinea;
begin
  RellenaDatosLinea(OldLinea);
end;

procedure TDMFacturas.xClienteAfterOpen(DataSet: TDataSet);
begin
  xAvisos.Open;
  with xDireccion_Cliente do
  begin
    Close;
    ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.Value;
    ParamByName('DIRECCION').AsInteger := QCabeceraDIRECCION.Value;
    Open;
  end;

  with xDireccionFiscal do
  begin
    Close;
    ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.Value;;
    Open;
  end;
  xDatosBancarios.Open;
end;

procedure TDMFacturas.xClienteID_CLIENTEChange(Sender: TField);
begin
  RefrescaAvisos;
end;

procedure TDMFacturas.RellenaDatosLinea(Linea: TStrings);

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
    AddField(Linea, 'DIRECCION_ENTREGA');
    AddField(Linea, 'TITULO_IDIOMA');
    AddField(Linea, 'COSTE_ADICIONAL');
    AddField(Linea, 'TIPO_UNIDAD_LOGISTICA');
    // AddField(Linea, 'ID_UBICACION');
    AddField(Linea, 'ID_LOTE');
  end;
end;

procedure TDMFacturas.PedirCentroCoste;
var
  ID: integer;
begin
  // Grabo datos antes de pedir centro de coste
  if (QCabecera.State in [dsEdit, dsInsert]) then
    QCabecera.Post;
  if (QDetalle.State in [dsEdit, dsInsert]) then
    QDetalle.Post;

  if ((QCabeceraESTADO.AsInteger = 0) and ((QDetalle.RecordCount = 0) or (xCuentaArticuloCENTRO_COSTE.AsInteger = 1)))
  then
  begin
    // Paso los centros de coste a una tabla temporal
    with spTraspasaCentroCoste do
    begin
      ParamByName('EMPRESA').Value := QCabeceraEMPRESA.Value;
      ParamByName('EJERCICIO').Value := QCabeceraEJERCICIO.Value;
      ParamByName('CANAL').Value := QCabeceraCANAL.Value;
      ParamByName('SERIE').Value := QCabeceraSERIE.Value;
      ParamByName('TIPO').Value := QCabeceraTIPO.Value;
      ParamByName('RIG').Value := QCabeceraRIG.Value;
      ParamByName('LINEA').Value := QDetalleLINEA.Value;
      ParamByName('MODO').Value := 0;
      ParamByName('ID_TMP').Value := 0;
      try
        ExecProc;
        ID := ParamByName('ID').AsInteger;
        if Transaction.Active then
          Transaction.Commit;
      except
        on E: Exception do
          MuestraMensaje('Error', _('Error al traspasar centro de coste ') + #13#10 + E.Message, 'Aceptar', '', 0);
      end;
    end;

    // esto no esta QDetalleP_IMPUESTO_ADICIONAL en Max es el formulario UFMDigitosCoste
    // TFMDigitosCoste.Create(Self).Muestra(id, xCuentaArticuloCTA_VENTAS.AsString);

    // Paso los centros de coste desde la tabla temporal
    with spTraspasaCentroCoste do
    begin
      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
      ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
      ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
      ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
      ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
      ParamByName('LINEA').AsInteger := QDetalleLINEA.AsInteger;
      ParamByName('MODO').AsInteger := 1;
      ParamByName('ID_TMP').AsInteger := ID;
      try
        ExecProc;
        if Transaction.Active then
          Transaction.Commit;
      except
        on E: Exception do
          MuestraMensaje('Error', _('Error al traspasar centro de coste ') + #13#10 + E.Message, 'Aceptar', '', 0);
      end;
    end;
  end;
end;

procedure TDMFacturas.QDetalleAfterPost(DataSet: TDataSet);
var
  i, UnidadesEnteras: integer;
begin
  GrabaDetalle(DataSet);

  { if (((xArticulos.FieldByName('ANTICIPO').AsInteger = 1) or (xArticulos.FieldByName('ANTICIPO_CONTADO').AsInteger = 1))
    and (Articulo_old <> QDetalleARTICULO.AsString)) then
    if ((xArticulos.FieldByName('ANTICIPO_PREG_DATOS').AsInteger = 1) and (QDetalleUNIDADES.AsFloat > 0)) then
    begin //esto es UFMDatosAnticipo  que no esta creado en MaxFactu
    QDetalle.Edit;
    EditarDatosAnticipo(Self, DSQDetalle, QMDetalleFECHA_ANTICIPO, QMDetalleCTA_PAGO_ANTICIPO);
    end
    else if (QDetalleUNIDADES.AsFloat < 0) then
    begin
    RelacionaAnticipo(Self, DSQMDetalle, QMDetallePRECIO, EntornoDoc.Cliente, QMDetalleID_DETALLES_S.AsInteger);
    end; }

  // Acá tengo que ver si la cuenta tiene Centro de Costos.
  if (QDetalleCENTRO_COSTE.AsInteger = 0) then
    PedirCentroCoste;
  QDetallesCostes.Close;
  QDetallesCostes.Open;

  // esto tampoco esta en MAX
  // Abro ventana de datos fitosanitarios si el articulo está marcado.
  { if (xArticulos.Active) then
    begin
    if (xArticulos.FieldByName('TIPO_REGISTRO_FITOSANITARIO').AsString <> 'Z') then
    begin
    FMMain.EjecutaAccion(FMMain.ARegistroFitosanitario);
    with FMRegistroFitosanitario do
    begin
    AsignaDocumento('ALB', QMDetalle.FieldByName('ID_DETALLES_S').AsInteger);
    Hide;
    ShowModal;
    end;
    end;
    end; }

  if (QDetalleREQUIERE_LOTE_SIMPLE.AsInteger = 1) and (QDetalleUNIDADES.AsFloat > 1) then
  begin
    if MuestraMensaje('Confirmar', _('¿Desea dividir las unidades en lineas diferentes?'), '', 'Aceptar', 0) = 1 then
    begin
      UnidadesEnteras := Trunc(QDetalleUNIDADES.AsFloat);

      with qActualizaUnidades do
      begin
        Close;
        ParamByName('ID_DETALLES_S').Value := QDetalleID_DETALLES_S.Value;
        ExecSQL;
        if Transaction.Active then
          Transaction.CommitRetaining; // Recomendado: mantiene la transacción abierta
      end;

      QDetalle.Refresh;
      Dec(UnidadesEnteras);

      { for i := UnidadesEnteras downto 1 do
        DuplicarLinea; }
    end;
  end;

  RellenaDatosLinea(OldLinea);
end;

procedure TDMFacturas.QDetalleAfterScroll(DataSet: TDataSet);
begin
  LiquidoAnt := QDetalleLIQUIDO.AsFloat;
  RellenaDatosLinea(OldLinea);
end;

procedure TDMFacturas.BusquedaArticulo(Descripcion: string);
var
  evt: TFieldNotifyEvent;
begin
  evt := QDetalleARTICULO.OnChange;
  try
    QDetalleARTICULO.OnChange := nil;
    QDetalleARTICULO.AsString := DMMain.BusquedaArticulo(Descripcion, QCabeceraALMACEN.AsString,
      QCabeceraCLIENTE.AsInteger, QDetalleNSERIE);
    NumSerie := True;
  finally
    QDetalleARTICULO.OnChange := evt;
  end;
end;

procedure TDMFacturas.QDetalleARTICULOChange(Sender: TField);
var
  MostrarUdsExt, Baja: Boolean;

begin
  QDetalleTITULO.AsString := DMMain.DameTitulo('ART_ARTICULOS', 'TITULO_LARGO', 'ARTICULO', '1000', '',
    QDetalleARTICULO.AsString);

  // Si no existe el articulo lo busco en otras tablas (Cod. Barra, Nro. Serie, Cod. Cliente)
  if (DMMain.DameIdArticulo(Sender.AsString) <= 0) then
    BusquedaArticulo(Sender.AsString);

  if (not DMMain.ArticuloBloqueado(QDetalleARTICULO.AsString, 'FAC')) then
  begin
    QDetalleID_A.AsInteger := 0;
    QDetalleID_C_A.AsInteger := 0;

    xArticulos.Close;
    xArticulos.Open;

    Baja := (xArticulos.FieldByName('BAJA').AsInteger = 1);
    if Baja then
      raise Exception.Create(_('El articulo esta dado de baja'));

    QDetalleTITULO.AsString := xArticulos.FieldByName('TITULO_LARGO').AsString;
    QDetalleALFA_1.AsString := xArticulos.FieldByName('ALFA_1').AsString;
    QDetalleALFA_2.AsString := xArticulos.FieldByName('ALFA_2').AsString;
    QDetalleALFA_3.AsString := xArticulos.FieldByName('ALFA_3').AsString;
    QDetalleALFA_4.AsString := xArticulos.FieldByName('ALFA_4').AsString;
    QDetalleALFA_5.AsString := xArticulos.FieldByName('ALFA_5').AsString;
    QDetalleALFA_6.AsString := xArticulos.FieldByName('ALFA_6').AsString;
    QDetalleALFA_7.AsString := xArticulos.FieldByName('ALFA_7').AsString;
    QDetalleALFA_8.AsString := xArticulos.FieldByName('ALFA_8').AsString;
    QDetalleDECIMALES_UNIDADES.AsInteger := DMMain.DameDecimalesUnidad(xArticulos.FieldByName('UNIDADES').AsString);
    QDetalleCONTROL_STOCK.AsInteger := xArticulos.FieldByName('CONTROL_STOCK').AsInteger;

    if (xArticulos.FieldByName('PROYECTO').AsInteger <> 0) then
      QDetallePROYECTO.AsInteger := xArticulos.FieldByName('PROYECTO').AsInteger;

    with xCliente do
    begin
      Close;
      Open;
      Tarifa := QCabeceraTARIFA.AsString;
      CLIENTE := QCabeceraCLIENTE.AsInteger;
    end;
    // Solo muestra la ventana de unidades extendidas al pulsar el boton en el FM
    MostrarUdsExt := (DMMain.EstadoKri(21) = 0);

    // Solo muestra la ventana de unidades extendidas al pulsar el boton en el FM
    // CambiaUnidadesExt(Sender, False, MostrarUdsExt); // delfos

    QDetalleCOSTE_ADICIONAL.AsFloat := xArticulos.FieldByName('COSTE_ADICIONAL').AsFloat;

    QDetallePESO_TOTAL.AsFloat := QDetallePESO.AsFloat * QDetalleUNIDADES.AsFloat;
    QDetalleSIGNO_UNIDADES.AsString := xArticulos.FieldByName('SIGNO').AsString;

    // Calcular la comision de acuerdo al cliente, articulo, familia, agrupacion
    with spComisionAgente do
    begin
      ParamByName('EMPRESA').Value := Entorno.Empresa;
      ParamByName('EJERCICIO').Value := Entorno.Ejercicio;
      ParamByName('CANAL').Value := Entorno.Canal;
      ParamByName('AGENTE').Value := QCabeceraAGENTE.Value;
      ParamByName('CLIENTE').Value := CLIENTE;
      ParamByName('ARTICULO').Value := Sender.AsString;
      ParamByName('P_COSTE').Value := 0;
      ParamByName('P_VENTA').Value := 0;
      try
        ExecProc;
        QDetalleCOMISION.AsFloat := ParamByName('P_COMISION').AsFloat;
        QDetalleCOMISION_LINEAL.AsFloat := ParamByName('COMISION_LINEAL').AsFloat;
        if Transaction.Active then
          Transaction.Commit;
      except
        on E: Exception do
          MuestraMensaje('Error', _('Error obteniendo comision del agente ') + #13#10 + E.Message, 'Aceptar', '', 0);
      end;
    end;

    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Add(' SELECT TIPO_IVA, ID_A, ID_C_A, DISPONIBILIDAD, TIPO_IMPUESTO_ADICIONAL ');
        SQL.Add(' FROM CON_CUENTAS_GES_ART ');
        SQL.Add(' WHERE ');
        SQL.Add(' EMPRESA = :EMPRESA AND ');
        SQL.Add(' EJERCICIO = :EJERCICIO AND ');
        SQL.Add(' CANAL = :CANAL AND ');
        SQL.Add(' ARTICULO = :ARTICULO ');
        ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
        ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
        ParamByName('CANAL').AsInteger := Entorno.Canal;
        ParamByName('ARTICULO').AsString := Sender.AsString;
        Open;

        if (FieldByName('ID_C_A').AsInteger = 0) then
          raise Exception.Create(_('No se ha podido encontrar el artículo en el ejercicio'));

        QDetalleID_A.AsInteger := FieldByName('ID_A').AsInteger;
        QDetalleID_C_A.AsInteger := FieldByName('ID_C_A').AsInteger;
        QDetalleTIPO_IMPUESTO_ADICIONAL.AsInteger := FieldByName('TIPO_IMPUESTO_ADICIONAL').AsInteger;
        QDetalleTIPO_IVA.AsInteger := FieldByName('TIPO_IVA').AsInteger;

        // Para Chile - Si es factura exenta, el tipo de IVA sera cero
        if ((Entorno.Pais = 'CHL') and (QCabeceraTIPO_DOC_TRIBUTARIO.AsString = '34')) then
          QDetalleTIPO_IVA.AsInteger := 0;

        { if Entorno.VerSoloArticulosDisponibles then
          if (not(FieldByName('DISPONIBILIDAD').AsInteger in [1, 2])) then
          QDetalle.Cancel; }  // delfos

      finally
        Free;
      end;
    end;

    QDetalleTITULO_IDIOMA.AsString := DMMain.DameTituloIdiomaArticulo(QDetalleID_A.AsInteger, QCabeceraIDIOMA.AsString);

    if ((xArticulos.FieldByName('ANTICIPO').AsInteger = 1) or (xArticulos.FieldByName('ANTICIPO_CONTADO').AsInteger = 1))
    then
      QDetalleTIPO_LINEA.AsString := 'ANT'
    else if (QDetalleTIPO_LINEA.AsString = 'ANT') then
    begin
      QDetalleTIPO_LINEA.AsString := 'NOR';
      QDetalleFECHA_ANTICIPO.Clear;
      QDetalleCTA_PAGO_ANTICIPO.AsString := ' ';
    end;

    if ( { REntorno.PVP_Ud_Sec and } (xArticulos.FieldByName('PVP_POR_UD_SECUNDARIA').AsInteger = 1)) then
      QDetalleAPLICA_UNIDADES_SECUNDARIAS.AsInteger := 1;

    // Unidad Logistica
    if (QDetalle.State in [dsEdit, dsInsert]) then
    begin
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
          ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
          ParamByName('ARTICULO').AsString := QDetalleARTICULO.AsString;
          Open;
          QDetalleTIPO_UNIDAD_LOGISTICA.AsString := FieldByName('TIPO').AsString;
          QDetalleUNIDADES.AsFloat := FieldByName('UNIDADES').AsFloat;
        finally
          Free;
        end;
      end;
    end;

    // Si calcula el peso segun las unidades secundarias
    if param_VENUSEC001 and (QDetalleAPLICA_UNIDADES_SECUNDARIAS.AsInteger = 1) then
      QDetallePESO.AsFloat := xArticulos.FieldByName('PESO').AsFloat * QDetalleUNIDADES_SEC.AsFloat *
        QDetalleUNIDADES_LOGISTICAS.AsFloat { dji }
    else
      QDetallePESO.AsFloat := xArticulos.FieldByName('PESO').AsFloat * xArticulos.FieldByName('FACTOR_UNIDAD').AsFloat;

    QDetallePESO_TOTAL.AsFloat := QDetallePESO.AsFloat * QDetalleUNIDADES_LOGISTICAS.AsFloat;

    { if Param_VENULKG001 and (QDetalleTIPO_UNIDAD_LOGISTICA.AsString = 'KG') then
      begin
      FlagModificandoUnidades := True;
      try
      QDetalleUNIDADES.AsFloat := QDetallePESO.AsFloat * 1;
      QDetallePESO_TOTAL.AsFloat := QDetalleUNIDADES.AsFloat;
      finally
      FlagModificandoUnidades := False;
      end;
      end; } // delfos

    { if Param_VENARTU001 and (QDetalleARTICULO.AsString = Entorno.ArtTextoLibre) then
      QDetalleUNIDADES.AsInteger := 0; }

    DMMain.MuestraAviso('ART', xArticulos.FieldByName('ID_A').AsInteger, QCabeceraTIPO.AsString);

    if (Param_FACLSIM001) then
    begin
      QDetalleLOTE_SIMPLE.AsString := DMMain.DameLoteSimple(QDetalleARTICULO.AsString, QCabeceraFECHA.AsDateTime);
    end;

    if ((DMMain.EstadoKri(420) = 1) and (Trim(QDetalleARTICULO.AsString) > '')) then
    begin
      with DameQueryRO(nil, DMMain.DB) do
      begin
        try
          SQL.Text :=
            'SELECT CUENTA FROM C_DAME_CUENTA_ART_VENTA(:ID_C_A, :SERIE, :PROYECTO, :ABONO, :DEVOLUCION, :GRUPO_CUENTAS)';
          ParamByName('ID_C_A').AsInteger := QDetalleID_C_A.AsInteger;
          ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
          ParamByName('PROYECTO').AsInteger := QCabeceraPROYECTO.AsInteger;
          ParamByName('ABONO').AsInteger := QCabeceraSIN_DETALLE.AsInteger;
          ParamByName('DEVOLUCION').AsInteger := QCabeceraDEVOLUCION.AsInteger;
          ParamByName('GRUPO_CUENTAS').AsInteger := xCliente.FieldByName('GRUPO_CUENTAS').AsInteger;
          Open;
          QDetalleCUENTA.AsString := FieldByName('CUENTA').AsString;
        finally
          Free;
        end;
      end;
    end
    else
      QDetalleCUENTA.AsString := '';

    // Asignamos Almacen por defecto
    AlmacenDefecto := DMMain.DameAlmacenDefectoArticulo(QDetalleARTICULO.AsString);
    if (AlmacenDefecto <> '') then
      QDetalleALMACEN.AsString := AlmacenDefecto
    else
      QDetalleALMACEN.AsString := QCabeceraALMACEN.AsString;
  end
  else
    QDetalle.Cancel;
end;

procedure TDMFacturas.QDetalleBeforeClose(DataSet: TDataSet);
begin
  xArticulos.Close;
  QDetallesCostes.Close;
  xCuentaArticulo.Close;
end;

procedure TDMFacturas.QDetalleBeforeDelete(DataSet: TDataSet);
begin
  ConPromociones := TienePromociones(QDetalleID_DETALLES_S.AsInteger);
end;

procedure TDMFacturas.QDetalleBeforeEdit(DataSet: TDataSet);
begin
  // DMMain.RestingeEdicion(DataSet, QCabeceraESTADO.AsInteger); //delfos

  if ((QCabecera.State = dsInsert) or (QCabecera.State = dsEdit)) then
  begin
    QDetalle.Cancel;
    QCabecera.Post;
    QCabecera.Refresh;
    QDetalle.Edit;
  end;

  Tarifa := QCabeceraTARIFA.AsString;
  Tercero := xCliente.FieldByName('TERCERO').AsInteger;
  CLIENTE := xCliente.FieldByName('CLIENTE').AsInteger;
  Almacen := QCabeceraALMACEN.AsString;

  MonedaOld := QCabeceraMONEDA.AsString;
  unidades_old := QDetalleUNIDADES.AsFloat;
  FechaOld := QCabeceraFECHA.AsDateTime;
  Editando := True;
  Tarifa_old := QCabeceraTARIFA.AsString;
  Articulo_old := QDetalleARTICULO.AsString;
end;

procedure TDMFacturas.QDetalleBeforeInsert(DataSet: TDataSet);
begin
  // DMMain.RestingeEdicion(DataSet, QCabeceraESTADO.AsInteger);//delfos
  Articulo_old := '';
end;

procedure TDMFacturas.QDetalleBeforePost(DataSet: TDataSet);
var
  HayStock: integer;
  { RiesgoDisponible, } RiesgoAut, RiesgoAct, RiesgoPed, RLinea: double;
  pot10: extended;
  P_IVA: real;
  MaximoDescuento, DescuentoLineaCondicion: double;
  s: string;
begin
  // Comprobación de, si es un número de serie, sea siempre una unidad
  if (QDetalleNSERIE.AsString <> '') then
    if ((QDetalleUNIDADES.AsFloat <> 1) and (QDetalleUNIDADES.AsFloat <> -1)) then
      raise Exception.Create(_('No se puede vender más de una unidad de un artículo serializado'));

  // DIFO - Obtengo descuento segun condiciones. Es un descuento valido a pesar de con cumplir con MaximoDescuento (Parametro DOCDESC001).
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Add(' SELECT * FROM G_PRECIO_VENTA_MONEDA(:EMPRESA, :CLIENTE, :ARTICULO, :TARIFA, :FECHA, :EJERCICIO, :CANAL, ');
      SQL.Add(' :UNIDADES_EXT, :PRECIOP, :UNIDADES, :MONEDA, :ID_A, :UNIDADES_OLD, :IDIOMA, :TIPO_LINEA, :ID_P_OLD, :ALMACEN, :FACTOR) ');
      ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
      ParamByName('CLIENTE').AsInteger := CLIENTE;
      ParamByName('ARTICULO').AsString := QDetalleARTICULO.AsString;
      ParamByName('TARIFA').AsString := Tarifa;
      ParamByName('FECHA').AsDateTime := QCabeceraFECHA.AsDateTime;
      ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
      ParamByName('CANAL').AsInteger := Entorno.Canal;
      ParamByName('UNIDADES_EXT').AsFloat := QDetalleUNIDADES_EXT.AsFloat;
      ParamByName('PRECIOP').AsFloat := 0;
      ParamByName('UNIDADES').AsFloat := QDetalleUNIDADES.AsFloat;
      ParamByName('MONEDA').AsString := QCabeceraMONEDA.AsString;
      ParamByName('ID_A').AsInteger := QDetalleID_A.AsInteger;
      ParamByName('UNIDADES_OLD').AsFloat := 0;
      ParamByName('IDIOMA').AsString := QCabeceraIDIOMA.AsString;
      ParamByName('TIPO_LINEA').AsString := QDetalleTIPO_LINEA.AsString;
      ParamByName('ID_P_OLD').AsInteger := 0;
      ParamByName('FACTOR').AsFloat := QCabeceraVALOR_CAMB_FIJO.AsFloat;
      Open;
      DescuentoLineaCondicion := FieldByName('DESCUENTO').AsFloat;
    finally
      Free;
    end;
  end;

  MaximoDescuento := StrToFloatDef(LeeParametro('DOCDESC001', Serie), -1);
  if (MaximoDescuento > DescuentoLineaCondicion) then
    DescuentoLineaCondicion := MaximoDescuento;

  if (MaximoDescuento >= 0) then
  begin
    if (QDetalleDESCUENTO.AsFloat > DescuentoLineaCondicion) then
      raise Exception.Create(format(_('El descuento no puede ser mayor a %f'), [DescuentoLineaCondicion]));
  end;

  Muestra_InfoStock := True;

  if (param_FACNOST001) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT HAY_STOCK FROM G_VENTAS_CONTROLA_STOCK_NEG(:EMPRESA,:CANAL,:ALMACEN,:ARTICULO,:UNIDADES)';
        ParamByName('EMPRESA').AsInteger := QDetalleEMPRESA.AsInteger;
        ParamByName('CANAL').AsInteger := QDetalleCANAL.AsInteger;
        ParamByName('ALMACEN').AsString := QDetalleALMACEN.AsString;
        ParamByName('ARTICULO').AsString := QDetalleARTICULO.AsString;
        ParamByName('UNIDADES').AsFloat := QDetalleUNIDADES.AsFloat - unidades_old;
        Open;
        HayStock := Fields[0].AsInteger;
      finally
        Free;
      end;
    end;

    if (HayStock < 0) then
    begin
      if (param_FACNOST001) then
        raise Exception.Create(_('No hay existencias suficientes.'))
      else
      begin
        Muestra_InfoStock := False;
        // FMFacturas.MuestraStock(1); // tampoco esta en max es de delfos UFMDocInfoStocks
      end;
    end;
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
      Open;
      s := FieldByName('TIPO').AsString;
    finally
      Free;
    end;
  end;

  if (QDetalleTIPO_UNIDAD_LOGISTICA.AsString <> s) then
    ShowMessage(_('La unidad logistica de la linea no coincide con la unidad logistica del articulo'));

  // Riesgo en Pedidos, Autorizado y Actual
  RiesgoPed := DMMain.DameRiesgoPedido(QCabeceraCLIENTE.AsInteger);

  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT RIESGO_AUT, RIESGO_ACT FROM EMP_CLIENTES WHERE EMPRESA = :EMPRESA AND CLIENTE = :CLIENTE';
      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('CLIENTE').AsInteger := QCabeceraCLIENTE.AsInteger;
      Open;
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
        Open;
        P_IVA := FieldByName('P_IVA').AsFloat;
      finally
        Free;
      end;
    end;

    RLinea := RLinea + (RLinea * P_IVA / 100);
  end;

  if (RiesgoAut > 0) and (RiesgoAut < RiesgoAct + RiesgoPed + RLinea) then
  begin
    ShowMessage(format(_('El Riesgo Autorizado para el Cliente se ha superado.' + #13#10 + 'Riesgo Autorizado: %s' +
      #13#10 + 'Riesgo Actual: %s'), [FormatFloat(MascaraN, RiesgoAut), FormatFloat(MascaraN,
      RiesgoAct + RiesgoPed + RLinea)]));

    if (xCliente.FieldByName('NO_VENTA_RIESGO').AsInteger = 1) then
      Abort;

    InfoActualiza;
  end;
  { ------------------------------------------------------------------------------ }

  QDetalleENTRADA.AsInteger := Entorno.Entrada;

  // ID
  if (DataSet.State = dsInsert) then
    DMMain.Contador_Gen(DataSet, 'ID_GES_DETALLES_S', 'ID_DETALLES_S');

  { Calculo el CRC de las notas para poder agrupar }
  QDetalleCRC_NOTAS.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS));
  QDetalleCRC_NOTAS2.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS2));

  { Unidades Logisticas }
  if (Param_SYSCONF005 = 1) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT UNIDADES, RELACIONAR_CON_UNIDADES FROM SYS_TIPO_UNIDAD_LOGISTICA WHERE TIPO=:TIPO';
        ParamByName('TIPO').AsString := QDetalleTIPO_UNIDAD_LOGISTICA.AsString;
        Open;
        if ((QDetalleUNIDADES.AsFloat <> QDetalleUNIDADES_LOGISTICAS.AsFloat * FieldByName('UNIDADES').AsFloat) and
          (FieldByName('RELACIONAR_CON_UNIDADES').AsInteger = 1)) then
          ShowMessage(_('ATENCION! Las Unidades Logísticas no coinciden exactamente con las unidades del artículo'));
      finally
        Free;
      end;
    end;
  end;

  if ((DMMain.EstadoKri(429) = 1) and (xArticulos.FieldByName('CONTROL_STOCK').AsInteger = 1)) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text :=
          'SELECT EXISTENCIAS, STOCK_MINIMO FROM A_ART_DAME_STOCK_ART_ED (:EMPRESA, 1 /*CANAL*/, :ARTICULO, :ALMACEN, 1, 1, 0, 0, 0, 0, 0, NULL)';
        ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
        ParamByName('ALMACEN').AsString := QCabeceraALMACEN.AsString;
        ParamByName('ARTICULO').AsString := QDetalleARTICULO.AsString;
        Open;
        if ((FieldByName('EXISTENCIAS').AsInteger - QDetalleUNIDADES.AsInteger) < FieldByName('STOCK_MINIMO').AsInteger)
        then
          MessageDlg(format(_('El articulo %s rebasará el stock mínimo'), [QDetalleARTICULO.AsString]), mtWarning,
            [mbOK], 0);
      finally
        Free;
      end;
    end;
  end;

  { if QDetallePRECIO.IsNull then
    QDetallePRECIO.AsFloat := 0; }
end;

procedure TDMFacturas.QDetalleCalcFields(DataSet: TDataSet);
begin
  QDetalleMARGEN.AsFloat := DMMain.DameMargenUtilidad(QDetalleB_IMPONIBLE.AsFloat, QDetalleT_COSTE.AsFloat);
  QDetalleTIPO_IVA_ART.AsInteger := StrToIntDef(DMMain.DameTitulo('CON_CUENTAS_GES_ART', 'TIPO_IVA', 'ID_C_A', '', '',
    QDetalleID_C_A.AsInteger), 0);
end;

procedure TDMFacturas.QDetalleNewRecord(DataSet: TDataSet);
var
  param_FACMAXL001: integer;
begin
  // Impedimos insertar mas lineas que el limite del parametro param_FACMAXL001
  param_FACMAXL001 := StrToIntDef(LeeParametro('FACMAXL001', Entorno.Serie), 0);
  if (param_FACMAXL001 > 0) then
  begin
    /// if (QDetalle.RecordCount >= param_FACMAXL001) then
    /// ShowMessage('El numero maximo de items para una factura son %d lineas' + IntToStr(param_FACMAXL001));
  end;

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
  QDetalleTITULO.AsString := '';
  QDetalleUNIDADES.AsInteger := 1;
  QDetalleENTRADA.AsInteger := Entorno.Entrada;
  QDetalleUNIDADES_EXT.AsInteger := 0;
  QDetalleNSERIE.AsString := '';
  QDetalleUNIDADES_SEC.AsInteger := 0;
  QDetalleID_S.AsInteger := QCabeceraID_S.AsInteger;
  QDetalleID_DETALLES_S.AsInteger := 0;
  QDetalleCENTRO_COSTE.AsInteger := 0;
  QDetalleTIPO_LINEA.AsString := 'NOR';
  QDetalleTIPO_LINEA_KRI.AsInteger := QCabeceraTIPO_LINEA_KRI.AsInteger;
  QDetalleBULTOS.AsInteger := 0;
  QDetalleCOSTE_ADICIONAL.AsFloat := 0;
  QDetalleMANIPULACION.AsInteger := 0;

  // QDetallePIEZAS_X_BULTO.AsInteger := 0;
  // PIEZAS_X_BULTO puede tener un valor por defecto diferente a 0.
  // QDetallePIEZAS_X_BULTO.AsInteger := DMMain.EstadoKri(439);
  QDetalleINVERSION_SUJETO_PASIVO.AsInteger := QCabeceraINVERSION_SUJETO_PASIVO.AsInteger;

  // Unidades_Old := 0;
  QDetallePROYECTO.AsInteger := QCabeceraPROYECTO.AsInteger;
  // FechaOld := Entorno.FechaTrabSH;

  // Obtenemos el numero de linea más alto en la factura actual
  QDetalleLINEA.AsInteger := DMMain.DameLineaSiguiente(QCabeceraTIPO.AsString, QCabeceraID_S.AsInteger);

  // NumSerie := False;
  QDetallePRO_NUM_PLANO.AsString := '';
  QDetalleTIPO_UNIDAD_LOGISTICA.AsString := 'GRNL';
  QDetalleLOTE_SIMPLE.AsString := '';
  QDetalleDIRECCION_ENTREGA.AsInteger := QCabeceraDIRECCION.AsInteger;
  QDetalleUNIDAD_FOMENTO.AsFloat := 0;

end;

procedure TDMFacturas.QDetallePostError(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
var
  FDException: EFDDBEngineException;
begin
  { if E is EFDDBEngineException then
    begin
    FDException := EFDDBEngineException(E);
    if Pos('ERR_ALBNOMODIF', FDException.Message) > 0 then
    begin
    QDetalle.Cancel;  // Solo cancela la edición actual
    ShowMessage(DMMain.DameError('ERR_ALBNOMODIF'));
    Action := daAbort;
    end;
    end; }
  // pase este codigo a manejar errores en  procedure TDMMain.DBError() para no mostrar todo el error
end;

procedure TDMFacturas.QFacturaCabeceraAfterOpen(DataSet: TDataSet);
begin
  QFacturaDetalle.Open;
  xDatosBancarios.Open;
  xLstFirmas.Open;
  xDireccionFiscal.Open;
  xDireccion_Cliente.Open;
  xTransportistas.Open;
  xDireccionLiteral.Open;
  with xEntidad do
  begin
    Close;
    ParamByName('TERCERO').AsInteger := QFacturaCabeceraTERCERO.AsInteger;
    Open;
  end;

end;

procedure TDMFacturas.QFacturaDetalleAfterOpen(DataSet: TDataSet);
begin
  with QFPProcedencia do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QFacturaDetalleEMPRESA.AsInteger;
    ParamByName('EJERCICIO').AsInteger := QFacturaDetalleEJERCICIO.AsInteger;
    ParamByName('CANAL').AsInteger := QFacturaDetalleCANAL.AsInteger;
    ParamByName('SERIE').AsString := QFacturaDetalleSERIE.AsString;
    ParamByName('TIPO').AsString := QFacturaDetalleTIPO.AsString;
    ParamByName('RIG').AsInteger := QFacturaDetalleRIG.AsInteger;
    ParamByName('LINEA').AsInteger := QFacturaDetalleLINEA.AsInteger;
    Open;
  end;
end;

function TDMFacturas.GenCheckDigit(s: string): char;
var
  i, c, len: integer;
begin
  c := 0;
  s := s + '0';
  len := Length(s);

  for i := len downto 1 do
    c := verhoeff_d[c][verhoeff_p[((len - i) mod 8)][Ord(s[i]) - Ord('0')]];

  Result := verhoeff_inv[c];
end;

function TDMFacturas.DameDigitosVerhoeff(Numero: string; CantidadDigitos: integer): string;
var
  Digito: string;
  i: integer;
begin
  Result := '';
  for i := 1 to CantidadDigitos do
  begin
    Digito := GenCheckDigit(Numero);
    Result := Result + Digito;
    Numero := Numero + Digito;
  end;
end;

function TDMFacturas.RC4(Mensaje, Key: string; Formateado: Boolean = False): string;
var
  State: array [0 .. 255] of integer;
  X, Y, Index1, Index2, NMen, i, aux: integer;
  MensajeCifrado: string;
begin
  X := 0;
  Y := 0;
  Index1 := 0;
  Index2 := 0;
  MensajeCifrado := '';
  for i := 0 to 255 do
    State[i] := i;

  for i := 0 to 255 do
  begin
    Index2 := (Ord(Key[Index1 + 1]) + State[i] + Index2) mod 256;
    aux := State[i];
    State[i] := State[Index2];
    State[Index2] := aux; // Intercambia Valor
    Index1 := (Index1 + 1) mod (Length(Key));
  end;
  for i := 0 to Length(Mensaje) - 1 do
  begin
    X := (X + 1) mod 256;
    Y := (State[X] + Y) mod 256;
    aux := State[X];
    State[X] := State[Y];
    State[Y] := aux; // Intercambia Valor
    NMen := Ord(Mensaje[i + 1]) xor State[(State[X] + State[Y]) mod 256];
    MensajeCifrado := MensajeCifrado + IntToHex(NMen, 2);
  end;

  if Formateado then
  begin
    Result := Copy(MensajeCifrado, 1, 2);
    for i := 1 to (Length(MensajeCifrado) div 2) - 1 do
      Result := Result + '-' + Copy(MensajeCifrado, (2 * i) + 1, 2);
  end
  else
    Result := Copy(MensajeCifrado, 1, Length(MensajeCifrado));
end;

function TDMFacturas.DameCodigoControl(NumeroAutorizacion, NumeroFactura, NIT, LlaveDosificacion: string;
  FechaTransaccion: TDateTime; MontoTransaccion: double; LogString: TStrings = nil): string;
var
  sFechaTransaccion: string;
  sMontoTransaccion: string;
  LlaveCifrado: string;
  SumaDatosFactura: int64;
  DigitosVerhoeff: string;
  PosicionInicial, PosicionFinal: integer;
  Cadenas: array [1 .. 5] of string;
  s: string;
  i: integer;
  Sumatoria: array [0 .. 5] of int64;
  Multiplicacion: array [0 .. 5] of int64;

  procedure Log(s: string);
  begin
    if Assigned(LogString) then
      LogString.Add(s);
  end;

begin
  Result := '';

  Log('Inicio de Calculo');

  Log(format('Llave de Dosificacion : %s', [LlaveDosificacion]));
  Log(format('Numero Autorizacion   : %s', [NumeroAutorizacion]));
  Log(format('Numero de Factura     : %s', [NumeroFactura]));
  Log(format('NIT                   : %s', [NIT]));
  Log(format('Fecha de Transaccion  : %s', [FormatDateTime('dd/mm/yyyy', FechaTransaccion)]));
  Log(format('Monto de Transaccion  : %f', [MontoTransaccion]));

  // Transformacion a texto.
  // Fecha con formato yyyymmdd
  // Importe redondeado (sin decimales)
  sFechaTransaccion := FormatDateTime('yyyymmdd', FechaTransaccion);
  sMontoTransaccion := IntToStr(Round(MontoTransaccion));

  // Paso 1- Calcular digitos Verhoeff y concatenarlos con datos de factura
  Log('-------------------------------------------------------------------------');
  Log('Paso 1 - Calcular digitos Verhoeff y concatenarlos con datos de factura');
  SumaDatosFactura := 0;

  NumeroFactura := NumeroFactura + DameDigitosVerhoeff(NumeroFactura, 2);
  SumaDatosFactura := SumaDatosFactura + StrToInt(NumeroFactura);
  Log(format('Numero de Factura    : %s', [NumeroFactura]));

  NIT := NIT + DameDigitosVerhoeff(NIT, 2);
  SumaDatosFactura := SumaDatosFactura + StrToInt64(NIT);
  Log(format('NIT                  : %s', [NIT]));

  sFechaTransaccion := sFechaTransaccion + DameDigitosVerhoeff(sFechaTransaccion, 2);
  SumaDatosFactura := SumaDatosFactura + StrToInt(sFechaTransaccion);
  Log(format('Fecha de Transaccion : %s', [sFechaTransaccion]));

  sMontoTransaccion := sMontoTransaccion + DameDigitosVerhoeff(sMontoTransaccion, 2);
  SumaDatosFactura := SumaDatosFactura + StrToInt(sMontoTransaccion);
  Log(format('Monto de Transaccion : %s', [sMontoTransaccion]));

  Log('----------------------');
  DigitosVerhoeff := DameDigitosVerhoeff(IntToStr(SumaDatosFactura), 5);
  Log(format('Total                : %d', [SumaDatosFactura]));
  Log(format('5 Digitos Verhoeff   : %s', [DigitosVerhoeff]));

  // Paso 2 - Concatenar Llave de Dosificacion y datos de factura
  Log('-------------------------------------------------------------------------');
  Log('Paso 2 - Concatenar Llave de Dosificacion y datos de factura');
  s := '';

  PosicionInicial := 1;
  PosicionFinal := StrToInt(DigitosVerhoeff[1]) + 1;
  Cadenas[1] := Copy(LlaveDosificacion, PosicionInicial, PosicionFinal - PosicionInicial + 1);
  s := s + NumeroAutorizacion + Cadenas[1];

  PosicionInicial := PosicionFinal + 1;
  PosicionFinal := PosicionInicial + StrToInt(DigitosVerhoeff[2]);
  Cadenas[2] := Copy(LlaveDosificacion, PosicionInicial, PosicionFinal - PosicionInicial + 1);
  s := s + NumeroFactura + Cadenas[2];

  PosicionInicial := PosicionFinal + 1;
  PosicionFinal := PosicionInicial + StrToInt(DigitosVerhoeff[3]);
  Cadenas[3] := Copy(LlaveDosificacion, PosicionInicial, PosicionFinal - PosicionInicial + 1);
  s := s + NIT + Cadenas[3];

  PosicionInicial := PosicionFinal + 1;
  PosicionFinal := PosicionInicial + StrToInt(DigitosVerhoeff[4]);
  Cadenas[4] := Copy(LlaveDosificacion, PosicionInicial, PosicionFinal - PosicionInicial + 1);
  s := s + sFechaTransaccion + Cadenas[4];

  PosicionInicial := PosicionFinal + 1;
  PosicionFinal := PosicionInicial + StrToInt(DigitosVerhoeff[5]);
  Cadenas[5] := Copy(LlaveDosificacion, PosicionInicial, PosicionFinal - PosicionInicial + 1);
  s := s + sMontoTransaccion + Cadenas[5];

  Log(format('Cadena 1    : %s', [Cadenas[1]]));
  Log(format('Cadena 2    : %s', [Cadenas[2]]));
  Log(format('Cadena 3    : %s', [Cadenas[3]]));
  Log(format('Cadena 4    : %s', [Cadenas[4]]));
  Log(format('Cadena 5    : %s', [Cadenas[5]]));

  LlaveCifrado := LlaveDosificacion + DigitosVerhoeff;

  Log('----------------------');
  Log(format('Cadena      : %s', [s]));
  Log(format('LlaveCifrado: %s', [LlaveCifrado]));

  // Paso 3 - Aplicar AllegedRC4
  Log('-------------------------------------------------------------------------');
  Log('Paso 3 - Aplicar AllegedRC4');
  Log('----------------------');
  s := RC4(s, LlaveCifrado);
  Log(format('AllegedRC4  : %s', [s]));

  // Paso 4 - Sumatoria de digitos
  Log('-------------------------------------------------------------------------');
  Log('Paso 4 - Sumatoria de digitos');

  for i := 1 to Length(s) do
  begin
    // Total de la sumatoria en indice 0
    Sumatoria[0] := Sumatoria[0] + Ord(s[i]);

    if (i mod 5) = 1 then
      Sumatoria[1] := Sumatoria[1] + Ord(s[i]);
    if (i mod 5) = 2 then
      Sumatoria[2] := Sumatoria[2] + Ord(s[i]);
    if (i mod 5) = 3 then
      Sumatoria[3] := Sumatoria[3] + Ord(s[i]);
    if (i mod 5) = 4 then
      Sumatoria[4] := Sumatoria[4] + Ord(s[i]);
    if (i mod 5) = 0 then
      Sumatoria[5] := Sumatoria[5] + Ord(s[i]);
  end;

  Log(format('Sumatoria Parcial 1 : %d', [Sumatoria[1]]));
  Log(format('Sumatoria Parcial 2 : %d', [Sumatoria[2]]));
  Log(format('Sumatoria Parcial 3 : %d', [Sumatoria[3]]));
  Log(format('Sumatoria Parcial 4 : %d', [Sumatoria[4]]));
  Log(format('Sumatoria Parcial 5 : %d', [Sumatoria[5]]));
  Log(format('Sumatoria           : %d', [Sumatoria[0]]));

  // Paso 5 - Multiplicaciones por digito Verhoeff y aplicar Base64
  Log('-------------------------------------------------------------------------');
  Log('Paso 5 - Multiplicaciones por digito Verhoeff');
  Multiplicacion[1] := (Sumatoria[0] * Sumatoria[1]) div (StrToInt(DigitosVerhoeff[1]) + 1);
  Multiplicacion[2] := (Sumatoria[0] * Sumatoria[2]) div (StrToInt(DigitosVerhoeff[2]) + 1);
  Multiplicacion[3] := (Sumatoria[0] * Sumatoria[3]) div (StrToInt(DigitosVerhoeff[3]) + 1);
  Multiplicacion[4] := (Sumatoria[0] * Sumatoria[4]) div (StrToInt(DigitosVerhoeff[4]) + 1);
  Multiplicacion[5] := (Sumatoria[0] * Sumatoria[5]) div (StrToInt(DigitosVerhoeff[5]) + 1);

  for i := 1 to 5 do
    Multiplicacion[0] := Multiplicacion[0] + Multiplicacion[i];

  Log(format('Multiplicacion Parcial 1 : %d', [Multiplicacion[1]]));
  Log(format('Multiplicacion Parcial 2 : %d', [Multiplicacion[2]]));
  Log(format('Multiplicacion Parcial 3 : %d', [Multiplicacion[3]]));
  Log(format('Multiplicacion Parcial 4 : %d', [Multiplicacion[4]]));
  Log(format('Multiplicacion Parcial 5 : %d', [Multiplicacion[5]]));
  Log(format('Multiplicacion           : %d', [Multiplicacion[0]]));
  Log('----------------------');
  s := Base64(Multiplicacion[0]);
  Log(format('Base64                   : %s', [s]));

  // Paso 6 - Aplicar AllagedRC4 al resultado
  Log('-------------------------------------------------------------------------');
  Log('Paso 6 - Aplicar AllagedRC4 al resultado');
  s := RC4(s, LlaveCifrado);
  Log(format('AllegedRC4  : %s', [s]));

  // Formatear el resultado con guiones en medio
  Result := Copy(s, 1, 2);
  for i := 1 to (Length(s) div 2) - 1 do
    Result := Result + '-' + Copy(s, (2 * i) + 1, 2);
end;

procedure TDMFacturas.CierraFactura;
var
  Cierra: Boolean;
  Anticipo: double;
  AnticipoMaximo: double;
  moneda: string;
  FechaContabilizacion: TDateTime;
  rig: integer;
begin
  Cierra := True;

  // Aviso de total 0
  if (xInfoActualizadaTOTAL_A_COBRAR.AsFloat = 0) then
    if MuestraMensaje('Documentos con Total 0', '¿Está seguro que desea cerrar un documento con total 0?', 'Cancelar',
      'Aceptar', 0) = mrCancel then
      Cierra := False;

  if not Cierra then
    Exit;

  // === 1. Obtener Anticipo pendiente ===
  Anticipo := 0;
  with DameQueryRO(nil, DMMain.DB) do
    try
      SQL.Text := 'SELECT IMPORTE_ANTICIPO FROM DAME_ANTICIPOS_PENDIENTE(:ID_S)';
      ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
      Open;
      Anticipo := FieldByName('IMPORTE_ANTICIPO').AsFloat;
    finally
      Free;
    end;

  // Si no es un abono y no tiene anticipo asignado
  if (xInfoActualizadaLIQUIDO.AsFloat > 0) and (Anticipo = 0) then
  begin
    Anticipo := QCabeceraIMPORTE_ANTICIPO.AsFloat;
    DMMain.SaldoAnticipo('CLI', QCabeceraCLIENTE.AsInteger, Entorno.FechaTrab, AnticipoMaximo, moneda);

    if AnticipoMaximo > xInfoActualizadaLIQUIDO.AsFloat then
      AnticipoMaximo := xInfoActualizadaLIQUIDO.AsFloat;

    if (Anticipo = 0) and (AnticipoMaximo > 0) then
      Anticipo := AnticipoMaximo;

    if Anticipo > AnticipoMaximo then
      Anticipo := AnticipoMaximo;
  end;

  // === 2. Lógica específica de Bolivia (SFV) ===
  if (Entorno.Pais = 'BOL') then
  begin
    ActualizaDatosSFVBolivia; // ← lo sacamos a un método separado (ver abajo)
  end;

  // === 3. Actualizar Anticipo ===
  with qActualizaAnticipo do
  begin
    Close;
    ParamByName('IMPORTE_ANTICIPO').AsFloat := Anticipo;
    ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
    ExecSQL;
    if Transaction.Active then
      Transaction.CommitRetaining; // Recomendado: mantiene la transacción abierta
  end;

  // === 4. Cerrar la Factura (procedimiento principal) ===
  FechaContabilizacion := QCabeceraFECHA_CON.AsDateTime;
  if QCabeceraFECHA_CON.IsNull then
    FechaContabilizacion := QCabeceraFECHA.AsDateTime;

  with spCierraFactura do
  begin
    ParamByName('EMPRESA').Value := QCabeceraEMPRESA.Value;
    ParamByName('EJERCICIO').Value := QCabeceraEJERCICIO.Value;
    ParamByName('CANAL').Value := QCabeceraCANAL.Value;
    ParamByName('SERIE').Value := QCabeceraSERIE.Value;
    ParamByName('RIG').Value := QCabeceraRIG.Value;
    ParamByName('FECHA').Value := FechaContabilizacion;
    ParamByName('ENTRADA').Value := Entorno.Entrada;
    ParamByName('ID_S').Value := QCabeceraID_S.Value;
    try
      ExecProc;
      if Transaction.Active then
        Transaction.Commit;
    except
      on E: Exception do
        MuestraMensaje('Error', _('Error cerrando factura ') + #13#10 + E.Message, 'Aceptar', '', 0);
    end;
  end;

  // === 5. Refrescar datos ===
  rig := QCabeceraRIG.AsInteger;
  QCabecera.Close;
  QCabecera.Open;
  QCabecera.Locate('RIG', rig, []);

  xInfoActualizada.Refresh;

  MuestraMensaje('Terminado', _('Factura cerrada correctamente'), 'Aceptar', '', 0);
end;

procedure TDMFacturas.ActualizaDatosSFVBolivia;
var
  NIT: string;
  NumeroAutorizacion: string;
  LlaveDosificacion: string;
  NumeroDosificacion: integer;
  FechaTransaccion: TDateTime;
  MontoTransaccion: double;
  CodigoControl: string;
  CodigoRespuestaRapida: string;
begin
  // Solo se ejecuta si el país es Bolivia
  if Entorno.Pais <> 'BOL' then
    Exit;

  NumeroAutorizacion := ''; // Se obtiene dentro de DameLlaveDosificacion

  // 1. Obtener NIT del cliente
  if QCabeceraCLIENTE.AsInteger < 0 then
    NIT := QMNIFNIF.AsString // Cliente genérico / consumo final
  else
    NIT := DMMain.DameTitulo('VER_CLIENTES_CUENTAS', 'NIF', 'CLIENTE', '', '', QCabeceraCLIENTE.AsInteger);

  // 2. Obtener Llave de Dosificación
  LlaveDosificacion := DMMain.DameLlaveDosificacion('E', NumeroAutorizacion);

  if LlaveDosificacion = '' then
  begin
    MuestraMensaje('Llave de dosificación', 'No existe una llave de dosificación válida', 'Aceptar', '', 0);
    Exit;
  end;

  // 3. Datos necesarios para el Código de Control
  FechaTransaccion := Trunc(QCabeceraFECHA.AsDateTime);
  MontoTransaccion := QCabeceraLIQUIDO.AsFloat;

  // 4. Obtener Número de Dosificación
  NumeroDosificacion := DMMain.DameNumeroDosifiacion('E', NumeroAutorizacion);

  // 5. Calcular Código de Control
  CodigoControl := DameCodigoControl(NumeroAutorizacion, IntToStr(NumeroDosificacion), NIT, LlaveDosificacion,
    FechaTransaccion, MontoTransaccion);

  // 6. Construir Código de Respuesta Rápida
  CodigoRespuestaRapida := DMMain.DameTitulo('VER_TERCEROS_EDICION', 'NIF', 'TERCERO', '', '',
    QCabeceraTERCERO.AsInteger) + '|' + IntToStr(NumeroDosificacion) + '|' + NumeroAutorizacion + '|' +
    DateTimeToStr(FechaTransaccion) + '|' + FloatToStr(MontoTransaccion) + '|' + FloatToStr(0) + '|' + // Base
    CodigoControl + '|' + NIT + '|' + // NIT Comprador
    '0|' + '0|' + '0|' + '0'; // ICE, Ventas no gravadas, etc.

  // 7. Actualizar la tabla (usando query persistente)
  with qActualizaSFVBolivia do
  begin
    Close;
    ParamByName('SFV_AUTORIZACION').AsString := NumeroAutorizacion;
    ParamByName('SFV_CODIGO_CONTROL').AsString := CodigoControl;
    ParamByName('SFV_NUM_DOSIFICACION').AsInteger := NumeroDosificacion;
    ParamByName('SFV_CODIGO_RESPUESTA_RAPIDA').AsString := CodigoRespuestaRapida;
    ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
    ExecSQL;
    if Transaction.Active then
      // es posible que no haga falta porque el FDStoreProc hace commit
      Transaction.CommitRetaining; // Commit pero mantiene transacción abierta
  end;
end;

function TDMFacturas.ObtieneRegistroIVA: string;
begin
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      Close;
      SQL.Add(' SELECT RIR FROM GES_CABECERAS_S_FAC');
      SQL.Add(' WHERE ');
      SQL.Add(' ID_S = :ID_S  ');
      ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
      Open;
      Result := FieldByName('RIR').AsString;
    finally
      Free;
    end;
  end;
end;

procedure TDMFacturas.AbreFactura(ID_S: integer);
begin
  with spAbreFactura do
  begin
    ParamByName('ID_S').AsInteger := ID_S;
    try
      ExecProc;
      if Transaction.Active then
        Transaction.Commit;
    except
      on E: Exception do
        MuestraMensaje('Error', _('Error al intentar Abrir Factura ') + #13#10 + E.Message, 'Aceptar', '', 0);
    end;
  end;
end;

procedure TDMFacturas.Duplica(Relaciona, GeneraDte: integer; FechaDestino: TDateTime);
begin
  if not DMMain.EjercicioActivo(DMMain.DameEjercicio(QCabeceraEMPRESA.AsInteger, FechaDestino)) then
  begin
    ShowMessage('El ejercicio destino no existe o está inactivo.');
    Exit;
  end;

  with spDuplicaFactura do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
    ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
    ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
    ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
    ParamByName('ENTRADA').AsInteger := Entorno.Entrada;
    ParamByName('D_EJERCICIO').AsInteger := DMMain.DameEjercicio(QCabeceraEMPRESA.AsInteger, FechaDestino);
    ParamByName('FECHA').AsDateTime := FechaDestino;
    ParamByName('NUEVA_REFERENCIA').AsString := '';
    ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
    ParamByName('RELACIONA').AsInteger := Relaciona;
    ParamByName('GENERA_DTE').AsInteger := GeneraDte;
    try
      ExecProc;
      if Transaction.Active then
        Transaction.Commit;
    except
      on E: Exception do
        MuestraMensaje('Error', _('Error al duplicar Factura ') + #13#10 + E.Message, 'Aceptar', '', 0);
    end;
  end;

  QCabecera.Refresh;
  QCabecera.Last;
end;

procedure TDMFacturas.ActualizaCondicionesCli(CrearCondicionModelo: Boolean);
begin
  // Actualiza las condiciones Cliente-Articulo de TODOS los articulos del documento
  with spActualizaCondiciones do
  begin
    Close;
    ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
    ParamByName('CREAR_CONDICION_MODELO').AsInteger := BoolToInt(CrearCondicionModelo);
    try
      ExecProc;
      if Transaction.Active then
        Transaction.Commit;
    except
      on E: Exception do
        MuestraMensaje('Error', _('Error al actualizar condiciones') + #13#10 + E.Message, 'Aceptar', '', 0);
    end;
  end;
end;

procedure TDMFacturas.InfoActualiza;
begin
  with xInfoActualizada do
  begin
    Close;
    // Validadmos si existe algún documento antes de actualizar informacion
    if (QCabeceraID_S.AsInteger > 0) then
    begin
      ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
      Open;
    end;
  end;
end;

procedure TDMFacturas.GrabaDetalle(DataSet: TDataSet);
var
  RIGOrigen: integer;
begin
  DataSet.Refresh;
  InfoActualiza;

  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      Close;
      SQL.Text := 'SELECT FIRST 1 RIG_O, EMPRESA_O, EJERCICIO_O, CANAL_O, ' +
        'SERIE_O, TIPO_O, LINEA_O, FECHA, SU_REFERENCIA, Z_REF_CLIENTE ' + 'FROM G_PROCEDENCIA_DOCUMENTO_LINEA( ' +
        '  :EMPRESA, :EJERCICIO, :CANAL, :SERIE, :TIPO, :RIG, :LINEA) ' + 'WHERE TIPO_O = :TIPO_FILTRO ' +
        'ORDER BY FECHA'; // Opcional: para consistencia en "FIRST 1"

      // Parámetros de entrada al procedimiento
      ParamByName('EMPRESA').Value := QCabeceraEMPRESA.Value;
      ParamByName('EJERCICIO').Value := QCabeceraEJERCICIO.Value;
      ParamByName('CANAL').Value := QCabeceraCANAL.Value;
      ParamByName('SERIE').Value := QDetalleSERIE.Value;
      ParamByName('TIPO').Value := QCabeceraTIPO.Value;
      ParamByName('RIG').Value := QDetalleRIG.Value;
      ParamByName('LINEA').Value := QDetalleLINEA.Value;

      // Parámetro para el filtro externo
      ParamByName('TIPO_FILTRO').AsString := 'ALB';

      Open;

      if not IsEmpty then
        RIGOrigen := FieldByName('RIG_O').AsInteger
      else
        RIGOrigen := 0; // o valor por defecto
    finally
      Free;
    end;
  end;

  ExtraeArticulos;

  {if ((Serializado) and (SerializadoAuto) and not(NumSerie)) then
    AbreSerializadoAuto;

  if xCliente.Active and (xCliente.FieldByName('IMPORTE_MINIMO_PORTE').AsFloat <> 0) then
    AjustaPorteMinimo;}

  CierraAbreDet;
end;

procedure TDMFacturas.ExtraeArticulos;
var
  Peso, Volumen, Diametro : double;
begin
  if ((CompruebaCheckUbicaciones(QDetalleID_A.AsInteger, Peso, Volumen, Diametro) = 1)
       and (CompruebaControlUbicacionAlmacen(QDetalleALMACEN.AsString))) then
     with spExtraeArticulos do
     begin
       ParamByName('EMPRESA').Value := QDetalleEMPRESA.Value;
       ParamByName('EJERCICIO').Value := QDetalleEJERCICIO.Value;
       ParamByName('CANAL').Value := QDetalleCANAL.Value;
       ParamByName('SERIE').Value := QDetalleSERIE.Value;
       ParamByName('TIPO').Value := QDetalleTIPO.Value;
       ParamByName('RIG').Value := QDetalleRIG.Value;
       ParamByName('LINEA').Value := QDetalleLINEA.Value;
       ParamByName('ID_DETALLES_S').Value := QDetalleID_DETALLES_S.Value;
       ParamByName('ID_A').Value := QDetalleID_A.Value;
       ParamByName('UNIDADES').Value := QDetalleUNIDADES.Value;
       ParamByName('PESO').Value := Peso;
       ParamByName('VOLUMEN').Value := Volumen;
       ParamByName('DIAMETRO').Value := Diametro;
       ParamByName('ARTICULO').Value := QDetalleARTICULO.Value;
       try
        ExecProc;
        if Transaction.Active then
          Transaction.Commit;
       except
        on E: Exception do
          MuestraMensaje('Error', _('Error al extraer artículos') + #13#10 + E.Message, 'Aceptar', '', 0);
      end;
      end;
end;


procedure TDMFacturas.ComprobarFecha(FechaNueva: TDateTime);
var
  Existe: smallint;
begin
  { TODO :
    Que es esto?
    Creo que no tiene ningun sentido.
    El RIG anterior no necesariamente es el RIG-1 }

  // Comprueba si la fecha de la ultima factura no es mayor de 30 dias
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Add(' SELECT MIN(EMPRESA) FROM GES_CABECERAS_S ');
      SQL.Add(' WHERE ');
      SQL.Add(' EMPRESA = :EMPRESA AND ');
      SQL.Add(' EJERCICIO = :EJERCICIO AND ');
      SQL.Add(' CANAL = :CANAL AND ');
      SQL.Add(' SERIE = :SERIE AND ');
      SQL.Add(' TIPO = :TIPO AND ');
      SQL.Add(' RIG = :RIG AND ');
      SQL.Add(' FECHA_ENTREGA < :FECHA_ENTREGA ');
      ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
      ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
      ParamByName('CANAL').AsInteger := Entorno.Canal;
      ParamByName('SERIE').AsString := Entorno.Serie;
      ParamByName('TIPO').AsString := 'FAC';
      ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger - 1;
      ParamByName('FECHA_ENTREGA').AsDateTime := FechaNueva - 30;
      Open;
      Existe := StrToIntDef(FieldByName('MIN').AsString, 0);
    finally
      Free;
    end;
  end;

  if (Existe > 0) then
    ShowMessage(_('CUIDADO. La fecha de entrega de esta factura excede de 30 días respecto de la anterior.'));
end;

function TDMFacturas.HayCambioIVATarifa(Tarifa_new, Tarifa_old: string): Boolean;
begin
  Result := (DMMain.TarifaEsIvaIncluido(Tarifa_old) <> DMMain.TarifaEsIvaIncluido(Tarifa_new));
end;

function TDMFacturas.DameConsultasReporte: TList<TFDQuery>;
begin
  Result := TList<TFDQuery>.Create;
  Result.Add(QCabecera);
  Result.Add(QDetalle);
  Result.Add(xDatosBancarios);
  Result.Add(xLstFirmas);
  Result.Add(xDireccionFiscal);
  Result.Add(xEntidad);
  Result.Add(xDireccion_Cliente);
  Result.Add(xTransportistas);
  Result.Add(xDireccionLiteral);
  Result.Add(xCliente);
  Result.Add(QFPProcedencia);
  Result.Add(DMMain.QDatosEmpresa);
  Result.Add(xInfoActualizada);
end;

procedure TDMFacturas.FiltraFactura(Filtro: string);
begin
  if (Filtro <> '') then
    with QCabecera do
    begin

      begin
        Close;
        SQL.Clear;
        SQL.Text := SQLBase.Text;
        SQL.Add(' AND ' + Filtro);
        SQL.Add(' ORDER BY EJERCICIO, RIG ');
      end;
      Open;
    end;
end;

procedure TDMFacturas.FiltraSerie;
begin
  with QSeries do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
    ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
    ParamByName('CANAL').AsInteger := Entorno.Canal;
    Open;
  end;
end;

procedure TDMFacturas.EnvioTBAI(aTipo: string);
var
  FicheroTBAI: string;
  StreamOrigen, StreamDestino: TStream;
begin
  if (QCabeceraESTADO.AsInteger <> 5) then
    ShowMessage('La factura no esta cerrada')
  else
  begin
    FicheroTBAI := DameTempPath + format('TicketBAI-%d-%s-%d.xml',
      [QCabeceraEJERCICIO.AsInteger, QCabeceraSERIE.AsString, QCabeceraRIG.AsInteger]);

    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        if (aTipo = 'Alta') then
          SQL.Add(' SELECT XML FROM GES_CABECERAS_S_FAC_TBAI WHERE TIPO = :TIPO AND ID_S = :ID_S ');
        if (aTipo = 'Baja') then
          SQL.Add(' SELECT XML_BAJA AS XML FROM GES_CABECERAS_S_FAC_TBAI WHERE TIPO = :TIPO AND ID_S = :ID_S ');
        ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
        ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
        Open;

        StreamOrigen := CreateBlobStream(FieldByName('XML'), bmRead);
        try
          StreamDestino := TFileStream.Create(FicheroTBAI, fmCreate);
          try
            StreamDestino.CopyFrom(StreamOrigen, StreamOrigen.Size);
          finally
            StreamDestino.Free;
          end;
        finally
          StreamOrigen.Free;
        end;
      finally
        Free;
      end;
    end;

    Log('TBAI.Enviar(' + QCabeceraID_S.AsString + ', ' + FicheroTBAI + ')');

    with TTicketBAI.Create(Self) do
    begin
      try
        Fichero := FicheroTBAI;
        Tipo := aTipo;
        Enviar(QCabeceraID_S.AsInteger);
      finally
        Free;
      end;
    end;
  end;
end;

function TDMFacturas.DocumentoEcfValido: Boolean;

  function VerificaAsignacionItbis: Boolean;
  begin
    // Verifica Si el porcentaje del Tipo de IVA es igual al Porcentaje de la linea
    // Esto fallará si el Modo de IVA es 5 (Extranjero)
    Result := True;

    with QDetalle do
    begin
      DisableControls;
      try
        First;
        while ((not EOF) and (Result)) do
        begin
          if (DMMain.DamePorcentajeIva(Entorno.Pais, QDetalleTIPO_IVA.AsInteger) <> QDetalleP_IVA.AsInteger) then
            Result := False;

          Next;
        end;

        First;
      finally
        EnableControls;
      end;
    end;
  end;

begin
  Result := False;
  if (QCabeceraZ_TIPO_NCF.AsInteger <> 31) then
  begin
    ShowMessage(_('Solo se acepta envios de documentos tipo 31'));
  end
  else if (QCabeceraESTADO.AsInteger <> 5) then
  begin
    ShowMessage(_('El documento debe estar cerrado para ser enviado al DGII'));
  end
  else if ((Trim(QCabeceraZ_PREFIJO_NCF.AsString) = '') or (Trim(QCabeceraZ_CONTADOR_NCF.AsString) = '') or
    (QCabeceraZ_TIPO_NCF.AsInteger = 0)) then
  begin
    ShowMessage(_('El documento debe tener asignado la secuencia ECF y el tipo CF'));
  end
  else if (not VerificaAsignacionItbis) then
  begin
    ShowMessage
      (_('El porcentaje de ITBIS no corresponde al tipo ITBIS - Verifique que el cliente no sea excento de ITBIS'));
  end
  else if (xFacturaDGII.RecordCount > 0) then
  begin
    ShowMessage(_('Ya existe un registro de envio para este documento'));
  end
  else
    Result := True;
end;

procedure TDMFacturas.CambiaSerie(SerieVar: string);
begin
  Serie := SerieVar;

  Param_SYSCONF005 := StrToIntDef(LeeParametro('SYSCONF005', Serie), 0);
  Param_DOCREFE004 := (LeeParametro('DOCREFE004', Serie) = 'S');
  Param_CLIREFE001 := (LeeParametro('CLIREFE001', Serie) = 'S');
  // Limpia el nombre del certificado reemplazando ' ', '(', ')' --> '_'
  Param_CERLIMP001 := (LeeParametro('CERLIMP001', Serie) = 'S');
  Param_VENULKG001 := (LeeParametro('VENULKG001', Serie) = 'S');
  Param_DOCPREC002 := (LeeParametro('DOCPREC002', Serie) = 'S');
  Param_DOCPREC003 := (LeeParametro('DOCPREC003', Serie) = 'S');
  Param_VENARTU001 := (LeeParametro('VENARTU001', Serie) = 'S');
  param_VENPREC001 := (LeeParametro('VENPREC001', Serie) = 'S');
  param_VENPREC002 := (LeeParametro('VENPREC002', Serie) = 'S');
  param_VENUSEC001 := (LeeParametro('VENUSEC001', Serie) = 'S');
  Param_FACLSIM001 := (LeeParametro('FACLSIM001', Serie) = 'S');
  param_DOCDESC001 := StrToFloatDef(LeeParametro('DOCDESC001', Serie), -1);
  param_FACNOST001 := (LeeParametro('FACNOST001', Serie) = 'S');
  param_FACMAXL001 := StrToIntDef(LeeParametro('FACMAXL001', Serie), 0);
  param_VENCONT001 := (LeeParametro('VENCONT001', Serie) = 'S');

  with QCabecera do
  begin
    Close;
    ParamByName('SERIE').AsString := Serie;
    Open;

    if (LeeParametro('FACULTD001', Serie) = 'S') then
      Last;
  end;
end;

procedure TDMFacturas.FiltraDocumento(Filtro: string);
begin
  with QCabecera do
  begin
    Close;
    SQL := SQLBase;
    if (Trim(Filtro) > '') then
      SQL.Add(' AND (' + Filtro + ')');

    SQL.Add(' AND SERIE=:SERIE ');

    if (Entorno.Pais = 'CHL') then
      SQL.Add(' ORDER BY EJERCICIO, FECHA DESC, TIPO_DOC_TRIBUTARIO, FOLIO DESC ')
    else
      SQL.Add(' ORDER BY EJERCICIO, RIG ');

    ParamByName('SERIE').AsString := Serie;

    CambiaSerie(Serie);
  end;
end;

end.
