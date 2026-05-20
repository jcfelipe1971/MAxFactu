unit UDMFacturasAAcreedor;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMFacturasAAcreedor = class(TDataModule)
    QCabecera: TFDQuery;
    DSCabecera: TDataSource;
    FDUCabecera: TFDUpdateSQL;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QDetalle: TFDQuery;
    FDUDetalle: TFDUpdateSQL;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraSERIE: TStringField;
    QCabeceraTIPO: TStringField;
    QCabeceraRIG: TIntegerField;
    QCabeceraALMACEN: TStringField;
    QCabeceraMONEDA: TStringField;
    QCabeceraFECHA: TSQLTimeStampField;
    QCabeceraACREEDOR: TIntegerField;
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
    QCabeceraDEVOLUCION: TSmallintField;
    QCabeceraASIENTO: TIntegerField;
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraREGISTRO: TIntegerField;
    QCabeceraPOR_FINANCIACION: TCurrencyField;
    QCabeceraI_FINANCIACION: TFloatField;
    QCabeceraFECHA_CON: TSQLTimeStampField;
    QCabeceraFECHA_SII: TSQLTimeStampField;
    QCabeceraSIN_RECIBOS: TSmallintField;
    QCabeceraARRENDAMIENTO: TSmallintField;
    QCabeceraFUERZA_VENCIMIENTOS: TSmallintField;
    QCabeceraI_FINANCIACION_CANAL: TFloatField;
    QCabeceraCENTRO_COSTE: TSmallintField;
    QCabeceraTIPO_ASIENTO_KRI: TStringField;
    QCabeceraLEASING: TSmallintField;
    QCabeceraGASTOS_LEASING: TFloatField;
    QCabeceraID_E: TIntegerField;
    QCabeceraFECHA_ENTREGA: TSQLTimeStampField;
    QCabeceraRECT: TSmallintField;
    QCabeceraID_RECT: TIntegerField;
    QCabeceraCAMBIO_FIJO: TSmallintField;
    QCabeceraVALOR_CAMB_FIJO: TFloatField;
    QCabeceraVALOR_CAMB_FIJO_INV: TFloatField;
    QCabeceraSU_REFERENCIA: TStringField;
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
    QCabeceraID_TIPO_GIRO_PRO_ACR: TIntegerField;
    QCabeceraCODIGO_GIRO_PRO_ACR: TIntegerField;
    QCabeceraID_TIPO_GIRO_EMPRESA: TIntegerField;
    QCabeceraCODIGO_GIRO_EMPRESA: TIntegerField;
    QCabeceraTIPO_COMPRA: TIntegerField;
    QCabeceraCODIGO_RESPUESTA_SII: TMemoField;
    QCabeceraFOLIO: TIntegerField;
    QCabeceraIDIOMA: TStringField;
    QCabeceraRECIBO_PAGADO: TIntegerField;
    QCabeceraUSUARIO_CREACION: TSmallintField;
    QCabeceraOBSERVACIONES: TStringField;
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
    xInfoActualizadaMODIFICA_DOC: TIntegerField;
    xTipoNCF: TFDQuery;
    xTipoNCFTIPO_NCF: TSmallintField;
    xTipoNCFTITULO: TStringField;
    xTipoNCFDEFECTO: TSmallintField;
    xTipoNCFTIPO_DOCUMENTO: TSmallintField;
    QCabeceraTITULO_ESTADO: TStringField;
    QCabeceraDESC_RECTIFICACION: TStringField;
    xCuentaArticulo: TFDQuery;
    xCuentaArticuloCENTRO_COSTE: TSmallintField;
    QDetallesCostes: TFDQuery;
    xAcreedor: TFDQuery;
    QNIF: TFDQuery;
    DSQDetalle: TDataSource;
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
    QDetalleCUENTA_GASTOS: TStringField;
    QDetalleTITULO_CUENTA: TStringField;
    QDetalleNOTAS: TMemoField;
    QDetalleNOTAS2: TMemoField;
    QDetalleSUPLIDO: TSmallintField;
    QDetalleCENTRO_COSTE: TSmallintField;
    QDetalleID_A: TIntegerField;
    QDetalleID_C_A: TIntegerField;
    QDetalleID_E: TIntegerField;
    QDetalleID_DETALLES_E: TIntegerField;
    QDetalleORDEN: TIntegerField;
    QDetallePROYECTO: TIntegerField;
    QDetalleCRC_NOTAS: TStringField;
    QDetalleCRC_NOTAS2: TStringField;
    QDetalleINVERSION_SUJETO_PASIVO: TSmallintField;
    xTipoIRPF: TFDQuery;
    xTipoIRPFTITULO: TStringField;
    xTipoIRPFP_IRPF: TCurrencyField;
    xTipoIRPFBASE: TSmallintField;
    QCabeceraAPLICA_IRPF: TStringField;
    QSeries: TFDQuery;
    QCabeceraTituloMoneda: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraAfterInsert(DataSet: TDataSet);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure QCabeceraAfterScroll(DataSet: TDataSet);
    procedure QCabeceraBeforeEdit(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QDetalleAfterOpen(DataSet: TDataSet);
    procedure RellenaDatosLinea(Linea: TStrings);
    procedure QDetalleAfterPost(DataSet: TDataSet);
    procedure PedirCentroCoste;
    procedure QDetalleAfterScroll(DataSet: TDataSet);
    procedure QDetalleBeforeDelete(DataSet: TDataSet);
    procedure QDetalleBeforeEdit(DataSet: TDataSet);
    procedure QDetalleBeforePost(DataSet: TDataSet);
    procedure QDetalleNewRecord(DataSet: TDataSet);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure CambiaSerie(SerieVar: string);
    procedure QCabeceraACREEDORChange(Sender: TField);
    procedure DamePorIRPF;
    procedure RefrescaIRPF;
    procedure QCabeceraVALOR_CAMB_FIJOChange(Sender: TField);
    procedure QCabeceraCAMBIO_FIJOChange(Sender: TField);
  private
    { Private declarations }
    OldLinea, SQLBase: TStrings;
    Serie, monedaold: string;
    ComisionAgente: Integer;
    Param_DOCREFE010, ModificandoCambioFijo: Boolean;
    ComprobarFechaContabilizacion, Editando: Boolean;
    fecha_old: TDateTime;
    Param_FCRFEC0001: string;
  public
    { Public declarations }
    procedure Graba(DataSet: TDataSet);
    procedure InfoActualiza;
  end;

var
  DMFacturasAAcreedor: TDMFacturasAAcreedor;

implementation

uses UDMMain, UEntorno, UUtiles, VCL.Dialogs, UFMMain;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMFacturasAAcreedor.DataModuleCreate(Sender: TObject);
begin
  OldLinea := TStringList.Create;
  // Kriconf471 := (DMMain.EstadoKri(471) = 1);
  Param_DOCREFE010 := (LeeParametro('DOCREFE010') = 'S');

  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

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
  QCabeceraFECHA_ENTREGA.DisplayFormat := FormatSettings.ShortDateFormat + ' hh:nn';

  // Se asignan las mascaras a los campos correspondientes...
  QDetalleUNIDADES.DisplayFormat := MascaraI;
  QDetalleDESCUENTO.DisplayFormat := MascaraP;
  QDetalleP_IVA.DisplayFormat := MascaraP;
  QDetalleP_RECARGO.DisplayFormat := MascaraP;
  // QDetalleCUENTA_GASTOS.EditMask := Entorno.MascaraCuentas;

  with FDUCabecera.DeleteSQL do
  begin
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

  xTipoNCF.Open;

  // Se inicializan las variables globales
  ComisionAgente := 0;

  with SQLBase do
  begin
    Clear;
    Add(' SELECT * FROM VER_CABECERAS_FACTURA_ACR ');
    Add(' WHERE ');
    Add(' EMPRESA = :EMPRESA AND ');
    Add(' CANAL = :CANAL AND ');
    Add(' SERIE = :SERIE AND ');
    Add(' TIPO = ''FCR'' ');
    Add(' AND (EJERCICIO = :EJERCICIO OR ((EJERCICIO < :EJERCICIO) AND (ESTADO = 0 OR ESTADO = 3))) ');
  end;

  QCabecera.SQL := SQLBase;
  QCabecera.SQL.Add(' ORDER BY EJERCICIO, RIG ');
  Serie := Entorno.Serie;
  DMMain.FiltraTabla(QCabecera, '11100', True);

  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT FECHA_CONTABILIZACION_COMPRAS FROM SYS_EMPRESAS WHERE EMPRESA = :EMPRESA';
      ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
      Open;
      ComprobarFechaContabilizacion := (FieldByName('FECHA_CONTABILIZACION_COMPRAS').AsInteger = 1);
    finally
      Free;
    end;
  end;
end;

procedure TDMFacturasAAcreedor.QCabeceraACREEDORChange(Sender: TField);
begin
  if (not DMMain.AcreedorBloqueado(QCabeceraACREEDOR.AsInteger)) then
  begin
    with xAcreedor do
    begin
      Close;
      Open;
      QCabeceraDTO_PP.AsFloat := FieldByName('DESCUENTO_PP').AsFloat;
      QCabeceraFORMA_DE_PAGO.AsString := FieldByName('FORMA_PAGO').AsString;
      // QCabeceraDTO_CIAL.AsFloat :=
      QCabeceraTIPO_IRPF.AsInteger := FieldByName('TIPO_IRPF').AsInteger;
      // QCabeceraPOR_FINANCIACION.AsFloat := FieldByName('POR_FINANCIACION').AsFloat;
      QCabeceraTITULO.AsString := FieldByName('TITULO').AsString;
      QCabeceraMONEDA.AsString := FieldByName('MONEDA').AsString;
      QCabeceraTERCERO.AsInteger := FieldByName('TERCERO').AsInteger;
      QCabeceraDIRECCION.AsInteger := DMMain.DameMinDireccion(QCabeceraTERCERO.AsInteger);
      QCabeceraIDIOMA.AsString := FieldByName('IDIOMA').AsString;
      QCabeceraZ_TIPO_NCF.AsInteger := FieldByName('TIPO_NCF').AsInteger;

      if (FieldByName('TIPO').AsInteger = 8) then
        QCabeceraARRENDAMIENTO.AsInteger := 1;
      if (QCabeceraFUERZA_MODO_IVA.AsInteger = 0) then
        QCabeceraMODO_IVA.AsInteger := FieldByName('MODO_IVA').AsInteger;

      if (Entorno.Ejercicio >= 2014) then
        QCabeceraRECC.AsInteger := FieldByName('RECC').AsInteger
      else
        QCabeceraRECC.AsInteger := 0;
    end;

    DamePorIRPF;
  end
  else
    QCabecera.Cancel;

  DMMain.MuestraAviso('ACR', xAcreedor.FieldByName('ID_ACREEDOR').AsInteger, QCabeceraTIPO.AsString);
end;

procedure TDMFacturasAAcreedor.RefrescaIRPF;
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

procedure TDMFacturasAAcreedor.DamePorIRPF;
var
  Base: byte;
begin
  with xTipoIRPF do
  begin
    QCabeceraP_IRPF.AsFloat := FieldByName('P_IRPF').AsFloat;
    Base := FieldByName('BASE').AsInteger;
  end;

  if (Base = 0) then
    QCabeceraAPLICA_IRPF.AsString := _('Aplicable a la Base Imponible')
  else
    QCabeceraAPLICA_IRPF.AsString := _('Aplicable al Total con IVA');
end;

procedure TDMFacturasAAcreedor.QCabeceraAfterInsert(DataSet: TDataSet);
begin
  monedaold := QCabeceraMONEDA.AsString;
end;

procedure TDMFacturasAAcreedor.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  xAcreedor.Open;
  QSeries.Open;
  QDetalle.Open;
  QNIF.Open;
  QDetallesCostes.Open; { dji lrk kri - C.Costes }
  InfoActualiza;
end;

procedure TDMFacturasAAcreedor.QCabeceraAfterPost(DataSet: TDataSet);
begin
  Graba(DataSet);
end;

procedure TDMFacturasAAcreedor.QCabeceraAfterScroll(DataSet: TDataSet);
begin
  fecha_old := QCabeceraFECHA.AsDateTime;
end;

procedure TDMFacturasAAcreedor.CambiaSerie(SerieVar: string);
begin
  Serie := SerieVar;
  with QCabecera do
  begin
    Close;
    ParamByName('SERIE').AsString := Serie;
    Open;

    Param_FCRFEC0001 := LeeParametro('FCRFEC0001', Serie);
    if (LeeParametro('FCRULTD001', Serie) = 'S') then
      Last;
  end;
end;

procedure TDMFacturasAAcreedor.QCabeceraBeforeEdit(DataSet: TDataSet);
begin
  if ((QCabecera.State = dsInsert) or (QCabecera.State = dsEdit)) then
  begin
    QDetalle.Cancel;
    QCabecera.Post;
    QCabecera.Refresh;
    QDetalle.Edit;
  end;

  // EntornoDoc.Almacen := QCabeceraALMACEN.AsString;

  monedaold := QCabeceraMONEDA.AsString;
  fecha_old := QCabeceraFECHA.AsDateTime;
  Editando := True;
end;

procedure TDMFacturasAAcreedor.QCabeceraBeforePost(DataSet: TDataSet);
var
  Documentos: string;
begin

    QCabeceraENTRADA.AsInteger := Entorno.Entrada;

    if Param_DOCREFE010 and (Trim(QCabeceraSU_REFERENCIA.AsString) <> '') then
    begin
      with DameQueryRO(nil, DMMain.DB) do
      begin
        try
          SQL.Add(' SELECT LIST(C.TIPO || '' '' || C.EJERCICIO || ''-'' || C.SERIE || ''/'' || C.RIG, '', '') AS DOCUMENTO ');
          SQL.Add(' FROM GES_CABECERAS_E C ');
          SQL.Add(' JOIN GES_CABECERAS_E_FCR D ON C.ID_E = D.ID_E ');
          SQL.Add(' WHERE ');
          SQL.Add(' C.EMPRESA = :EMPRESA AND ');
          SQL.Add(' C.TIPO = :TIPO AND ');
          SQL.Add(' D.ACREEDOR = :ACREEDOR AND ');
          SQL.Add(' C.SU_REFERENCIA = :SU_REFERENCIA AND ');
          SQL.Add(' C.ID_E <> :ID_E ');
          ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
          ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
          ParamByName('ACREEDOR').AsInteger := QCabeceraACREEDOR.AsInteger;
          ParamByName('SU_REFERENCIA').AsString := QCabeceraSU_REFERENCIA.AsString;
          ParamByName('ID_E').AsInteger := QCabeceraID_E.AsInteger;
          Open;
          Documentos := FieldByName('DOCUMENTO').AsString;
        finally
          Free;
        end;

        if (Documentos > '') then
          ShowMessage(format('Hay otro/s documento/s con la misma referencia para este proveedor.'#13#10 + '%s',
            [Documentos]));
      end;
    end;

    DMMain.ValidaFecha(Entorno.Empresa, Entorno.Ejercicio, QCabeceraFECHA_CON.AsDateTime);

    if (ComprobarFechaContabilizacion) then
    begin
      with DameQueryRO(nil, DMMain.DB) do
      begin
        try
          SQL.Add(' SELECT FIRST 1 ID_E FROM GES_CABECERAS_E_FCR ');
          SQL.Add(' WHERE ');
          SQL.Add(' EMPRESA = :EMPRESA AND ');
          SQL.Add(' EJERCICIO = :EJERCICIO AND ');
          SQL.Add(' CANAL = :CANAL AND ');
          SQL.Add(' SERIE = :SERIE AND ');
          SQL.Add(' TIPO = :TIPO AND ');
          SQL.Add(' RIG < :RIG AND ');
          SQL.Add(' FECHA_CON > :FECHA_CON ');
          ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
          ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
          ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
          ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
          ParamByName('TIPO').AsString := 'FCR';
          ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
          ParamByName('FECHA_CON').AsDateTime := Trunc(QCabeceraFECHA_CON.AsDateTime) + 1;
          Open;
          if (FieldByName('ID_E').AsInteger > 0) then
            ShowMessage(_('CUIDADO. La fecha de la factura es incorrecta'));
        finally
          Free;
        end;
      end;
    end;

    if (HourIntoDate(QCabeceraFECHA_CON.AsDateTime, '00:00:00') < HourIntoDate(QCabeceraFECHA.AsDateTime, '00:00:00'))
    then
      ShowMessage(_('CUIDADO. La fecha de contabilizacion a la fecha de la factura'));

    // Tipos de NCF que debemos calcular nosotros
    if ((QCabeceraZ_TIPO_NCF.AsInteger >= 11) and (QCabeceraZ_TIPO_NCF.AsInteger <= 13)) then
    begin
      QCabeceraZ_PREFIJO_NCF.AsString := '00000000000';
      QCabeceraZ_CONTADOR_NCF.AsString := '00000000';
    end;

    QCabeceraNUM_FACTURA.AsString := Trim(QCabeceraNUM_FACTURA.AsString);

    if (DataSet.State = dsInsert) then
      DMMain.Contador_Gen(DataSet, 'ID_GES_CABECERAS_E', 'ID_E');

end;

procedure TDMFacturasAAcreedor.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTITULO_ESTADO.AsString := DMMain.DameTituloEstado(QCabeceraESTADO.AsInteger);

  if (QCabecera.FieldByName('RECT').AsInteger = 1) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT EMPRESA, EJERCICIO, CANAL, SERIE, TIPO, RIG FROM GES_CABECERAS_E WHERE ID_E = :ID_RECT';
        ParamByName('ID_RECT').AsInteger := QCabecera.FieldByName('ID_RECT').AsInteger;
        Open;
        QCabeceraDESC_RECTIFICACION.AsString := format(_('Rectificación de la Factura: %s-%s/%s'),
          [IntToStr(FieldByName('EJERCICIO').AsInteger), IntToStr(FieldByName('RIG').AsInteger),
          FieldByName('SERIE').AsString]);
      finally
        Free;
      end;
    end;
  end
  else if (QCabecera.FieldByName('ID_RECT').AsInteger <> 0) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT EMPRESA, EJERCICIO, CANAL, SERIE, TIPO, RIG FROM GES_CABECERAS_E WHERE ID_E = :ID_RECT';
        ParamByName('ID_RECT').AsInteger := QCabecera.FieldByName('ID_RECT').AsInteger;
        Open;
        QCabeceraDESC_RECTIFICACION.AsString := format(_('Rectificada en la Factura: %s-%s/%s'),
          [IntToStr(FieldByName('EJERCICIO').AsInteger), IntToStr(FieldByName('RIG').AsInteger),
          FieldByName('SERIE').AsString]);
      finally
        Free;
      end;
    end;
  end
  else
    QCabeceraDESC_RECTIFICACION.AsString := '';
  QCabeceraTituloMoneda.AsString := DMMain.DameTitulo('SYS_MONEDAS', 'TITULO', 'MONEDA', '', '', QCabeceraMONEDA.AsString);

end;

procedure TDMFacturasAAcreedor.QCabeceraCAMBIO_FIJOChange(Sender: TField);
begin
  QCabeceraVALOR_CAMB_FIJO.AsFloat := 0;
end;

procedure TDMFacturasAAcreedor.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraSERIE.AsString := Serie;
  QCabeceraTIPO.AsString := 'FCR';
  QCabeceraFECHA.AsDateTime := Entorno.FechaTrab;
  QCabeceraFECHA_CON.AsDateTime := Entorno.FechaTrab;
  QCabeceraFECHA_SII.AsDateTime := Now;
  QCabeceraENTRADA.AsInteger := Entorno.Entrada;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  // QCabeceraACREEDOR.AsInteger := 1;
  QCabeceraALMACEN.AsString := Entorno.AlmacenDefecto;
  QCabeceraDEVOLUCION.AsInteger := 0;
  QCabeceraDTO_CIAL.AsFloat := 0;
  QCabeceraPOR_FINANCIACION.AsFloat := 0;
  QCabeceraSIN_RECIBOS.AsInteger := 0;
  QCabeceraARRENDAMIENTO.AsInteger := 0;
  QCabeceraFUERZA_VENCIMIENTOS.AsInteger := 0;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  QCabeceraTIPO_IRPF.AsInteger := 0;
  QCabeceraP_IRPF.AsFloat := 0;
  QCabeceraGASTOS_LEASING.AsFloat := 0;
  QCabeceraLEASING.AsInteger := 0;
  // QCabeceraTIPO_ASIENTO_KRI.AsString := Entorno.Asiento_FCR;
  QCabeceraFECHA_ENTREGA.AsDateTime := Entorno.FechaTrab;
  QCabeceraCAMBIO_FIJO.AsInteger := 0;
  QCabeceraOBLIGA_AUTOFACTURA.AsInteger := 0;
  QCabeceraFUERZA_MODO_IVA.AsInteger := 0;
  QCabeceraRECC.AsInteger := 0;
  QCabeceraPROYECTO.AsInteger := StrToIntDef(LeeParametro('DOCCPRY001', Serie), 0);
  QCabeceraESTADO.AsInteger := 0;
end;

procedure TDMFacturasAAcreedor.QCabeceraVALOR_CAMB_FIJOChange(Sender: TField);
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

procedure TDMFacturasAAcreedor.QDetalleAfterOpen(DataSet: TDataSet);
begin
  xCuentaArticulo.Close;
  xCuentaArticulo.ParamByName('PGC').AsInteger := Entorno.PGC;
  xCuentaArticulo.Open;
  QDetallesCostes.Open;
  RellenaDatosLinea(OldLinea);
end;

procedure TDMFacturasAAcreedor.QDetalleAfterPost(DataSet: TDataSet);
begin
  Graba(DataSet);
  // Acá tengo que ver si la cuenta tiene Centro de Costos.
  if (QDetalleCENTRO_COSTE.AsInteger = 0) then
    PedirCentroCoste;

  QDetallesCostes.Close;
  QDetallesCostes.Open;

  RellenaDatosLinea(OldLinea);
end;

procedure TDMFacturasAAcreedor.QDetalleAfterScroll(DataSet: TDataSet);
begin
  RellenaDatosLinea(OldLinea);
end;

procedure TDMFacturasAAcreedor.QDetalleBeforeDelete(DataSet: TDataSet);
begin
  // DMMain.RestingeEdicion(DataSet, QCabeceraESTADO.AsInteger);

  if ((QCabecera.State = dsInsert) or (QCabecera.State = dsEdit)) then
  begin
    QCabecera.Post;
    QCabecera.Refresh;
  end;
end;

procedure TDMFacturasAAcreedor.QDetalleBeforeEdit(DataSet: TDataSet);
begin
  if ((QCabecera.State = dsInsert) or (QCabecera.State = dsEdit)) then
  begin
    QDetalle.Cancel;
    QCabecera.Post;
    QCabecera.Refresh;
    QDetalle.Edit;
  end;

  // EntornoDoc.Almacen := QCabeceraALMACEN.AsString;

  monedaold := QCabeceraMONEDA.AsString;
  fecha_old := QCabeceraFECHA.AsDateTime;
  Editando := True;
end;

procedure TDMFacturasAAcreedor.QDetalleBeforePost(DataSet: TDataSet);
begin
  if ((QDetalleSUPLIDO.AsInteger = 1) and (QDetalleP_IVA.AsFloat <> 0)) then
  begin
    ShowMessage(_('Los importes suplidos no pueden llevar IVA'));
    Abort;
  end;

  if (DataSet.State = dsInsert) then
    DMMain.Contador_Gen(DataSet, 'ID_GES_DETALLES_E', 'ID_DETALLES_E');

  QDetalleENTRADA.AsInteger := Entorno.Entrada;

  { Calculo el CRC de las notas para poder agrupar }
  QDetalleCRC_NOTAS.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS));
  QDetalleCRC_NOTAS2.AsString := CalcCRC32Str(FMMain.DameTexto(QDetalleNOTAS2));
