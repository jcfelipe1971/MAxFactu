unit UDMAlbaranesAProveedor;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet, UDMMain;

type
  TDMAlbaranesAProveedor = class(TDataModule)
    QCabecera: TFDQuery;
    DSCabecera: TDataSource;
    FDUCabecera: TFDUpdateSQL;
    QDetalle: TFDQuery;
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
    QCabeceraENTRADA_FACTURACION: TIntegerField;
    QCabeceraFECHA_ALBARAN: TSQLTimeStampField;
    QCabeceraNUM_ALBARAN: TStringField;
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraPOR_FINANCIACION: TCurrencyField;
    QCabeceraI_FINANCIACION: TFloatField;
    QCabeceraFORMA_DE_PAGO: TStringField;
    QCabeceraID_E: TIntegerField;
    QCabeceraP_IRPF: TCurrencyField;
    QCabeceraI_IRPF: TFloatField;
    QCabeceraA_IRPF: TSmallintField;
    QCabeceraTIPO_IRPF: TSmallintField;
    QCabeceraBASE_IRPF: TFloatField;
    QCabeceraTOTAL_ALBARAN: TFloatField;
    QCabeceraSU_REFERENCIA: TStringField;
    QCabeceraTIPO_PORTES: TSmallintField;
    QCabeceraPOR_PORTES: TFloatField;
    QCabeceraI_PORTES: TFloatField;
    QCabeceraI_PORTES_CANAL: TFloatField;
    QCabeceraCAMBIO_FIJO: TSmallintField;
    QCabeceraVALOR_CAMB_FIJO: TFloatField;
    QCabeceraVALOR_CAMB_FIJO_INV: TFloatField;
    QCabeceraPROYECTO: TIntegerField;
    QCabeceraMODIFICA_DOC: TIntegerField;
    QCabeceraALBARAN_VALORADO: TSmallintField;
    QCabeceraDEVOLUCION: TSmallintField;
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
    QCabeceraUSUARIO_CREACION: TSmallintField;
    QCabeceraCOD_MOTIVO_ABONO: TIntegerField;
    QCabeceraENTREGA_DIRECTA: TIntegerField;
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
    QDetalleUNIDADES_PENDIENTES: TFloatField;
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
    QDetalleM_MOV_STOCK: TIntegerField;
    QDetalleUNIDADES_EXT: TFloatField;
    QDetalleTOTAL_UNIDADES_EXT: TFloatField;
    QDetalleNOTAS: TMemoField;
    QDetalleNOTAS2: TMemoField;
    QDetalleID_A: TIntegerField;
    QDetalleID_C_A: TIntegerField;
    QDetalleID_E: TIntegerField;
    QDetalleID_DETALLES_E: TIntegerField;
    QDetalleFECHA_PRE_DET: TSQLTimeStampField;
    QDetalleFECHA_REC_DET: TSQLTimeStampField;
    QDetalleSUPLIDO: TSmallintField;
    QDetalleNSERIE: TStringField;
    QDetalleBULTOS: TFloatField;
    QDetalleORDEN: TIntegerField;
    QDetalleUNIDADES_SEC: TFloatField;
    QDetalleAPLICA_UNIDADES_SECUNDARIAS: TSmallintField;
    QDetallePROYECTO: TIntegerField;
    QDetalleCRC_NOTAS: TStringField;
    QDetalleCRC_NOTAS2: TStringField;
    QDetalleID_UBICACION: TIntegerField;
    QDetalleCOMPOSICION: TStringField;
    QDetalleID_A_UBICACION: TIntegerField;
    QDetalleUNIDADES_UB: TFloatField;
    QDetalleALMACEN_UB: TStringField;
    QDetalleCALLE: TStringField;
    QDetalleESTANTERIA: TStringField;
    QDetalleREPISA: TStringField;
    QDetallePOSICION: TStringField;
    QDetalleID_LOTE: TIntegerField;
    QDetalleLOTE: TStringField;
    QDetalleUNIDADES_LOT: TFloatField;
    QDetalleTIPO_UNIDAD_LOGISTICA: TStringField;
    QDetalleTITULO_UNIDAD_LOGISTICA: TStringField;
    QDetalleUNIDADES_LOGISTICAS: TFloatField;
    QDetalleLOTEABLE: TSmallintField;
    QDetalleCANT_LOTE: TFloatField;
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
    xInfoActualizadaS_BASES: TFloatField;
    xInfoActualizadaS_CUOTA_IVA: TFloatField;
    xInfoActualizadaS_CUOTA_RE: TFloatField;
    xInfoActualizadaLIQUIDO: TFloatField;
    xInfoActualizadaI_FINANCIACION: TFloatField;
    xInfoActualizadaB_DTO_LINEAS: TFloatField;
    xInfoActualizadaI_DTO_LINEAS: TFloatField;
    xInfoActualizadaESTADO: TSmallintField;
    xInfoActualizadaPOR_FINANCIACION: TCurrencyField;
    xInfoActualizadaI_IRPF: TFloatField;
    xInfoActualizadaTOTAL_ALBARAN: TFloatField;
    xInfoActualizadaI_PORTES: TFloatField;
    xInfoActualizadaMODIFICA_DOC: TIntegerField;
    xInfoActualizadaSUM_UNIDADES: TFloatField;
    xInfoActualizadaIMPORTE_ICE_TOTAL: TFloatField;
    xInfoActualizadaS_CUOTA_IMPUESTO_ADICIONAL: TFloatField;
    QFormaPago: TFDQuery;
    QFormaPagoFORMA: TStringField;
    QFormaPagoTITULO: TStringField;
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
    QCabeceraTituloAlmacen: TStringField;
    QSeries: TFDQuery;
    QCabeceraID_ORDEN: TIntegerField;
    QPortes: TFDQuery;
    QCabeceraTituloPorte: TStringField;
    QCabeceraTituloMotivoAbono: TStringField;
    QCabeceraTituloProyecto: TStringField;
    QCabeceraTituloMoneda: TStringField;
    xProveedor: TFDQuery;
    xTipoIRPF: TFDQuery;
    QCabeceraAPLICA_IRPF: TStringField;
    xProveedorTERCERO: TIntegerField;
    xProveedorNOMBRE_R_SOCIAL: TStringField;
    xProveedorDESCUENTO_PP: TCurrencyField;
    xProveedorDESCUENTO: TCurrencyField;
    xProveedorFORMA_PAGO: TStringField;
    xProveedorTITULO: TStringField;
    xProveedorPOR_FINANCIACION: TCurrencyField;
    xProveedorTIPO_IRPF: TSmallintField;
    xProveedorMONEDA: TStringField;
    xProveedorTIPO_PORTES: TSmallintField;
    xProveedorPOR_PORTES: TFloatField;
    xProveedorI_PORTES: TFloatField;
    xProveedorALBARAN_VALORADO: TSmallintField;
    xProveedorNOTAS: TMemoField;
    xProveedorIMPORTE_MINIMO_PORTE: TFloatField;
    xProveedorID_PROVEEDOR: TIntegerField;
    xProveedorIDIOMA: TStringField;
    xTipoIRPFTITULO: TStringField;
    xTipoIRPFP_IRPF: TCurrencyField;
    xTipoIRPFBASE: TSmallintField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure InfoActualiza;
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QCabeceraID_ORDENGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure Graba(DataSet: TDataSet);
    procedure QCabeceraAfterInsert(DataSet: TDataSet);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure QCabeceraAfterScroll(DataSet: TDataSet);
    procedure QCabeceraBeforeEdit(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QDetalleAfterDelete(DataSet: TDataSet);
    procedure RefrescaCabeceraManteniendoPosicionDetalle(DataSet: TDataSet);
    procedure QDetalleAfterOpen(DataSet: TDataSet);
    procedure QDetalleAfterPost(DataSet: TDataSet);
    procedure ReiniciaStock(Articulo: string);
    procedure RellenaDatosLinea(Linea: TStrings);
    procedure QDetalleAfterScroll(DataSet: TDataSet);
    procedure QDetalleBeforePost(DataSet: TDataSet);
    procedure QDetalleNewRecord(DataSet: TDataSet);
    procedure QCabeceraPROVEEDORChange(Sender: TField);
    procedure AbrePorveedor;
    procedure RefrescaIRPF;
    procedure DamePorIRPF;
  private
    { Private declarations }
    NumSerie: Boolean;
    fecha_old: TDateTime;
    unidades_old: double;
    EstadoQDetalleEnInsert:Boolean;
    EstadoQMDetalleEnInsert: Boolean; // Andalplast
    FlagModificandoUnidades: Boolean;
    Param_SYSCONF005: integer;
    Param_DOCREFE008: Boolean;
    Param_VENULKG001: Boolean;
    Param_COMARTU001: Boolean;
    Param_COMPREC001: Boolean;
    Param_ALPFECH001: string;
    Param_MOVSTKC001: integer;
    KriConf469: Boolean;
    OldLinea: TStrings;
    ModificandoCambioFijo: Boolean;
    AlmacenStock, AlmacenStock2, AlmacenStock3: string;
    StockAlm, StockAlm2, StockAlm3: TStrings;
  public
    { Public declarations }
    monedaold: string;
    procedure CambiaSerie(SerieVar: string);

  end;

var
  DMAlbaranesAProveedor: TDMAlbaranesAProveedor;
  SQLBase, Serie: String;

implementation

uses UEntorno, UUtiles, Vcl.Dialogs, UFMMain;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMAlbaranesAProveedor.DataModuleCreate(Sender: TObject);
var
  i: integer;
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  StockAlm := TStringList.Create;
  StockAlm2 := TStringList.Create;
  StockAlm3 := TStringList.Create;

  OldLinea := TStringList.Create;
  KriConf469 := (DMMain.EstadoKri(469) = 1);
  Param_SYSCONF005 := StrToIntDef(LeeParametro('SYSCONF005'), 0);
  Param_DOCREFE008 := (LeeParametro('DOCREFE008') = 'S');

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
  QCabeceraP_IRPF.DisplayFormat := MascaraP;
  QCabeceraPOR_PORTES.DisplayFormat := MascaraP;
  QCabeceraI_PORTES.DisplayFormat := MascaraN;

  xInfoActualizadaI_PORTES.DisplayFormat := MascaraN;
  // Se asignan las mascaras a los campos correspondientes...
  QDetalleUNIDADES.DisplayFormat := MascaraI;
  QDetalleUNIDADES_EXT.DisplayFormat := MascaraI;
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

  with QCabecera.SQL do
  begin
    Clear;
    Add(' SELECT * FROM VER_CABECERAS_ALBARAN_PROV ');
    Add(' WHERE ');
    Add(' EMPRESA = :EMPRESA AND ');
    Add(' CANAL = :CANAL AND ');
    Add(' SERIE = :SERIE AND ');
    Add(' TIPO = ''ALP'' ');
    Add(' AND (EJERCICIO = :EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTADO = 0 OR ESTADO = 3))) ');
  end;

  SQLBase := QCabecera.SQL.Text;
  QCabecera.SQL.Add(' ORDER BY EJERCICIO, RIG ');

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

  Serie := Entorno.Serie;
  QCabecera.ParamByName('SERIE').AsString := Serie;
  DMMain.FiltraTabla(QCabecera, '11100', True);

  if (DMMain.EstadoKri(47) = 1) then
  begin
    QDetalleUNIDADES_LOGISTICAS.DisplayLabel := _('Bultos');
    QDetalleUNIDADES.DisplayLabel := _('Kilos');
  end;

  // Asigno nombre a campos ALFA
  for i := 1 to 8 do
    QDetalle.FieldByName(Format('ALFA_%d', [i])).DisplayLabel := LeeParametro(Format('ARTDESC%3.3d', [i]));

  Param_ALPFECH001 := Trim(LeeParametro('ALPFECH001'));
end;

procedure TDMAlbaranesAProveedor.QCabeceraAfterInsert(DataSet: TDataSet);
begin
  monedaold := QCabeceraMONEDA.AsString;
end;

procedure TDMAlbaranesAProveedor.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QDetalle.Open;
  QFormaPago.Open;
  QAlmacen.Open;
  QSeries.Open;
  with QPortes do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
    ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
    ParamByName('CANAL').AsInteger := Entorno.Canal;
    Open;
  end;
  AbrePorveedor;
  InfoActualiza;
end;

procedure TDMAlbaranesAProveedor.QCabeceraAfterPost(DataSet: TDataSet);
begin
  Graba(DataSet);
end;

procedure TDMAlbaranesAProveedor.QCabeceraAfterScroll(DataSet: TDataSet);
begin
  fecha_old := QCabeceraFECHA.AsDateTime;
end;

procedure TDMAlbaranesAProveedor.QCabeceraBeforeEdit(DataSet: TDataSet);
begin
  monedaold := QCabeceraMONEDA.AsString;
  unidades_old := QDetalleUNIDADES.AsFloat;
  fecha_old := QCabeceraFECHA.AsDateTime;
end;

procedure TDMAlbaranesAProveedor.QCabeceraBeforePost(DataSet: TDataSet);
var
  Documentos: string;
begin
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;

  if Param_DOCREFE008 and (Trim(QCabeceraSU_REFERENCIA.AsString) <> '') then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Add(' SELECT LIST(C.TIPO || '' '' || C.EJERCICIO || ''-'' || C.SERIE || ''/'' || C.RIG, '', '') AS DOCUMENTO ');
        SQL.Add(' FROM GES_CABECERAS_E C ');
        SQL.Add(' JOIN GES_CABECERAS_E_ALB D ON C.ID_E = D.ID_E ');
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
        Transaction.Free;
      end;
    end;

    if (Documentos > '') then
      ShowMessage(Format('Hay otro/s documento/s con la misma referencia para este proveedor.'#13#10 + '%s',
        [Documentos]));
  end;

  QCabeceraNUM_ALBARAN.AsString := Trim(QCabeceraNUM_ALBARAN.AsString);

  if ((QCabeceraNUM_ALBARAN.AsString <> '') and (QCabeceraNUM_ALBARAN.AsString <> 'NO ESPECIFICADO')) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        try
          SQL.Add(' SELECT LIST(C.TIPO || '' '' || C.EJERCICIO || ''-'' || C.SERIE || ''/'' || C.RIG, '', '') AS DOCUMENTO ');
          SQL.Add(' FROM GES_CABECERAS_E C ');
          SQL.Add(' JOIN GES_CABECERAS_E_ALB D ON C.ID_E = D.ID_E ');
          SQL.Add(' WHERE ');
          SQL.Add(' C.EMPRESA = :EMPRESA AND ');
          SQL.Add(' C.TIPO = :TIPO AND ');
          SQL.Add(' D.PROVEEDOR = :PROVEEDOR AND ');
          SQL.Add(' D.NUM_ALBARAN = :NUM_ALBARAN AND ');
          SQL.Add(' C.ID_E <> :ID_E ');
          ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
          ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
          ParamByName('PROVEEDOR').AsInteger := QCabeceraPROVEEDOR.AsInteger;
          ParamByName('NUM_ALBARAN').AsString := QCabeceraNUM_ALBARAN.AsString;
          ParamByName('ID_E').AsInteger := QCabeceraID_E.AsInteger;
          Open;
          Documentos := FieldByName('DOCUMENTO').AsString;
          Close;
          Transaction.Commit;
        finally
          Transaction.Free;
        end;
      finally
        Free;
      end;

      if (Documentos > '') then
        ShowMessage(Format('Hay otro/s documento/s con el mismo nro. de albaran para este proveedor.'#13#10 + '%s',
          [Documentos]));
    end;
  end;

  if (DataSet.State = dsInsert) then
    DMMain.Contador_Gen(DataSet, 'ID_GES_CABECERAS_E', 'ID_E');

end;

procedure TDMAlbaranesAProveedor.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloAlmacen.AsString := DMMain.DameTitulo('ART_ALMACENES', 'TITULO', 'ALMACEN', '', '',
    QCabeceraALMACEN.AsString);
  QCabeceraTituloPorte.AsString := DMMain.DameTitulo('CON_CUENTAS_GES_PORTES', 'TITULO', 'TIPO', '', '',
    QCabeceraTIPO_PORTES.AsInteger);
  QCabeceraTituloMotivoAbono.AsString := DMMain.DameTitulo('SYS_MOTIVO_ABONO', 'DESCRIPCION', 'CODIGO', '', '',
    QCabeceraCOD_MOTIVO_ABONO.AsInteger);
  QCabeceraTituloProyecto.AsString := DMMain.DameTitulo('EMP_PROYECTOS', 'TITULO', 'PROYECTO', '1000', '',
    QCabeceraPROYECTO.AsInteger);
  QCabeceraTituloMoneda.AsString := DMMain.DameTitulo('SYS_MONEDAS', 'TITULO', 'MONEDA', '', '', QCabeceraMONEDA.AsString);
end;

procedure TDMAlbaranesAProveedor.QCabeceraID_ORDENGetText(Sender: TField; var Text: string; DisplayText: Boolean);
var
  q: TFDQuery;
  t: string;
begin
  try
    q := TFDQuery.Create(nil);
    t := '';
    with q do
    begin
      try
        Connection := DMMain.DB;
        SQL.Add(' SELECT P.ID_ORDEN FROM G_RELACIONES_ORIGENES_E(:EMPRESA, :EJERCICIO, :CANAL, :SERIE, :TIPO, :RIG) SP ');
        SQL.Add(' JOIN GES_CABECERAS_E_PED P ');
        SQL.Add(' ON SP.REMPRESA=P.EMPRESA AND ');
        SQL.Add(' SP.REJERCICIO=P.EJERCICIO AND ');
        SQL.Add(' SP.RCANAL=P.CANAL AND ');
        SQL.Add(' SP.RSERIE=P.SERIE AND ');
        SQL.Add(' SP.RTIPO=P.TIPO AND ');
        SQL.Add(' SP.RRIG=P.RIG ');
        ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
        ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
        ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
        ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
        ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
        ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
        Open;
        t := FieldByName('ID_ORDEN').AsString;
      finally
        Free;
      end;
    end;
  finally
    Text := t;
  end;
end;

procedure TDMAlbaranesAProveedor.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraSERIE.AsString := Serie;
  QCabeceraTIPO.AsString := 'ALP';
  QCabeceraFECHA.AsDateTime := Entorno.FechaTrab;
  QCabeceraFECHA_ALBARAN.AsDateTime := Entorno.FechaTrab;
  if (Param_ALPFECH001 <> '') then
    QCabeceraFECHA.AsDateTime := RecodeTime(QCabeceraFECHA.AsDateTime, StrToIntDef(Copy(Param_ALPFECH001, 1, 2), 0),
      StrToIntDef(Copy(Param_ALPFECH001, 4, 2), 0), StrToIntDef(Copy(Param_ALPFECH001, 7, 2), 0), 0);
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  QCabeceraALMACEN.AsString := DMMain.DameAlmacenDocumento('ALP', Serie);
  QCabeceraPOR_FINANCIACION.AsFloat := 0;
  QCabeceraTIPO_IRPF.AsInteger := 0;
  QCabeceraP_IRPF.AsFloat := 0;
  QCabeceraTIPO_PORTES.AsInteger := 0;
  QCabeceraPOR_PORTES.AsFloat := 0;
  QCabeceraI_PORTES.AsFloat := 0;
  QCabeceraCAMBIO_FIJO.AsInteger := 0;
  QCabeceraDEVOLUCION.AsInteger := 0;
  QCabeceraPROYECTO.AsInteger := StrToIntDef(LeeParametro('DOCCPRY001', Serie), 0);
  QCabeceraCOD_MOTIVO_ABONO.AsInteger := 0;
  QCabeceraENTREGA_DIRECTA.AsInteger := 0;
  QCabeceraESTADO.AsInteger := 0;
  QCabeceraI_PORTES_CANAL.AsInteger := 0;
  QCabeceraVALOR_CAMB_FIJO.AsInteger := 0;
  QCabeceraIMPORTE_ICE_TOTAL.AsInteger := 0;
  QCabeceraENTRADA_FACTURACION.AsInteger := 0;
end;

procedure TDMAlbaranesAProveedor.AbrePorveedor;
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

procedure TDMAlbaranesAProveedor.QCabeceraPROVEEDORChange(Sender: TField);
begin
  if (not DMMain.ProveedorBloqueado(QCabeceraPROVEEDOR.AsInteger)) then
  begin
     with xProveedor do
     begin
        Close;
        Open;
        QCabeceraDTO_PP.AsFloat := FieldByName('DESCUENTO_PP').AsFloat;
        QCabeceraFORMA_DE_PAGO.AsString := FieldByName('FORMA_PAGO').AsString;
        QCabeceraDTO_CIAL.AsFloat := FieldByName('DESCUENTO').AsFloat;
        QCabeceraTIPO_IRPF.AsInteger := FieldByName('TIPO_IRPF').AsInteger;
        QCabeceraPOR_FINANCIACION.AsFloat := FieldByName('POR_FINANCIACION').AsFloat;
        QCabeceraTITULO.AsString := FieldByName('TITULO').AsString;
        QCabeceraMONEDA.AsString := FieldByName('MONEDA').AsString;
        QCabeceraTERCERO.AsInteger := FieldByName('TERCERO').AsInteger;
        QCabeceraDIRECCION.AsInteger := DMMain.DameMinDireccion(QCabeceraTERCERO.AsInteger);
        QCabeceraIDIOMA.AsString := FieldByName('IDIOMA').AsString;
        QCabeceraALBARAN_VALORADO.AsInteger := FieldByName('ALBARAN_VALORADO').AsInteger;

        QCabeceraTIPO_PORTES.AsInteger := FieldByName('TIPO_PORTES').AsInteger;
        case FieldByName('TIPO_PORTES').AsInteger of
           3: QCabeceraPOR_PORTES.AsFloat := FieldByName('POR_PORTES').AsFloat;
           4: QCabeceraI_PORTES.AsFloat := FieldByName('I_PORTES').AsFloat;
           // Para los tipo de portes rateados 5,6 se calculan en los triggers dependiendo
           // el valor del importes o del peso
        end;
     end;

     RefrescaIRPF;
  end
  else
     QCabecera.Cancel;

  DMMain.MuestraAviso('PRO', xProveedor.FieldByName('ID_PROVEEDOR').AsInteger, QCabeceraTIPO.AsString);
end;


procedure TDMAlbaranesAProveedor.RefrescaIRPF;
begin
  with xTipoIRPF do
  begin
     Close;
     ParamByName('PAIS').AsString := Entorno.Pais;
     ParamByName('TIPO_IRPF').AsFloat := QCabeceraTIPO_IRPF.AsFloat;
     Open;
  end;

  DamePorIRPF;
end;

procedure TDMAlbaranesAProveedor.DamePorIRPF;
var
  base : byte;
begin
  with xTipoIRPF do
  begin
     QCabeceraP_IRPF.AsFloat := FieldByName('P_IRPF').AsFloat;
     base := FieldByName('BASE').AsInteger;
  end;

  if (base = 0) then
     QCabeceraAPLICA_IRPF.AsString := _('Aplicable a la Base Imponible')
  else
     QCabeceraAPLICA_IRPF.AsString := _('Aplicable al Total con IVA');
end;

procedure TDMAlbaranesAProveedor.QDetalleAfterDelete(DataSet: TDataSet);
begin
  Graba(DataSet);
  RefrescaCabeceraManteniendoPosicionDetalle(DataSet);
end;

procedure TDMAlbaranesAProveedor.QDetalleAfterOpen(DataSet: TDataSet);
begin
 // xArticulos.Open;
 // RellenaDatosLinea(OldLinea);
end;

procedure TDMAlbaranesAProveedor.QDetalleAfterPost(DataSet: TDataSet);
begin
  DataSet.Refresh;
  InfoActualiza;
 { if (QDetalleID_LOTE.AsInteger = 0) then
     InfoLotes;
  if ((Serializado) and (SerializadoAuto) and not (NumSerie)) then
     AbreSerializadoAuto;  }

  RefrescaCabeceraManteniendoPosicionDetalle(DataSet);

  // Andalplast
  {if ((xAlmacenes.FieldByName('CTROL_UBICACION').AsInteger = 1) and
     (EstadoQDetalleEnInsert)) then
     MuestraUbicacion; }

  ReiniciaStock(QDetalleARTICULO.AsString);

  RellenaDatosLinea(OldLinea);
end;

procedure TDMAlbaranesAProveedor.QDetalleAfterScroll(DataSet: TDataSet);
begin
  RellenaDatosLinea(OldLinea);
end;

procedure TDMAlbaranesAProveedor.QDetalleBeforePost(DataSet: TDataSet);
begin
  EstadoQMDetalleEnInsert := False;

  if ((QDetalleSUPLIDO.AsInteger = 1) and (QDetalleP_IVA.AsFloat <> 0)) then
  begin
     ShowMessage(_('Los importes suplidos no pueden llevar IVA'));
     Abort;
  end;

  if (DataSet.State = dsInsert) then
  begin
     DMMain.Contador_Gen(DataSet, 'ID_GES_DETALLES_E', 'ID_DETALLES_E');
     EstadoQDetalleEnInsert := True;
  end;

  QDetalleENTRADA.AsInteger := Entorno.Entrada;

  {Calculo el CRC de las notas para poder agrupar}
  QDetalleCRC_NOTAS.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS));
  QDetalleCRC_NOTAS2.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS2));

  // Unidades Logisticas
  if (Param_SYSCONF005 = 1) then
  begin
     with DameQueryRO(nil,DMMain.DB) do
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
end;

