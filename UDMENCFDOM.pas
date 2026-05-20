unit UDMENCFDOM;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, UDMMain, uLkJSON;

type
  TDMENCFDOM = class(TDataModule)
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    xFacturaCabecera: TFDQuery;
    DSxFacturaCabecera: TDataSource;
    xFacturaCabeceraEMPRESA: TSmallintField;
    xFacturaCabeceraEJERCICIO: TSmallintField;
    xFacturaCabeceraCANAL: TSmallintField;
    xFacturaCabeceraSERIE: TStringField;
    xFacturaCabeceraTIPO: TStringField;
    xFacturaCabeceraRIG: TIntegerField;
    xFacturaCabeceraALMACEN: TStringField;
    xFacturaCabeceraMONEDA: TStringField;
    xFacturaCabeceraFECHA: TSQLTimeStampField;
    xFacturaCabeceraTERCERO: TIntegerField;
    xFacturaCabeceraTITULO: TStringField;
    xFacturaCabeceraDIRECCION: TSmallintField;
    xFacturaCabeceraDIR_COMPLETA: TStringField;
    xFacturaCabeceraDIR_NOMBRE_2: TStringField;
    xFacturaCabeceraCODIGO_POSTAL: TStringField;
    xFacturaCabeceraLOCALIDAD: TStringField;
    xFacturaCabeceraCLIENTE: TIntegerField;
    xFacturaCabeceraCONTACTO: TIntegerField;
    xFacturaCabeceraSU_REFERENCIA: TStringField;
    xFacturaCabeceraFORMA_PAGO: TStringField;
    xFacturaCabeceraBANCO: TSmallintField;
    xFacturaCabeceraCAMPANYA: TIntegerField;
    xFacturaCabeceraNOTAS: TMemoField;
    xFacturaCabeceraESTADO: TSmallintField;
    xFacturaCabeceraBULTOS: TSmallintField;
    xFacturaCabeceraLINEAS: TIntegerField;
    xFacturaCabeceraBRUTO: TFloatField;
    xFacturaCabeceraI_DTO_LINEAS: TFloatField;
    xFacturaCabeceraS_BASES: TFloatField;
    xFacturaCabeceraM_BRUTO: TFloatField;
    xFacturaCabeceraC_TOTAL: TFloatField;
    xFacturaCabeceraAGENTE: TIntegerField;
    xFacturaCabeceraS_CUOTA_IVA: TFloatField;
    xFacturaCabeceraS_CUOTA_RE: TFloatField;
    xFacturaCabeceraB_DTO_LINEAS: TFloatField;
    xFacturaCabeceraDTO_PP: TCurrencyField;
    xFacturaCabeceraDTO_CIAL: TCurrencyField;
    xFacturaCabeceraI_DTO_CIAL: TFloatField;
    xFacturaCabeceraI_DTO_PP: TFloatField;
    xFacturaCabeceraB_COMISION: TFloatField;
    xFacturaCabeceraI_COMISION: TFloatField;
    xFacturaCabeceraPOR_FINANCIACION: TCurrencyField;
    xFacturaCabeceraI_FINANCIACION: TFloatField;
    xFacturaCabeceraLIQUIDO: TFloatField;
    xFacturaCabeceraENTRADA: TIntegerField;
    xFacturaCabeceraTRANSPORTISTA: TIntegerField;
    xFacturaCabeceraI_BASE_RETENCION: TFloatField;
    xFacturaCabeceraP_RETENCION: TCurrencyField;
    xFacturaCabeceraI_RETENCION: TFloatField;
    xFacturaCabeceraFUERZA_VENCIMIENTOS: TSmallintField;
    xFacturaCabeceraRIC: TIntegerField;
    xFacturaCabeceraTIPO_IRPF: TSmallintField;
    xFacturaCabeceraA_IRPF: TSmallintField;
    xFacturaCabeceraTOTAL_A_COBRAR: TFloatField;
    xFacturaCabeceraDEVOLUCION: TSmallintField;
    xFacturaCabeceraSIN_DETALLE: TSmallintField;
    xFacturaCabeceraASIENTO: TIntegerField;
    xFacturaCabeceraNOMBRE_COMERCIAL: TStringField;
    xFacturaCabeceraREGISTRO: TIntegerField;
    xFacturaCabeceraPORTES: TSmallintField;
    xFacturaCabeceraI_FINANCIACION_CANAL: TFloatField;
    xFacturaCabeceraTARIFA: TStringField;
    xFacturaCabeceraCENTRO_COSTE: TSmallintField;
    xFacturaCabeceraID_S: TIntegerField;
    xFacturaCabeceraPROCESO_AUTO: TIntegerField;
    xFacturaCabeceraFECHA_ENTREGA: TSQLTimeStampField;
    xFacturaCabeceraIDIOMA: TStringField;
    xFacturaCabeceraRECT: TSmallintField;
    xFacturaCabeceraID_RECT: TIntegerField;
    xFacturaCabeceraTIPO_PORTES: TSmallintField;
    xFacturaCabeceraPOR_PORTES: TFloatField;
    xFacturaCabeceraI_PORTES: TFloatField;
    xFacturaCabeceraI_PORTES_CANAL: TFloatField;
    xFacturaCabeceraRANGO: TIntegerField;
    xFacturaCabeceraINDICE: TIntegerField;
    xFacturaCabeceraCAMBIO_FIJO: TSmallintField;
    xFacturaCabeceraVALOR_CAMB_FIJO: TFloatField;
    xFacturaCabeceraVALOR_CAMB_FIJO_INV: TFloatField;
    xFacturaCabeceraPROYECTO: TIntegerField;
    xFacturaCabeceraNOTAS_INTERNAS_KRI: TMemoField;
    xFacturaCabeceraTIPO_LINEA_KRI: TIntegerField;
    xFacturaCabeceraREGISTRO_CARTERA: TIntegerField;
    xFacturaCabeceraVENCIMIENTO: TSQLTimeStampField;
    xFacturaCabeceraTIT_CONTACTO: TStringField;
    xFacturaCabeceraMODO_IVA: TSmallintField;
    xFacturaCabeceraZ_PREFIJO_NCF: TStringField;
    xFacturaCabeceraZ_CONTADOR_NCF: TStringField;
    xFacturaCabeceraZ_TIPO_NCF: TSmallintField;
    xFacturaCabeceraCADENA_ORIGINAL: TBlobField;
    xFacturaCabeceraSELLO_DIGITAL: TBlobField;
    xFacturaCabeceraCERTIFICADO: TBlobField;
    xFacturaCabeceraFICHERO: TBlobField;
    xFacturaCabeceraMODIFICA_DOC: TIntegerField;
    xFacturaCabeceraNIF: TStringField;
    xFacturaCabeceraRECC: TSmallintField;
    xFacturaCabeceraIMPORTE_ANTICIPO: TFloatField;
    xFacturaCabeceraSALDO_ANTICIPO_A_CIERRE_FAC: TFloatField;
    xFacturaCabeceraUSUARIO: TSmallintField;
    xFacturaCabeceraEMPLEADO_RESPONSABLE: TIntegerField;
    xFacturaCabeceraEMPLEADO_ATENCION: TIntegerField;
    xFacturaCabeceraINVERSION_SUJETO_PASIVO: TSmallintField;
    xFacturaCabeceraTOTAL_ANTICIPADO: TFloatField;
    xFacturaCabeceraUNIDADES: TFloatField;
    xFacturaCabeceraPOR_PROPINA: TCurrencyField;
    xFacturaCabeceraSFV_AUTORIZACION: TStringField;
    xFacturaCabeceraSFV_NUM_DOSIFICACION: TIntegerField;
    xFacturaCabeceraSFV_CODIGO_CONTROL: TStringField;
    xFacturaCabeceraSFV_CODIGO_RESPUESTA_RAPIDA: TStringField;
    xFacturaCabeceraPOR_RETENCION_GARANTIA: TCurrencyField;
    xFacturaCabeceraI_RETENCION_GARANTIA: TFloatField;
    xFacturaCabeceraFECHA_RETENCION_GARANTIA: TSQLTimeStampField;
    xFacturaCabeceraID_DEV: TIntegerField;
    xFacturaCabeceraID_TIPO_GIRO_CLIENTE: TIntegerField;
    xFacturaCabeceraCODIGO_GIRO_CLIENTE: TIntegerField;
    xFacturaCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField;
    xFacturaCabeceraCODIGO_GIRO_EMPRESA: TIntegerField;
    xFacturaCabeceraTIPO_VENTA: TIntegerField;
    xFacturaCabeceraCODIGO_RESPUESTA_SII: TMemoField;
    xFacturaCabeceraFOLIO: TIntegerField;
    xFacturaCabeceraTIPO_DOC_TRIBUTARIO: TStringField;
    xFacturaCabeceraID_TIPO_DESPACHO: TIntegerField;
    xFacturaCabeceraSII_FMA_PAGO: TSmallintField;
    xFacturaCabeceraSIN_RECIBOS: TSmallintField;
    xFacturaCabeceraFECHA_CON: TSQLTimeStampField;
    xFacturaCabeceraNROLINREF: TIntegerField;
    xFacturaCabeceraTPODOCREF: TStringField;
    xFacturaCabeceraFOLIOREF: TStringField;
    xFacturaCabeceraRUTOTR: TStringField;
    xFacturaCabeceraFCHREF: TSQLTimeStampField;
    xFacturaCabeceraCODREF: TIntegerField;
    xFacturaCabeceraRAZONREF: TStringField;
    xFacturaCabeceraFECHA_ENTREGA_REPARTO: TSQLTimeStampField;
    xFacturaCabeceraZ_OBSERVACION: TStringField;
    xFacturaCabeceraENTRADA_FACTURACION: TIntegerField;
    xFacturaCabeceraZ_REF_CLIENTE: TStringField;
    xFacturaCabeceraEMPAQUETADO_EMPRESA: TSmallintField;
    xFacturaCabeceraDIR_RECOGIDA_MANUAL: TMemoField;
    xFacturaCabeceraDIR_ENTREGA_MANUAL: TMemoField;
    xFacturaCabeceraEQUIPO_RECOGIDA: TStringField;
    xFacturaCabeceraEQUIPO_ENTREGA: TStringField;
    xFacturaCabeceraMATRICULA_RECOGIDA: TStringField;
    xFacturaCabeceraMATRICULA_ENTREGA: TStringField;
    xFacturaCabeceraFECHA_RECOGIDA_MANUAL: TSQLTimeStampField;
    xFacturaCabeceraFECHA_ENTREGA_MANUAL: TSQLTimeStampField;
    xFacturaCabeceraSII_ID_DOC_REF: TIntegerField;
    xFacturaCabeceraUSUARIO_CREACION: TSmallintField;
    xFacturaCabeceraVALOR_UNIDAD_FOMENTO: TFloatField;
    xFacturaCabeceraPERIODO_FACTURACION_INI: TSQLTimeStampField;
    xFacturaCabeceraPERIODO_FACTURACION_FIN: TSQLTimeStampField;
    xFacturaCabeceraINDSERVICIO: TIntegerField;
    xFacturaCabeceraRECIBO_PAGADO: TIntegerField;
    xFacturaCabeceraLEGAL_LITERALS: TMemoField;
    xFacturaCabeceraCOD_MOTIVO_ABONO: TIntegerField;
    xFacturaCabeceraEMITIDA_POR_TERCEROS: TSmallintField;
    xFacturaCabeceraID_FICHA_TECNICA: TIntegerField;
    xFacturaCabeceraMATRICULA: TStringField;
    xFacturaCabeceraTITULO_GIRO_CLIENTE: TStringField;
    xFacturaCabeceraORIGEN_DOCUMENTO: TStringField;
    xFacturaDetalle: TFDQuery;
    DSxFacturaDetalle: TDataSource;
    xNcfDet: TFDQuery;
    xNcfDetTIPO: TStringField;
    xNcfDetSERIE: TStringField;
    xNcfDetPREFIJO: TStringField;
    xNcfDetLINEA: TSmallintField;
    xNcfDetORDEN: TSmallintField;
    xNcfDetFECHA_INI: TSQLTimeStampField;
    xNcfDetCONTADOR_INI: TIntegerField;
    xNcfDetCONTADOR_FIN: TIntegerField;
    xNcfDetCONTADOR_ACTUAL: TIntegerField;
    xNcfDetACTIVO: TSmallintField;
    xNcfDetTIPO_NCF: TSmallintField;
    xNcfDetFECHA_FIN: TSQLTimeStampField;
    xNcfDetFOLIO_INI: TIntegerField;
    xNcfDetFOLIO_FIN: TIntegerField;
    xNcfDetNUM_APROBACION: TIntegerField;
    xNcfDetANO_APROBACION: TIntegerField;
    xNcfDetSERIE_DIR: TStringField;
    xNcfDetFICHERO: TStringField;
    xNcfDetCLAVE: TStringField;
    xNcfDetCERTIFICADO: TStringField;
    xNcfDetEMPRESA: TSmallintField;
    xNcfDetCANAL: TSmallintField;
    xNcfDetVERSION_NCF: TStringField;
    DSxNcfDet: TDataSource;
    xFormaPago: TFDQuery;
    xFormaPagoTIPO_PAGO: TIntegerField;
    DSxFormaPago: TDataSource;
    xTerceroCliente: TFDQuery;
    DSxTerceroCliente: TDataSource;
    xEmisor: TFDQuery;
    DSxEmisor: TDataSource;
    xDGIIConfiguracion: TFDQuery;
    DSxDGIIConfiguracion: TDataSource;
    xECFVentas: TFDQuery;
    DSxECFVentas: TDataSource;
    xFacturaDetalleORDEN: TIntegerField;
    xFacturaDetalleLINEA: TIntegerField;
    xFacturaDetalleARTICULO: TStringField;
    xFacturaDetalleTITULO: TStringField;
    xFacturaDetalleUNIDADES: TFloatField;
    xFacturaDetallePRECIO: TFloatField;
    xFacturaDetalleI_DESCUENTO: TFloatField;
    xFacturaDetalleNOTAS: TMemoField;
    xFacturaDetalleDESCUENTO: TCurrencyField;
    xFacturaDetalleSIGNO_UNIDADES: TStringField;
    xFacturaDetalleTIPO_IVA: TSmallintField;
    xFacturaDetalleB_IMPONIBLE: TFloatField;
    xFacturaDetalleB_DTO_LINEA: TFloatField;
    xFacturaDetalleB_COMISION: TFloatField;
    xFacturaDetalleBRUTO: TFloatField;
    xFacturaDetalleCOMISION: TCurrencyField;
    xFacturaDetalleCOSTE_ADICIONAL: TFloatField;
    xFacturaDetalleLIQUIDO: TCurrencyField;
    xFacturaDetalleP_IVA: TCurrencyField;
    xTerceroClienteTERCERO: TIntegerField;
    xTerceroClienteNOMBRE_COMERCIAL: TStringField;
    xTerceroClienteNOMBRE_R_SOCIAL: TStringField;
    xTerceroClienteTIPO_RAZON: TStringField;
    xTerceroClienteNIF: TStringField;
    xTerceroClienteDIR_CLASE: TSmallintField;
    xTerceroClienteDIR_TIPO: TStringField;
    xTerceroClienteDIR_NOMBRE: TStringField;
    xTerceroClienteDIR_NOMBRE_2: TStringField;
    xTerceroClienteDIR_NOMBRE_3: TStringField;
    xTerceroClienteDIR_NUMERO: TStringField;
    xTerceroClienteDIR_BLOQUE_ESCALERA: TStringField;
    xTerceroClienteDIR_PISO: TStringField;
    xTerceroClienteDIR_PUERTA: TStringField;
    xTerceroClienteDIR_LOCALIDAD: TStringField;
    xTerceroClienteCOLONIA: TStringField;
    xTerceroClienteDIR_DEFECTO: TSmallintField;
    xTerceroClienteFECHA_ALTA: TSQLTimeStampField;
    xTerceroClienteNOTAS: TMemoField;
    xTerceroClienteTELEFONO01: TStringField;
    xTerceroClienteTELEFONO02: TStringField;
    xTerceroClienteTELEFAX: TStringField;
    xTerceroClienteEMAIL: TStringField;
    xTerceroClienteWEB: TStringField;
    xTerceroClienteIMAGEN: TIntegerField;
    xTerceroClienteCLIENTE_POTENCIAL: TSmallintField;
    xTerceroClienteCODIGO_EDI: TStringField;
    xTerceroClienteREGISTRO_MERCANTIL: TStringField;
    xTerceroClienteTIT_LOCALIDAD: TStringField;
    xTerceroClienteCODIGO_POSTAL: TStringField;
    xTerceroClienteID_LOCAL: TIntegerField;
    xTerceroClienteFECHA_NACIMIENTO: TSQLTimeStampField;
    xTerceroClienteCARNET_APLICADOR: TStringField;
    xTerceroClienteFECHA_VALIDEZ_CARNET_APLICADOR: TSQLTimeStampField;
    xTerceroClienteLATITUD: TFloatField;
    xTerceroClienteLONGITUD: TFloatField;
    xTerceroClientePAIS_TERCERO: TStringField;
    xTerceroClienteTIPO_DOC_IDENT: TStringField;
    xTerceroClientePAIS_DIRECCION: TStringField;
    xTerceroClientePROVINCIA_DIRECCION: TStringField;
    xTerceroClienteREGION_DIRECCION: TStringField;
    xTerceroClientePOBLACION_DIRECCION: TStringField;
    xTerceroClienteDIRECCION: TSmallintField;
    xTerceroClienteDIR_TRANSPORTISTA: TIntegerField;
    xTerceroClienteDIRECCION_LITERAL: TMemoField;
    xTerceroClienteDIRECCION_CODIGO_POSTAL: TStringField;
    xTerceroClienteTITULO_REGION: TStringField;
    xTerceroClienteTITULO_PROVINCIA: TStringField;
    xTerceroClienteTITULO_POBLACION: TStringField;
    xTerceroClienteTITULO_CODIGO_POSTAL: TStringField;
    xTerceroClienteTITULO_PROVINCIA_LOC: TStringField;
    xTerceroClienteCOMO_NOS_CONOCIERON: TIntegerField;
    xEmisorNIF: TStringField;
    xEmisorNOMBRE_R_SOCIAL: TStringField;
    xEmisorTELEFONO01: TStringField;
    xEmisorEMAIL: TStringField;
    xEmisorDIR_COMPLETA_N: TStringField;
    xEmisorWEB: TStringField;
    xEmisorNOMBRE_COMERCIAL: TStringField;
    xDGIIConfiguracionEMPRESA: TSmallintField;
    xDGIIConfiguracionTOKEN: TStringField;
    xDGIIConfiguracionURL_BASE: TStringField;
    xECFVentasID_S: TIntegerField;
    xECFVentasID_ENVIO: TStringField;
    xECFVentasSTAMP_DATE: TStringField;
    xECFVentasSTATUS: TStringField;
    xECFVentasSECURITY_CODE: TStringField;
    xECFVentasSEQUENCE_CONSUMED: TSmallintField;
    xECFVentasENCF: TStringField;
    xECFVentasURL_XML: TStringField;
    xECFVentasURL_PDF: TStringField;
    xECFVentasXML: TMemoField;
    xECFVentasPDF: TBlobField;
    xECFVentasDOCUMENT_STAMP_URL: TStringField;
    xECFVentasTRACK_ID: TStringField;
    xECFVentasENVIO_RESPUESTA_JSON: TMemoField;
    xECFVentasCONSULTA_RESPUESTA_JSON: TMemoField;
    xECFVentasGOVERMENT_RESPONSE: TStringField;
    xECFVentasMENSAJE_ERROR_ENVIO_ECF: TStringField;
    xECFVentasSTATUS_CONSULTA: TStringField;
    xECFVentasLEGAL_STATUS_CONSULTA: TStringField;
    procedure xFacturaCabeceraAfterOpen(DataSet: TDataSet);
    procedure xFacturaCabeceraBeforeClose(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function GeneraFicheroJson31(ID_S: integer): string;
    function LeeYGuardaDatosDeEnvio(IdDoc, CodigoDeRespuesta: integer; Respuesta, MensajeError: TStrings): string;
    procedure LeeYGuardaDatosDeConsulta(IdDoc, CodigoDeRespuesta: integer; Respuesta, MensajeError: TStrings);
    procedure ObtieneDatosFacturaDelfos(ID_S: integer);
    procedure EnviaEcf(IdDoc: integer);
    procedure PostJsonIdHTTP(Token, UrlConsulta, FicheroJson: string; var CodigoDeRespuesta: integer; Respuesta: TStrings; MensajeError: TStrings);
    procedure GetJsonIdHTTP(Token, UrlConsulta: string; var CodigoDeRespuesta: integer; Respuesta: TStrings; MensajeError: TStrings);
  end;

var
  DMENCFDOM: TDMENCFDOM;

implementation

uses UUtiles, ULog, UFMInformacionEnvioDte, vcl.forms, Vcl.Controls, IdHTTP, IdSSLOpenSSL;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMENCFDOM.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;
end;

procedure TDMENCFDOM.xFacturaCabeceraAfterOpen(DataSet: TDataSet);
begin
  xNcfDet.Open;
  xFormaPago.Open;
  xTerceroCliente.Open;
  xEmisor.Open;
  xFacturaDetalle.Open;
  xDGIIConfiguracion.Open;
  xECFVentas.Open;
end;

procedure TDMENCFDOM.xFacturaCabeceraBeforeClose(DataSet: TDataSet);
begin
  xNcfDet.Close;
  xFormaPago.Close;
  xTerceroCliente.Close;
  xEmisor.Close;
  xFacturaDetalle.Close;
  xDGIIConfiguracion.Close;
  xECFVentas.Close;
end;

function TDMENCFDOM.GeneraFicheroJson31(ID_S: integer): string;
var
  TieneItbisI1, TieneItbisI2, TieneItbisI3: boolean;
  JSONRoot, JSONIdDoc, JSONEmisor, JSONComprador, JSONTotales: TlkJSONobject;
  JSONDetalleItems, JSONCodigoTablaItem, JSONSubdescuentoTablaItem: TlkJSONlist;
  JSONDetalleItem, JSONItemCodigo, JSONItemSubDescuento: TlkJSONobject;
  Linea, IndicadorFacturacion: integer;

  function TieneItbis(IdS, PIVA: integer): boolean;
  begin
    with DameQueryRO(nil, DMMAin.DB) do
    begin
      try
        SQL.Add(' SELECT COUNT(TIPO_IVA) EXISTE ');
        SQL.Add(' FROM GES_CABECERAS_S_REDONDEOS ');
        SQL.Add(' WHERE ');
        SQL.Add(' ID_S = :ID_S AND ');
        SQL.Add(' P_IVA = :P_IVA ');
        ParamByName('ID_S').AsInteger := IdS;
        ParamByName('P_IVA').AsFloat := PIVA;
        Open;
        Result := (FieldByName('EXISTE').AsInteger > 0);
      finally
        Free;
      end;
    end;
  end;

begin
  /// Crea fichero con formato JSON de la factura.
  /// Devuelve ruta y nombre del fichero generado. (%TEMP%\factura_electronica-[ID_S].json)

  Result := '';

  // Crear el objeto JSON principal
  JSONRoot := TlkJSONobject.Create;
  TieneItbisI1 := TieneItbis(ID_S, 18);
  TieneItbisI2 := TieneItbis(ID_S, 16);
  TieneItbisI3 := TieneItbis(ID_S, 0);

  try
    // Sección idDoc
    JSONIdDoc := TlkJSONobject.Create;
    JSONIdDoc.Add('encf', Trim(xFacturaCabeceraZ_PREFIJO_NCF.AsString) +
      Ajusta(Trim(xFacturaCabeceraZ_CONTADOR_NCF.AsString), 'I', 10, '0'));
    JSONIdDoc.Add('sequenceDueDate', FormatDateTime('yyyy-mm-dd', xNcfDetFECHA_FIN.AsDateTime));

    // -Condicional-
    // Indica si en la línea de detalle, el monto se encuentra con ITBIS incluido (impuestos adicionales no están incluidos en el precio del item).
    // Condicional a que el bien o servicio sea gravado con ITBIS.Indica si en la línea de detalle, el monto se encuentra con ITBIS incluido (impuestos adicionales no están incluidos en el precio del item).
    // Condicional a que el bien o servicio sea gravado con ITBIS.
    // a) Valor 0 si los montos en las líneas sección B “Detalle de Bienes o Servicios” no tienen ITBIS incluido.
    // b) Valor 1 si los montos en las líneas sección B “Detalle de Bienes o Servicios” se encuentran con ITBIS incluido.
    JSONIdDoc.Add('taxAmountIndicator', 0);

    // TODO - Verificar si es correcto
    // -Obligatorio-
    // Indica el tipo de ingreso recibido, según clasificación del formato de envío de ventas de Bienes o Servicios.
    // a) Código Tipo:
    // 01: Ingresos por operaciones (No financieros). -  Valor para la API 1
    // 02: Ingresos Financieros - Valor para la API 2
    // 03: Ingresos Extraordinarios - Valor para la API 3
    // 04: Ingresos por Arrendamientos - Valor para la API 4
    // 05: Ingresos por Venta de Activo Depreciable - Valor para la API 5
    // 06: Otros Ingresos
    JSONIdDoc.Add('incomeType', 1);

    // -Obligatorio-
    // Indica el tipo de pago del cliente.
    // Las facturas por entrega gratuita(código 3), no son válidas para crédito fiscal.
    // a) Código Tipo:
    // 1: Contado
    // 2: Crédito
    // 3: Gratuito
    JSONIdDoc.Add('paymentType', 1);

    JSONRoot.Add('idDoc', JSONIdDoc);

    // Seccion Emisor
    JSONEmisor := TlkJSONobject.Create;
    JSONEmisor.Add('rnc', xEmisorNIF.AsString);
    JSONEmisor.Add('companyName', xEmisorNOMBRE_R_SOCIAL.AsString);
    JSONEmisor.Add('tradename', xEmisorNOMBRE_COMERCIAL.AsString);
    JSONEmisor.Add('branchOffice', 'xxx');
    JSONEmisor.Add('address', Trim(xEmisorDIR_COMPLETA_N.AsString));
    JSONEmisor.Add('stampDate', FormatDateTime('yyyy-mm-dd', xFacturaCabeceraFECHA.AsDateTime));
    JSONRoot.Add('sender', JSONEmisor);

    // Seccion Comprador
    JSONComprador := TlkJSONobject.Create;
    JSONComprador.Add('rnc', xTerceroClienteNIF.AsString);
    JSONComprador.Add('companyName', xTerceroClienteNOMBRE_R_SOCIAL.AsString);
    JSONComprador.Add('address', xFacturaCabeceraDIR_COMPLETA.AsString);
    JSONRoot.Add('buyer', JSONComprador);

    // Seccion totales
    JSONTotales := TlkJSONobject.Create;

    // Monto Gravado Total - Condicional
    // Total de la suma de valores de monto gravado ITBIS a diferentes tasas.
    // Condicional a que exista Monto gravado1, y/o Monto gravado 2 y/o Monto gravado 3.
    with DameQueryRO(nil, DMMAin.DB) do
    begin
      try
        SQL.Add(' SELECT SUM(S_BASES) FROM GES_CABECERAS_S_REDONDEOS ');
        SQL.Add(' WHERE ');
        SQL.Add(' ID_S = :ID_S ');
        ParamByName('ID_S').AsInteger := ID_S;
        Open;
        JSONTotales.Add('totalTaxedAmount', FieldByName('SUM').AsFloat);
      finally
        Free;
      end;
    end;

    // Monto Gravado ITBIS Tasa 1 -Condicional
    // Total de la suma de valores de Ítems gravados asignados a ITBIS tasa 1 (tasa 18%), menos descuentos más recargos.
    // Condicional a que en la línea de detalle exista algún ítem gravado a tasa ITBIS1.
    if (TieneItbisI1) then
    begin
      with DameQueryRO(nil, DMMAin.DB) do
      begin
        try
          SQL.Add(' SELECT SUM(S_BASES) FROM GES_CABECERAS_S_REDONDEOS ');
          SQL.Add(' WHERE ');
          SQL.Add(' ID_S = :ID_S AND ');
          SQL.Add(' P_IVA = 18 ');
          ParamByName('ID_S').AsInteger := ID_S;
          Open;
          JSONTotales.Add('i1AmountTaxed', FieldByName('SUM').AsFloat);
        finally
          Free;
        end;
      end;
    end;

    // MontoGravadoI2 - Condicional
    // Total de la suma de valores de Ítems gravados asignados a ITBIS tasa 2(tasa 16%), menos descuentos más recargos.
    // Condicional a que en la línea de detalle exista algún ítem gravado a tasa ITBIS2.
    if (TieneItbisI2) then
    begin
      with DameQueryRO(nil, DMMAin.DB) do
      begin
        try
          SQL.Add(' SELECT SUM(S_BASES) FROM GES_CABECERAS_S_REDONDEOS ');
          SQL.Add(' WHERE ');
          SQL.Add(' ID_S = :ID_S AND ');
          SQL.Add(' P_IVA = 16 ');
          ParamByName('ID_S').AsInteger := ID_S;
          Open;
          JSONTotales.Add('i2AmountTaxed', FieldByName('SUM').AsFloat);
        finally
          Free;
        end;
      end;
    end;

    // MontoGravadoI3 - Condicional
    // Total de la suma de valores de Ítems gravados asignados a ITBIS tasa 3 (tasa 0%), menos descuentos más recargos.
    // Condicional a que en la línea de detalle exista algún ítem gravado a tasa ITBIS3.
    if (TieneItbisI3) then
    begin
      with DameQueryRO(nil, DMMAin.DB) do
      begin
        try
          SQL.Add(' SELECT SUM(S_BASES) FROM GES_CABECERAS_S_REDONDEOS ');
          SQL.Add(' WHERE ');
          SQL.Add(' ID_S = :ID_S AND ');
          SQL.Add(' P_IVA = 0 ');
          ParamByName('ID_S').AsInteger := ID_S;
          Open;
          JSONTotales.Add('i3AmountTaxed', FieldByName('SUM').AsFloat);
        finally
          Free;
        end;
      end;
    end;

    // TODO - Monto Exento - Condicional **** Pendiente de preguntar cual es la diferencia con tipo de Iva cero****

    // ITBIS Tasa 1 - Condicional
    // Tasa de ITBIS 1 (18%).
    // Condicional a que en la línea de detalle exista ítem gravado a tasa 1.
    if (TieneItbisI1) then
      JSONTotales.Add('itbisS1', 18);

    // ITBIS Tasa 2 - Condicional
    // Tasa de ITBIS 2 (16%).
    // Condicional a que en la línea de detalle exista ítem gravado a tasa 2.
    if (TieneItbisI2) then
      JSONTotales.Add('itbisS2', 16);

    // ITBIS Tasa 3 - Condicional
    // Tasa de ITBIS 3 (0%).
    // Condicional a que en la línea de detalle exista ítem gravado a tasa 3.
    if (TieneItbisI3) then
      JSONTotales.Add('itbisS3', 0);

    // TotalITBIS
    // Total de la suma de valores de ITBIS a diferentes tasas.
    // Condicional a que exista Total ITBIS Tasa 1, y/o Total ITBIS Tasa 2 y/o Total ITBIS Tasa 3.
    with DameQueryRO(nil, DMMAin.DB) do
    begin
      try
        SQL.Add(' SELECT SUM(I_IVA) FROM GES_CABECERAS_S_REDONDEOS ');
        SQL.Add(' WHERE ');
        SQL.Add(' ID_S = :ID_S ');
        ParamByName('ID_S').AsInteger := ID_S;
        Open;
        JSONTotales.Add('itbisTotal', FieldByName('SUM').AsFloat);
      finally
        Free;
      end;
    end;

    // Total ITBIS Tasa 1
    // Valor numérico igual a Monto Gravado ITBIS Tasa2*tasa ITBIS 2.
    // Condicional a que exista Monto Gravado tasa 2 y tasa ITBIS 2.
    if (TieneItbisI1) then
    begin
      with DameQueryRO(nil, DMMAin.DB) do
      begin
        try
          SQL.Add(' SELECT SUM(I_IVA) FROM GES_CABECERAS_S_REDONDEOS ');
          SQL.Add(' WHERE ');
          SQL.Add(' ID_S = :ID_S AND ');
          SQL.Add(' P_IVA = 18 ');
          ParamByName('ID_S').AsInteger := ID_S;
          Open;
          JSONTotales.Add('itbis1Total', FieldByName('SUM').AsFloat);
        finally
          Free;
        end;
      end;
    end;

    // Total ITBIS Tasa 2
    // Valor numérico igual a Monto Gravado ITBIS Tasa2*tasa ITBIS 2.
    // Condicional a que exista Monto Gravado tasa 2 y tasa ITBIS 2.
    if (TieneItbisI2) then
    begin
      with DameQueryRO(nil, DMMAin.DB) do
      begin
        try
          SQL.Add(' SELECT SUM(I_IVA) FROM GES_CABECERAS_S_REDONDEOS ');
          SQL.Add(' WHERE ');
          SQL.Add(' ID_S = :ID_S AND ');
          SQL.Add(' P_IVA = 16 ');
          ParamByName('ID_S').AsInteger := ID_S;
          Open;
          JSONTotales.Add('itbis2Total', FieldByName('SUM').AsFloat);
        finally
          Free;
        end;
      end;
    end;

    // Total ITBIS Tasa3
    // Valor numérico igual a Monto gravado ITBIS Tasa3*tasa ITBIS 3.
    // Condicional a que exista Monto Gravado tasa 3 y tasa ITBIS 3.
    if (TieneItbisI3) then
    begin
      with DameQueryRO(nil, DMMAin.DB) do
      begin
        try
          SQL.Add(' SELECT SUM(I_IVA) FROM GES_CABECERAS_S_REDONDEOS ');
          SQL.Add(' WHERE ');
          SQL.Add(' ID_S = :ID_S AND ');
          SQL.Add(' P_IVA = 0');
          ParamByName('ID_S').AsInteger := ID_S;
          Open;
          JSONTotales.Add('itbis3Total', FieldByName('SUM').AsFloat);
        finally
          Free;
        end;
      end;
    end;

    JSONTotales.Add('totalAmount', xFacturaCabeceraLIQUIDO.AsFloat);
    JSONRoot.Add('totals', JSONTotales);

    // Seccion de detalle
    JSONDetalleItems := TlkJSONlist.Create;
    Linea := 1;
    with xFacturaDetalle do
    begin
      First;

      while not EOF do
      begin
        // Item
        JSONDetalleItem := TlkJSONobject.Create;
        // Indicador de Facturación - Obligatorio
        // Indica si el ítem es exento, si es gravado, o No facturable. Indicará las distintas tasas:
        // 0: No Facturable
        // ITBIS 1: ítem gravado a ITBIS tasa1 (18%).
        // ITBIS 2: ítem gravado a ITBIS tasa2 (16%).
        // ITBIS 3: ítem gravado a ITBIS tasa3 (0%).
        // E: Exento TODO - Verificar si es exento
        IndicadorFacturacion := 0;
        if (xFacturaDetalleP_IVA.AsFloat = 18) then
          IndicadorFacturacion := 1
        else if (xFacturaDetalleP_IVA.AsFloat = 16) then
          IndicadorFacturacion := 2
        else if (xFacturaDetalleP_IVA.AsFloat = 0) then
          IndicadorFacturacion := 3;

        JSONDetalleItem.Add('billingIndicator', IndicadorFacturacion);

        // Indicador Bien o Servicio - Obligatorio
        // Identifica si el ítem corresponde a Bien o Servicio.
        // a) Indicar si es Valor: TODO: Averiguar como definir este indicador
        // 1: Bien
        // 2: Servicio
        JSONDetalleItem.Add('goodServiceIndicator', 1);

        JSONDetalleItem.Add('lineNumber', Linea);

        // Datos de Codigo del Item
        JSONCodigoTablaItem := TlkJSONlist.Create;
        JSONItemCodigo := TlkJSONobject.Create;

        // Tipo Código - Opcional
        // Tipo de codificación utilizada para el ítem
        // Standard: EAN, PLU, DUN o Interna (Hasta 5 tipos de códigos)
        JSONItemCodigo.Add('codeType', 'Interna');
        JSONItemCodigo.Add('itemCode', Copy(xFacturaDetalleARTICULO.AsString, 1, 14));
        JSONCodigoTablaItem.Add(JSONItemCodigo);
        JSONDetalleItem.Add('itemCodeTable', JSONCodigoTablaItem);

        JSONDetalleItem.Add('itemName', Copy(xFacturaDetalleTITULO.AsString, 1, 80));
        JSONDetalleItem.Add('quantityItem', xFacturaDetalleUNIDADES.AsFloat);
        JSONDetalleItem.Add('unitPriceItem', xFacturaDetallePRECIO.AsFloat);

        // Monto Descuento
        // Totaliza todos los subdescuentos otorgados al ítem en montos.
        // Condicional a que exista Monto Subdescuento.
        if (xFacturaDetalleI_DESCUENTO.AsFloat > 0) then
        begin
          JSONDetalleItem.Add('DescuentoMonto', FloatToStr(xFacturaDetalleI_DESCUENTO.AsFloat));

          // Detalle de descuentos
          // Condicional a que exista descuento en el ítem. Se pueden incluir 12 repeticiones. Incluye los tres campos siguientes:
          // *** De momento ponemos solo un descuento por linea
          // Datos de Codigo del Item
          JSONSubdescuentoTablaItem := TlkJSONlist.Create;
          JSONItemSubDescuento := TlkJSONobject.Create;

          // Indica si el Subdescuento está en monto ($) o porcentaje (%). Condicional a que exista descuento en el ítem.
          JSONItemSubDescuento.Add('TipoSubDescuento', '$');

          // Correspondiente al valor del descuento expresado en monto.
          // Si va el subdescuento en %, deberá ir el monto del subdescuento.
          JSONItemSubDescuento.Add('MontoSubDescuento', FloatToStr(xFacturaDetalleI_DESCUENTO.AsFloat));
          JSONSubdescuentoTablaItem.Add(JSONItemSubDescuento);
          JSONDetalleItem.Add('TablaSubDescuento', JSONSubdescuentoTablaItem);
        end;

        // TODO - Verificar si es correcto
        { Seguramente será B_DTO_LINEA - solo Base Imponible = Unidades x (Precio - descuento) }
        JSONDetalleItem.Add('itemAmount', xFacturaDetalleB_IMPONIBLE.AsFloat);

        JSONDetalleItems.Add(JSONDetalleItem);
        JSONRoot.Add('itemDetails', JSONDetalleItems);

        Inc(Linea);
        Next;
      end;
    end;

    // Guardo el JSON en un archivo
    with TStringList.Create do
    begin
      try
        Text := TlkJSON.GenerateText(JSONRoot);
        Result := DameTempPath + format('factura_electronica-%d.json', [ID_S]);
        SaveToFile(Result);
      finally
        Free;
      end;
    end;
  finally
    // JSONRoot.Free;
  end;
end;

function TDMENCFDOM.LeeYGuardaDatosDeEnvio(IdDoc, CodigoDeRespuesta: integer;
  Respuesta, MensajeError: TStrings): string;
var
  i: integer;
  CodigoError, DescripcionError: string;
  Documento, NodoPadre, Nodo: TlkJSONbase;
  IDEnvio: string;
  StatusEnvio, UrlXml, UrlPdf: string;
  StampDate: string;
  DocumentStampUrl: string;
  SecurityCode: string;
  SequenceConsumed: integer;
  DetalleError: string;
  DetalleObj: TlkJSONbase;
begin
  /// Procesa respuesta y guarda los datos en la tabla GES_CABECERAS_S_FAC_DGII
  /// Devuelve el ID del Envio

  IDEnvio := '';
  StampDate := '';
  StatusEnvio := '';
  SecurityCode := '';
  SequenceConsumed := 0;
  UrlXml := '';
  UrlPdf := '';
  DocumentStampUrl := '';
  DescripcionError := '';
  if (CodigoDeRespuesta = 201) then
  begin
    // Leemos respuesta
    Documento := TlkJSON.ParseText(Respuesta.Text);
    (*
      // ***Comentado para pruebas
      FicheroTemporalJson := TStringList.Create;
      FicheroTemporalJson.LoadFromFile(FicheroJson);
      Documento := TlkJSON.ParseText(FicheroTemporalJson.Text);
    *)
    try
      // Verificamos si tiene estado del envio la respuesta
      if Assigned(Documento) then
      begin
        Log('Lee respuesta json de envio de ECF');
        NodoPadre := Documento.Field['id'];
        if Assigned(NodoPadre) then
        begin
          IDEnvio := NodoPadre.Field['id'].Value;
          Log('ID de envio:' + IDEnvio);
          FMInformacionEnvioDte.MLog.Lines.Add(_('Se obtuvo el ID de envio: ' + IDEnvio));

          NodoPadre := Documento.Field['stampDate'];
          if Assigned(NodoPadre) then
            StampDate := NodoPadre.Field['stampDate'].Value;

          NodoPadre := Documento.Field['status'];
          if Assigned(NodoPadre) then
            StatusEnvio := NodoPadre.Field['status'].Value;

          NodoPadre := Documento.Field['xml'];
          if Assigned(NodoPadre) then
            UrlXml := NodoPadre.Field['xml'].Value;

          NodoPadre := Documento.Field['pdf'];
          if Assigned(NodoPadre) then
            UrlPdf := NodoPadre.Field['pdf'].Value;

          NodoPadre := Documento.Field['documentStampUrl'];
          if Assigned(NodoPadre) then
            DocumentStampUrl := NodoPadre.Field['documentStampUrl'].Value;

          NodoPadre := Documento.Field['securityCode'];
          if Assigned(NodoPadre) then
            SecurityCode := NodoPadre.Field['securityCode'].Value;

          NodoPadre := Documento.Field['sequenceConsumed'];
          if Assigned(NodoPadre) then
          begin
            if (NodoPadre.Field['sequenceConsumed'].Value = True) then
              SequenceConsumed := 1
            else
              SequenceConsumed := 0;
          end;
        end;
      end;
    finally
      Documento.Free;
    end;
  end // Resulado = 201 OK
  else
  begin
    Documento := TlkJSON.ParseText(MensajeError.Text);
    try
      NodoPadre := Documento.Field['errors'];
      if Assigned(NodoPadre) and (NodoPadre is TlkJSONlist) then
      begin
        DescripcionError := '';
        // Recorremos lista de errores
        for i := 0 to TlkJSONlist(NodoPadre).Count - 1 do
        begin
          DetalleObj := TlkJSONobject(TlkJSONlist(NodoPadre).Child[i]);

          Nodo := DetalleObj.Field['code'];
          if Assigned(Nodo) then
          begin
            CodigoError := Nodo.Value;
            Log('Codigo error: ' + CodigoError);
          end
          else
            Log('No se ha podido leer el codigo del error');

          Nodo := DetalleObj.Field['message'];
          if Assigned(Nodo) then
          begin
            DescripcionError := Nodo.Value;
            Log('Descripción del error: ' + DescripcionError);
          end
          else
            Log('No se ha podido leer la descripción del error');

          DetalleError := '(' + CodigoError + '-' + DescripcionError + ') ';

          DescripcionError := DescripcionError + ':' + DetalleError;
        end;
      end
      else
        Log('No se ha podido leer los errore del documento');
    finally
      Documento.Free;
    end;

    Log('DescripcionLineaError:' + DescripcionError);
    FMInformacionEnvioDte.MLog.Lines.Add(_('Se genero el error: ' + DescripcionError));
  end;

  // Guardamos datos obtenidos
  with DameQueryRW(nil,DMMain.DB) do
  begin
    try
      Log('Guardamos el JSON generado en la base de datos select de GES_CABECERAS_S_FAC_DGII');
      SQL.Add(' INSERT INTO GES_CABECERAS_S_FAC_DGII ');
      SQL.Add(' (ID_S, ID_ENVIO, STAMP_DATE,STATUS,SECURITY_CODE, SEQUENCE_CONSUMED, URL_XML, URL_PDF,DOCUMENT_STAMP_URL,ENVIO_RESPUESTA_JSON, MENSAJE_ERROR_ENVIO_ECF) ');
      SQL.Add(' VALUES ');
      SQL.Add (' (:ID_S, :ID_ENVIO, :STAMP_DATE,:STATUS,:SECURITY_CODE, :SEQUENCE_CONSUMED, :URL_XML, :URL_PDF,:DOCUMENT_STAMP_URL,:ENVIO_RESPUESTA_JSON, :MENSAJE_ERROR_ENVIO_ECF) ');
      FieldByName('ID_S').Value := IdDoc;
      FieldByName('ID_ENVIO').Value := IDEnvio;
      FieldByName('STAMP_DATE').Value := StampDate;
      FieldByName('STATUS').Value := StatusEnvio;
      FieldByName('SECURITY_CODE').Value := SecurityCode;
      FieldByName('SEQUENCE_CONSUMED').Value := SequenceConsumed;
      FieldByName('URL_XML').Value := UrlXml;
      FieldByName('URL_PDF').Value := UrlPdf;
      FieldByName('DOCUMENT_STAMP_URL').Value := DocumentStampUrl;
      FieldByName('ENVIO_RESPUESTA_JSON').Value := Respuesta.Text;
      FieldByName('MENSAJE_ERROR_ENVIO_ECF').Value := DescripcionError;

      ExecSQL;
      Transaction.Commit;
    finally
      Free;
    end;
  end;

  with DameQueryRO(nil, DMMAin.DB) do
  begin
    try
      SQL.Add(' SELECT * FROM GES_CABECERAS_S_FAC_DGII ');
      SQL.Add(' WHERE ID_S = :ID_S ');
      ParamByName('ID_S').AsInteger := IdDoc;
      Open;
    finally
      Free;
    end;
  end;

  Result := IDEnvio;
end;

procedure TDMENCFDOM.LeeYGuardaDatosDeConsulta(IdDoc, CodigoDeRespuesta: integer; Respuesta, MensajeError: TStrings);
var
  Documento, NodoPadre : TlkJSONbase;
  IDEnvio : string;
  UrlXml, UrlPdf : string;
  DocumentStampUrl : string;
  SequenceConsumed : integer;
  DocumentNumber : string;
  StatusConsulta : string;
  LegalStatusConsulta : string;
  TrackId : string;
begin
  DocumentNumber := '';
  SequenceConsumed := 0;
  StatusConsulta := '';
  LegalStatusConsulta := '';
  TrackId := '';
  DocumentStampUrl := '';
  UrlXml := '';
  UrlPdf := '';
  if (CodigoDeRespuesta = 200) then
  begin
     // Leemos respuesta
     Documento := TlkJSON.ParseText(Respuesta.Text);
     try
        // Verificamos si tiene ID del envio la respuesta
        if Assigned(Documento) then
        begin
           Log('Lee respuesta json de Consulta de ECF');
           NodoPadre := Documento.Field['id'];
           if Assigned(NodoPadre) then
           begin
              IDEnvio := NodoPadre.Field['id'].Value;
              Log('ID de envio:' + IDEnvio);
              FMInformacionEnvioDte.MLog.Lines.Add(_('Se obtuvo el ID de envio en consulta: ' + IDEnvio));

              NodoPadre := Documento.Field['documentNumber'];
              if Assigned(NodoPadre) then
                 DocumentNumber := NodoPadre.Field['documentNumber'].Value;

              NodoPadre := Documento.Field['sequenceConsumed'];
              if Assigned(NodoPadre) then
              begin
                 if (NodoPadre.Field['sequenceConsumed'].Value = True) then
                    SequenceConsumed := 1
                 else
                    SequenceConsumed := 0;
              end;

              NodoPadre := Documento.Field['status'];
              if Assigned(NodoPadre) then
                 StatusConsulta := NodoPadre.Field['status'].Value;

              NodoPadre := Documento.Field['legalStatus'];
              if Assigned(NodoPadre) then
              begin
                 if Assigned(NodoPadre.Field['legalStatus']) then //Validamos que no sea nulo
                    LegalStatusConsulta := NodoPadre.Field['legalStatus'].Value
                 else
                    LegalStatusConsulta := '';
              end;

              NodoPadre := Documento.Field['trackId'];
              if Assigned(NodoPadre) then
              begin
                 if Assigned(NodoPadre.Field['trackId']) then //Validamos que no sea nulo
                    trackId := NodoPadre.Field['trackId'].Value
                 else
                    trackId := '';
              end;

              NodoPadre := Documento.Field['documentStampUrl'];
              if Assigned(NodoPadre) then
                 DocumentStampUrl := NodoPadre.Field['documentStampUrl'].Value;

              NodoPadre := Documento.Field['xml'];
              if Assigned(NodoPadre) then
                 UrlXml := NodoPadre.Field['xml'].Value;

              NodoPadre := Documento.Field['pdf'];
              if Assigned(NodoPadre) then
                 UrlPdf := NodoPadre.Field['pdf'].Value;
           end;
        end;
     finally
        Documento.Free;
     end;

     // Guardamos datos obtenidos
     with DameQueryRW(nil,DMMain.DB) do
     begin
       try
          // Guardamos el XML generado en la base de datos
          Log('Guardamos el XML generado en la base de datos select de GES_CABECERAS_S_FAC_DGII');
          SQL.Add(' UPDATE GES_CABECERAS_S_FAC_DGII ');
          SQL.Add(' SET ENCF = :ENCF, ');
          SQL.Add('     SEQUENCE_CONSUMED = :SEQUENCE_CONSUMED, ');
          SQL.Add('     STATUS_CONSULTA = :STATUS_CONSULTA, ');
          SQL.Add('     LEGAL_STATUS_CONSULTA = :LEGAL_STATUS_CONSULTA, ');
          SQL.Add('     TRACK_ID = :TRACK_ID, ');
          SQL.Add('     DOCUMENT_STAMP_URL = :DOCUMENT_STAMP_URL, ');
          SQL.Add('     URL_XML = :URL_XML, ');
          SQL.Add('     URL_PDF = :URL_PDF, ');
          SQL.Add('     CONSULTA_RESPUESTA_JSON = :CONSULTA_RESPUESTA_JSON ');
          SQL.Add(' WHERE ID_S = :ID_S ');

          FieldByName('ID_S').Value := IdDoc;
          FieldByName('ENCF').Value := DocumentNumber;
          FieldByName('SEQUENCE_CONSUMED').Value := SequenceConsumed;
          FieldByName('STATUS_CONSULTA').Value := StatusConsulta;
          FieldByName('LEGAL_STATUS_CONSULTA').Value := LegalStatusConsulta;
          FieldByName('TRACK_ID').Value := TrackId;
          FieldByName('DOCUMENT_STAMP_URL').Value := DocumentStampUrl;
          FieldByName('URL_XML').Value := UrlXml;
          FieldByName('URL_PDF').Value := UrlPdf;
          FieldByName('CONSULTA_RESPUESTA_JSON').Value := Respuesta.Text;
          ExecSQL;
          Transaction.Commit;
       finally
          Free;
       end;
     end;

    with DameQueryRO(nil, DMMAin.DB) do
    begin
      try
        SQL.Add(' SELECT * FROM GES_CABECERAS_S_FAC_DGII ');
        SQL.Add(' WHERE ID_S = :ID_S ');
        ParamByName('ID_S').AsInteger := IdDoc;
        Open;
      finally
        Free;
      end;
    end;
  end; // Resulado = 200 OK
end;

procedure TDMENCFDOM.EnviaEcf(IdDoc: integer);
var
  i : integer;
  WndList : Pointer;
  UrlConsultaDocumento : string;
  CodigoDeRespuesta : integer;
  Respuesta : TStrings;
  MensajeError : TStrings;
  Resource : string;
  FicheroJson : string;
  IDEnvio : string;
  IdDocumentoConsulta : string;
begin
  Log(format('Inicio Envio E-CF - ID_S = %d', [IdDoc]));
  FMInformacionEnvioDte := TFMInformacionEnvioDte.Create(Self);
  WndList := DisableTaskWindows(FMInformacionEnvioDte.Handle);

  Resource := 'fiscal-invoices';
  try
     with FMInformacionEnvioDte do
     begin
        LBLGeneral.Caption := _('Inicializando envio...');
        MLog.Lines.Clear;
        Show;
     end;

     // Obtenemos datos factura Delfos
     Log('Obtenemos datos factura');
     FMInformacionEnvioDte.MLog.Lines.Add(_('Obeniendo datos factura'));
     ObtieneDatosFacturaDelfos(IdDoc);

     Log('Creando fichero de intercambio');
     FMInformacionEnvioDte.MLog.Lines.Add(_('Creando fichero de intercambio'));
     FicheroJson := GeneraFicheroJson31(IdDoc);

     FMInformacionEnvioDte.MLog.Lines.Add(format(_('Se ha generado el fichero %s'), [FicheroJson]));
     Log(format('Se ha generado el fichero %s', [FicheroJson]));

     // Enviamos el documento al DGII
     Respuesta := TStringList.Create;
     MensajeError := TStringList.Create;
     try
        Log(format('Enviamos el documento con ID_S: %s al DGII', [IdDoc]));
        FMInformacionEnvioDte.MLog.Lines.Add(format('Enviamos el documento con ID_S: %s al DGII', [IdDoc]));
        PostJsonIdHTTP(xDGIIConfiguracionTOKEN.AsString, xDGIIConfiguracionURL_BASE.AsString + Resource, FicheroJson, CodigoDeRespuesta, Respuesta, MensajeError);

        Log(format('CodigoDeRespuesta: %d', [CodigoDeRespuesta]));
        if Assigned(Respuesta) then
        begin
           Log(format('Respuesta %s', [Respuesta.Text]));
          {$IFDEF Debug}
          Respuesta.SaveTofile(ChangeFileExt(FicheroJson, '_Respuesta.json'));
          {$ENDIF}
        end;

        Log('Se lee y se guarda los datos de acuse de envio');
        FMInformacionEnvioDte.MLog.Lines.Add('Se lee y se guarda los datos de acuse de envio');
        IDEnvio := LeeYGuardaDatosDeEnvio(IdDoc, CodigoDeRespuesta, Respuesta, MensajeError);
     finally
        FreeAndNil(Respuesta);
        FreeAndNil(MensajeError);
     end;

     // Realizamos consulta de estodo del documento enviado
     if (IDEnvio > '') then
     begin
        IdDocumentoConsulta := '/' + IDEnvio + '?pdfType=generic';
        UrlConsultaDocumento := xDGIIConfiguracionURL_BASE.AsString + Resource + IdDocumentoConsulta;

        // Envia la consulta
        Log(format('Se Realiza consulta de estado del documento url: %s', [UrlConsultaDocumento]));
        for i := 10 downto 1 do
        begin
           FMInformacionEnvioDte.MLog.Lines.Add(format(_('Realizando consulta de estado del documento en %d'), [i]));
           Sleep(1000);
        end;

        // Se crean TStrings Respuesta y MensajeError que debo liberar después de usar
        Respuesta := TStringList.Create;
        MensajeError := TStringList.Create;
        try
           GetJsonIdHTTP(xDGIIConfiguracionTOKEN.AsString, UrlConsultaDocumento, CodigoDeRespuesta, Respuesta, MensajeError);
           Log(format('CodigoDeRespuesta: %d', [CodigoDeRespuesta]));
           if Assigned(Respuesta) then
           begin
              Log(format('Respuesta %s', [Respuesta.Text]));
            {$IFDEF Debug}
            Respuesta.SaveTofile(ChangeFileExt(FicheroJson, '_Respuesta_consulta.json'));
            {$ENDIF}
           end;

           // Guardamos datos de la consulta
           LeeYGuardaDatosDeConsulta(IdDoc, CodigoDeRespuesta, Respuesta, MensajeError);
        finally
           FreeAndNil(Respuesta);
           FreeAndNil(MensajeError);
        end;
     end;
  finally
     FMInformacionEnvioDte.MLog.Lines.Add(_('Finalizado el envio del E-CF'));
     Screen.Cursor := crDefault;
     EnableTaskWindows(WndList);
     FMInformacionEnvioDte.Close;
     LogFin(format('Fin Envio E-CF - ID_S = %d', [IdDoc]));
  end;
end;

procedure TDMENCFDOM.ObtieneDatosFacturaDelfos(ID_S: integer);
begin
  with xFacturaCabecera do
  begin
     Close;
     ParamByName('ID_S').AsInteger := ID_S;
     Open;
  end;
end;

procedure TDMENCFDOM.PostJsonIdHTTP(Token, UrlConsulta, FicheroJson: string; var CodigoDeRespuesta: integer; Respuesta: TStrings; MensajeError: TStrings);
var
  IdHTTP : TIdHTTP;
  IdSSLIOHandler : TIdSSLIOHandlerSocketOpenSSL;
  RequestStream : TMemoryStream;
  ResponseStream : TStringStream;
  JSONContent : ansistring;
begin
  Respuesta.Clear;
  MensajeError.Clear;
  CodigoDeRespuesta := 0;

  // Leemos archivo JSON en un AnsiString
  with TFileStream.Create(FicheroJson, fmOpenRead) do
  begin
     try
        SetLength(JSONContent, Size);
        Read(Pointer(JSONContent)^, Size);
     finally
        Free;
     end;
  end;

  // Configuramos componentes Indy
  IdHTTP := TIdHTTP.Create(nil);
  IdSSLIOHandler := TIdSSLIOHandlerSocketOpenSSL.Create(nil);
  RequestStream := TMemoryStream.Create;
  ResponseStream := TStringStream.Create('');
  try
     // Configuracion SSL
     IdSSLIOHandler.SSLOptions.Method := sslvTLSv1;
     IdSSLIOHandler.SSLOptions.Mode := sslmClient;
     IdSSLIOHandler.SSLOptions.VerifyDepth := 0;
     IdSSLIOHandler.SSLOptions.VerifyMode := [];

     // Configurar HTTP
     IdHTTP.IOHandler := IdSSLIOHandler;
     IdHTTP.Request.ContentType := 'application/json; charset=utf-8';
     IdHTTP.Request.Accept := 'application/json';
     IdHTTP.Request.UserAgent := 'Mozilla/5.0 (compatible; Delphi6)';
     IdHTTP.Request.CustomHeaders.Add('Authorization: Bearer ' + Token);
     IdHTTP.Request.CustomHeaders.Add('X-Requested-With: XMLHttpRequest');
     IdHTTP.HandleRedirects := True;
     IdHTTP.ConnectTimeout := 10000;
     IdHTTP.ReadTimeout := 30000;

     // Preparamos el stream de request
     RequestStream.WriteBuffer(Pointer(JSONContent)^, Length(JSONContent));
     RequestStream.Position := 0;

     try
        // Realizamos el POST
        IdHTTP.Post(UrlConsulta, RequestStream, ResponseStream);
        CodigoDeRespuesta := IdHTTP.ResponseCode;
        Respuesta.Text := ResponseStream.DataString;
     except
        on E: EIdHTTPProtocolException do
        begin
           CodigoDeRespuesta := E.ErrorCode;
           MensajeError.Text := E.ErrorMessage;
           Log('Error EIdHTTPProtocolException'+#13#10+
             format('ErrorCode: %d', [E.ErrorCode]) + #13#10 +
             format('ErrorMessage: %d', [E.ErrorMessage]) + #13#10 +
             'Headers:' + #13#10 + IdHTTP.Response.RawHeaders.Text);
        end;
        on E: Exception do
        begin
           {MensajeError.Text := 'Error general: ' + AnsiString(E.ClassName) + ': ' + E.Message;
           DMMain.Log('Error Generico'+#13#10+
             format('ErrorCode: %d', [E.ErrorCode]) + #13#10 +
             format('ErrorMessage: %d', [E.ErrorMessage])); }
        end;
     end;
  finally
     ResponseStream.Free;
     RequestStream.Free;
     IdSSLIOHandler.Free;
     IdHTTP.Free;
  end;
end;

procedure TDMENCFDOM.GetJsonIdHTTP(Token, UrlConsulta: string; var CodigoDeRespuesta: integer; Respuesta: TStrings; MensajeError: TStrings);
var
  IdHTTP : TIdHTTP;
  IdSSLIOHandler : TIdSSLIOHandlerSocketOpenSSL;
  ResponseStream : TStringStream;
begin
  Respuesta.Clear;
  MensajeError.Clear;
  CodigoDeRespuesta := 0;

  IdHTTP := TIdHTTP.Create(nil);
  IdSSLIOHandler := TIdSSLIOHandlerSocketOpenSSL.Create(nil);
  ResponseStream := TStringStream.Create('');
  try
     // CONFIGURACION SSL
     IdSSLIOHandler.SSLOptions.Method := sslvSSLv23;
     IdSSLIOHandler.SSLOptions.SSLVersions := [sslvSSLv2, sslvSSLv3, sslvTLSv1, sslvTLSv1_1, sslvTLSv1_2];
     IdSSLIOHandler.SSLOptions.VerifyDepth := 0;
     IdSSLIOHandler.SSLOptions.VerifyMode := [];

     // Configurar HTTP
     IdHTTP.Request.Clear;  // Limpia headers previos
     IdHTTP.Request.CustomHeaders.Clear;
     IdHTTP.Request.ContentType := 'application/json';
     IdHTTP.Request.Accept := 'application/json';
     IdHTTP.Request.UserAgent := 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'; // User-Agent moderno
     IdHTTP.Request.CustomHeaders.Add('Authorization: Bearer ' + Token); // ¡Formato exacto!

     try
        IdHTTP.Get(UrlConsulta, ResponseStream);
        CodigoDeRespuesta := IdHTTP.ResponseCode;
        if (CodigoDeRespuesta = 200) then
        begin
           Respuesta.Text := ResponseStream.DataString;
           Log('Respuesta de la consulta de estado del documento' + #13#10 +
              format('ResponseCode: %d', [CodigoDeRespuesta]) + #13#10 +
              'Response:' + #13#10 + Respuesta.Text);
        end
        else
           Log('Respuesta de la consulta de estado del documento' + #13#10 +
              format('ResponseCode: %d', [CodigoDeRespuesta]));
     except
        on E: Exception do
        begin
          { MensajeError.Text := 'Error general: ' + AnsiString(E.ClassName) + ': ' + E.Message;
           DMMain.Log('Error general: ' + AnsiString(E.ClassName) + ': ' + E.Message;); }
        end;
     end;
  finally
     ResponseStream.Free;
     IdSSLIOHandler.Free;
     IdHTTP.Free;
  end;
end;

end.
