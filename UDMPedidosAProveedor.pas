unit UDMPedidosAProveedor;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet, UDMMain;

type
  TDMPedidosAProveedor = class(TDataModule)
    QCabecera: TFDQuery;
    DSCabecera: TDataSource;
    QDetalle: TFDQuery;
    FDUDetalle: TFDUpdateSQL;
    FDUCabecera: TFDUpdateSQL;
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
    QCabeceraPROVEEDOR: TIntegerField;
    QCabeceraTERCERO: TIntegerField;
    QCabeceraDIRECCION: TSmallintField;
    QCabeceraTITULO: TStringField;
    QCabeceraNOTAS: TMemoField;
    QCabeceraESTADO: TSmallintField;
    QCabeceraBULTOS: TSmallintField;
    QCabeceraLINEAS: TIntegerField;
    QCabeceraBRUTO: TFloatField;
    QCabeceraI_DTO_LINEAS: TFloatField;
    QCabeceraS_BASES: TFloatField;
    QCabeceraS_CUOTA_IVA: TFloatField;
    QCabeceraS_CUOTA_RE: TFloatField;
    QCabeceraB_DTO_LINEAS: TFloatField;
    QCabeceraDTO_PP: TCurrencyField;
    QCabeceraDTO_CIAL: TCurrencyField;
    QCabeceraI_DTO_CIAL: TFloatField;
    QCabeceraI_DTO_PP: TFloatField;
    QCabeceraLIQUIDO: TFloatField;
    QCabeceraENTRADA: TIntegerField;
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraPOR_FINANCIACION: TCurrencyField;
    QCabeceraI_FINANCIACION: TFloatField;
    QCabeceraFORMA_DE_PAGO: TStringField;
    QCabeceraSU_REFERENCIA: TStringField;
    QCabeceraFECHA_ENTREGA: TSQLTimeStampField;
    QCabeceraID_E: TIntegerField;
    QCabeceraFECHA_PRE_CAB: TSQLTimeStampField;
    QCabeceraFECHA_REC_CAB: TSQLTimeStampField;
    QCabeceraTRANSPORTISTA: TIntegerField;
    QCabeceraFECHA_CONFIRMADA_KRI: TSQLTimeStampField;
    QCabeceraPLAZO_INICIAL_KRI: TSQLTimeStampField;
    QCabeceraPLAZO_CONFIRM_KRI: TSQLTimeStampField;
    QCabeceraTIPO_PORTES: TSmallintField;
    QCabeceraPOR_PORTES: TFloatField;
    QCabeceraI_PORTES: TFloatField;
    QCabeceraI_PORTES_CANAL: TFloatField;
    QCabeceraCAMBIO_FIJO: TSmallintField;
    QCabeceraVALOR_CAMB_FIJO: TFloatField;
    QCabeceraVALOR_CAMB_FIJO_INV: TFloatField;
    QCabeceraPROYECTO: TIntegerField;
    QCabeceraNO_AGREGAR_LINEAS_KRI: TSmallintField;
    QCabeceraPERMITIR_SUPERAR_IMPORTE_KRI: TSmallintField;
    QCabeceraID_ORDEN: TIntegerField;
    QCabeceraLINEA_FASE: TSmallintField;
    QCabeceraRIG_ORDEN: TIntegerField;
    QCabeceraMODIFICA_DOC: TIntegerField;
    QCabeceraPEDIDO_VALORADO: TSmallintField;
    QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField;
    QCabeceraIMPORTE_MINIMO_PORTE: TFloatField;
    QCabeceraIMPORTE_ICE_TOTAL: TFloatField;
    QCabeceraS_CUOTA_IMPUESTO_ADICIONAL: TFloatField;
    QCabeceraS_CUOTA_IMP_ADICIONAL_CANAL: TFloatField;
    QCabeceraEMPAQUETADO_EMPRESA: TSmallintField;
    QCabeceraDIR_RECOGIDA_MANUAL: TMemoField;
    QCabeceraDIR_ENTREGA_MANUAL: TMemoField;
    QCabeceraEQUIPO_RECOGIDA: TStringField;
    QCabeceraEQUIPO_ENTREGA: TStringField;
    QCabeceraMATRICULA_RECOGIDA: TStringField;
    QCabeceraMATRICULA_ENTREGA: TStringField;
    QCabeceraFECHA_RECOGIDA_MANUAL: TSQLTimeStampField;
    QCabeceraFECHA_ENTREGA_MANUAL: TSQLTimeStampField;
    QCabeceraIDIOMA: TStringField;
    QCabeceraACEPTA_ENTREGA_PARCIAL: TSmallintField;
    QCabeceraUSUARIO_CREACION: TSmallintField;
    QCabeceraPEDIDO_RECIBIDO: TSmallintField;
    QCabeceraOBSERVACIONES: TStringField;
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
    QDetalleUNIDADES_ORIGINALES: TFloatField;
    QDetalleUNIDADES_SERVIDAS: TFloatField;
    QDetalleUNIDADES_POR_SERVIR: TFloatField;
    QDetalleLINEA_SERVIDA: TSmallintField;
    QDetallePRECIO: TFloatField;
    QDetalleDESCUENTO: TCurrencyField;
    QDetalleDESCUENTO_2: TCurrencyField;
    QDetalleDESCUENTO_3: TCurrencyField;
    QDetalleP_COSTE: TFloatField;
    QDetalleM_MOV_STOCK: TIntegerField;
    QDetallePAIS: TStringField;
    QDetalleTIPO_IVA: TSmallintField;
    QDetalleP_IVA: TCurrencyField;
    QDetalleP_RECARGO: TCurrencyField;
    QDetalleBRUTO: TFloatField;
    QDetalleI_DESCUENTO: TFloatField;
    QDetalleB_IMPONIBLE: TFloatField;
    QDetalleB_DTO_LINEA: TFloatField;
    QDetalleC_IVA: TFloatField;
    QDetalleC_RECARGO: TFloatField;
    QDetalleT_COSTE: TFloatField;
    QDetalleM_BRUTO: TFloatField;
    QDetalleLIQUIDO: TFloatField;
    QDetalleENTRADA: TIntegerField;
    QDetalleUNIDADES_EXT: TFloatField;
    QDetalleNOTAS: TMemoField;
    QDetallePROVEEDOR: TIntegerField;
    QDetalleCODIGO_PROVEEDOR: TStringField;
    QDetalleTITULO_ART_PROV: TStringField;
    QDetalleID_A: TIntegerField;
    QDetalleID_C_A: TIntegerField;
    QDetalleID_E: TIntegerField;
    QDetalleID_DETALLES_E: TIntegerField;
    QDetalleFECHA_PRE_DET: TSQLTimeStampField;
    QDetalleFECHA_REC_DET: TSQLTimeStampField;
    QDetalleBULTOS: TFloatField;
    QDetalleORDEN: TIntegerField;
    QDetalleUNIDADES_SEC: TFloatField;
    QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField;
    QDetallePROYECTO: TIntegerField;
    QDetalleNOTAS2: TMemoField;
    QDetalleCRC_NOTAS: TStringField;
    QDetalleCRC_NOTAS2: TStringField;
    QDetalleFECHA_CONF_KRI: TSQLTimeStampField;
    QDetallePLAZO_CONFIRM_KRI: TSQLTimeStampField;
    QDetalleID_DETALLES_E_REGALO: TIntegerField;
    QDetalleTIPO_UNIDAD_LOGISTICA: TStringField;
    QDetalleTITULO_UNIDAD_LOGISTICA: TStringField;
    QDetalleUNIDADES_LOGISTICAS: TFloatField;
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
    QDetalleTIPO_IMPUESTO_ADICIONAL: TSmallintField;
    QDetalleP_IMPUESTO_ADICIONAL: TCurrencyField;
    QDetallePESO: TFloatField;
    QDetallePESO_TOTAL: TFloatField;
    QDetallePESO_REAL: TFloatField;
    QDetallePRO_NUM_PLANO: TStringField;
    xInfoActualizada: TFDQuery;
    QCabeceraTITULO_ESTADO: TStringField;
    QCabeceraDESC_FASE: TStringField;
    xInfoActualizadaS_BASES: TFloatField;
    xInfoActualizadaS_CUOTA_IVA: TFloatField;
    xInfoActualizadaS_CUOTA_RE: TFloatField;
    xInfoActualizadaLIQUIDO: TFloatField;
    xInfoActualizadaI_FINANCIACION: TFloatField;
    xInfoActualizadaB_DTO_LINEAS: TFloatField;
    xInfoActualizadaI_DTO_LINEAS: TFloatField;
    xInfoActualizadaESTADO: TSmallintField;
    xInfoActualizadaMODIFICA_DOC: TIntegerField;
    xInfoActualizadaIMPORTE_ICE_TOTAL: TFloatField;
    xInfoActualizadaS_CUOTA_IMPUESTO_ADICIONAL: TFloatField;
    xArticulos: TFDQuery;
    xArticulosARTICULO: TStringField;
    xArticulosID_A: TIntegerField;
    xArticulosTITULO: TStringField;
    xArticulosSERIALIZADO: TSmallintField;
    xArticulosLOTES: TSmallintField;
    xArticulosSERIALIZADO_KRI: TSmallintField;
    xArticulosABIERTO: TSmallintField;
    xArticulosMULTIPLO_1: TFloatField;
    xArticulosMULTIPLO_2: TFloatField;
    xArticulosMULTIPLO_3: TFloatField;
    xArticulosMULTIPLO_4: TFloatField;
    xArticulosFACTOR_ESCALA: TFloatField;
    xArticulosUD_MINIMO_COMPRA: TFloatField;
    xArticulosUD_MINIMO_VENTA: TFloatField;
    xArticulosUNIDADES: TStringField;
    xArticulosCONTROLA_MEDIDAS: TIntegerField;
    xArticulosPVP_POR_UD_SECUNDARIA: TSmallintField;
    xArticulosDEFECTO_UD_SECUNDARIA: TFloatField;
    xArticulosFAMILIA: TStringField;
    xArticulosCONTROL_STOCK: TSmallintField;
    DSQDetalle: TDataSource;
    QDetalleSTOCK_ALM: TFloatField;
    QDetalleSTOCK_ALM2: TFloatField;
    QDetalleSTOCK_ALM3: TFloatField;
    QCabeceraTituloAlmacen: TStringField;
    QCabeceraTituloPorte: TStringField;
    QCabeceraTituloProyecto: TStringField;
    QCabeceraTituloMoneda: TStringField;
    QSeries: TFDQuery;
    xProveedor: TFDQuery;
    xProveedorTERCERO: TIntegerField;
    xProveedorNOMBRE_R_SOCIAL: TStringField;
    xProveedorDESCUENTO_PP: TCurrencyField;
    xProveedorDESCUENTO: TCurrencyField;
    xProveedorFORMA_PAGO: TStringField;
    xProveedorTITULO: TStringField;
    xProveedorPOR_FINANCIACION: TCurrencyField;
    xProveedorDIAS_ENTREGA: TIntegerField;
    xProveedorMONEDA: TStringField;
    xProveedorPEDIDO_VALORADO: TSmallintField;
    xProveedorNOTAS: TMemoField;
    xProveedorIMPORTE_MINIMO_PORTE: TFloatField;
    xProveedorTRANSPORTISTA: TIntegerField;
    xProveedorTRANSPORTISTA_RAPIDO: TIntegerField;
    xProveedorDIAS_TRANSPORTE: TIntegerField;
    xProveedorDIAS_TRANSPORTE_RAPIDO: TIntegerField;
    xProveedorDIAS_ENTREGA_1: TIntegerField;
    xProveedorID_PROVEEDOR: TIntegerField;
    xProveedorIDIOMA: TStringField;
    QCabeceraTituloTransportista: TStringField;
    QFormaPago: TFDQuery;
    QFormaPagoFORMA: TStringField;
    QFormaPagoTITULO: TStringField;
    QCabeceraTituloFormaPago: TStringField;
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
    QPortes: TFDQuery;
    QTransportista: TFDQuery;
    QTransportistaEMPRESA: TSmallintField;
    QTransportistaTERCERO: TIntegerField;
    QTransportistaTRANSPORTISTA: TIntegerField;
    QTransportistaTITULO: TStringField;
    QTransportistaTRANSPORTE_RAPIDO_KRI: TSmallintField;
    QTransportistaTRANSPORTISTA_CREA_RUTA: TSmallintField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure InfoActualiza;
    procedure QCabeceraAfterInsert(DataSet: TDataSet);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure Graba(DataSet: TDataSet);
    procedure QCabeceraAfterScroll(DataSet: TDataSet);
    procedure QCabeceraBeforeEdit(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QDetalleAfterDelete(DataSet: TDataSet);
    procedure RefrescaCabeceraManteniendoPosicionDetalle(DataSet: TDataSet);
    procedure QDetalleAfterOpen(DataSet: TDataSet);
    procedure RellenaDatosLinea(Linea: TStrings);
    procedure QDetalleAfterPost(DataSet: TDataSet);
    procedure QDetalleBeforePost(DataSet: TDataSet);
    procedure QDetalleBeforeEdit(DataSet: TDataSet);
    procedure QDetalleAfterScroll(DataSet: TDataSet);
    procedure QDetalleCalcFields(DataSet: TDataSet);
    procedure QDetalleNewRecord(DataSet: TDataSet);
    procedure QCabeceraPROVEEDORChange(Sender: TField);
    procedure AsignaTransportistaRapido(Rapido: boolean);
  private
    { Private declarations }
    StockAlm, StockAlm2, StockAlm3, OldLinea: TStringList;
    AlmacenStock, AlmacenStock2, AlmacenStock3: string;
    Param_MODREST017, Param_DOCREFE007, FlagModificandoUnidades, ModificandoCambioFijo: Boolean;
    Param_SYSCONF005, Param_MOVSTKC001, ComisionAgente: Integer;
    ImporteMaximoPEP: double;
    UltimoID_EAlertado: Integer;
    UnidadesRegalo, unidades_old: double;
    CalculaPCoste, RecalculaPrecios: Boolean;
    Fecha_old: TDateTime;
    MonedaOld : string;
    Param_VENULKG001: boolean;
    Param_COMARTU001: boolean;
    Param_COMPREC001: boolean;
  public
    { Public declarations }
    procedure CambiaSerie(SerieVar: string);
    procedure AbrePorveedor;
  end;

var
  DMPedidosAProveedor: TDMPedidosAProveedor;
  SQLBase, Serie: String;

implementation

uses UUtiles, UEntorno, Vcl.Dialogs, System.Math, UFMMain;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMPedidosAProveedor.DataModuleCreate(Sender: TObject);
var
  i: Integer;
begin

  StockAlm := TStringList.Create;
  StockAlm2 := TStringList.Create;
  StockAlm3 := TStringList.Create;

  Param_MODREST017 := (LeeParametro('MODREST017') = 'S');
  OldLinea := TStringList.Create;
  // Kriconf468 := (DMMain.EstadoKri(468) = 1);
  Param_SYSCONF005 := StrToIntDef(LeeParametro('SYSCONF005'), 0);
  Param_DOCREFE007 := (LeeParametro('DOCREFE007') = 'S');

  // Para que al abrir, antes de establecer la serie el parámetro tenga un valor.
  Param_MOVSTKC001 := StrToIntDef(LeeParametro('MOVSTKC001', Entorno.Serie), 0);

  FlagModificandoUnidades := False;
  ModificandoCambioFijo := False;

  // Máscaras de visualización a los campos numéricos
  AsignaDisplayFormat(QCabecera, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  AsignaDisplayFormat(QDetalle, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  AsignaDisplayFormat(xInfoActualizada, MascaraN, MascaraI, FormatSettings.ShortDateFormat);

  // Se asignan las máscaras de visualización a los campos que las requieren
  QCabeceraDTO_CIAL.DisplayFormat := MascaraP;
  QCabeceraDTO_PP.DisplayFormat := MascaraP;
  QCabeceraPOR_FINANCIACION.DisplayFormat := MascaraP;
  QCabeceraFECHA.DisplayFormat := FormatSettings.ShortDateFormat;
  QCabeceraVALOR_CAMB_FIJO.DisplayFormat := '0.000000';
  QCabeceraVALOR_CAMB_FIJO_INV.DisplayFormat := '0.000000';
  QCabeceraPOR_PORTES.DisplayFormat := MascaraP;
  QCabeceraI_PORTES.DisplayFormat := MascaraN;
  QCabeceraFECHA_ENTREGA.DisplayFormat := FormatSettings.ShortDateFormat + ' hh:nn';
  QCabeceraFECHA_PRE_CAB.DisplayFormat := FormatSettings.ShortDateFormat + ' hh:nn';
  QCabeceraFECHA_REC_CAB.DisplayFormat := FormatSettings.ShortDateFormat + ' hh:nn';

  QDetalleUNIDADES.DisplayFormat := MascaraI;
  QDetalleUNIDADES_EXT.DisplayFormat := MascaraI;
  QDetalleUNIDADES_POR_SERVIR.DisplayFormat := MascaraI;
  QDetalleDESCUENTO.DisplayFormat := MascaraP;
  QDetalleDESCUENTO_2.DisplayFormat := MascaraP;
  QDetalleDESCUENTO_3.DisplayFormat := MascaraP;
  QDetalleP_IVA.DisplayFormat := MascaraP;
  QDetalleP_RECARGO.DisplayFormat := MascaraP;
  QDetalleUNIDADES_SEC.DisplayFormat := MascaraI;
  QDetalleP_IMPUESTO_ADICIONAL.DisplayFormat := MascaraP;
  QDetalleUNIDADES_LOGISTICAS.DisplayFormat := MascaraI;
  QDetalleFECHA_PRE_DET.DisplayFormat := FormatSettings.ShortDateFormat + ' hh:nn';
  QDetalleFECHA_REC_DET.DisplayFormat := FormatSettings.ShortDateFormat + ' hh:nn';

  // Se inicializan las variables globales
  ComisionAgente := 0;

  with QCabecera do
  begin
    SQL.Clear;
    SQL.Add(' SELECT * FROM VER_CABECERAS_PEDIDO_PROV ');
    SQL.Add(' WHERE ');
    SQL.Add(' EMPRESA = :EMPRESA AND ');
    SQL.Add(' CANAL = :CANAL AND ');
    SQL.Add(' SERIE = :SERIE AND ');
    SQL.Add(' TIPO = ''PEP'' ');
  end;

  QCabecera.SQL.Add(' AND (EJERCICIO = :EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTADO = 0 OR ESTADO = 3))) ');
  SQLBase := QCabecera.SQL.Text;
  QCabecera.SQL.Add(' ORDER BY EJERCICIO, RIG ');

  DMMain.FiltraTabla(QCabecera, '11100', True);
  Serie := Entorno.Serie;

  with FDUCabecera.DeleteSQL do
  begin
    Clear;
    Add('EXECUTE PROCEDURE G_BORRA_RIG_ENTRADA_LOG ');
    Add('(:OLD_EMPRESA, :OLD_EJERCICIO, :OLD_CANAL, :OLD_SERIE, :OLD_TIPO, :OLD_RIG, :OLD_ID_E, ');
    Add(IntToStr(Entorno.Entrada) + ') ');
  end;

  with FDUDetalle.DeleteSQL do
  begin
    Clear;
    Add('EXECUTE PROCEDURE G_BORRA_LINEA_ENTRADA_LOG ');
    Add('(:OLD_ID_DETALLES_E, ');
    Add(IntToStr(Entorno.Entrada) + ') ');
  end;

  { dji lrk kri - Iberfluid - Alerta si se ha superado el importe maximo permitido para PEP }
  ImporteMaximoPEP := 0;
  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT IMPORTE_MAX_PEP FROM SYS_EMPRESAS WHERE EMPRESA=' + Entorno.Empresa.ToString;
      Open;
      ImporteMaximoPEP := FieldByName('IMPORTE_MAX_PEP').AsFloat;
    finally
      Free;
    end;
  end;

  UltimoID_EAlertado := 0;
  UnidadesRegalo := 0;
  CalculaPCoste := False;

  if (DMMain.EstadoKri(47) = 1) then
  begin
    QDetalleUNIDADES_LOGISTICAS.DisplayLabel := _('Bultos');
    QDetalleUNIDADES.DisplayLabel := _('Kilos');
  end;

  // Asigno nombre a campos ALFA
  for i := 1 to 8 do
    QDetalle.FieldByName(Format('ALFA_%d', [i])).DisplayLabel := LeeParametro(Format('ARTDESC%3.3d', [i]));


end;

procedure TDMPedidosAProveedor.QCabeceraAfterInsert(DataSet: TDataSet);
begin
  MonedaOld := QCabeceraMONEDA.AsString;
end;

procedure TDMPedidosAProveedor.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QDetalle.Open;
  QSeries.Open;
  QFormaPago.open;
  QAlmacen.open;
  QPortes.open;
  QTransportista.open;
  AbrePorveedor;
  InfoActualiza;
end;

procedure TDMPedidosAProveedor.QCabeceraAfterPost(DataSet: TDataSet);
begin
  Graba(DataSet);
end;

procedure TDMPedidosAProveedor.QCabeceraAfterScroll(DataSet: TDataSet);
begin
  Fecha_old := QCabeceraFECHA.AsDateTime;
end;

procedure TDMPedidosAProveedor.QCabeceraBeforeEdit(DataSet: TDataSet);
begin
  // DMMain.RestingeEdicion(DataSet, QMCabeceraESTADO.AsInteger);

  MonedaOld := QCabeceraMONEDA.AsString;
  unidades_old := QDetalleUNIDADES.AsFloat;
  Fecha_old := QCabeceraFECHA.AsDateTime;
  // Editando := True;
end;

procedure TDMPedidosAProveedor.QCabeceraBeforePost(DataSet: TDataSet);
var
  Documentos: string;
begin
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;

  if Param_DOCREFE007 and (Trim(QCabeceraSU_REFERENCIA.AsString) <> '') then
  begin
    with DameQueryRO(Self, DMMain.DB) do
    begin
      try
        SQL.Add(' SELECT LIST(C.TIPO || '' '' || C.EJERCICIO || ''-'' || C.SERIE || ''/'' || C.RIG, '', '') AS DOCUMENTO ');
        SQL.Add(' FROM GES_CABECERAS_E C ');
        SQL.Add(' JOIN GES_CABECERAS_E_PED D ON C.ID_E = D.ID_E ');
        SQL.Add(' WHERE ');
        SQL.Add(' C.EMPRESA = :EMPRESA AND ');
        SQL.Add(' C.TIPO = :TIPO AND ');
        SQL.Add(' D.PROVEEDOR = :PROVEEDOR AND ');
        SQL.Add(' C.SU_REFERENCIA = :SU_REFERENCIA AND ');
        SQL.Add(' C.ID_E <> :ID_E ');
        ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
        ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
        ParamByName('PROVEEDOR').AsInteger := QCabeceraPROVEEDOR.AsInteger;
        ParamByName('SU_REFERENCIA').AsString := QCabeceraSU_REFERENCIA.AsString;
        ParamByName('ID_E').AsInteger := QCabeceraID_E.AsInteger;
        Open;
        Documentos := FieldByName('DOCUMENTO').AsString;
      finally
        Free;
      end;

      if (Documentos > '') then
        ShowMessage(Format('Hay otro/s documento/s con la misma referencia para este proveedor.'#13#10 + '%s',
          [Documentos]));
    end;
  end;

  if (DataSet.State = dsInsert) then
    DMMain.Contador_Gen(DataSet, 'ID_GES_CABECERAS_E', 'ID_E');

  RecalculaPrecios := False;

end;

procedure TDMPedidosAProveedor.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTITULO_ESTADO.AsString := DMMain.DameTituloEstado(QCabeceraESTADO.AsInteger);

  if (QCabeceraLINEA_FASE.AsInteger <> 0) then
  begin
    with DameQueryRO(Self, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT FASE FROM PRO_ORD_FASES WHERE ID_ORDEN = :ID_ORDEN AND LINEA_FASE = :LINEA_FASE';
        ParamByName('ID_ORDEN').AsInteger := QCabeceraID_ORDEN.AsInteger;
        ParamByName('LINEA_FASE').AsInteger := QCabeceraLINEA_FASE.AsInteger;
        Open;
        QCabeceraDESC_FASE.AsString := FieldByName('FASE').AsString;
      finally
        Free;
      end;
    end;
  end
  else
    QCabeceraDESC_FASE.AsString := _('Sin Fase');

   QCabeceraTituloAlmacen.AsString := DMMain.DameTitulo('ART_ALMACENES', 'TITULO', 'ALMACEN', '', '',
    QCabeceraALMACEN.AsString);
  QCabeceraTituloPorte.AsString := DMMain.DameTitulo('CON_CUENTAS_GES_PORTES', 'TITULO', 'TIPO', '', '',
    QCabeceraTIPO_PORTES.AsInteger);
  QCabeceraTituloProyecto.AsString := DMMain.DameTitulo('EMP_PROYECTOS', 'TITULO', 'PROYECTO', '1000', '',
    QCabeceraPROYECTO.AsInteger);
  QCabeceraTituloMoneda.AsString := DMMain.DameTitulo('SYS_MONEDAS', 'TITULO', 'MONEDA', '', '', QCabeceraMONEDA.AsString);
  QCabeceraTituloTransportista.AsString := DMMain.DameTitulo('VER_ACREEDORES', 'TITULO', 'ACREEDOR', '1110', '',
    QCabeceraTRANSPORTISTA.AsInteger);
  QCabeceraTituloFormaPago.AsString := DMMain.DameTitulo('CON_CUENTAS_GES_FP', 'TITULO', 'FORMA_PAGO', '1110', '',
    QCabeceraFORMA_DE_PAGO.AsString);

end;

procedure TDMPedidosAProveedor.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraSERIE.AsString := Serie;
  QCabeceraTIPO.AsString := 'PEP';
  QCabeceraFECHA.AsDateTime := Entorno.FechaTrab;
  if (DMMain.EstadoKri(171) = 1) then
    QCabeceraFECHA_ENTREGA.AsDateTime := EncodeDate(1899, 01, 01)
  else
    QCabeceraFECHA_ENTREGA.AsDateTime := Entorno.FechaTrab;
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  QCabeceraALMACEN.AsString := DMMain.DameAlmacenDocumento('PEP', Serie);
  QCabeceraPOR_FINANCIACION.AsFloat := 0;
  QCabeceraCAMBIO_FIJO.AsInteger := 0;
  QCabeceraPROYECTO.AsInteger := StrToIntDef(LeeParametro('DOCCPRY001', Serie), 0);

  QCabeceraNO_AGREGAR_LINEAS_KRI.AsInteger := 0;
  if (LeeParametro('PEPNALI001', Serie) = 'S') then
    QCabeceraNO_AGREGAR_LINEAS_KRI.AsInteger := 1;

  QCabeceraTIPO_PORTES.AsInteger := 0;
  QCabeceraPOR_PORTES.AsInteger := 0;
  QCabeceraI_PORTES.AsInteger := 0;
  QCabeceraPERMITIR_SUPERAR_IMPORTE_KRI.AsInteger := BoolToInt(not(DMMain.EstadoKri(208) = 1));
  QCabeceraACEPTA_ENTREGA_PARCIAL.AsInteger := BoolToInt(LeeParametro('DOCCAEP001', Serie) = 'S');
  QCabeceraPEDIDO_RECIBIDO.AsInteger := 0;
  RellenaNulos(QCabecera,[]);
end;

procedure TDMPedidosAProveedor.AbrePorveedor;
begin
  with xProveedor do
   begin
     close;
     ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
     ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
     ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
     ParamByName('PROVEEDOR').AsInteger := QCabeceraPROVEEDOR.AsInteger;
     Open;
   end;
end;

procedure TDMPedidosAProveedor.AsignaTransportistaRapido(Rapido: boolean);
begin
  if ((QCabecera.State = dsInsert) or (QCabecera.State = dsEdit) and (xProveedor.Active)) then
  begin
     if (Rapido) then
        QCabeceraTRANSPORTISTA.AsInteger := xProveedor.FieldByName('TRANSPORTISTA_RAPIDO').AsInteger
     else
        QCabeceraTRANSPORTISTA.AsInteger := xProveedor.FieldByName('TRANSPORTISTA').AsInteger;
  end;
end;

procedure TDMPedidosAProveedor.QCabeceraPROVEEDORChange(Sender: TField);
begin
  if (not DMMain.ProveedorBloqueado(QCabeceraPROVEEDOR.AsInteger)) then
  begin
     AbrePorveedor;
     with xProveedor do
     begin
        QCabeceraDTO_PP.AsFloat := FieldByName('DESCUENTO_PP').AsFloat;
        QCabeceraFORMA_DE_PAGO.AsString := FieldByName('FORMA_PAGO').AsString;
        QCabeceraDTO_CIAL.AsFloat := FieldByName('DESCUENTO').AsFloat;
        QCabeceraPOR_FINANCIACION.AsFloat := FieldByName('POR_FINANCIACION').AsFloat;
        // Ponemos el transportista normal de ese proveedor
        AsignaTransportistaRapido(False);
        // Calculamos fecha prevista de entrega
        QCabeceraFECHA_PRE_CAB.AsDateTime := (FieldByName('DIAS_ENTREGA').AsInteger) + Trunc(QCabeceraFECHA.AsDateTime);
        if (QCabeceraTRANSPORTISTA.AsInteger = FieldByName('TRANSPORTISTA_RAPIDO').AsInteger) then
           QCabeceraFECHA_PRE_CAB.AsDateTime := QCabeceraFECHA_PRE_CAB.AsDateTime + FieldByName('DIAS_TRANSPORTE_RAPIDO').AsInteger
        else
        if (QCabeceraTRANSPORTISTA.AsInteger = FieldByName('TRANSPORTISTA').AsInteger) then
           QCabeceraFECHA_PRE_CAB.AsDateTime := QCabeceraFECHA_PRE_CAB.AsDateTime + FieldByName('DIAS_TRANSPORTE').AsInteger;

        QCabeceraTITULO.AsString := FieldByName('TITULO').AsString;
        QCabeceraMONEDA.AsString := FieldByName('MONEDA').AsString;
        QCabeceraTERCERO.AsInteger := FieldByName('TERCERO').AsInteger;
        QCabeceraDIRECCION.AsInteger := DMMain.DameMinDireccion(QCabeceraTERCERO.AsInteger);
        QCabeceraIDIOMA.AsString := FieldByName('IDIOMA').AsString;
        QCabeceraPEDIDO_VALORADO.AsInteger := FieldByName('PEDIDO_VALORADO').AsInteger;
     end;
  end
  else
     QCabecera.Cancel;

  DMMain.MuestraAviso('PRO', xProveedor.FieldByName('ID_PROVEEDOR').AsInteger, QCabeceraTIPO.AsString);
end;

procedure TDMPedidosAProveedor.QDetalleAfterDelete(DataSet: TDataSet);
begin
  Graba(DataSet);
  RefrescaCabeceraManteniendoPosicionDetalle(DataSet);
end;

procedure TDMPedidosAProveedor.QDetalleAfterOpen(DataSet: TDataSet);
begin
  xArticulos.Open;
  RellenaDatosLinea(OldLinea);
end;

procedure TDMPedidosAProveedor.CambiaSerie(SerieVar: string);
begin
  Serie := SerieVar;

  Param_VENULKG001 := (LeeParametro('VENULKG001', Serie) = 'S');
  Param_COMARTU001 := (LeeParametro('COMARTU001', Serie) = 'S');
  Param_COMPREC001 := (LeeParametro('COMPREC001', Serie) = 'S');
  Param_MOVSTKC001 := StrToIntDef(LeeParametro('MOVSTKC001', Serie), 0);

  AlmacenStock := LeeParametro('PEPSTKA001', Serie);
  if (AlmacenStock = '') then
     AlmacenStock := 'NOCALC';
  if (AlmacenStock <> 'NOCALC') then
     AlmacenStock := Copy(AlmacenStock, 1, 3);

  AlmacenStock2 := LeeParametro('PEPSTKA002', Serie);
  if (AlmacenStock2 = '') then
     AlmacenStock2 := 'NOCALC';
  if (AlmacenStock2 <> 'NOCALC') then
     AlmacenStock2 := Copy(AlmacenStock2, 1, 3);

  AlmacenStock3 := LeeParametro('PEPSTKA003', Serie);
  if (AlmacenStock3 = '') then
     AlmacenStock3 := 'NOCALC';
  if (AlmacenStock3 <> 'NOCALC') then
     AlmacenStock3 := Copy(AlmacenStock3, 1, 3);

  with QCabecera do
  begin
     Close;
     ParamByName('SERIE').AsString := Serie;
     Open;

     if (LeeParametro('PEPULTD001', Serie) = 'S') then
        Last;
  end;
end;

procedure TDMPedidosAProveedor.QDetalleAfterPost(DataSet: TDataSet);
var
  HayUnidadesRegalo: Boolean;
  Linea: Integer;
begin
  // dji lrk kri - Iberfluid - Avisa que se ha superado el importe maximo para PEP y debe pedir autorización
  Graba(DataSet);
  if ((xInfoActualizadaLIQUIDO.AsFloat > ImporteMaximoPEP) and // si se supera el importe
    (QCabeceraID_E.AsInteger <> UltimoID_EAlertado) and // y no se lo ha alertado ya
    (ImporteMaximoPEP > 0) and // y el imp. max no es 0
    (DMMain.EstadoKri(209) = 1)) then // y kriconf 209 = 1
  begin
    ShowMessage(_('Ha superado el importe máximo para Pedidos a Proveedor.' + #13#10 + 'Debe pedir autorización.'));
    UltimoID_EAlertado := QCabeceraID_E.AsInteger;
  end;

  if (UnidadesRegalo > 0) then
  begin
    // Borro las que no correspondan, por ser de otro articulo (si cambia articulo)
    with DameQueryRW(Self, DMMain.DB) do
    begin
      try
        SQL.Text := ' DELETE FROM GES_DETALLES_E WHERE ID_DETALLES_E_REGALO=' +
          IntToStr(QDetalleID_DETALLES_E.AsInteger) + ' AND ARTICULO <> ''' + QDetalleARTICULO.AsString + '''';
        ExecSQL;
        Transaction.Commit;
        Close;
      finally
        Free;
      end;
    end;

    // Verifico si ya había unidades regalo
    with DameQueryRO(Self, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT COUNT(*) FROM GES_DETALLES_E WHERE ID_DETALLES_E_REGALO=' +
          IntToStr(QDetalleID_DETALLES_E.AsInteger);
        Open;
        HayUnidadesRegalo := FieldByName('COUNT').AsInteger = 1;
      finally
        Free;
      end;
    end;

    if (HayUnidadesRegalo) then
    begin
      // Modifico unidades regalo si las ubiera
      with DameQueryRW(Self, DMMain.DB) do
      begin
        try
          SQL.Text := ' UPDATE GES_DETALLES_E SET UNIDADES = ' +
            IntToStr(Trunc(QDetalleUNIDADES.AsFloat * UnidadesRegalo / 100)) + ' WHERE ID_DETALLES_E_REGALO=' +
            IntToStr(QDetalleID_DETALLES_E.AsInteger);
          ExecSQL;
          Transaction.Commit;
          Close;
        finally
          Free;
        end;
      end;
    end
    else
    begin
      // Agrego las que correspondan
      if (Trunc(QDetalleUNIDADES.AsFloat * UnidadesRegalo / 100) > 0) then
      begin
        Linea := DMMain.DameLineaSiguiente(QCabeceraTIPO.AsString, QCabeceraID_E.AsInteger);

        with DameQueryRW(Self, DMMain.DB) do
        begin
          try
            SQL.Text :=
              'INSERT INTO VER_DETALLE_PEDIDO_PROV (EMPRESA,EJERCICIO,CANAL,SERIE,TIPO,RIG,LINEA,ID_E,ID_DETALLES_E,ID_DETALLES_E_REGALO,ARTICULO,UNIDADES,P_COSTE,ENTRADA,PAIS,TIPO_IVA) '
              + 'VALUES (:EMPRESA,:EJERCICIO,:CANAL,:SERIE,:TIPO,:RIG,:LINEA,:ID_E,:ID_DETALLES_E,:ID_DETALLES_E_REGALO,:ARTICULO,:UNIDADES,:P_COSTE,:ENTRADA,:PAIS,:TIPO_IVA)';
            ParamByName('EMPRESA').AsInteger := QDetalleEMPRESA.AsInteger;
            ParamByName('EJERCICIO').AsInteger := QDetalleEJERCICIO.AsInteger;
            ParamByName('CANAL').AsInteger := QDetalleCANAL.AsInteger;
            ParamByName('SERIE').AsString := QDetalleSERIE.AsString;
            ParamByName('TIPO').AsString := QDetalleTIPO.AsString;
            ParamByName('RIG').AsInteger := QDetalleRIG.AsInteger;
            ParamByName('LINEA').AsInteger := Linea;
            ParamByName('ID_E').AsInteger := QDetalleID_E.AsInteger;
            ParamByName('ID_DETALLES_E').AsInteger := 0;
            ParamByName('ID_DETALLES_E_REGALO').AsInteger := QDetalleID_DETALLES_E.AsInteger;
            ParamByName('ARTICULO').AsString := QDetalleARTICULO.AsString;
            ParamByName('UNIDADES').AsFloat := Trunc(QDetalleUNIDADES.AsFloat * UnidadesRegalo / 100);
            ParamByName('P_COSTE').AsFloat := 0;
            ParamByName('ENTRADA').AsInteger := Entorno.Entrada;
            ParamByName('PAIS').AsString := QDetallePAIS.AsString;
            ParamByName('TIPO_IVA').AsInteger := QDetalleTIPO_IVA.AsInteger;
            ExecSQL;
            Transaction.Commit;
            Close;
          finally
            Free;
          end;
        end;

        // Luego de insertar debo poner precio = 0 y quitar notas
        with DameQueryRW(Self, DMMain.DB) do
        begin
          try
            SQL.Text :=
              ' UPDATE VER_DETALLE_PEDIDO_PROV SET P_COSTE=0, DESCUENTO=0, DESCUENTO_2=0, DESCUENTO_3=0, NOTAS=null ' +
              ' WHERE ID_DETALLES_E_REGALO=' + IntToStr(QDetalleID_DETALLES_E.AsInteger);
            ExecSQL;
            Transaction.Commit;
            Close;
          finally
            Free;
          end;
        end;
      end; // Si la cantida de unidades de regalo > 0
    end;
  end;

  RefrescaCabeceraManteniendoPosicionDetalle(DataSet);

  RellenaDatosLinea(OldLinea);
end;

procedure TDMPedidosAProveedor.QDetalleAfterScroll(DataSet: TDataSet);
begin
  RellenaDatosLinea(OldLinea);
end;

procedure TDMPedidosAProveedor.QDetalleBeforeEdit(DataSet: TDataSet);
begin
  MonedaOld := QCabeceraMONEDA.AsString;
  unidades_old := QDetalleUNIDADES.AsFloat;
  Fecha_old := QCabeceraFECHA.AsDateTime;
end;

procedure TDMPedidosAProveedor.QDetalleBeforePost(DataSet: TDataSet);
var
  Division: double;
begin
  if (DataSet.State = dsInsert) then
    DMMain.Contador_Gen(DataSet, 'ID_GES_DETALLES_E', 'ID_DETALLES_E');

  QDetalleENTRADA.AsInteger := Entorno.Entrada;

  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Add(' SELECT PRIORIDAD, ACTIVO, PEDIDO_MINIMO, PEDIDO_OPTIMO, INCR_PEDIDO ');
      SQL.Add(' FROM ART_ARTICULOS_PROVEEDORES ');
      SQL.Add(' WHERE ');
      SQL.Add(' EMPRESA = :EMPRESA AND ');
      SQL.Add(' ARTICULO = :ARTICULO AND ');
      SQL.Add(' PROVEEDOR = :PROVEEDOR AND ');
      SQL.Add(' ACTIVO = 1 ');
      ParamByName('EMPRESA').AsInteger := QDetalleEMPRESA.AsInteger;
      ParamByName('ARTICULO').AsString := QDetalleARTICULO.AsString;
      ParamByName('PROVEEDOR').AsInteger := QCabeceraPROVEEDOR.AsInteger;
      Open;
      if (DMMain.EstadoKri(117) = 1) then
      begin
        if (FieldByName('PRIORIDAD').AsInteger <> 1) then
          MessageDlg(_('El proveedor para este artículo no es el prioritario'), mtWarning, [mbOK], 0);
        if (FieldByName('ACTIVO').AsInteger <> 1) then
          MessageDlg(_('El proveedor para este artículo no está activo'), mtWarning, [mbOK], 0);
      end;

      if ((FieldByName('PEDIDO_MINIMO').AsFloat > 0) and
        (FieldByName('PEDIDO_MINIMO').AsFloat > QDetalleUNIDADES.AsFloat)) then
        MessageDlg(Format(_('Las unidades mínimas para este artículo/proveedor es de %n'),
          [FieldByName('PEDIDO_MINIMO').AsFloat]), mtWarning, [mbOK], 0);

      if (FieldByName('INCR_PEDIDO').AsFloat > 0) then
      begin
        Division := Round(QDetalleUNIDADES.AsFloat / FieldByName('INCR_PEDIDO').AsFloat);

        if (RoundTo((Division * FieldByName('INCR_PEDIDO').AsFloat), -2) <> RoundTo(QDetalleUNIDADES.AsFloat, -2)) then
          MessageDlg(Format(_('El incremento de pedido para este artículo/proveedor es de %n'),
            [FieldByName('INCR_PEDIDO').AsFloat]), mtWarning, [mbOK], 0);
      end;
    finally
      Free;
    end;
  end;

  // Avisa si se superara el stock maximo con esta linea
  if (DMMain.EstadoKri(118) = 1) then
  begin
    with DameQueryRO(Self, DMMain.DB) do
    begin
      try
        SQL.Text :=
          'SELECT STOCK,STOCK_MAXIMO from a_art_dame_stock (:empresa, :canal, :almacen, :articulo,''01/01/3000'', 1, 0, 0, 0, 1, 1, 1, 1, 1, 1, ''01/01/1900'')';
        ParamByName('EMPRESA').AsInteger := QDetalleEMPRESA.AsInteger;
        ParamByName('CANAL').AsInteger := QDetalleCANAL.AsInteger;
        ParamByName('ALMACEN').AsString := QCabeceraALMACEN.AsString;
        ParamByName('ARTICULO').AsString := QDetalleARTICULO.AsString;
        Open;
        if (FieldByName('STOCK').AsFloat + QDetalleUNIDADES.AsFloat > FieldByName('STOCK_MAXIMO').AsFloat) then
          MessageDlg(_('El pedido de este artículo supera el stock máximo'), mtWarning, [mbOK], 0);
      finally
        Free;
      end;
    end;
  end;

  // Calculo el CRC de las notas para poder agrupar
  QDetalleCRC_NOTAS.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS));
  QDetalleCRC_NOTAS2.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS2));

  // Unidades Logisticas
  if (Param_SYSCONF005 = 1) then
  begin
    with DameQueryRO(Self, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT UNIDADES, RELACIONAR_CON_UNIDADES FROM SYS_TIPO_UNIDAD_LOGISTICA WHERE TIPO=:TIPO';
        ParamByName('TIPO').AsString := QDetalleTIPO_UNIDAD_LOGISTICA.AsString;
        Open;
        if ((QDetalleUNIDADES.AsFloat <> QDetalleUNIDADES_LOGISTICAS.AsFloat * FieldByName('UNIDADES').AsFloat) and
          (FieldByName('RELACIONAR_CON_UNIDADES').AsInteger = 1)) then
          ShowMessage(_('¡ATENCION! Las Unidades Logísticas no coinciden exactamente con las unidades del artículo'));
      finally
        Free;
      end;
    end;
  end;
end;

procedure TDMPedidosAProveedor.QDetalleCalcFields(DataSet: TDataSet);
var
  i: Integer;
  Stock: double;
  Articulo: string;
  Canal: Integer;
begin
  Articulo := QDetalleARTICULO.AsString;
  if xArticulos.Active and (xArticulos.FieldByName('CONTROL_STOCK').AsInteger = 1)
  { DMMain.ArticuloControlaStock(Articulo) } then
  begin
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
  end
  else
  begin
    QDetalleSTOCK_ALM.AsFloat := 0;
    QDetalleSTOCK_ALM2.AsFloat := 0;
    QDetalleSTOCK_ALM3.AsFloat := 0;
  end;
end;

procedure TDMPedidosAProveedor.QDetalleNewRecord(DataSet: TDataSet);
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
  QDetalleSERIE.AsString := QCabeceraSERIE.AsString;
  QDetalleTIPO.AsString := QCabeceraTIPO.AsString;
  QDetalleRIG.AsInteger := QCabeceraRIG.AsInteger;
  QDetallePAIS.AsString := Entorno.Pais;
  QDetalleTITULO.AsString := '';
  QDetalleUNIDADES.AsInteger := 1;
  QDetalleENTRADA.AsInteger := Entorno.ENTRADA;
  QDetalleUNIDADES_EXT.AsInteger := 0;
  QDetalleID_E.AsInteger := QCabeceraID_E.AsInteger;
  Unidades_Old := 0;
  CalculaPCoste := True;
  QDetalleBULTOS.AsFloat := 0;
  QDetalleUNIDADES_SEC.AsInteger := 0;
  QDetallePROYECTO.AsInteger := QCabeceraPROYECTO.AsInteger;
  QDetalleTIPO_UNIDAD_LOGISTICA.AsString := 'GRNL';
  QDetalleINVERSION_SUJETO_PASIVO.AsInteger := QCabeceraINVERSION_SUJETO_PASIVO.AsInteger;

  {/***** insercion dentro del detalle de pedidos ****/}
  QDetalleFECHA_PRE_DET.AsDateTime := QCabeceraFECHA_PRE_CAB.AsDateTime;
  // QDetalleFECHA_REC_DET.AsDateTime  := QCabeceraFECHA_REC_CAB.AsDateTime;

  // Obtenemos el numero de linea más alto en el Pedido a proveedor actual
  QDetalleLINEA.AsInteger := DMMain.DameLineaSiguiente(QCabeceraTIPO.AsString, QCabeceraID_E.AsInteger);

  // Relleno los datos con lo que hay en la linea anterior
 { if (KriConf468) then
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
  end;}
end;

procedure TDMPedidosAProveedor.Graba(DataSet: TDataSet);
begin
  // TFIBTableSet(DataSet).Transaction.CommitRetaining;
  // DMMain.Graba;
  DataSet.Refresh;
  InfoActualiza;
end;

procedure TDMPedidosAProveedor.InfoActualiza;
begin
  with xInfoActualizada do
  begin
    Close;
    // Validadmos si existe algún documento antes de actualizar informacion
    if (QCabeceraID_E.AsInteger > 0) then
      Open;
  end;
end;

procedure TDMPedidosAProveedor.RellenaDatosLinea(Linea: TStrings);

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
    // AddField(Linea, 'P_COSTE');
    AddField(Linea, 'DESCUENTO');
    AddField(Linea, 'TITULO');
    AddField(Linea, 'DESCUENTO');
    AddField(Linea, 'DESCUENTO_2');
    AddField(Linea, 'DESCUENTO_3');
    AddField(Linea, 'TIPO_IVA');
    AddField(Linea, 'NOTAS');
  end;
end;

procedure TDMPedidosAProveedor.RefrescaCabeceraManteniendoPosicionDetalle(DataSet: TDataSet);
var
  id_detalles_e: Integer;
begin
  with DataSet do
  begin
    if (State = dsInsert) then
      id_detalles_e := -1
    else
      id_detalles_e := FieldByName('ID_DETALLES_E').AsInteger;

    DisableControls;
    try
      QCabecera.Refresh;
      if (id_detalles_e = -1) then
        Last
      else
        Posicionar(DataSet, 'ID_DETALLES_E', id_detalles_e);
    finally
      EnableControls;
    end;
  end;
end;

end.
