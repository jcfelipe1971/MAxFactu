unit UDMPedidos;

interface

uses {IDIOMA_CODE}
  gnugettext {IDIOMA_CODE} , System.SysUtils, System.Classes, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.Client, FireDAC.Comp.DataSet, Vcl.Controls;

type
  TDMPedidos = class(TDataModule)
    QCabecera: TFDQuery;
    TUpdate: TFDTransaction;
    TLocal: TFDTransaction;
    QDetalle: TFDQuery;
    DSCabecera: TDataSource;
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
    QCabeceraFECHA_ENTREGA_PREV: TSQLTimeStampField;
    QCabeceraFECHA_REC_CAB: TSQLTimeStampField;
    QCabeceraSERVIDO: TSmallintField;
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraPORTES: TSmallintField;
    QCabeceraTARIFA: TStringField;
    QCabeceraAGRUPACION_KRI: TIntegerField;
    QCabeceraID_S: TIntegerField;
    QCabeceraIDIOMA: TStringField;
    QCabeceraMARGEN_KRI: TCurrencyField;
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
    QCabeceraFECHA_CLIENTE: TSQLTimeStampField;
    QCabeceraTIT_CONTACTO: TStringField;
    QCabeceraFECHA_CREACION_KRI: TSQLTimeStampField;
    QCabeceraZ_REF_CLIENTE: TStringField;
    QCabeceraRANGO: TIntegerField;
    QCabeceraINDICE: TIntegerField;
    QCabeceraTRANSPORTISTA: TIntegerField;
    QCabeceraMODIFICA_DOC: TIntegerField;
    QCabeceraZ_CONTACTO: TSmallintField;
    QCabeceraZ_COD_BARRAS_PED: TIntegerField;
    QCabeceraLISTO_PARA_PREPARAR: TSmallintField;
    QCabeceraPEDIDO_VALORADO: TSmallintField;
    QCabeceraEMPLEADO_RESPONSABLE: TIntegerField;
    QCabeceraEMPLEADO_ATENCION: TIntegerField;
    QCabeceraDOCUMENTO_MUESTRAS: TSmallintField;
    QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField;
    QCabeceraASEGURADO: TStringField;
    QCabeceraPACIENTE: TStringField;
    QCabeceraAUTORIZACION: TStringField;
    QCabeceraPOLIZA: TStringField;
    QCabeceraFEC_REC_IH: TSQLTimeStampField;
    QCabeceraTOTAL_ANTICIPADO: TFloatField;
    QCabeceraUNIDADES: TFloatField;
    QCabeceraZ_OBSERVACION: TStringField;
    QCabeceraCANAL_DST_PEC: TSmallintField;
    QCabeceraSERIE_DST_PEC: TStringField;
    QCabeceraTIPO_DST_PEC: TStringField;
    QCabeceraQPIDE: TStringField;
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
    QCabeceraUSUARIO: TSmallintField;
    QCabeceraRUTA: TIntegerField;
    QCabeceraRUTA_ORDEN: TIntegerField;
    QCabeceraMODO_IVA: TSmallintField;
    QCabeceraID_FICHA_TECNICA: TIntegerField;
    QCabeceraTRATADO: TSmallintField;
    QCabeceraTituloMoneda: TStringField;
    QCabeceraTituloAgente: TStringField;
    QCabeceraTituloTransportista: TStringField;
    QCabeceraTituloFormaPago: TStringField;
    QCabeceraTituloTarifa: TStringField;
    QCabeceraTituloAlmacen: TStringField;
    QCabeceraTituloRango: TStringField;
    QCabeceraTituloIndice: TStringField;
    QCabeceraTituloPorte: TStringField;
    QSeries: TFDQuery;
    xCliente: TFDQuery;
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
    QTarifa: TFDQuery;
    QFormaPago: TFDQuery;
    QFormaPagoFORMA: TStringField;
    QFormaPagoTITULO: TStringField;
    FDUCabecera: TFDUpdateSQL;
    FDUDetalle: TFDUpdateSQL;
    QCabeceraMARGEN: TFloatField;
    QDetalleEMPRESA: TSmallintField;
    QDetalleEJERCICIO: TSmallintField;
    QDetalleCANAL: TSmallintField;
    QDetalleSERIE: TStringField;
    QDetalleTIPO: TStringField;
    QDetalleRIG: TIntegerField;
    QDetalleLINEA: TIntegerField;
    QDetalleESTADO: TSmallintField;
    QDetalleCLIENTE: TIntegerField;
    QDetalleMONEDA: TStringField;
    QDetalleALMACEN: TStringField;
    QDetalleARTICULO: TStringField;
    QDetalleTITULO: TStringField;
    QDetalleUNIDADES: TFloatField;
    QDetalleUNIDADES_SERVIDAS: TFloatField;
    QDetalleUNIDADES_PENDIENTES: TFloatField;
    QDetalleUNIDADES_RESERVADAS: TFloatField;
    QDetalleUNIDADES_PREPARADAS: TFloatField;
    QDetalleSERVIDO: TSmallintField;
    QDetallePRECIO: TFloatField;
    QDetallePIEZAS_X_BULTO: TSmallintField;
    QDetalleBULTOS: TSmallintField;
    QDetalleDESCUENTO: TCurrencyField;
    QDetalleDESCUENTO_2: TCurrencyField;
    QDetalleDESCUENTO_3: TCurrencyField;
    QDetallePRECIO_U_C_DESC: TFloatField;
    QDetalleCOMISION: TCurrencyField;
    QDetalleP_COSTE: TFloatField;
    QDetalleM_MOV_STOCK: TIntegerField;
    QDetalleTIPO_IVA: TSmallintField;
    QDetalleTIPO_IVA_ART: TSmallintField;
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
    QDetalleENTRADA_AGRUPACION: TIntegerField;
    QDetalleNOTAS: TMemoField;
    QDetalleUNIDADES_EXT: TFloatField;
    QDetalleTOTAL_UNIDADES_EXT: TFloatField;
    QDetalleORDEN_PRODUCCION: TIntegerField;
    QDetalleUNIDADES_SEC: TFloatField;
    QDetalleDIRECCION_ENTREGA: TSmallintField;
    QDetallePAIS: TStringField;
    QDetalleID_DETALLES_S: TIntegerField;
    QDetalleID_S: TIntegerField;
    QDetalleID_A: TIntegerField;
    QDetalleID_C_A: TIntegerField;
    QDetalleCOMISION_LINEAL: TFloatField;
    QDetalleI_COMISION_LINEAL: TFloatField;
    QDetalleFECHA_ENTREGA_PREV: TSQLTimeStampField;
    QDetalleFECHA_REC_DET: TSQLTimeStampField;
    QDetalleTITULO_IDIOMA: TStringField;
    QDetalleMARGEN_KRI: TCurrencyField;
    QDetalleTIPO_LINEA_KRI: TIntegerField;
    QDetalleORDEN: TIntegerField;
    QDetalleTIPO_LINEA: TStringField;
    QDetallePROC_PROMOCION: TSmallintField;
    QDetalleORIGEN: TIntegerField;
    QDetalleID_P: TIntegerField;
    QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField;
    QDetallePROYECTO: TIntegerField;
    QDetalleNOTAS2: TMemoField;
    QDetalleCRC_NOTAS: TStringField;
    QDetalleCRC_NOTAS2: TStringField;
    QDetallePRO_NUM_PLANO: TStringField;
    QDetalleNO_FABRICACION_KRI: TStringField;
    QDetalleTIPO_UNIDAD_LOGISTICA: TStringField;
    QDetalleTITULO_UNIDAD_LOGISTICA: TStringField;
    QDetalleU_POR_U_LOGISTICA: TFloatField;
    QDetalleRELACIONAR_U_LOGISTICA: TSmallintField;
    QDetalleUNIDADES_LOGISTICAS: TFloatField;
    QDetalleU_LOGISTICAS_RESERVADAS: TFloatField;
    QDetalleLOTE_SIMPLE: TStringField;
    QDetalleID_DESPIECE: TIntegerField;
    QDetalleFECHA_CAB: TSQLTimeStampField;
    QDetalleFECHA_CONF_DET: TSQLTimeStampField;
    QDetalleCOSTE_ADICIONAL: TFloatField;
    QDetalleID_IMAGEN: TIntegerField;
    QDetallePEDIR: TSmallintField;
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
    QDetalleSU_REFERENCIA: TStringField;
    QDetalleASEGURADO: TStringField;
    QDetallePACIENTE: TStringField;
    QDetalleAUTORIZACION: TStringField;
    QDetallePOLIZA: TStringField;
    QDetalleFEC_REC_IH: TSQLTimeStampField;
    QDetalleINVERSION_SUJETO_PASIVO: TSmallintField;
    QDetalleDECIMALES_UNIDADES: TSmallintField;
    QDetalleSIGNO_UNIDADES: TStringField;
    QDetalleTIPO_IMPUESTO_ADICIONAL: TSmallintField;
    QDetalleP_IMPUESTO_ADICIONAL: TCurrencyField;
    QDetalleID_ESC: TIntegerField;
    QDetalleID_ESC_2: TIntegerField;
    QDetalleID_MEDIDA: TIntegerField;
    QDetalleID_ORDEN: TIntegerField;
    QDetalleAGENTE: TIntegerField;
    QDetallePESO: TFloatField;
    QDetallePESO_TOTAL: TFloatField;
    QDetallePESO_REAL: TFloatField;
    QDetalleDIRECCION_ALM_LOGISTICO: TIntegerField;
    QDetalleLISTO_PARA_PREPARAR: TSmallintField;
    QDetalleECOTASA: TFloatField;
    QDetalleREQUIERE_LOTE_SIMPLE: TSmallintField;
    QDetalleCONTROL_STOCK: TSmallintField;
    QDetalleBARRAS: TStringField;
    QDetalleUE_UNIDADES: TSmallintField;
    QDetalleUE_MEDIDA1: TFloatField;
    QDetalleUE_MEDIDA2: TFloatField;
    QDetalleUE_MEDIDA3: TFloatField;
    QDetalleUE_MEDIDA4: TFloatField;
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
    xClienteIMPORTE_MINIMO_PORTE: TFloatField;
    xClienteID_CLIENTE: TIntegerField;
    xClienteRUTA: TIntegerField;
    xClienteRUTA_ORDEN: TIntegerField;
    xClienteENVIAR_CONFIRMACION_PEDIDO: TSmallintField;
    SPDireccionEnvio: TFDStoredProc;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QCabeceraDIRECCIONChange(Sender: TField);
    procedure ActualizaPorteSegunZona;
    procedure QCabeceraCONTACTOChange(Sender: TField);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
    function PedidoTieneOrden: boolean;
    procedure QCabeceraBeforeInsert(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraBeforeEdit(DataSet: TDataSet);
    procedure QDetalleAfterDelete(DataSet: TDataSet);
    procedure QDetalleAfterPost(DataSet: TDataSet);
    procedure AjustaPorteMinimo;
    procedure QCabeceraAfterScroll(DataSet: TDataSet);
    procedure DuplicarLinea;
    procedure RellenaDatosLinea(Linea: TStrings);
    procedure QCabeceraCLIENTEChange(Sender: TField);
    function DameFechaEntregaPrevista(Cliente: integer; Fecha: TDateTime): TDateTime;
  private
    { Private declarations }
    Param_MODREST006: boolean;
    Param_MODREST015: boolean;
    Param_SYSCONF005: integer;
    Param_MODREST019: boolean;
    Param_DOCREFE002: boolean;
    Param_CLIREFE001: boolean;
    Param_VENULKG001: boolean;
    Param_DOCPREC002: boolean;
    Param_DOCPREC003: boolean;
    Param_VENARTU001: boolean;
    Param_MOVSTKC001: integer;
    Param_VENPREC001: boolean;
    Param_PECLSIM001: boolean;
    param_DOCDESC001: double;
    param_PECNOST001: boolean;
    param_VENPREC002: boolean;
    param_VENUSEC001: boolean;
    param_VENCONT001: boolean;
    AlmacenStock, AlmacenStock2, AlmacenStock3: string;
    AlmacenStockV, AlmacenStockV2, AlmacenStockV3: string;
    AlmacenStockR, AlmacenStockR2, AlmacenStockR3: string;
    AlmacenStockM, AlmacenStockM2, AlmacenStockM3: string;
    AlmacenStockActual, AlmacenStockVirtual, AlmacenStockMontura, AlmacenStockRefBase: boolean;
    RecalculaTarifa, EnviarConfirmacion: boolean;
    ListoParaPreparar_old: integer;
    Empresa, Ejercicio, Canal: integer;
    Pais: string;
    Editando: boolean;
    fecha_old: TDateTime;
    Tarifa, Almacen, monedaold: string;
    Tercero, Cliente, IdDocEliminaPorte: integer;
    unidades_old: double;
    OldLinea: TStrings;
  public
    { Public declarations }
    procedure CambiaSerie(SerieVar: string);
  end;

var
  DMPedidos: TDMPedidos;
  Serie: string;
  Tarifa_old: string;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses
  UDMMain, UEntorno, UUtiles;

{$R *.dfm}

procedure TDMPedidos.DataModuleCreate(Sender: TObject);
begin
  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM VER_CABECERAS_PEDIDO ');
    SQL.Add(' WHERE ');
    SQL.Add(' EMPRESA = :EMPRESA AND ');
    SQL.Add(' EJERCICIO = :EJERCICIO AND ');
    SQL.Add(' CANAL = :CANAL AND ');
    SQL.Add(' SERIE = :SERIE AND ');
    SQL.Add(' TIPO = ''PEC'' ');
    SQL.Add(' ORDER BY EJERCICIO, RIG ');
    Params.ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
    Params.ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
    Params.ParamByName('CANAL').AsInteger := Entorno.Canal;
    Params.ParamByName('SERIE').AsString := Entorno.Serie;

    Open;
  end;

  IdDocEliminaPorte := 0;
  OldLinea := TStringList.Create;
end;

procedure TDMPedidos.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  with QDetalle do
  begin
    Close;
    Open;
  end;
  QSeries.Open;
  xCliente.Open;
  xDirecciones.Open;
  QFormaPago.Open;
  QTarifa.Open;
end;

procedure TDMPedidos.QCabeceraAfterPost(DataSet: TDataSet);
begin
  if RecalculaTarifa then
  begin
    CambiaTarifaVentas(QCabeceraID_S.AsInteger, QCabeceraTARIFA.AsString, Tarifa_old);
    QCabecera.Refresh;
  end;

  if (QCabeceraLISTO_PARA_PREPARAR.AsInteger <> ListoParaPreparar_old) and (QCabeceraLISTO_PARA_PREPARAR.AsInteger = 1) then
    EnviarConfirmacion := (xCliente.FieldByName('ENVIAR_CONFIRMACION_PEDIDO').AsInteger = 1);

end;

procedure TDMPedidos.QCabeceraAfterScroll(DataSet: TDataSet);
begin
  IdDocEliminaPorte := 0;
  fecha_old := QCabeceraFECHA.AsDateTime;
end;

procedure TDMPedidos.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
  if PedidoTieneOrden then
  begin
    MuestraMensaje('Aviso', _('No se puede borrar un pedido con una orden asociada'), '', 'Aceptar', 0);
    Abort;
  end;
end;

procedure TDMPedidos.QCabeceraBeforeEdit(DataSet: TDataSet);
begin
  Empresa := Entorno.Empresa;
  Ejercicio := Entorno.Ejercicio;
  Canal := Entorno.Canal;
  Pais := Entorno.Pais;
  Tarifa := QCabeceraTARIFA.AsString;
  Tercero := xCliente.FieldByName('TERCERO').AsInteger;
  Cliente := xCliente.FieldByName('CLIENTE').AsInteger;
  Almacen := QCabeceraALMACEN.AsString;

  monedaold := QCabeceraMONEDA.AsString;
  unidades_old := QDetalleUNIDADES.AsFloat;
  fecha_old := QCabeceraFECHA.AsDateTime;
  Editando := True;
  Tarifa_old := QCabeceraTARIFA.AsString;
  ListoParaPreparar_old := QCabeceraLISTO_PARA_PREPARAR.AsInteger;
  EnviarConfirmacion := False;
end;

procedure TDMPedidos.QCabeceraBeforeInsert(DataSet: TDataSet);
begin
  Empresa := Entorno.Empresa;
  Ejercicio := Entorno.Ejercicio;
  Canal := Entorno.Canal;
  Pais := Entorno.Pais;
  EnviarConfirmacion := False;
end;

procedure TDMPedidos.QCabeceraBeforePost(DataSet: TDataSet);
var
  Documentos: string;
begin
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;

  QCabeceraSU_REFERENCIA.AsString := Trim(QCabeceraSU_REFERENCIA.AsString);
  QCabeceraZ_REF_CLIENTE.AsString := Trim(QCabeceraZ_REF_CLIENTE.AsString);
  QCabeceraZ_OBSERVACION.AsString := Trim(QCabeceraZ_OBSERVACION.AsString);

  if Param_DOCREFE002 and (QCabeceraSU_REFERENCIA.AsString <> '') then
  begin
    with DameQueryRO(Self, DMMain.DB) do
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
        Open;
        Documentos := FieldByName('DOCUMENTO').AsString;
      finally
        Free;
      end;

      if (Documentos > '') then
        MuestraMensaje('Aviso', format('Hay otro/s documento/s con la misma referencia para este cliente.'#13#10 + '%s', [Documentos]), '', 'Eceptar', 0);
    end;
  end;

  if (QCabeceraZ_REF_CLIENTE.AsString <> '') then
  begin
    with DameQueryRO(Self, DMMain.DB) do
    begin
      try
        SQL.Add(' SELECT LIST(TIPO || '' '' || EJERCICIO || ''-'' || SERIE || ''/'' || RIG, '', '') AS DOCUMENTO ');
        SQL.Add(' FROM GES_CABECERAS_S ');
        SQL.Add(' WHERE ');
        SQL.Add(' EMPRESA = :EMPRESA AND ');
        SQL.Add(' TIPO = :TIPO AND ');
        SQL.Add(' CLIENTE = :CLIENTE AND ');
        SQL.Add(' Z_REF_CLIENTE = :Z_REF_CLIENTE AND ');
        SQL.Add(' ID_S <> :ID_S ');
        ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
        ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
        ParamByName('CLIENTE').AsInteger := QCabeceraCLIENTE.AsInteger;
        ParamByName('Z_REF_CLIENTE').AsString := QCabeceraZ_REF_CLIENTE.AsString;
        ParamByName('ID_S').AsInteger := QCabeceraID_S.AsInteger;
        Open;
        Documentos := FieldByName('DOCUMENTO').AsString;
      finally
        Free;
      end;

      if (Documentos > '') then
        MuestraMensaje('Aviso', format('Hay otro/s documento/s con el mismo nro. de pedido para este cliente.'#13#10 + '%s', [Documentos]), '', 'Aceptar', 0);
    end;
  end;

  if (DataSet.State = dsInsert) then
    DMMain.Contador_Gen(DataSet, 'ID_GES_CABECERAS_S', 'ID_S'); // ID

  // RecalculaPrecios := False;
  RecalculaTarifa := False;
  if Editando then
  begin
    // Cambio de tarifa
    if (QCabeceraTARIFA.AsString <> Tarifa_old) then
    begin
      if (HayCambioIVATarifa(QCabeceraTARIFA.AsString, Tarifa_old)) then
      begin
        if (MuestraMensaje('Aviso', _('ATENCION! Se recalcularán los precios en función la nueva tarifa.'), 'Cancelar', 'Aceptar', 0) = mrok) then
          RecalculaTarifa := True
        else
        begin
          RecalculaTarifa := False;
          QCabeceraTARIFA.AsString := Tarifa_old;
        end;
      end
      else
      begin
        if (MuestraMensaje('Aviso', _('Desea recalcular los precios en función de la nueva.'), 'Cancelar', 'Aceptar', 0) = mrok) then
          RecalculaTarifa := True
        else
          RecalculaTarifa := False;
      end;
    end;
  end;

end;

function TDMPedidos.PedidoTieneOrden: boolean;
var
  id: integer;
begin
  Result := False;
  id := QDetalleID_DETALLES_S.AsInteger;
  with QDetalle do
  begin
    DisableControls;
    try
      First;
      while ((not EOF) and (not Result)) do
      begin
        if (QDetalleID_ORDEN.AsInteger <> 0) then
          Result := True;
        Next;
      end;
    finally
      EnableControls;
    end;
  end;

  Posicionar(QDetalle, 'ID_DETALLES_S', id);
end;

procedure TDMPedidos.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloMoneda.AsString := DMMain.DameTitulo('SYS_MONEDAS', 'TITULO', 'MONEDA', '', '', QCabeceraMONEDA.AsString);
  QCabeceraTituloAgente.AsString := DMMain.DameTitulo('VER_AGENTES', 'TITULO', 'AGENTE', '1000', '', QCabeceraAGENTE.AsString);
  QCabeceraTituloTransportista.AsString := DMMain.DameTitulo('VER_ACREEDORES', 'TITULO', 'ACREEDOR', '1110', '', QCabeceraTRANSPORTISTA.AsInteger);
  QCabeceraTituloFormaPago.AsString := DMMain.DameTitulo('CON_CUENTAS_GES_FP', 'TITULO', 'FORMA_PAGO', '1110', '', QCabeceraFORMA_PAGO.AsString);
  QCabeceraTituloTarifa.AsString := DMMain.DameTitulo('ART_TARIFAS_C', 'TITULO', 'TARIFA', '', '', QCabeceraTARIFA.AsString);
  QCabeceraTituloAlmacen.AsString := DMMain.DameTitulo('ART_ALMACENES', 'TITULO', 'ALMACEN', '', '', QCabeceraALMACEN.AsString);
  QCabeceraTituloRango.AsString := DMMain.DameTitulo('EMP_RANGOS', 'TITULO', 'RANGO', '', '', QCabeceraRANGO.AsInteger);
  QCabeceraTituloIndice.AsString := DMMain.DameTitulo('EMP_RANGOS_INDICES', 'TITULO', 'INDICE', '', '', QCabeceraINDICE.AsInteger);
  QCabeceraTituloPorte.AsString := DMMain.DameTitulo('CON_CUENTAS_GES_PORTES', 'TITULO', 'TIPO', '', '', QCabeceraTIPO_PORTES.AsInteger);
  QCabeceraMARGEN.AsFloat := DMMain.DameMargenUtilidad(QCabeceraS_BASES.AsFloat, QCabeceraC_TOTAL.AsFloat);
end;

function TDMPedidos.DameFechaEntregaPrevista(Cliente: integer; Fecha: TDateTime): TDateTime;
begin
  /// Devuelve la fecha de entrega prevista
  /// Tiene en cuenta la configuracion del cliente y dias laborables si el parmamentro PECFECE002 es uno calendario de la empresa
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT FECHA_ENTREGA_PREV FROM G_DAME_FECHA_ENTREGA_PREV (:EMPRESA, :CLIENTE, :FECHA, :ENTRADA)';
      ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
      ParamByName('CLIENTE').AsInteger := Cliente;
      ParamByName('FECHA').AsDateTime := Fecha;
      ParamByName('ENTRADA').AsInteger := Entorno.Entrada;
      Open;
      Result := FieldByName('FECHA_ENTREGA_PREV').AsDateTime;
    finally
      Free;
    end;
  end;
end;

procedure TDMPedidos.QCabeceraCLIENTEChange(Sender: TField);
begin
  if not DMMain.ClienteBloqueado(QCabeceraCLIENTE.AsInteger) then
  begin
    with xCliente do
    begin
      Close;
      Open;
        // Asignamos a EntornoDoc
      Tercero := FieldByName('TERCERO').AsInteger;
      Tarifa := FieldByName('TARIFA').AsString;
      Cliente := Sender.AsInteger;
        // Asignamos al Pedido
      QCabeceraTERCERO.AsInteger := Tercero;

      if (LeeParametro('VENAGEN001', Serie) = 'N') then
        QCabeceraAGENTE.AsInteger := FieldByName('AGENTE').AsInteger;

      QCabeceraDTO_PP.AsFloat := FieldByName('DESCUENTO_PP').AsFloat;
      QCabeceraDTO_CIAL.AsFloat := FieldByName('DESCUENTO_CIAL').AsFloat;
      QCabeceraMONEDA.AsString := FieldByName('MONEDA').AsString;
      QCabeceraIDIOMA.AsString := FieldByName('IDIOMA').AsString;
      QCabeceraTITULO.AsString := FieldByName('TITULO').AsString;
      QCabeceraNOMBRE_COMERCIAL.AsString := FieldByName('NOMBRE_COMERCIAL').AsString;
      QCabeceraRUTA.AsInteger := FieldByName('RUTA').AsInteger;
      QCabeceraRUTA_ORDEN.AsInteger := FieldByName('RUTA_ORDEN').AsInteger;
      if (Param_CLIREFE001) then
      begin
        if (Trim(FieldByName('SU_REFERENCIA').AsString) > '') then
          QCabeceraSU_REFERENCIA.AsString := FieldByName('SU_REFERENCIA').AsString;
      end
      else
        QCabeceraSU_REFERENCIA.AsString := '';
      QCabeceraFORMA_PAGO.AsString := FieldByName('FORMA_PAGO').AsString;
      QCabeceraTARIFA.AsString := Tarifa;
      QCabeceraDIRECCION.AsInteger := DameDireccionDefectoVentas(FieldByName('EMPRESA').AsInteger, FieldByName('CLIENTE').AsInteger);

      QCabeceraMODO_IVA.AsInteger := FieldByName('MODO_IVA').AsInteger;
      QCabeceraPEDIDO_VALORADO.AsString := FieldByName('PEDIDO_VALORADO').AsString;
      QCabeceraFECHA_ENTREGA_PREV.AsDateTime := DameFechaEntregaPrevista(QCabeceraCLIENTE.AsInteger, QCabeceraFECHA.AsDateTime);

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

    if (LeeParametro('DIRCLA4002', Serie) <> 'S') then
    begin
      if (DMMain.EstadoKri(25) = 1) then
      begin

        with SPDireccionEnvio do
        begin
          Close;
          ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
          ParamByName('CLIENTE').AsInteger := QCabeceraEJERCICIO.AsInteger;
          try
            ExecProc;
            QCabeceraDIRECCION.AsInteger := ParamByName('DIRECCION').AsInteger;
            if Transaction.Active then
              Transaction.Commit;
          except
            on E: Exception do
              MuestraMensaje('Error', _('Error al tener dirección ') + #13#10 + E.Message, 'Aceptar', '', 0);
          end;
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
          Open;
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
  end
  else
    QCabecera.Cancel;
end;

procedure TDMPedidos.QCabeceraCONTACTOChange(Sender: TField);
begin
  if (QCabeceraCONTACTO.AsInteger <> 0) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT AGENTE, NOMBRE, APELLIDOS FROM SYS_TERCEROS_CONTACTOS WHERE TERCERO=' + QCabeceraTERCERO.AsString + ' AND CONTACTO=' + QCabeceraCONTACTO.AsString;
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

procedure TDMPedidos.QCabeceraDIRECCIONChange(Sender: TField);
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

  if (xCliente.FieldByName('TIPO_PORTES').AsInteger = 0) then
  begin
    QCabeceraTIPO_PORTES.AsInteger := 0;
    ActualizaPorteSegunZona;
  end;

  with DameQueryRO(Self, DMMain.DB) do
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
    with DameQueryRO(Self, DMMain.DB) do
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

procedure TDMPedidos.QCabeceraNewRecord(DataSet: TDataSet);
var
  Cliente: integer;
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraSERIE.AsString := Serie;
  QCabeceraTIPO.AsString := 'PEC';
  QCabeceraFECHA.AsDateTime := Entorno.FechaTrab;
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  QCabeceraALMACEN.AsString := DMMain.DameAlmacenDocumento('PEC', Serie);
  QCabeceraSERVIDO.AsInteger := 0;
  QCabeceraLISTO_PARA_PREPARAR.AsInteger := 0;
  QCabeceraCAMPANYA.AsInteger := 0;
  QCabeceraPORTES.AsInteger := 0;
  QCabeceraTARIFA.AsString := Entorno.TarifaDefecto;
  QCabeceraPOR_FINANCIACION.AsFloat := 0;
  QCabeceraTIPO_LINEA_KRI.AsInteger := 0;
  QCabeceraID_S.AsInteger := 0;
  QCabeceraRIG.AsInteger := 0;
  QCabeceraCAMBIO_FIJO.AsInteger := 0;
  QCabeceraMARGEN_KRI.AsFloat := 0;
  QCabeceraTIPO_PORTES.AsInteger := 0;
  QCabeceraPOR_PORTES.AsFloat := 0;
  QCabeceraMARGEN.AsFloat := 0;
  QCabeceraI_PORTES.AsFloat := 0;
  QCabeceraRANGO.AsInteger := 0;
  QCabeceraINDICE.AsInteger := 0;
  QCabeceraDOCUMENTO_MUESTRAS.AsInteger := 0;
  QCabeceraPROYECTO.AsInteger := StrToIntDef(LeeParametro('DOCVPRY001', Serie), 0);
  QCabeceraZ_OBSERVACION.AsString := '';

  Tarifa_old := '';
  Editando := False;

  Cliente := StrToIntDef(LeeParametro('PECCLIE001', Serie), 0);
  if (Cliente <> 0) then
    QCabeceraCLIENTE.AsInteger := Cliente;

  if (LeeParametro('VENAGEN001', Serie) = 'S') then
    QCabeceraAGENTE.AsInteger := DMMain.DameAgenteUsuario(Entorno.IdUsuario);
end;

procedure TDMPedidos.QDetalleAfterDelete(DataSet: TDataSet);
begin
  Graba(DataSet);
end;

procedure TDMPedidos.AjustaPorteMinimo;
var
  BaseImponible: double;
begin
  with DameQueryRO(nil, DMMain.DB) do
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

  if (BaseImponible > xCliente.FieldByName('IMPORTE_MINIMO_PORTE').AsFloat) then
  begin
    if (IdDocEliminaPorte <> QCabeceraID_S.AsInteger) then
    begin
      if MuestraMensaje('Aviso', _('Se ha superado el importe minimo para portes gratis. Desea quitarlos?'), 'Cancelar', 'Aceptar', 0) = mrOk then
      begin
        IdDocEliminaPorte := QCabeceraID_S.AsInteger;

        with DameQueryRW(nil, DMMain.DB) do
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
            Transaction.CommitRetaining;
          finally
            Free;
          end;
        end;
      end;
    end;

  end;
end;

procedure TDMPedidos.RellenaDatosLinea(Linea: TStrings);

  procedure AddField(Linea: TStrings; Campo: string);
  begin
    if (QDetalle.FieldByName(Campo) is TDateTimeField) then
      TStringList(Linea).Add(Campo + '=' + DateTimeToStr(QDetalle.FieldByName(Campo).AsDateTime))
    else
      TStringList(Linea).Add(Campo + '=' + QDetalle.FieldByName(Campo).AsString);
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
    AddField(Linea, 'FECHA_ENTREGA_PREV');
    AddField(Linea, 'DIRECCION_ENTREGA');
    AddField(Linea, 'TITULO_IDIOMA');
    AddField(Linea, 'COSTE_ADICIONAL');
    AddField(Linea, 'TIPO_UNIDAD_LOGISTICA');
    AddField(Linea, 'ID_ESC');
    AddField(Linea, 'FECHA_CONF_DET');
  end;
end;

procedure TDMPedidos.DuplicarLinea;
var
  old_KriConf463, old_KriConf248, old_KriConf429: boolean;
  IdDetallesS, NuevaLinea: integer;
  Precio: double;
begin
  IdDetallesS := QDetalleID_DETALLES_S.AsInteger;

     // Guardo los datos con lo que hay en la linea si KriConf463 estaba deshabilidatdo
  RellenaDatosLinea(OldLinea);
  Precio := QDetalle.FieldByName('PRECIO').AsFloat;

  with QDetalle do
  begin
    Insert;
    QDetalle.FieldByName('PRECIO').AsFloat := Precio;
    Post;
  end;
  NuevaLinea := QDetalleLINEA.AsInteger;

  with DameQueryRW(nil, DMMain.DB) do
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
      Transaction.CommitRetaining;
    finally
      Free;
    end;
  end;

  QDetalle.Last;
end;

procedure TDMPedidos.QDetalleAfterPost(DataSet: TDataSet);
var
  i, UnidadesEnteras: integer;
  (*
    id_esc : integer;
  *)
begin
  Graba(DataSet);

  if (QDetalleID_DESPIECE.AsInteger <> 0) then
  begin
    with DameQueryRW(Self, DMMain.DB) do
    begin
      try
        SQL.Text := 'UPDATE PRO_DESPIECE_CAB SET ID_DETALLE = :ID_DETALLES_S WHERE ID_DESPIECE_CAB = :ID_DESPIECE_CAB AND ID_DETALLE = 0';
        ParamByName('ID_DESPIECE_CAB').AsInteger := QDetalleID_DESPIECE.AsInteger;
        ParamByName('ID_DETALLES_S').AsInteger := QDetalleID_DETALLES_S.AsInteger;
        ExecSQL;
        Transaction.CommitRetaining;
      finally
        Free;
      end;
    end;
  end;

  if xCliente.Active and (xCliente.FieldByName('IMPORTE_MINIMO_PORTE').AsFloat <> 0) then
    AjustaPorteMinimo;

  if (QDetalleREQUIERE_LOTE_SIMPLE.AsInteger = 1) and (QDetalleUNIDADES.AsFloat > 1) then
  begin
    if MuestraMensaje('Aviso', _('¿Desea dividir las unidades en lineas diferentes?'), 'Cancelar', 'Aceptar', 0) = mrOk then
    begin
      UnidadesEnteras := Trunc(QDetalleUNIDADES.AsFloat);

      with DameQueryRW(Self, DMMain.DB) do
      begin
        try
          SQL.Text := 'UPDATE GES_DETALLES_S SET UNIDADES = 1 WHERE ID_DETALLES_S = :ID_DETALLES_S';
          ParamByName('ID_DETALLES_S').AsInteger := QDetalleID_DETALLES_S.AsInteger;
          ExecSQL;
          Transaction.CommitRetaining;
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

procedure TDMPedidos.ActualizaPorteSegunZona;
var
  Zona: string;
  CodigoPostal: string;
  Importe, ImporteReembolso: double;
  TipoEfectoFacturae: integer;
begin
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
      Open;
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

procedure TDMPedidos.CambiaSerie(SerieVar: string);
begin
  Serie := SerieVar;

  AlmacenStock := LeeParametro('PECSTKA001', Serie);
  if (AlmacenStock = '') then
    AlmacenStock := 'NOCALC';
  if (AlmacenStock <> 'NOCALC') then
    AlmacenStock := Copy(AlmacenStock, 1, 3);

  AlmacenStock2 := LeeParametro('PECSTKA002', Serie);
  if (AlmacenStock2 = '') then
    AlmacenStock2 := 'NOCALC';
  if (AlmacenStock2 <> 'NOCALC') then
    AlmacenStock2 := Copy(AlmacenStock2, 1, 3);

  AlmacenStock3 := LeeParametro('PECSTKA003', Serie);
  if (AlmacenStock3 = '') then
    AlmacenStock3 := 'NOCALC';
  if (AlmacenStock3 <> 'NOCALC') then
    AlmacenStock3 := Copy(AlmacenStock3, 1, 3);

  AlmacenStockV := LeeParametro('PECSTKV001', Serie);
  if (AlmacenStockV = '') then
    AlmacenStockV := 'NOCALC';
  if (AlmacenStockV <> 'NOCALC') then
    AlmacenStockV := Copy(AlmacenStockV, 1, 3);

  AlmacenStockV2 := LeeParametro('PECSTKV002', Serie);
  if (AlmacenStockV2 = '') then
    AlmacenStockV2 := 'NOCALC';
  if (AlmacenStockV2 <> 'NOCALC') then
    AlmacenStockV2 := Copy(AlmacenStockV2, 1, 3);

  AlmacenStockV3 := LeeParametro('PECSTKV003', Serie);
  if (AlmacenStockV3 = '') then
    AlmacenStockV3 := 'NOCALC';
  if (AlmacenStockV3 <> 'NOCALC') then
    AlmacenStockV3 := Copy(AlmacenStockV3, 1, 3);

  AlmacenStockR := LeeParametro('PECSTKR001', Serie);
  if (AlmacenStockR = '') then
    AlmacenStockR := 'NOCALC';
  if (AlmacenStockR <> 'NOCALC') then
    AlmacenStockR := Copy(AlmacenStockR, 1, 3);

  AlmacenStockR2 := LeeParametro('PECSTKR002', Serie);
  if (AlmacenStockR2 = '') then
    AlmacenStockR2 := 'NOCALC';
  if (AlmacenStockR2 <> 'NOCALC') then
    AlmacenStockR2 := Copy(AlmacenStockR2, 1, 3);

  AlmacenStockR3 := LeeParametro('PECSTKR003', Serie);
  if (AlmacenStockR3 = '') then
    AlmacenStockR3 := 'NOCALC';
  if (AlmacenStockR3 <> 'NOCALC') then
    AlmacenStockR3 := Copy(AlmacenStockR3, 1, 3);

  AlmacenStockM := LeeParametro('PECSTKM002', Serie);
  if (AlmacenStockM = '') then
    AlmacenStockM := 'NOCALC';
  if (AlmacenStockM <> 'NOCALC') then
    AlmacenStockM := Copy(AlmacenStockM, 1, 3);

  AlmacenStockM2 := LeeParametro('PECSTKM003', Serie);
  if (AlmacenStockM2 = '') then
    AlmacenStockM2 := 'NOCALC';
  if (AlmacenStockM2 <> 'NOCALC') then
    AlmacenStockM2 := Copy(AlmacenStockM2, 1, 3);

  AlmacenStockM3 := LeeParametro('PECSTKM004', Serie);
  if (AlmacenStockM3 = '') then
    AlmacenStockM3 := 'NOCALC';
  if (AlmacenStockM3 <> 'NOCALC') then
    AlmacenStockM3 := Copy(AlmacenStockM3, 1, 3);

  AlmacenStockActual := (LeeParametro('PECSTKA000', Serie) = 'S');
  AlmacenStockVirtual := (LeeParametro('PECSTKV009', Serie) = 'S');
  AlmacenStockMontura := (LeeParametro('PECSTKM001', Serie) = 'S');
  AlmacenStockRefBase := (LeeParametro('PECSTKB001', Serie) = 'S');

  Param_MODREST019 := (LeeParametro('MODREST019', Serie) = 'S');
  Param_MODREST006 := (LeeParametro('MODREST006', Serie) = 'S');
  Param_MODREST015 := (LeeParametro('MODREST015', Serie) = 'S');
  Param_SYSCONF005 := StrToIntDef(LeeParametro('SYSCONF005', Serie), 0);
  Param_DOCREFE002 := (LeeParametro('DOCREFE002', Serie) = 'S');
  Param_CLIREFE001 := (LeeParametro('CLIREFE001', Serie) = 'S');
  Param_VENULKG001 := (LeeParametro('VENULKG001', Serie) = 'S');
  Param_DOCPREC002 := (LeeParametro('DOCPREC002', Serie) = 'S');
  Param_DOCPREC003 := (LeeParametro('DOCPREC003', Serie) = 'S');
  Param_VENARTU001 := (LeeParametro('VENARTU001', Serie) = 'S');
  Param_MOVSTKC001 := StrToIntDef(LeeParametro('MOVSTKC001', Serie), 0);
  Param_VENPREC001 := (LeeParametro('VENPREC001', Serie) = 'S');
  param_VENPREC002 := (LeeParametro('VENPREC002', Serie) = 'S');
  param_VENUSEC001 := (LeeParametro('VENUSEC001', Serie) = 'S');
  Param_PECLSIM001 := (LeeParametro('PECLSIM001', Serie) = 'S');
  param_DOCDESC001 := StrToFloatDef(LeeParametro('DOCDESC001', Serie), -1);
  param_PECNOST001 := (LeeParametro('PECNOST001', Serie) = 'S');
  param_VENCONT001 := (LeeParametro('VENCONT001', Serie) = 'S');

  with QCabecera do
  begin
    Close;
    ParamByName('SERIE').AsString := Serie;
    Open;
  end;

end;

end.