procedure TDMAlbaranesAProveedor.QDetalleNewRecord(DataSet: TDataSet);
var
  i : integer;
  Linea, Campo, Valor : string;
begin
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
  QDetalleID_E.AsInteger := QCabeceraID_E.AsInteger;
  QDetalleALMACEN.AsString := QCabeceraALMACEN.AsString;
  QDetallePAIS.AsString := Entorno.Pais;
  QDetalleTITULO.AsString := '';
  QDetalleUNIDADES.AsInteger := 1;
  QDetalleENTRADA.AsInteger := Entorno.ENTRADA;
  QDetalleUNIDADES_EXT.AsInteger := 0;
  Unidades_Old := 0;
  QDetalleSUPLIDO.AsInteger := 0;
  QDetalleNSERIE.AsString := '';
  QDetalleBULTOS.AsFloat := 0;
  QDetalleUNIDADES_SEC.AsInteger := 0;
  QDetallePROYECTO.AsInteger := QCabeceraPROYECTO.AsInteger;
  QDetalleTIPO_UNIDAD_LOGISTICA.AsString := 'GRNL';
  QDetalleINVERSION_SUJETO_PASIVO.AsInteger := QCabeceraINVERSION_SUJETO_PASIVO.AsInteger;

  // Obtenemos el numero de linea más alto en el Albaran a proveedor actual
  QDetalleLINEA.AsInteger := DMMain.DameLineaSiguiente(QCabeceraTIPO.AsString, QCabeceraID_E.AsInteger);

  NumSerie := False;

  // Relleno los datos con lo que hay en la linea anterior
  if (KriConf469) then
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