end;

procedure TDMFacturasAAcreedor.QDetalleNewRecord(DataSet: TDataSet);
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
  QDetalleENTRADA.AsInteger := Entorno.Entrada;
  QDetalleSUPLIDO.AsInteger := 0;
  { dji lrk kri - Para Fercam, que no rellene por defecto la cuenta de gastos }
  if (DMMain.EstadoKri(135) = 1) then
    QDetalleCUENTA_GASTOS.AsString := ''
  else
    QDetalleCUENTA_GASTOS.AsString := xAcreedor.FieldByName('CUENTA_GASTOS').AsString;
  QDetalleCENTRO_COSTE.AsInteger := 0;
  QDetalleID_E.AsInteger := QCabeceraID_E.AsInteger;
  QDetallePROYECTO.AsInteger := QCabeceraPROYECTO.AsInteger;
  QDetalleINVERSION_SUJETO_PASIVO.AsInteger := QCabeceraINVERSION_SUJETO_PASIVO.AsInteger;

  // Obtenemos el numero de linea más alto en la Factura a acreedor actual
  QDetalleLINEA.AsInteger := DMMain.DameLineaSiguiente(QCabeceraTIPO.AsString, QCabeceraID_E.AsInteger);

  // Relleno los datos con lo que hay en la linea anterior
  { if (KriConf471) then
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

procedure TDMFacturasAAcreedor.PedirCentroCoste;
var
  ID: Integer;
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
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text :=
          'SELECT ID FROM TMP_TRASPASA_CENTRO_COSTE (:EMPRESA, :EJERCICIO, :CANAL, :SERIE, :TIPO, :RIG, :LINEA, :MODO, :ID_TMP)';
        ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
        ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
        ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
        ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
        ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
        ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
        ParamByName('LINEA').AsInteger := QDetalleLINEA.AsInteger;
        ParamByName('MODO').AsInteger := 0;
        ParamByName('ID_TMP').AsInteger := 0;
        Open;
        ID := FieldByName('ID').AsInteger;
      finally
        Free;
      end;
    end;

    // TFMDigitosCoste.Create(Self).Muestra(id, QDetalleCUENTA_GASTOS.AsString);

    // Paso los centros de coste desde la tabla temporal
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text :=
          'SELECT ID FROM TMP_TRASPASA_CENTRO_COSTE (:EMPRESA, :EJERCICIO, :CANAL, :SERIE, :TIPO, :RIG, :LINEA, :MODO, :ID_TMP)';
        ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
        ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
        ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
        ParamByName('SERIE').AsString := QCabeceraSERIE.AsString;
        ParamByName('TIPO').AsString := QCabeceraTIPO.AsString;
        ParamByName('RIG').AsInteger := QCabeceraRIG.AsInteger;
        ParamByName('LINEA').AsInteger := QDetalleLINEA.AsInteger;
        ParamByName('MODO').AsInteger := 1;
        ParamByName('ID_TMP').AsInteger := ID;
        Open;
      finally
        Free;
      end;
    end;
  end;
end;

procedure TDMFacturasAAcreedor.Graba(DataSet: TDataSet);
begin
  DataSet.Refresh;
  InfoActualiza;
end;

procedure TDMFacturasAAcreedor.InfoActualiza;
begin
  with xInfoActualizada do
  begin
    Close;
    if (QCabeceraID_E.AsInteger > 0) then
      Open;
  end;
end;

procedure TDMFacturasAAcreedor.RellenaDatosLinea(Linea: TStrings);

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
    AddField(Linea, 'TIPO_IVA');
    AddField(Linea, 'NOTAS');
  end;
end;

end.
