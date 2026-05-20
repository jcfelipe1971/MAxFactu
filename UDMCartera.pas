unit UDMCartera;

interface

uses {IDIOMA_CODE}gnugettext{IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMCartera = class(TDataModule)
    DSCabecera: TDataSource;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QDetalle: TFDQuery;
    QDetalleEMPRESA: TSmallintField;
    QDetalleEJERCICIO: TSmallintField;
    QDetalleCANAL: TSmallintField;
    QDetalleSIGNO: TStringField;
    QDetalleREGISTRO: TIntegerField;
    QDetalleLINEA: TIntegerField;
    QDetalleVENCIMIENTO: TSQLTimeStampField;
    QDetalleCTA_PAGO: TStringField;
    QDetalleLIQUIDO: TFloatField;
    QDetallePAGADO: TSmallintField;
    QDetalleTIPO_EFECTO: TStringField;
    QDetalleREMESAR: TSmallintField;
    QDetalleREMESA: TIntegerField;
    QDetalleRECIBIDO: TSmallintField;
    QDetalleANTICIPADO: TFloatField;
    QDetalleDOCUMENTO: TStringField;
    QDetalleMONEDA: TStringField;
    QDetalleMONEDA_CANAL: TStringField;
    QDetalleLIQUIDO_CANAL: TFloatField;
    QDetalleFECHA_RECIBIDO: TSQLTimeStampField;
    QDetalleFECHA_VALOR: TSQLTimeStampField;
    QDetalleID_CARTERA: TIntegerField;
    QDetalleID_CARTERA_DETALLE: TIntegerField;
    QDetalleID_REMESAS: TIntegerField;
    QDetalleEJERCICIO_CONFIRMING: TSmallintField;
    QDetalleCONFIRMING: TIntegerField;
    QDetalleEJERCICIO_ORD_PAGO: TSmallintField;
    QDetalleORD_PAGO: TIntegerField;
    QDetalleDOC_AUTOMATICO: TIntegerField;
    QDetalleRETENCION: TSmallintField;
    QDetalleTIPO_RETENCION: TSmallintField;
    QDetalleOBSERVACIONES: TStringField;
    QDetalleFORMA_PAGO: TStringField;
    QDetalleBANCO_CLIPRO: TSmallintField;
    QDetalleRIC: TIntegerField;
    QDetalleFECHA_CIERRE: TSQLTimeStampField;
    QDetalleRESPONSABLE: TIntegerField;
    QDetalleCARTA1: TSmallintField;
    QDetalleCARTA2: TSmallintField;
    QDetalleCARTA3: TSmallintField;
    QDetalleCARTA4: TSmallintField;
    QDetalleCARTA5: TSmallintField;
    QCabecera: TFDQuery;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraSIGNO: TStringField;
    QCabeceraREGISTRO: TIntegerField;
    QCabeceraNOMBRE: TStringField;
    QCabeceraFECHA_REGISTRO: TSQLTimeStampField;
    QCabeceraLINEAS: TIntegerField;
    QCabeceraCUENTA: TStringField;
    QCabeceraDOC_NUMERO: TIntegerField;
    QCabeceraDOC_SERIE: TStringField;
    QCabeceraDOC_FECHA: TSQLTimeStampField;
    QCabeceraDOC_TIPO: TStringField;
    QCabeceraVALOR: TSQLTimeStampField;
    QCabeceraFORMA_PAGO: TStringField;
    QCabeceraBASES: TFloatField;
    QCabeceraLIQUIDO: TFloatField;
    QCabeceraPAGADO: TSmallintField;
    QCabeceraRIC: TIntegerField;
    QCabeceraRIVA: TIntegerField;
    QCabeceraREG_IVA: TIntegerField;
    QCabeceraESTADO: TSmallintField;
    QCabeceraDIA_PAGO_1: TSmallintField;
    QCabeceraDIA_PAGO_2: TSmallintField;
    QCabeceraDIA_PAGO_3: TSmallintField;
    QCabeceraDIA_SEMANA_PAGO: TStringField;
    QCabeceraCOD_CLI_PRO: TIntegerField;
    QCabeceraORIGEN_IMPAGADO: TSmallintField;
    QCabeceraASIENTO: TIntegerField;
    QCabeceraEJERCICIO_FINAL: TSmallintField;
    QCabeceraMONEDA: TStringField;
    QCabeceraCAMBIO: TFloatField;
    QCabeceraC_PAGADA: TFloatField;
    QCabeceraID_DOC: TIntegerField;
    QCabeceraID_CARTERA: TIntegerField;
    QCabeceraTIPO_ASIENTO_KRI: TStringField;
    QCabeceraTEXTO: TStringField;
    QCabeceraOBSERVACIONES: TStringField;
    QCabeceraPGC: TIntegerField;
    QCabeceraTIPO_FACTURA: TStringField;
    QCuentas: TFDQuery;
    QCuentasEMPRESA: TSmallintField;
    QCuentasEJERCICIO: TSmallintField;
    QCuentasCANAL: TSmallintField;
    QCuentasCUENTA: TStringField;
    QCuentasTITULO: TStringField;
    QCuentasGESTION: TSmallintField;
    QCuentasCENTRO_COSTE: TSmallintField;
    QCuentasPGC: TIntegerField;
    QFormaPago: TFDQuery;
    QFormaPagoEMPRESA: TSmallintField;
    QFormaPagoEJERCICIO: TSmallintField;
    QFormaPagoCANAL: TSmallintField;
    QFormaPagoFORMA_PAGO: TStringField;
    QFormaPagoCUENTA_PAGO: TStringField;
    QFormaPagoTITULO: TStringField;
    QFormaPagoPLAZOS: TSmallintField;
    QFormaPagoDIAS_1_PLAZO: TSmallintField;
    QFormaPagoDIAS_E_PLAZOS: TSmallintField;
    QFormaPagoTIPO_EFECTO: TStringField;
    QFormaPagoREMESAR: TSmallintField;
    QFormaPagoPRONTO_PAGO: TSmallintField;
    QFormaPagoPAGO_AUTOMATICO: TSmallintField;
    QFormaPagoACEPTAR: TSmallintField;
    QFormaPagoTIPO_PAGO: TStringField;
    QFormaPagoDATOS_BANCARIOS: TStringField;
    QFormaPagoHEREDA_FINANCIACION: TSmallintField;
    QFormaPagoSERIE: TStringField;
    QFormaPagoORDENAR_PAGO: TSmallintField;
    QFormaPagoMES_NATURAL: TSmallintField;
    QFormaPagoCUENTA_PAGO_PGC: TIntegerField;
    QFormaPagoIMPORTE_MINIMO: TFloatField;
    QFormaPagoFORMA_ALTERNATIVA: TStringField;
    QFormaPagoID_REGISTRO: TIntegerField;
    QFormaPagoPEDIR_DETALLE_PAGO: TSmallintField;
    QFormaPagoTITULO_LARGO: TStringField;
    QFormaPagoACTIVO: TSmallintField;
    QFormaPagoDIVIDE_ASIENTO_COMISION_TARJETA: TSmallintField;
    QFormaPagoCUENTA_PAGO_COMISION_TARJETA: TStringField;
    QFormaPagoCOMISION_TARJETA: TCurrencyField;
    QFormaPagoSIN_RECIBOS: TSmallintField;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraTIPO_FACTURAGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
  private
    { Private declarations }

  public
    { Public declarations }
    procedure Filtra(AFiltro: string);
    function PerteneceAgrupacion: boolean;
    procedure FiltraSigno(aSigno: string; Ejercicio: smallint = -1);
  end;

var
  DMCartera: TDMCartera;
  SQLBase: TStringList;
  Signo: string;

implementation

uses UDMMain, UEntorno, UUtiles;

{$R *.dfm}

procedure TDMCartera.DataModuleCreate(Sender: TObject);
begin

  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  SQLBase.Add(' SELECT * FROM VER_CARTERA ');
  SQLBase.Add(' WHERE ');
  SQLBase.Add(' ((EMPRESA = :EMPRESA AND ');
  SQLBase.Add('   CANAL = :CANAL AND ');
  SQLBase.Add('   SIGNO = :SIGNO) AND ');
  SQLBase.Add('  ((EJERCICIO = :EJERCICIO AND EJERCICIO_FINAL < :EJERCICIO) OR ');
  SQLBase.Add('   (EJERCICIO <= :EJERCICIO AND EJERCICIO_FINAL >= :EJERCICIO) OR ');
  SQLBase.Add('   (PAGADO <> 1))) ');
  SQLBase.Add(' ORDER BY EJERCICIO, REGISTRO ');

  QCabecera.Close;

end;

procedure TDMCartera.DataModuleDestroy(Sender: TObject);
begin
  SQLBase.Free;
end;

procedure TDMCartera.Filtra(AFiltro: string);
begin
  if (AFiltro <> '') then
    with QCabecera do
    begin
      begin
        Close;
        SQL.Clear;
        SQL.Add(' SELECT * FROM VER_CARTERA ');
        SQL.Add(' WHERE ');
        SQL.Add(AFiltro);
        SQL.Add(' ORDER BY EJERCICIO, REGISTRO ');
        Open;
      end;
    end;
end;

procedure TDMCartera.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QDetalle.Open;
 with  QCuentas do
  begin
   ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
   ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO .AsInteger;
   ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
   Open;
  end;
  with  QFormaPago do
  begin
   ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
   ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO .AsInteger;
   ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
   Open;
  end;
end;

procedure TDMCartera.QCabeceraTIPO_FACTURAGetText(Sender: TField;
  var Text: string; DisplayText: Boolean);
begin
  if QCabeceraDOC_TIPO.AsString = 'FAC' then
     Text := _('Factura Ventas')
  else if QCabeceraDOC_TIPO.AsString = 'FAP' then
     Text := _('Factura de Proveedor')
  else if QCabeceraDOC_TIPO.AsString = 'FCR' then
     Text := _('Factura de Acreedor')
  else if ((QCabeceraDOC_TIPO.AsString = 'AGC') or
     (QCabeceraDOC_TIPO.AsString = 'AGP') or
     (QCabeceraDOC_TIPO.AsString = 'AGA') or
     (QCabeceraDOC_TIPO.AsString = 'AGR')) then
     Text := _('Agrupacion de Recibos')
  else if ((QCabeceraDOC_TIPO.AsString = 'NRC') or
     (QCabeceraDOC_TIPO.AsString = 'NRP') or
     (QCabeceraDOC_TIPO.AsString = 'NRA')) then
     Text := _('Recibo creado')
  else if QCabeceraDOC_TIPO.AsString = 'TIC' then
     Text := _('Ticket de Ventas')
  else if QCabeceraDOC_TIPO.AsString = 'AFC' then
     Text := _('Asiento de Ventas')
  else if QCabeceraDOC_TIPO.AsString = 'AFP' then
     Text := _('Asiento de Proveedor')
  else if QCabeceraDOC_TIPO.AsString = 'AFA' then
     Text := _('Asiento de Acreedor');
end;

function TDMCartera.PerteneceAgrupacion: boolean;
begin
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      Close;
      SQL.Text := 'SELECT FIRST(1) ID_CARTERA FROM EMP_CARTERA_DOCUMENTO WHERE ID_CARTERA_REC = :ID_CARTERA_REC';
      ParamByName('ID_CARTERA_REC').AsInteger := QCabeceraID_CARTERA.AsInteger;
      Open;
      Result := RecordCount > 0;
      Close;
    finally
      Free;
    end;
  end;
end;

procedure TDMCartera.FiltraSigno(aSigno: string; Ejercicio: smallint = -1);
begin
  Signo := aSigno;

  if (Ejercicio = -1) then
     Ejercicio := Entorno.Ejercicio;

  with QCabecera do
  begin
     Close;
     SQL.Assign(SQLbase);
     ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
     ParamByName('CANAL').AsInteger := Entorno.Canal;
     ParamByName('SIGNO').AsString := Signo;
     ParamByName('EJERCICIO').AsInteger := Ejercicio;
     Open;
  end;
end;

end.