procedure TDMAlbaranesAProveedor.Graba(DataSet: TDataSet);
begin
  DataSet.Refresh;
  InfoActualiza;
end;

procedure TDMAlbaranesAProveedor.RellenaDatosLinea(Linea: TStrings);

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

procedure TDMAlbaranesAProveedor.ReiniciaStock(Articulo: string);
var
  i : integer;
begin
  // DMMain.Log('TDMAlbaranesAProveedor.ReiniciaStock');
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
  end
  else
  begin
     StockAlm.Clear;
     StockAlm2.Clear;
     StockAlm3.Clear;
  end;
end;


procedure TDMAlbaranesAProveedor.InfoActualiza;
begin
  with xInfoActualizada do
  begin
    Close;
    // Validadmos si existe algún documento antes de actualizar informacion
    if (QCabeceraID_E.AsInteger > 0) then
      Open;
  end;
end;

procedure TDMAlbaranesAProveedor.RefrescaCabeceraManteniendoPosicionDetalle(DataSet: TDataSet);
var
  id_detalles_e : integer;
begin
  if (DataSet.State = dsInsert) then
     id_detalles_e := -1
  else
     id_detalles_e := DataSet.FieldByName('ID_DETALLES_E').AsInteger;

  Refrescar(DataSet, 'ID_DETALLES_E', id_detalles_e);
