unit UDMFacturasAProveedor;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TDMFacturasAProveedor = class(TDataModule)
    QCabecera: TFDQuery;
    FDUCabecera: TFDUpdateSQL;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    FDUDetalle: TFDUpdateSQL;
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
    QCabeceraP_IRPF: TCurrencyField;
    QCabeceraI_IRPF: TFloatField;
    QCabeceraA_IRPF: TSmallintField;
    QCabeceraTOTAL_FACTURA: TFloatField;
    QCabeceraNUM_FACTURA: TStringField;
    QCabeceraFORMA_DE_PAGO: TStringField;
    QCabeceraTIPO_IRPF: TSmallintField;
    QCabeceraBASE_IRPF: TFloatField;
    QCabeceraDEVOLUCION: TSmallintField;
    QCabeceraSIN_DETALLE: TSmallintField;
    QCabeceraASIENTO: TIntegerField;
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraREGISTRO: TIntegerField;
    QCabeceraPOR_FINANCIACION: TCurrencyField;
    QCabeceraI_FINANCIACION: TFloatField;
    QCabeceraFECHA_CON: TSQLTimeStampField;
    QCabeceraFECHA_SII: TSQLTimeStampField;
    QCabeceraSIN_RECIBOS: TSmallintField;
    QCabeceraFUERZA_VENCIMIENTOS: TSmallintField;
    QCabeceraI_FINANCIACION_CANAL: TFloatField;
    QCabeceraCENTRO_COSTE: TSmallintField;
    QCabeceraID_E: TIntegerField;
    QCabeceraFECHA_ENTREGA: TSQLTimeStampField;
    QCabeceraSU_REFERENCIA: TStringField;
    QCabeceraRECT: TSmallintField;
    QCabeceraID_RECT: TIntegerField;
    QCabeceraTIPO_PORTES: TSmallintField;
    QCabeceraPOR_PORTES: TFloatField;
    QCabeceraI_PORTES: TFloatField;
    QCabeceraI_PORTES_CANAL: TFloatField;
    QCabeceraCAMBIO_FIJO: TSmallintField;
    QCabeceraVALOR_CAMB_FIJO: TFloatField;
    QCabeceraVALOR_CAMB_FIJO_INV: TFloatField;
    QCabeceraPROYECTO: TIntegerField;
    QCabeceraOBLIGA_AUTOFACTURA: TSmallintField;
    QCabeceraFUERZA_MODO_IVA: TSmallintField;
    QCabeceraMODO_IVA: TSmallintField;
    QCabeceraZ_TIPO_BIENES: TStringField;
    QCabeceraZ_TIPO_NCF: TSmallintField;
    QCabeceraZ_PREFIJO_NCF: TStringField;
    QCabeceraZ_CONTADOR_NCF: TStringField;
    QCabeceraMODIFICA_DOC: TIntegerField;
    QCabeceraRECC: TSmallintField;
    QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField;
    QCabeceraREGISTRO_CARTERA: TIntegerField;
    QCabeceraVENCIMIENTO: TSQLTimeStampField;
    QCabeceraSFV_AUTORIZACION: TStringField;
    QCabeceraSFV_CODIGO_CONTROL: TStringField;
    QCabeceraSFV_CODIGO_RESPUESTA_RAPIDA: TStringField;
    QCabeceraIMPORTE_ICE_TOTAL: TFloatField;
    QCabeceraID_TIPO_GIRO_PRO_ACR: TIntegerField;
    QCabeceraCODIGO_GIRO_PRO_ACR: TIntegerField;
    QCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField;
    QCabeceraCODIGO_GIRO_EMPRESA: TIntegerField;
    QCabeceraTIPO_COMPRA: TIntegerField;
    QCabeceraCODIGO_RESPUESTA_SII: TMemoField;
    QCabeceraFOLIO: TStringField;
    QCabeceraIMPORTE_MINIMO_PORTE: TFloatField;
    QCabeceraTIPO_DOC_TRIBUTARIO: TStringField;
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
    QCabeceraRECIBO_PAGADO: TIntegerField;
    QCabeceraUSUARIO_CREACION: TSmallintField;
    QCabeceraCOD_MOTIVO_ABONO: TIntegerField;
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
    QDetalleDESCUENTO: TCurrencyField;
    QDetalleDESCUENTO_2: TCurrencyField;
    QDetalleDESCUENTO_3: TCurrencyField;
    QDetalleP_COSTE: TFloatField;
    QDetalleCOSTE_ADICIONAL: TFloatField;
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
    QDetalleNOTAS2: TMemoField;
    QDetalleNSERIE: TStringField;
    QDetalleSUPLIDO: TSmallintField;
    QDetalleCENTRO_COSTE: TSmallintField;
    QDetalleID_A: TIntegerField;
    QDetalleID_C_A: TIntegerField;
    QDetalleID_E: TIntegerField;
    QDetalleID_DETALLES_E: TIntegerField;
    QDetalleFECHA_PRE_DET: TSQLTimeStampField;
    QDetalleFECHA_REC_DET: TSQLTimeStampField;
    QDetalleORDEN: TIntegerField;
    QDetalleUNIDADES_SEC: TFloatField;
    QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField;
    QDetallePROYECTO: TIntegerField;
    QDetalleCRC_NOTAS: TStringField;
    QDetalleCRC_NOTAS2: TStringField;
    QDetalleCUENTA: TStringField;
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
    QDetalleIMPORTE_ICE: TFloatField;
    QDetalleINVERSION_SUJETO_PASIVO: TSmallintField;
    QDetalleDECIMALES_UNIDADES: TSmallintField;
    QDetalleTIPO_IMPUESTO_ADICIONAL: TSmallintField;
    QDetalleP_IMPUESTO_ADICIONAL: TCurrencyField;
    QDetalleI_IMPUESTO_ADICIONAL: TFloatField;
    QDetallePESO: TFloatField;
    QDetallePESO_TOTAL: TFloatField;
    QDetallePESO_REAL: TFloatField;
    QDetallePRO_NUM_PLANO: TStringField;
    xInfoActualizada: TFDQuery;
    xInfoActualizadaS_BASES: TFloatField;
    xInfoActualizadaS_CUOTA_IVA: TFloatField;
    xInfoActualizadaS_CUOTA_RE: TFloatField;
    xInfoActualizadaI_IRPF: TFloatField;
    xInfoActualizadaLIQUIDO: TFloatField;
    xInfoActualizadaTOTAL_FACTURA: TFloatField;
    xInfoActualizadaI_FINANCIACION: TFloatField;
    xInfoActualizadaB_DTO_LINEAS: TFloatField;
    xInfoActualizadaI_DTO_LINEAS: TFloatField;
    xInfoActualizadaESTADO: TSmallintField;
    xInfoActualizadaI_PORTES: TFloatField;
    xInfoActualizadaMODIFICA_DOC: TIntegerField;
    xInfoActualizadaIMPORTE_ICE_TOTAL: TFloatField;
    xInfoActualizadaS_CUOTA_IMPUESTO_ADICIONAL: TFloatField;
    QCabeceraTituloAlmacen: TStringField;
    QCabeceraTituloProyecto: TStringField;
    QCabeceraTituloMoneda: TStringField;
    QCabeceraNIF: TStringField;
    QCabeceraORIGEN_DOCUMENTO: TStringField;
    QCabeceraOBSERVACIONES: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
     FlagModificandoUnidades: boolean;
     Param_SYSCONF005: integer;
     Param_DOCREFE009: boolean;
     Param_VENULKG001: boolean;
     Param_COMARTU001: boolean;
     Param_COMPREC001: boolean;
     Param_FAPFEC0001: string;
     KriConf470: boolean;
     OldLinea: TStrings;
     ComprobarFechaContabilizacion: boolean;
     ModificandoCambioFijo: boolean;
  public
    { Public declarations }
  end;