end;

procedure TDMAlbaranesAProveedor.CambiaSerie(SerieVar: string);
begin
  Serie := SerieVar;

  Param_VENULKG001 := (LeeParametro('VENULKG001', Serie) = 'S');
  Param_COMARTU001 := (LeeParametro('COMARTU001', Serie) = 'S');
  Param_COMPREC001 := (LeeParametro('COMPREC001', Serie) = 'S');
  Param_MOVSTKC001 := StrToIntDef(LeeParametro('MOVSTKC001', Serie), 0);

  AlmacenStock := LeeParametro('ALPSTKA001', Serie);
  if (AlmacenStock = '') then
    AlmacenStock := 'NOCALC';
  if (AlmacenStock <> 'NOCALC') then
    AlmacenStock := Copy(AlmacenStock, 1, 3);

  AlmacenStock2 := LeeParametro('ALPSTKA002', Serie);
  if (AlmacenStock2 = '') then
    AlmacenStock2 := 'NOCALC';
  if (AlmacenStock2 <> 'NOCALC') then
    AlmacenStock2 := Copy(AlmacenStock2, 1, 3);

  AlmacenStock3 := LeeParametro('ALPSTKA003', Serie);
  if (AlmacenStock3 = '') then
    AlmacenStock3 := 'NOCALC';
  if (AlmacenStock3 <> 'NOCALC') then
    AlmacenStock3 := Copy(AlmacenStock3, 1, 3);

  with QCabecera do
  begin
    Close;
    ParamByName('SERIE').AsString := Serie;
    Open;

    if (LeeParametro('ALPULTD001', Serie) = 'S') then
      Last;
  end;
end;

end.