var
  DMFacturasAProveedor: TDMFacturasAProveedor;
  SQLBase: TStringList;

implementation

uses UUtiles, UEntorno,UDMMain;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMFacturasAProveedor.DataModuleCreate(Sender: TObject);
var
  i: integer;
begin
 if not TLocal.Active then
    TLocal.StartTransaction;
  SQLBase := TStringList.Create;

  with SQLBase do
  begin
    Add(' SELECT * FROM VER_CABECERAS_FACTURA_PROV ');
    Add(' WHERE ');
    Add(FiltroEntorno('1110'));
    Add(' AND (EJERCICIO = :EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTADO = 0 OR ESTADO = 3))) ');
    Add(' AND TIPO = ''FAP''  ');
  end;

  with QCabecera do
  begin
    Close;
    SQL := SQLBase;
     if (Entorno.Pais = 'CHL') then
     SQL.Add(' ORDER BY EJERCICIO, TIPO_DOC_TRIBUTARIO, FOLIO DESC ')
    else
     SQL.Add(' ORDER BY EJERCICIO, RIG ');
    Open;
  end;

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

  AsignaDisplayFormat(QCabecera, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  AsignaDisplayFormat(QDetalle, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  end;

  procedure TDMFacturasAProveedor.QCabeceraAfterOpen(DataSet: TDataSet);
  begin
    QDetalle.Open;
  end;

procedure TDMFacturasAProveedor.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloAlmacen.AsString := DMMain.DameTitulo('ART_ALMACENES', 'TITULO', 'ALMACEN', '', '',
    QCabeceraALMACEN.AsString);
  QCabeceraTituloProyecto.AsString := DMMain.DameTitulo('EMP_PROYECTOS', 'TITULO', 'PROYECTO', '1000', '',
    QCabeceraPROYECTO.AsInteger);
  QCabeceraTituloMoneda.AsString := DMMain.DameTitulo('SYS_MONEDAS', 'TITULO', 'MONEDA', '', '', QCabeceraMONEDA.AsString);
end;

procedure TDMFacturasAProveedor.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraSERIE.AsString := Entorno.Serie;
  QCabeceraTIPO.AsString := 'FAP';
  QCabeceraFECHA.AsDateTime := Entorno.FechaTrab;
  QCabeceraFECHA_CON.AsDateTime := Entorno.FechaTrab;
  QCabeceraFECHA_SII.AsDateTime := Date;
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  QCabeceraALMACEN.AsString := DMMain.DameAlmacenDocumento('FAP', Entorno.Serie);
  QCabeceraDEVOLUCION.AsInteger := 0;
  QCabeceraSIN_DETALLE.AsInteger := 0;
  QCabeceraSIN_RECIBOS.AsInteger := 0;
  QCabeceraFUERZA_VENCIMIENTOS.AsInteger := 0;
  QCabeceraPOR_FINANCIACION.AsFloat := 0;
  QCabeceraTIPO_IRPF.AsInteger := 0;
  QCabeceraP_IRPF.AsFloat := 0;
  QCabeceraFECHA_ENTREGA.AsDateTime := Entorno.FechaTrab;
  QCabeceraTIPO_PORTES.AsInteger := 0;
  QCabeceraPOR_PORTES.AsFloat := 0;
  QCabeceraI_PORTES.AsFloat := 0;
  QCabeceraCAMBIO_FIJO.AsInteger := 0;
  QCabeceraOBLIGA_AUTOFACTURA.AsInteger := 0;
  QCabeceraFUERZA_MODO_IVA.AsInteger := 0;
  QCabeceraRECC.AsInteger := 0;
  QCabeceraPROYECTO.AsInteger := StrToIntDef(LeeParametro('DOCCPRY001', Entorno.Serie), 0);
  QCabeceraCOD_MOTIVO_ABONO.AsInteger := 0;

  // Datos factura SII Chile
  QCabeceraFOLIO.AsString := '';
  QCabeceraTIPO_DOC_TRIBUTARIO.AsString := 'DES';

end;

end.
