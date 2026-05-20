unit UDMArticulos;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, frxClass, {$IFDEF FASTREPORTDESIGNER}frCoreClasses, {$ENDIF} frxDBSet,
  System.Generics.Collections, Vcl.CheckLst, Vcl.DBGrids, System.StrUtils;

type
  TDMArticulos = class(TDataModule)
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    DSQCabecera: TDataSource;
    SyS_Imagenes: TFDQuery;
    DSSyS_Imagenes: TDataSource;
    QTipoIVA: TFDQuery;
    QTipoIVATIPO: TSmallintField;
    QTipoIVATITULO: TStringField;
    QTipoIVAP_IVA: TCurrencyField;
    QTipoIVAP_RECARGO: TCurrencyField;
    DSQMArticuloTarifas: TDataSource;
    xUnidades: TFDQuery;
    DSxUnidades: TDataSource;
    QMArtStocks: TFDQuery;
    QMArtStocksEMPRESA: TSmallintField;
    QMArtStocksCANAL: TSmallintField;
    QMArtStocksALMACEN: TStringField;
    QMArtStocksTITULO_ALM: TStringField;
    QMArtStocksARTICULO: TStringField;
    QMArtStocksEXISTENCIAS: TFloatField;
    QMArtStocksSTOCK_MINIMO: TFloatField;
    QMArtStocksPEDIDOS_D_CLI: TFloatField;
    QMArtStocksPEDIDOS_A_PRO: TFloatField;
    QMArtStocksTITULO_ART: TStringField;
    QMArtStocksEXISTENCIAS_EXT: TFloatField;
    QMArtStocksENTRADAS: TFloatField;
    QMArtStocksVALOR_ENTRADAS: TFloatField;
    QMArtStocksSALIDAS: TFloatField;
    QMArtStocksVALOR_SALIDAS: TFloatField;
    QMArtStocksVALOR_EXISTENCIAS: TFloatField;
    QMArtStocksP_COSTE: TFloatField;
    QMArtStocksPMP: TFloatField;
    QMArtStocksSTOCK_MAXIMO: TFloatField;
    QMArtStocksPEDIDOS_A_TMP: TFloatField;
    QMArtStocksSTOCK_VIRTUAL: TFloatField;
    QMArtStocksRESERVADAS: TFloatField;
    QMArtStocksDISPONIBLES: TFloatField;
    QMArtStocksEN_PROCESO_PROD: TFloatField;
    QMArtStocksID_A: TIntegerField;
    QMArtStocksEXISTENCIAS_REALES: TFloatField;
    QMArtStocksPREPARADAS: TFloatField;
    QMArtStocksTIPO_U_LOGISTICA: TStringField;
    QMArtStocksUNIDADES_LOGISTICAS: TFloatField;
    QMArtStocksEXISTENCIAS_U_LOGISTICAS: TFloatField;
    QMArtStocksAVISO_STOCK_MINIMO: TSmallintField;
    QMArtStocksALMACEN_DEFECTO: TSmallintField;
    QMArtStocksLANZADAS: TFloatField;
    DSQMArtStocks: TDataSource;
    FDUCabecera: TFDUpdateSQL;
    QMArticuloTarifas: TFDQuery;
    QMArticuloTarifasEMPRESA: TSmallintField;
    QMArticuloTarifasEJERCICIO: TSmallintField;
    QMArticuloTarifasCANAL: TSmallintField;
    QMArticuloTarifasTARIFA: TStringField;
    QMArticuloTarifasARTICULO: TStringField;
    QMArticuloTarifasBARRAS: TStringField;
    QMArticuloTarifasTITULO_ARTICULO: TStringField;
    QMArticuloTarifasFAMILIA: TStringField;
    QMArticuloTarifasSUBFAMILIA: TStringField;
    QMArticuloTarifasLINEA: TIntegerField;
    QMArticuloTarifasCALCULO: TSmallintField;
    QMArticuloTarifasTITULO_CALCULO: TStringField;
    QMArticuloTarifasUNID_MINIMAS: TFloatField;
    QMArticuloTarifasUNID_MAXIMAS: TFloatField;
    QMArticuloTarifasPRECIO_BASE: TFloatField;
    QMArticuloTarifasPRECIO_VENTA: TFloatField;
    QMArticuloTarifasMARGEN_PC: TFloatField;
    QMArticuloTarifasMARGEN_PV: TFloatField;
    QMArticuloTarifasCOMISION: TFloatField;
    QMArticuloTarifasBLOQUEADO: TSmallintField;
    QMArticuloTarifasMONEDA: TStringField;
    QMArticuloTarifasACTIVA: TSmallintField;
    QMArticuloTarifasMARGEN: TCurrencyField;
    QMArticuloTarifasID_A: TIntegerField;
    QMArticuloTarifasFABRICANTE: TIntegerField;
    QMArticuloTarifasDISPONIBILIDAD: TSmallintField;
    QMArticuloTarifasDESCUENTO_COMPRA: TCurrencyField;
    QMArticuloTarifasDESCUENTO_COMPRA_2: TCurrencyField;
    QMArticuloTarifasDESCUENTO_COMPRA_3: TCurrencyField;
    QMArticuloTarifasPRECIO_COMPRA: TFloatField;
    QMArticuloTarifasPRECIO_COSTE: TFloatField;
    QMArticuloTarifasBAJA: TSmallintField;
    QMArticuloTarifasCODIGO_ARTICULO_TARIFA: TStringField;
    QMArticuloTarifasIVA_INCLUIDO: TSmallintField;
    QMArticuloTarifasTIPO_IVA: TSmallintField;
    QMArticuloTarifasP_IVA: TCurrencyField;
    QMArticuloTarifasALFA_1: TStringField;
    QMArticuloTarifasALFA_2: TStringField;
    QMArticuloTarifasALFA_3: TStringField;
    QMArticuloTarifasALFA_4: TStringField;
    QMArticuloTarifasALFA_5: TStringField;
    QMArticuloTarifasALFA_6: TStringField;
    QMArticuloTarifasALFA_7: TStringField;
    QMArticuloTarifasALFA_8: TStringField;
    QMArticuloTarifasBLISTER: TStringField;
    QMArticuloTarifasTITULO_BLISTER: TStringField;
    QMArticuloTarifasP_COSTE_BLISTER: TFloatField;
    QCabecera: TFDQuery;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraARTICULO: TStringField;
    QCabeceraTITULO: TStringField;
    QCabeceraTITULO_LARGO: TStringField;
    QCabeceraID_FAMILIA: TIntegerField;
    QCabeceraFAMILIA: TStringField;
    QCabeceraID_SUBFAMILIA: TIntegerField;
    QCabeceraSUBFAMILIA: TStringField;
    QCabeceraP_COSTE: TFloatField;
    QCabeceraABIERTO: TSmallintField;
    QCabeceraVIRTUAL: TSmallintField;
    QCabeceraCONTROL_STOCK: TSmallintField;
    QCabeceraPAIS: TStringField;
    QCabeceraTIPO_IVA: TSmallintField;
    QCabeceraCTA_COMPRAS: TStringField;
    QCabeceraCTA_VENTAS: TStringField;
    QCabeceraCTA_DEVOLUCION_COMPRAS: TStringField;
    QCabeceraCTA_DEVOLUCION_VENTAS: TStringField;
    QCabeceraCTA_ABONO_COMPRAS: TStringField;
    QCabeceraCTA_ABONO_VENTAS: TStringField;
    QCabeceraENTRADA: TIntegerField;
    QCabeceraUNIDADES: TStringField;
    QCabeceraTITULO_CORTO: TStringField;
    QCabeceraNOTAS: TMemoField;
    QCabeceraDISPONIBILIDAD: TSmallintField;
    QCabeceraACTUALIZA_VENTA: TSmallintField;
    QCabeceraPTO_VERDE: TFloatField;
    QCabeceraCONTROLA_MEDIDAS: TIntegerField;
    QCabeceraSERIALIZADO: TSmallintField;
    QCabeceraGARANTIA: TSmallintField;
    QCabeceraPRODUCCION: TSmallintField;
    QCabeceraDESCUENTO: TCurrencyField;
    QCabeceraDESCUENTO_2: TCurrencyField;
    QCabeceraDESCUENTO_3: TCurrencyField;
    QCabeceraIVA_ESCANDALLO: TSmallintField;
    QCabeceraPVP_POR_UD_SECUNDARIA: TSmallintField;
    QCabeceraALFA_1: TStringField;
    QCabeceraALFA_2: TStringField;
    QCabeceraALFA_3: TStringField;
    QCabeceraALFA_4: TStringField;
    QCabeceraALFA_5: TStringField;
    QCabeceraALFA_6: TStringField;
    QCabeceraALFA_7: TStringField;
    QCabeceraALFA_8: TStringField;
    QCabeceraSERIALIZADO_KRI: TSmallintField;
    QCabeceraLOTES_KRI: TSmallintField;
    QCabeceraLOTES: TSmallintField;
    QCabeceraMULTIPLO_1: TFloatField;
    QCabeceraMULTIPLO_2: TFloatField;
    QCabeceraMULTIPLO_3: TFloatField;
    QCabeceraMULTIPLO_4: TFloatField;
    QCabeceraFACTOR_ESCALA: TFloatField;
    QCabeceraUD_MINIMO_COMPRA: TFloatField;
    QCabeceraUD_MINIMO_VENTA: TFloatField;
    QCabeceraID_A_M_C_T: TIntegerField;
    QCabeceraID_A: TIntegerField;
    QCabeceraID_C_A: TIntegerField;
    QCabeceraIMAGEN: TIntegerField;
    QCabeceraID_GALERIA: TIntegerField;
    QCabeceraCODIGO_INTRA: TStringField;
    QCabeceraPESO: TFloatField;
    QCabeceraUBICABLE: TSmallintField;
    QCabeceraVOLUMEN_UNIT: TFloatField;
    QCabeceraDIAMETRO_UNIT: TFloatField;
    QCabeceraDEFECTO_UD_SECUNDARIA: TFloatField;
    QCabeceraNOTAS_COMPRAS: TMemoField;
    QCabeceraNOTAS_VENTAS: TMemoField;
    QCabeceraNO_CALCULA_STOCKMINMAX: TSmallintField;
    QCabeceraCRC_NOTAS: TStringField;
    QCabeceraCRC_NOTAS_COMPRAS: TStringField;
    QCabeceraCRC_NOTAS_VENTAS: TStringField;
    QCabeceraANTICIPO: TSmallintField;
    QCabeceraANTICIPO_CONTADO: TSmallintField;
    QCabeceraANTICIPO_PREG_DATOS: TSmallintField;
    QCabeceraWEB: TSmallintField;
    QCabeceraFABRICANTE: TIntegerField;
    QCabeceraBAJA: TSmallintField;
    QCabeceraFECHA_BAJA: TSQLTimeStampField;
    QCabeceraMOTIVO_BAJA: TStringField;
    QCabeceraTIPO_CLAVE_ADR: TIntegerField;
    QCabeceraCANTIDAD_LIMITADA: TSmallintField;
    QCabeceraTIPO_ARTICULO_TYC: TStringField;
    QCabeceraZ_MODELO: TStringField;
    QCabeceraZ_LINEA: TFloatField;
    QCabeceraZ_SALIDA: TFloatField;
    QCabeceraZ_ARMAZON: TStringField;
    QCabeceraZ_LONA: TStringField;
    QCabeceraZ_LONA_TIPO: TStringField;
    QCabeceraZ_LONA_FORMA: TStringField;
    QCabeceraZ_LONA_MODELO: TStringField;
    QCabeceraZ_LONA_CONFECCION: TStringField;
    QCabeceraZ_LACADO: TSmallintField;
    QCabeceraZ_TIPO_LACADO: TStringField;
    QCabeceraZ_CORTE: TSmallintField;
    QCabeceraZ_QUITAR_SI_HAY_MOTOR: TSmallintField;
    QCabeceraZ_SUSTITUTO: TStringField;
    QCabeceraZ_KIT_TIPO: TStringField;
    QCabeceraZ_PREPARABLE: TSmallintField;
    QCabeceraZ_MERMA: TCurrencyField;
    QCabeceraZ_FORZAR_LACADO_SN: TSmallintField;
    QCabeceraZ_TIPO_LACADO_FORZADO: TStringField;
    QCabeceraCOMPONENTE_MOTOR: TSmallintField;
    QCabeceraULT_MODIFICACION: TSQLTimeStampField;
    QCabeceraZ_LAM_ANCHO: TFloatField;
    QCabeceraZ_LAM_LARGO: TFloatField;
    QCabeceraZ_LAM_COLOR: TStringField;
    QCabeceraSUBTIPO_ARTICULO_TYC: TStringField;
    QCabeceraEXPORTAR: TSmallintField;
    QCabeceraCOSTE_ADICIONAL: TFloatField;
    QCabeceraZ_QUITAR_SI_ES_MANUAL: TSmallintField;
    QCabeceraID_MARCA: TIntegerField;
    QCabeceraMARCA: TStringField;
    QCabeceraTITULO_MARCA: TStringField;
    QCabeceraPMP: TFloatField;
    QCabeceraPRECIO_MERCADO: TFloatField;
    QCabeceraCOD_COLOR_HILO: TStringField;
    QCabeceraID_A_M: TIntegerField;
    QCabeceraBLOQUEO_COMPRAS: TSmallintField;
    QCabeceraMOTIVO_BLOQUEO_COMPRAS: TStringField;
    QCabeceraBLOQUEO_VENTAS: TSmallintField;
    QCabeceraMOTIVO_BLOQUEO_VENTAS: TStringField;
    QCabeceraADR_PACKAGE: TStringField;
    QCabeceraTIPO_ARTICULO: TStringField;
    QCabeceraTIPO_REGISTRO_FITOSANITARIO: TStringField;
    QCabeceraPREPARABLE: TSmallintField;
    QCabeceraTIPO_IBAE: TSmallintField;
    QCabeceraLITROS_POR_UNIDAD: TFloatField;
    QCabeceraZ_RIBETE_DEFECTO: TStringField;
    QCabeceraZ_LON_COLOR_1: TStringField;
    QCabeceraZ_LON_COLOR_2: TStringField;
    QCabeceraZ_LON_COLOR_3: TStringField;
    QCabeceraFORMULA_DEFECTO: TIntegerField;
    QCabeceraTIPO_IMPUESTO_ADICIONAL: TSmallintField;
    QCabeceraGENERAR_PEDIDO_COMPRA_SIEMPRE: TSmallintField;
    QCabeceraSECCION: TStringField;
    QCabeceraFACTOR_UNIDAD: TFloatField;
    QCabeceraNO_APLICA_DESC_LINEA_CLIENTE: TSmallintField;
    QCabeceraALTO: TFloatField;
    QCabeceraANCHO: TFloatField;
    QCabeceraFONDO: TFloatField;
    QCabeceraFECHA_ALTA: TSQLTimeStampField;
    QCabeceraKG_PLASTICO_VIRGEN: TFloatField;
    QCabeceraIMPORTE_IEPNR: TFloatField;
    QCabeceraECOTASA: TFloatField;
    QCabeceraTASA_DE_DESTRUCCION: TFloatField;
    QCabeceraPASTADAS: TIntegerField;
    QCabeceraPASTADA_CANT_ETIQUETAS: TIntegerField;
    QCabeceraINFLUYE_MARGEN: TSmallintField;
    QCabeceraPARETO: TStringField;
    QCabeceraESTRATEGIA_COMPRA: TIntegerField;
    QCabeceraIEPNR_CLAVE_PRODUCTO: TStringField;
    QCabeceraIEPNR_KILOGRAMOS: TFloatField;
    QCabeceraIEPNR_KILOGRAMOS_NO_RECICLADOS: TFloatField;
    QCabeceraREQUIERE_LOTE_SIMPLE: TSmallintField;
    QCabeceraBLISTER: TStringField;
    QCabeceraPROYECTO: TIntegerField;
    FDUQMArticuloTarifas: TFDUpdateSQL;
    QMArticuloTarifasBloq: TStringField;
    QMArticuloTarifasPRECIO_VENTA_MONEDA: TFloatField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraAfterScroll(DataSet: TDataSet);
    procedure QMArtStocksUpdateRecord(ASender: TDataSet; ARequest: TFDUpdateRequest; var AAction: TFDErrorAction;
      AOptions: TFDUpdateRowOptions);
    procedure QMArticuloTarifasUpdateRecord(ASender: TDataSet; ARequest: TFDUpdateRequest; var AAction: TFDErrorAction;
      AOptions: TFDUpdateRowOptions);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure Graba(DataSet: TDataSet);
    procedure RellenaDatosArticulo(Articulo: TStrings);
    procedure DataModuleDestroy(Sender: TObject);
    procedure QCabeceraFAMILIAChange(Sender: TField);
    procedure QCabeceraTIPO_ARTICULO_TYCChange(Sender: TField);
    procedure Z_RellenaArmazon;
    function DameCadenaInicioArticulo(TipoArticulo: string): string;
    function DameDescripcionTipoArt(Codigo: string): string;
    function DameDescripcionModelo(Codigo: string): string;
    procedure Z_RellenaToldo;
    procedure CargaImagen;
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
    procedure QMArticuloTarifasCalcFields(DataSet: TDataSet);
    procedure PropagaMargen;
    procedure QMArticuloTarifasAfterPost(DataSet: TDataSet);
    procedure QMArticuloTarifasPRECIO_VENTA_MONEDAGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure QMArticuloTarifasPRECIO_VENTA_MONEDASetText(Sender: TField; const Text: string);
    procedure QMArticuloTarifasMARGENChange(Sender: TField);
    procedure RecalcularPrecioVenta;
    procedure QCabeceraPostError(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
    function ValidaArticulo(Articulo: string): Boolean;
  private
    { Private declarations }
    id_a_duplicado, id_c_a_duplicado: integer;
    OldArticulo: TStrings;
  public
    { Public declarations }
    procedure InsertaImagen(nombre: string);
    procedure Filtra(AFiltro: string);
    function DameConsultasReporte: TList<TFDQuery>;

  end;

var
  DMArticulos: TDMArticulos;
  SQLBase: TStrings;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMMain, UEntorno, UUtiles, Dialogs, Vcl.Controls, UMensajesDeError;

{$R *.dfm}

procedure TDMArticulos.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  OldArticulo := TStringList.create;

  SQLBase := TStringList.create;

  with SQLBase do
  begin
    Add(' SELECT * FROM VER_ARTICULOS_CUENTAS ');
    Add(' WHERE ');
    Add(FiltroEntorno('1110'));
  end;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL := SQLBase;
    SQL.Add(' AND FAMILIA <> :FAMILIA ');
    Params.ParamByName('FAMILIA').AsString := 'SYS';
    // FetchOptions.RecsSkip := 0;  // Registros a saltar
    // FetchOptions.RecsMax := 50;
    Open;
  end;

  id_a_duplicado := -1;
  id_c_a_duplicado := -1;

  QMArticuloTarifasPRECIO_VENTA_MONEDA.ReadOnly := False;
end;

procedure TDMArticulos.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QTipoIVA.Open;
  QMArticuloTarifas.Open;
  xUnidades.Open;
  QMArtStocks.Open;
  RellenaDatosArticulo(OldArticulo);
  CargaImagen;
end;

procedure TDMArticulos.CargaImagen;
begin
  with SyS_Imagenes do
  begin
    Close;
    ParamByName('CODIGO').AsInteger := QCabeceraIMAGEN.AsInteger;
    Open;
  end;
end;

procedure TDMArticulos.Graba(DataSet: TDataSet);
var
  existe: Boolean;
  DS: TFDQuery;
begin
  if (id_c_a_duplicado <> -1) then
  begin
    try
      DS := DameQueryRW(nil, DMMain.DB);
      with DS do
      begin
        Close;
        try
          SQL.Add('SELECT EMPRESA,''' + QCabeceraARTICULO.AsString +
            ''' AS ARTICULO, IDIOMA, TITULO, DESCRIPCION_EXTENDIDA, CRC_DESC_EXT FROM ART_ARTICULOS_IDIOMAS WHERE ID_A = '
            + IntToStr(id_a_duplicado));
          Open;

          while not EOF do
          begin
            // Verifico si existe el idioma
            with DameQueryRO(nil, DMMain.DB) do
            begin
              try
                Close;
                SQL.Add('SELECT IDIOMA FROM ART_ARTICULOS_IDIOMAS ');
                SQL.Add('WHERE EMPRESA = ' + DS.FieldByName('EMPRESA').AsString + ' and ARTICULO = ''' +
                  DS.FieldByName('ARTICULO').AsString + ''' and IDIOMA = ''' + DS.FieldByName('IDIOMA')
                  .AsString + '''');
                Open;
                existe := (FieldByName('IDIOMA').AsString > '   ');
              finally
                Free;
              end;
            end;

            with DameQueryRW(nil, DMMain.DB) do
            begin
              try
                Close;
                if (existe) then
                begin
                  SQL.Add('UPDATE ART_ARTICULOS_IDIOMAS a ');
                  SQL.Add('SET ');
                  SQL.Add('A.TITULO = (SELECT TITULO FROM ART_ARTICULOS_IDIOMAS WHERE ID_A=' + IntToStr(id_a_duplicado)
                    + ' AND IDIOMA=A.IDIOMA), ');
                  SQL.Add('A.DESCRIPCION_EXTENDIDA = (SELECT DESCRIPCION_EXTENDIDA from ART_ARTICULOS_IDIOMAS WHERE ID_A='
                    + IntToStr(id_a_duplicado) + ' AND IDIOMA=A.IDIOMA), ');
                  SQL.Add('A.CRC_DESC_EXT = (SELECT CRC_DESC_EXT FROM ART_ARTICULOS_IDIOMAS WHERE ID_A=' +
                    IntToStr(id_a_duplicado) + ' AND IDIOMA=A.IDIOMA) ');
                  SQL.Add('WHERE ');
                  SQL.Add('A.EMPRESA=' + QCabeceraEMPRESA.AsString + ' AND ');
                  SQL.Add('A.ARTICULO=''' + QCabeceraARTICULO.AsString + ''' AND ');
                  SQL.Add('A.IDIOMA=''' + DS.FieldByName('IDIOMA').AsString + '''');
                end
                else
                begin
                  SQL.Add('INSERT INTO ART_ARTICULOS_IDIOMAS (EMPRESA, ARTICULO, IDIOMA, TITULO, DESCRIPCION_EXTENDIDA, CRC_DESC_EXT) ');
                  SQL.Add('SELECT EMPRESA, ''' + QCabeceraARTICULO.AsString +
                    ''', IDIOMA, TITULO, DESCRIPCION_EXTENDIDA, CRC_DESC_EXT FROM ART_ARTICULOS_IDIOMAS ');
                  SQL.Add('WHERE ');
                  SQL.Add('ID_A=' + IntToStr(id_a_duplicado) + ' AND ');
                  SQL.Add('IDIOMA=''' + DS.FieldByName('IDIOMA').AsString + '''');
                end;
                ExecSQL;
                Transaction.Commit;
                Close;
              finally
                Free;
              end;
            end;

            Next;
          end;

          Close;
          Transaction.Commit;
        finally
          Transaction.Free;
          Transaction := nil;
        end;
      end;

      id_a_duplicado := -1;
      id_c_a_duplicado := -1;
    except
      on E: Exception do
        MessageDlg(_('No se pudieron duplicar los idiomas.') + #13#10 + #13#10 + E.Message, mtError, [mbOK], 0);
    end;

  end;
end;

procedure TDMArticulos.RellenaDatosArticulo(Articulo: TStrings);

  procedure AddField(Articulo: TStrings; Campo: string);
  begin
    if (QCabecera.FieldByName(Campo) is TDateTimeField) then
      Articulo.Add(Campo + '=' + DateTimeToStr(QCabecera.FieldByName(Campo).AsDateTime))
    else
      Articulo.Add(Campo + '=' + QCabecera.FieldByName(Campo).AsString);
  end;

begin
  Articulo.Clear;
  AddField(Articulo, 'FAMILIA');
  AddField(Articulo, 'SUBFAMILIA');
  AddField(Articulo, 'CTA_COMPRAS');
  AddField(Articulo, 'CTA_VENTAS');
  AddField(Articulo, 'UNIDADES');
  AddField(Articulo, 'TITULO_CORTO');
  AddField(Articulo, 'DESCUENTO');
  AddField(Articulo, 'DESCUENTO_2');
  AddField(Articulo, 'DESCUENTO_3');
  AddField(Articulo, 'ALFA_1');
  AddField(Articulo, 'ALFA_2');
  AddField(Articulo, 'ALFA_3');
  AddField(Articulo, 'ALFA_4');
  AddField(Articulo, 'ALFA_5');
  AddField(Articulo, 'ALFA_6');
  AddField(Articulo, 'ALFA_7');
  AddField(Articulo, 'ALFA_8');
  AddField(Articulo, 'IMAGEN');
  AddField(Articulo, 'CODIGO_INTRA');
  AddField(Articulo, 'PESO');
  AddField(Articulo, 'CTA_DEVOLUCION_COMPRAS');
  AddField(Articulo, 'CTA_DEVOLUCION_VENTAS');
  AddField(Articulo, 'CTA_ABONO_COMPRAS');
  AddField(Articulo, 'CTA_ABONO_VENTAS');
  AddField(Articulo, 'VOLUMEN_UNIT');
  AddField(Articulo, 'DIAMETRO_UNIT');
  AddField(Articulo, 'ALTO');
  AddField(Articulo, 'ANCHO');
  AddField(Articulo, 'FONDO');
  AddField(Articulo, 'WEB');
  AddField(Articulo, 'BAJA');
  AddField(Articulo, 'FECHA_BAJA');
  AddField(Articulo, 'MOTIVO_BAJA');
  AddField(Articulo, 'COSTE_ADICIONAL');
end;

procedure TDMArticulos.QCabeceraAfterPost(DataSet: TDataSet);
var
  Articulo: TStrings;
  i: integer;
  Linea, Campo, Valor, Conjuncion: string;
begin
  Graba(DataSet);
  // Si pertenece a un modelo de Talas y Colores,
  // pregunto si desea modificar los datos del resto de articulos del modelo
  if (QCabeceraID_A_M_C_T.AsInteger > 0) then
  begin
    Articulo := TStringList.create;
    try
      RellenaDatosArticulo(Articulo);
      if (Articulo.Text <> OldArticulo.Text) then
      begin
        if MuestraMensaje('Confirmar', _('El articulo ha cambiado. ¿Desea modificar los articulos del mismo modelo?') +
          sLineBreak, 'NO', 'SI', 0) = 1 then
        begin
          // Aqui debemos modificar los datos de los artículos que pertenecen al mismo modelo/color
          with DameQueryRW(nil, DMMain.DB) do
          begin
            try
              Close;
              SQL.Add(' UPDATE VER_ARTICULOS_CUENTAS ');
              SQL.Add(' SET ');
              // Rellenos los valores de los campos que participan en el update
              Conjuncion := '';
              for i := 0 to Articulo.Count - 1 do
              begin
                Linea := Articulo[i];
                Campo := Copy(Linea, 1, Pos('=', Linea) - 1);
                Valor := Copy(Linea, Pos('=', Linea) + 1, Length(Linea));
                if (QCabecera.FieldByName(Campo) is TIntegerField) then
                  SQL.Add(Conjuncion + Campo + ' = ' + Valor);
                if (QCabecera.FieldByName(Campo) is TFloatField) then
                  SQL.Add(Conjuncion + Campo + ' = ' + FloatToStrDec(StrToFloat(Valor), '.'));
                if (QCabecera.FieldByName(Campo) is TStringField) then
                  SQL.Add(Conjuncion + Campo + ' = ''' + Valor + '''');
                if (QCabecera.FieldByName(Campo) is TDateTimeField) then
                  SQL.Add(Conjuncion + Campo + ' = ''' + FormatDateTime('yyyy-mm-dd hh:nn:ss',
                    StrToDateTime(Valor)) + '''');
                // TBlobField no se traspasa
                Conjuncion := ', ';
              end;
              // *************************

              SQL.Add(' WHERE EMPRESA = :EMPRESA AND EJERCICIO = :EJERCICIO AND CANAL = :CANAL AND ARTICULO <> :ARTICULO ');
              SQL.Add(' AND ARTICULO IN ');
              // articulos que perteneces al modelo
              SQL.Add('(SELECT ART.ARTICULO ');
              SQL.Add(' FROM ART_ARTICULOS ART ');
              SQL.Add(' JOIN ART_ARTICULOS_M_C_TALLAS AMCT ');
              SQL.Add(' ON ART.ID_A_M_C_T = AMCT.ID_A_M_C_T ');
              SQL.Add(' JOIN ART_ARTICULOS_MOD_COLOR AMC ');
              SQL.Add(' ON AMCT.ID_A_M_C = AMC.ID_A_M_C ');
              SQL.Add(' WHERE ');
              SQL.Add(' AMC.ID_A_M = ');
              // id_a_m es el modelo del articulo
              SQL.Add(' (SELECT ');
              SQL.Add('  AMC.ID_A_M ');
              SQL.Add('  FROM ART_ARTICULOS ART ');
              SQL.Add('  JOIN ART_ARTICULOS_M_C_TALLAS AMCT ');
              SQL.Add('  ON ART.ID_A_M_C_T = AMCT.ID_A_M_C_T ');
              SQL.Add('  JOIN ART_ARTICULOS_MOD_COLOR AMC ');
              SQL.Add('  ON AMCT.ID_A_M_C = AMC.ID_A_M_C ');
              SQL.Add('  WHERE ART.EMPRESA = :EMPRESA AND ART.ARTICULO = :ARTICULO)) ');
              ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
              ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
              ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
              ParamByName('ARTICULO').AsString := QCabeceraARTICULO.AsString;
              ExecSQL;
              Transaction.Commit;
              Close;
            finally
              Free;
            end;
          end;
        end;
      end;
      RellenaDatosArticulo(OldArticulo);
    finally
      Articulo.Free;
    end;
  end;
end;

procedure TDMArticulos.QCabeceraAfterScroll(DataSet: TDataSet);
begin
  with QMArtStocks do
  begin
    Close;
    Params.ParamByName('EMPRESA').Value := QCabeceraEMPRESA.Value;
    Params.ParamByName('CANAL').Value := QCabeceraCANAL.Value;
    Params.ParamByName('ARTICULO').Value := QCabeceraARTICULO.Value;
    Open();
  end;

  RellenaDatosArticulo(OldArticulo); // Guardo los datos del articulo para compararlo en el Post y ver si ha cambiado
  CargaImagen;
end;

procedure TDMArticulos.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
  if MuestraMensaje('Confirmar', '¿Desea eliminar el artículo ' + QCabeceraARTICULO.AsString + ' ?', 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end;
end;

procedure TDMArticulos.QCabeceraBeforePost(DataSet: TDataSet);
var
  Param_ARTCODI001: string;
  MensajeDeError: TStrings;
  i, id_a: integer;
begin
  if (QCabeceraDISPONIBILIDAD.AsString = '') or (QCabeceraPTO_VERDE.AsString = '') then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        Close;
        SQL.Add(' SELECT VENTA, PTO_VERDE ');
        SQL.Add(' FROM CON_CUENTAS_GES_FAM ');
        SQL.Add(' WHERE ');
        SQL.Add(' EMPRESA = :EMPRESA AND ');
        SQL.Add(' EJERCICIO = :EJERCICIO AND ');
        SQL.Add(' CANAL = :CANAL AND ');
        SQL.Add(' FAMILIA = :FAMILIA ');
        ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
        ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
        ParamByName('CANAL').AsInteger := Entorno.Canal;
        ParamByName('FAMILIA').AsString := QCabeceraFAMILIA.AsString;
        Open;
        if (QCabeceraPTO_VERDE.AsString = '') then
          QCabeceraPTO_VERDE.AsFloat := FieldByName('PTO_VERDE').AsFloat;
      finally
        Free;
      end;
    end;
  end;

  QCabeceraENTRADA.AsInteger := Entorno.Entrada;

  if (DataSet.State = dsInsert) then
  begin
    QCabeceraARTICULO.AsString := Trim(QCabeceraARTICULO.AsString);

    id_a := StrToIntDef(DMMain.DameTitulo('ART_ARTICULOS', 'ID_A', 'ARTICULO', '1000', '',
      QCabeceraARTICULO.AsString), 0);
    if (id_a = 0) then
      DMMain.Contador_Gen(DataSet, 'ID_ARTICULOS', 'ID_A')
    else
      QCabeceraID_A.AsInteger := id_a;

    DMMain.Contador_Gen(DataSet, 'ID_ARTICULOS_CUENTAS', 'ID_C_A');

    // Si codigo de articulo esta vacio lo genero mediante formula.
    // (INDELEC) - Si el articulo es vacio codificamos como FFF-SS-NNN (Familia+Subfamilia+MaxContador)
    Param_ARTCODI001 := LeeParametro('ARTCODI001');
    if ((QCabeceraARTICULO.AsString = '') and (Param_ARTCODI001 <> '')) then
    begin
      QCabeceraARTICULO.AsString := DMMain.DameCodigoArticulo(Param_ARTCODI001, QCabeceraFAMILIA.AsString,
        QCabeceraSUBFAMILIA.AsString);
    end;

    { TODO (sfg_jla): Los campos que no son de si tipo les damos un valor por defecto para que no de error de NULL }
    if (QCabeceraTIPO_ARTICULO_TYC.AsString <> 'A') and (QCabeceraTIPO_ARTICULO_TYC.AsString <> 'T') then
      QCabeceraZ_MODELO.AsString := 'ZZZ';

    if (QCabeceraTIPO_ARTICULO_TYC.AsString <> 'T') then
    begin
      QCabeceraZ_ARMAZON.AsString := 'Z';
      QCabeceraZ_LONA.AsString := 'Z';
    end;

    if (QCabeceraTIPO_ARTICULO_TYC.AsString <> 'L') then
    begin
      QCabeceraZ_LONA_TIPO.AsString := 'Z';
      QCabeceraZ_LONA_FORMA.AsString := 'Z';
    end;

    if (QCabeceraTIPO_ARTICULO_TYC.AsString <> 'C') and (QCabeceraTIPO_ARTICULO_TYC.AsString <> 'K') then
      QCabeceraZ_TIPO_LACADO.AsString := 'ZZ';
  end;

  // Parametros ARTALFA00n se utiliza para verificar que no haya otro articulo con el mismo ALFA_n
  for i := 1 to 8 do
  begin
    if (LeeParametro(Format('ARTALFA00%d', [i])) = 'S') then
    begin
      if (QCabecera.FieldByName(Format('ALFA_%d', [i])).AsString > ' ') then
      begin
        with DameQueryRO(nil, DMMain.DB) do
        begin
          try
            Close;
            SQL.Text := 'SELECT ARTICULO FROM ART_ARTICULOS WHERE EMPRESA = :EMPRESA AND ARTICULO <> :ARTICULO AND ' +
              Format('ALFA_%d', [i]) + ' = :ALFA';
            ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
            ParamByName('ARTICULO').AsString := QCabeceraARTICULO.AsString;
            ParamByName('ALFA').AsString := QCabecera.FieldByName(Format('ALFA_%d', [i])).AsString;
            Open;
            if (FieldByName('ARTICULO').AsString <> '') then
              ShowMessage(Format(_('Ya existe otro articulo con mismo %s (Art. "%s")'),
                [LeeParametro(Format('ARTDESC%3.3d', [i])), FieldByName('RTICULO').AsString]));
          finally
            Free;
          end;
        end;
      end;
    end;
  end;

  if DMMain.EstadoKri(170) = 1 then { dji lrk kri Estanterías Navarrete }
  begin
    MensajeDeError := TStringList.create;
    try
      if (QCabeceraALFA_4.AsString > ' ') then
      begin
        with DameQueryRO(nil, DMMain.DB) do
        begin
          try
            Close;
            SQL.Add(' SELECT ARTICULO, TITULO FROM ART_ARTICULOS ');
            SQL.Add(' WHERE ');
            SQL.Add(' EMPRESA = :EMPRESA AND ');
            SQL.Add(' ARTICULO <> :ARTICULO AND ');
            SQL.Add(' ((ALFA_4 = :ESTANTERIA) OR (ALFA_5 = :ESTANTERIA)) ');
            ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
            ParamByName('ARTICULO').AsString := QCabeceraARTICULO.AsString;
            ParamByName('ESTANTERIA').AsString := QCabeceraALFA_4.AsString;
            Open;
            if (FieldByName('ARTICULO').AsString <> '') then
              MensajeDeError.Add(FieldByName('ARTICULO').AsString + ' ' + FieldByName('TITULO').AsString);
          finally
            Free;
          end;
        end;
      end;

      if (QCabeceraALFA_5.AsString > ' ') then
      begin
        with DameQueryRO(nil, DMMain.DB) do
        begin
          try
            Close;
            SQL.Add(' SELECT ARTICULO, TITULO FROM ART_ARTICULOS ');
            SQL.Add(' WHERE ');
            SQL.Add(' EMPRESA = :EMPRESA AND ');
            SQL.Add(' ARTICULO <> :ARTICULO AND ');
            SQL.Add(' ((ALFA_4 = :ESTANTERIA) OR (ALFA_5 = :ESTANTERIA)) ');
            ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
            ParamByName('ARTICULO').AsString := QCabeceraARTICULO.AsString;
            ParamByName('ESTANTERIA').AsString := QCabeceraALFA_5.AsString;
            Open;
            if (FieldByName('ARTICULO').AsString <> '') then
              MensajeDeError.Add(FieldByName('ARTICULO').AsString + ' ' + FieldByName('TITULO').AsString);
          finally
            Free;
          end;
        end;
      end;

      if MensajeDeError.Count > 0 then
      begin
        MensajeDeError.Insert(0, _('Estanteria ocupada tambien por el/los articulo/s :'));
        MessageDlg(MensajeDeError.Text, mtInformation, [mbOK], 0);
      end;
    finally
      MensajeDeError.Free;
    end;
  end;

  // Calculo el CRC de las notas para poder agrupar
  { QCabeceraCRC_NOTAS.AsString := CalcCRC32Str(QCabeceraNOTAS.AsString);
    QCabeceraCRC_NOTAS_COMPRAS.AsString := CalcCRC32Str(QCabeceraNOTAS_COMPRAS.AsString);
    QCabeceraCRC_NOTAS_VENTAS.AsString := CalcCRC32Str(QCabeceraNOTAS_VENTAS.AsString); }
  if (DMMain.EstadoKri(23) = 1) then
    QCabeceraTITULO.AsString := '';
end;

procedure TDMArticulos.QCabeceraFAMILIAChange(Sender: TField);
begin
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      Close;
      SQL.Add(' SELECT PAIS, TIPO_IVA, CTA_COMPRAS, CTA_VENTAS, CTA_DEVOLUCION_COMPRAS, CTA_DEVOLUCION_VENTAS, CTA_ABONO_COMPRAS, CTA_ABONO_VENTAS ');
      SQL.Add(' FROM CON_CUENTAS_GES_FAM ');
      SQL.Add(' WHERE ');
      SQL.Add(' EMPRESA = :EMPRESA AND ');
      SQL.Add(' EJERCICIO = :EJERCICIO AND ');
      SQL.Add(' CANAL = :CANAL AND ');
      SQL.Add(' FAMILIA = :FAMILIA ');
      ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
      ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
      ParamByName('CANAL').AsInteger := Entorno.Canal;
      ParamByName('FAMILIA').AsString := Sender.AsString;
      Open;
      QCabeceraPAIS.AsString := FieldByName('PAIS').AsString;
      QCabeceraTIPO_IVA.AsInteger := FieldByName('TIPO_IVA').AsInteger;
      QCabeceraCTA_COMPRAS.AsString := FieldByName('CTA_COMPRAS').AsString;
      QCabeceraCTA_VENTAS.AsString := FieldByName('CTA_VENTAS').AsString;
      QCabeceraCTA_DEVOLUCION_COMPRAS.AsString := FieldByName('CTA_DEVOLUCION_COMPRAS').AsString;
      QCabeceraCTA_DEVOLUCION_VENTAS.AsString := FieldByName('CTA_DEVOLUCION_VENTAS').AsString;
      QCabeceraCTA_ABONO_COMPRAS.AsString := FieldByName('CTA_ABONO_COMPRAS').AsString;
      QCabeceraCTA_ABONO_VENTAS.AsString := FieldByName('CTA_ABONO_VENTAS').AsString;
    finally
      Free;
    end;
  end;

  if (QCabecera.State = dsInsert) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        Close;
        SQL.Text :=
          'SELECT TIPO_REGISTRO_FITOSANITARIO, DISPONIBILIDAD, ACTUALIZA_VENTA FROM ART_FAMILIAS WHERE EMPRESA = :EMPRESA AND FAMILIA = :FAMILIA';
        ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
        ParamByName('FAMILIA').AsString := Sender.AsString;
        Open;
        QCabeceraDISPONIBILIDAD.AsInteger := FieldByName('DISPONIBILIDAD').AsInteger;
        QCabeceraTIPO_REGISTRO_FITOSANITARIO.AsString := FieldByName('TIPO_REGISTRO_FITOSANITARIO').AsString;
        QCabeceraACTUALIZA_VENTA.AsInteger := FieldByName('ACTUALIZA_VENTA').AsInteger;
      finally
        Free;
      end;
    end;
  end;
end;

procedure TDMArticulos.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraABIERTO.AsInteger := 0;
  QCabeceraFAMILIA.AsString := Entorno.FamDefecto;
  QCabeceraCONTROL_STOCK.AsInteger := BoolToInt((LeeParametro('ARTCSTO002') <> 'N'));
  QCabeceraUNIDADES.AsString := '-';
  QCabeceraVIRTUAL.AsInteger := 0;
  QCabeceraSERIALIZADO.AsInteger := 0;
  QCabeceraGARANTIA.AsInteger := 0;
  QCabeceraPRODUCCION.AsInteger := 0;
  QCabeceraDESCUENTO.AsFloat := 0;
  QCabeceraDESCUENTO_2.AsFloat := 0;
  QCabeceraDESCUENTO_3.AsFloat := 0;
  QCabeceraIVA_ESCANDALLO.AsInteger := 0;
  QCabeceraPVP_POR_UD_SECUNDARIA.AsInteger := 0;
  QCabeceraSERIALIZADO_KRI.AsInteger := 0;
  QCabeceraLOTES_KRI.AsInteger := 0;
  QCabeceraLOTES.AsInteger := 0;
  QCabeceraMULTIPLO_1.AsFloat := 0;
  QCabeceraMULTIPLO_2.AsFloat := 0;
  QCabeceraMULTIPLO_3.AsFloat := 0;
  QCabeceraMULTIPLO_4.AsFloat := 0;
  QCabeceraFACTOR_ESCALA.AsFloat := 1;
  QCabeceraUD_MINIMO_COMPRA.AsFloat := 0;
  QCabeceraUD_MINIMO_VENTA.AsFloat := 0;
  QCabeceraIMAGEN.AsInteger := 0;
  QCabeceraUBICABLE.AsInteger := 0;
  QCabeceraDEFECTO_UD_SECUNDARIA.AsFloat := 0;
  QCabeceraNO_CALCULA_STOCKMINMAX.AsFloat := 0;
  QCabeceraFABRICANTE.AsInteger := 1;
  QCabeceraWEB.AsInteger := 1;
  QCabeceraEXPORTAR.AsInteger := 0;
  // Anticipos
  QCabeceraANTICIPO.AsInteger := 0;
  QCabeceraANTICIPO_CONTADO.AsInteger := 0;
  QCabeceraANTICIPO_PREG_DATOS.AsInteger := 0;
  // Quimicas
  QCabeceraTIPO_CLAVE_ADR.AsInteger := 0;
  QCabeceraCANTIDAD_LIMITADA.AsInteger := 0;
  // Toldos y Cortinas
  QCabeceraTIPO_ARTICULO_TYC.AsString := 'V';
  QCabeceraID_GALERIA.AsInteger := 0;
  QCabeceraCOSTE_ADICIONAL.AsFloat := 0;
  QCabeceraBAJA.AsInteger := 0;
  QCabeceraCOD_COLOR_HILO.AsString := 'IND';
  QCabeceraTIPO_ARTICULO.AsString := 'NOR';
  QCabeceraPREPARABLE.AsInteger := 0;
  QCabeceraTIPO_IBAE.AsInteger := 0;
  QCabeceraLITROS_POR_UNIDAD.AsFloat := 0;
  QCabeceraZ_RIBETE_DEFECTO.AsString := 'IND';
  QCabeceraID_MARCA.AsInteger := DMMain.DameMarcaPorDefecto;
  QCabeceraFORMULA_DEFECTO.AsInteger := 0;
  QCabeceraTIPO_IMPUESTO_ADICIONAL.AsInteger := 0;
  QCabeceraGENERAR_PEDIDO_COMPRA_SIEMPRE.AsInteger := 0;
  QCabeceraSECCION.AsString := 'DES';
  QCabeceraFACTOR_UNIDAD.AsFloat := 1;
  QCabeceraKG_PLASTICO_VIRGEN.AsFloat := 0;
  QCabeceraIMPORTE_IEPNR.AsFloat := 0;
  QCabeceraTASA_DE_DESTRUCCION.AsFloat := 0;
  QCabeceraECOTASA.AsFloat := 0;
  QCabeceraPASTADAS.AsInteger := 0;
  QCabeceraPASTADA_CANT_ETIQUETAS.AsInteger := 0;
  QCabeceraINFLUYE_MARGEN.AsInteger := 1;
  QCabeceraPARETO.AsString := '';
  QCabeceraESTRATEGIA_COMPRA.AsInteger := 0;

  RellenaNulos(QCabecera, []);
end;

procedure TDMArticulos.QCabeceraPostError(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
var
  ErrorCode: integer;
  ErrorMsg, FriendlyMsg, DetailMsg: string;
  UserCancel: Boolean;
begin
  if not ValidaArticulo(QCabeceraARTICULO.AsString) then
    Abort
  else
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
          MuestraMensaje('Duplicado', 'El artículo ya existe ', '', 'Aceptar', 0);
          if DataSet.State in [dsEdit, dsInsert] then
            DataSet.Cancel;
          Action := daAbort;
        end
    else // otros codigos de error
      begin

      end;
    end;

  end;

end;

function TDMArticulos.ValidaArticulo(Articulo: string): Boolean;
begin
  Result := True;
  Articulo := Trim(Articulo);

  // No puede estar vacío
  if Articulo = '' then
  begin
    ShowMessage('El código no puede estar vacío');
    Result := False;
    Exit;
  end;

  // No puede contener espacios
  if Pos(' ', Articulo) > 0 then
  begin
    ShowMessage('El código no puede contener espacios');
    Result := False;
    Exit;
  end;

  // Máximo 15 caracteres
  if Length(Articulo) > 15 then
  begin
    ShowMessage('El código no puede exceder 15 caracteres');
    Result := False;
    Exit;
  end;

  // Debe tener caracteres alfanuméricos
  if not EsAlfanumerico(Articulo) then
  begin
    ShowMessage('El código solo puede contener letras y números');
    Result := False;
  end;
end;

procedure TDMArticulos.Z_RellenaArmazon;
begin
  QCabeceraARTICULO.AsString := DameCadenaInicioArticulo(QCabeceraTIPO_ARTICULO_TYC.AsString) +
    QCabeceraZ_MODELO.AsString + QCabeceraZ_LINEA.AsString + QCabeceraZ_SALIDA.AsString;

  QCabeceraTITULO.AsString := DameDescripcionTipoArt(QCabeceraTIPO_ARTICULO_TYC.AsString) + ' ' +
    DameDescripcionModelo(QCabeceraZ_MODELO.AsString);
end;

function TDMArticulos.DameDescripcionTipoArt(Codigo: string): string;
begin
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      Close;
      SQL.Text := 'SELECT DESCRIPCION FROM SYS_TIPOS_ARTICULO_TYC WHERE TIPO_ARTICULO_TYC = :TIPO_ARTICULO_TYC';
      ParamByName('TIPO_ARTICULO_TYC').AsString := Codigo;
      Open;
      Result := FieldByName('DESCRIPCION').AsString;
    finally
      Free;
    end;
  end;
end;

function TDMArticulos.DameDescripcionModelo(Codigo: string): string;
begin
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      Close;
      SQL.Text := 'SELECT DESCRIPCION FROM Z_SYS_MODELOS WHERE CODIGO = :CODIGO';
      ParamByName('CODIGO').AsString := Codigo;
      Open;
      Result := FieldByName('DESCRIPCION').AsString;
    finally
      Free;
    end;
  end;
end;

// Devuelve la cadena inicio del campo artículo según el tipo de artículo
function TDMArticulos.DameCadenaInicioArticulo(TipoArticulo: string): string;
begin
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      Close;
      SQL.Text := 'SELECT CADENA_INICIO FROM SYS_TIPOS_ARTICULO_TYC WHERE TIPO_ARTICULO_TYC = :TIPO_ARTICULO_TYC';
      ParamByName('TIPO_ARTICULO_TYC').AsString := TipoArticulo;
      Open;
      Result := FieldByName('CADENA_INICIO').AsString;
    finally
      Free;
    end;
  end;
end;

procedure TDMArticulos.QCabeceraTIPO_ARTICULO_TYCChange(Sender: TField);
begin
  if (QCabecera.State = dsInsert) then
  begin
    if QCabeceraTIPO_ARTICULO_TYC.AsString = 'A' then
      Z_RellenaArmazon
    else if QCabeceraTIPO_ARTICULO_TYC.AsString = 'T' then
      Z_RellenaToldo
    else if QCabeceraTIPO_ARTICULO_TYC.AsString = 'L' then
    begin
      // Z_RellenaLona;
      QCabeceraUNIDADES.AsString := 'M2';
    end
    else if QCabeceraTIPO_ARTICULO_TYC.AsString = 'C' then
    begin
      QCabeceraZ_TIPO_LACADO.AsString := 'BL';
      QCabeceraZ_LACADO.AsInteger := 1;
      QCabeceraZ_CORTE.AsInteger := 0;
    end
    else if QCabeceraTIPO_ARTICULO_TYC.AsString = 'K' then
    begin
      // Z_RellenaKit;
      QCabeceraZ_KIT_TIPO.AsString := 'MO';
      QCabeceraZ_TIPO_LACADO.AsString := 'BL';
    end;
  end;
end;

procedure TDMArticulos.Z_RellenaToldo;
var
  Modelo: string;
  Linea, Salida: integer;
begin
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      Close;
      SQL.Text :=
        'SELECT MODELO, LINEA, SALIDA FROM Z_ART_ARTICULOS_ARMAZON WHERE EMPRESA = :EMPRESA AND ARTICULO = :ARTICULO';
      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('ARTICULO').AsString := QCabeceraZ_ARMAZON.AsString;
      Open;
      Modelo := FieldByName('MODELO').AsString;
      Linea := FieldByName('LINEA').AsInteger;
      Salida := FieldByName('SALIDA').AsInteger;
    finally
      Free;
    end;
  end;

  QCabeceraZ_MODELO.AsString := Modelo;
  QCabeceraARTICULO.AsString := DameCadenaInicioArticulo(QCabeceraTIPO_ARTICULO_TYC.AsString) + Modelo + IntToStr(Linea)
    + IntToStr(Salida);
  QCabeceraTITULO.AsString := 'TOLDO ' + DameDescripcionModelo(QCabeceraZ_MODELO.AsString);
end;

procedure TDMArticulos.QMArticuloTarifasAfterPost(DataSet: TDataSet);
begin
  PropagaMargen;
end;

procedure TDMArticulos.QMArticuloTarifasCalcFields(DataSet: TDataSet);
begin
  if QMArticuloTarifasBLOQUEADO.AsInteger = 0 then
    QMArticuloTarifasBloq.AsString := 'NO'
  else
    QMArticuloTarifasBloq.AsString := 'SI'

    { if DMMain.TarifaEsIvaIncluido(QMArticuloTarifasTARIFA.AsString, Entorno.Empresa) then  //tarifa con precios de IVA ya calculado
      begin
      QMArticuloTarifaPRECIO_CON_IVA.AsFloat := QMArticuloTarifasPRECIO_VENTA.AsFloat;
      QMArticuloTarifasPRECIO_SIN_IVA.AsFloat := QMArticuloTarifasPRECIO_VENTA.AsFloat / (xTipoIvaP_IVA.AsFloat / 100 + 1); //TotalConIva/(%IVA/100+1)
      end
      else //el precio no tiene incluido el IVA
      begin
      QMArticuloTarifasPRECIO_SIN_IVA.AsFloat := QMArticuloTarifasPRECIO_VENTA.AsFloat;
      QMArticuloTarifasPRECIO_CON_IVA.AsFloat := QMArticuloTarifasPRECIO_VENTA.AsFloat + (QMArticuloTarifasPRECIO_VENTA.AsFloat * (xTipoIvaP_IVA.AsFloat / 100)); //PrecioSinIVA+(PrecioSinIVA*(%IVA/100))
      end; }
end;

procedure TDMArticulos.QMArticuloTarifasMARGENChange(Sender: TField);
begin
  RecalcularPrecioVenta;
end;

procedure TDMArticulos.QMArticuloTarifasPRECIO_VENTA_MONEDAGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
var
  auxver, auxcalculo: double;
  auxmoneda: string;
begin
  auxmoneda := QMArticuloTarifasMONEDA.AsString;
  if (auxmoneda <> Entorno.Moneda) then
  begin
    DMMain.Cambios(auxmoneda, auxmoneda, Entorno.FechaTrab, QMArticuloTarifasPRECIO_VENTA.AsFloat, auxver, auxcalculo);
    Text := FormatFloat(DMMain.MascaraMoneda(auxmoneda, 0), auxcalculo);
  end;
  Text := FormatFloat(DMMain.MascaraMoneda(auxmoneda, 0), QMArticuloTarifasPRECIO_VENTA.AsFloat);
end;

procedure TDMArticulos.RecalcularPrecioVenta;
var
  PrecioBase, Margen, PrecioVenta: double;
begin
  if QMArticuloTarifas.State in [dsEdit, dsInsert] then
  begin
    PrecioBase := QMArticuloTarifasPRECIO_BASE.AsFloat;
    Margen := QMArticuloTarifasMARGEN.AsFloat;

    PrecioVenta := PrecioBase * (1 + Margen / 100);

    QMArticuloTarifasPRECIO_VENTA.AsFloat := PrecioVenta;
  end;
end;

procedure TDMArticulos.QMArticuloTarifasPRECIO_VENTA_MONEDASetText(Sender: TField; const Text: string);
var
  ValorIntroducido, PrecioBase: double;
  MonedaTarifa: string;
begin
  if not TryStrToFloat(Text, ValorIntroducido) then
    Exit;

  MonedaTarifa := QMArticuloTarifasMONEDA.AsString;

  if MonedaTarifa <> Entorno.Moneda then
    // Convertimos del moneda de la empresa → moneda de la tarifa
    DMMain.Cambios(Entorno.Moneda, MonedaTarifa, Entorno.FechaTrab, ValorIntroducido, PrecioBase, PrecioBase)
  else
    PrecioBase := ValorIntroducido;

  // Actualizamos el campo real que se guarda en BD
  QMArticuloTarifasPRECIO_VENTA.AsFloat := PrecioBase;

  // Forzamos que se recalcule el margen (si tienes lógica para ello)
  PropagaMargen;
end;

procedure TDMArticulos.PropagaMargen;
begin
  with DameQueryRW(Self, DMMain.DB) do
  begin
    try
      Close;
      SQL.Text := 'EXECUTE PROCEDURE A_ART_ACTUALIZA_MARGEN_PRECIOS(:ID_A)';
      ParamByName('ID_A').AsInteger := QCabeceraID_A.AsInteger;
      ExecSQL;
      Close;
      Transaction.Commit;
    finally
      Free;
    end;
  end;
  QCabecera.Refresh;
end;

procedure TDMArticulos.QMArticuloTarifasUpdateRecord(ASender: TDataSet; ARequest: TFDUpdateRequest;
  var AAction: TFDErrorAction; AOptions: TFDUpdateRowOptions);
begin
  if ARequest = arUpdate then
  begin
    with DameQueryRW(Self, DMMain.DB) do
    begin
      try
        SQL.Add(' UPDATE VER_ART_TARIFAS_PRECIOS SET PRECIO_VENTA=:PRECIO_VENTA,MARGEN_PV=:MARGEN_PV ');
        SQL.Add(' WHERE ');
        SQL.Add(' EMPRESA = :EMPRESA AND EJERCICIO = :EJERCICIO AND CANAL = :CANAL AND');
        SQL.Add(' ARTICULO = :ARTICULO AND TARIFA = :TARIFA AND LINEA = :LINEA ');
        ParamByName('EMPRESA').Value := QMArticuloTarifasEMPRESA.Value;
        ParamByName('EJERCICIO').AsString := QMArticuloTarifasEJERCICIO.AsString;
        ParamByName('CANAL').Value := QMArticuloTarifasCANAL.Value;
        ParamByName('PRECIO_VENTA').Value := QMArticuloTarifasPRECIO_VENTA.Value;
        ParamByName('ARTICULO').AsString := QMArticuloTarifasARTICULO.AsString;
        ParamByName('TARIFA').Value := QMArticuloTarifasTARIFA.Value;
        ParamByName('MARGEN_PV').Value := QMArticuloTarifasMARGEN_PV.Value;
        ExecSQL;
        Close;
        Transaction.Commit;
      finally
        Free;
      end;
    end;
    AAction := eaApplied;
  end;
end;

procedure TDMArticulos.QMArtStocksUpdateRecord(ASender: TDataSet; ARequest: TFDUpdateRequest;
  var AAction: TFDErrorAction; AOptions: TFDUpdateRowOptions);
begin
  if ARequest = arUpdate then
  begin
    with DameQueryRW(Self, DMMain.DB) do
    begin
      try
        SQL.Add('EXECUTE PROCEDURE A_ART_ACTUALIZA_STOCK_MIN_MAX(:EMPRESA,:CANAL,:ALMACEN,:ARTICULO,:STOCK_MINIMO,:STOCK_MAXIMO,:AVISO_STOCK_MINIMO, :ALMACEN_DEFECTO)');
        ParamByName('EMPRESA').AsInteger := QMArtStocksEMPRESA.AsInteger;
        ParamByName('CANAL').AsInteger := QMArtStocksCANAL.AsInteger;
        ParamByName('ALMACEN').AsString := QMArtStocksALMACEN.AsString;
        ParamByName('ARTICULO').AsString := QMArtStocksARTICULO.AsString;
        ParamByName('STOCK_MINIMO').Value := QMArtStocksSTOCK_MINIMO.Value;
        ParamByName('STOCK_MAXIMO').Value := QMArtStocksSTOCK_MAXIMO.Value;
        ParamByName('AVISO_STOCK_MINIMO').AsInteger := QMArtStocksAVISO_STOCK_MINIMO.AsInteger;
        ParamByName('ALMACEN_DEFECTO').Value := QMArtStocksALMACEN_DEFECTO.Value;
        ExecSQL;

        Close;
        Transaction.Commit;
      finally
        Free;
      end;
    end;
    AAction := eaApplied;
  end;
end;

procedure TDMArticulos.InsertaImagen(nombre: string);
var
  q: TFDQuery;
  UltimoCodigo: integer;
begin
  try
    q := TFDQuery.create(nil);
    with q do
    begin
      Connection := DMMain.DB;
      Transaction := TLocal;
      UpdateTransaction := TUpdate;
      Open('select * from sys_imagenes');
      UltimoCodigo := DMMain.ContadorGen('CONTA_IMAGENES');
      Append;
      FieldByName('CODIGO').Value := UltimoCodigo;
      FieldByName('NOMBRE').Value := ExtractFileName(nombre);
      FieldByName('FORMATO').Value := ExtractFileExt(nombre);
      FieldByName('RUTA').Value := ExtractFilePath(nombre);
      FieldByName('ULT_MODIFICACION').AsDateTime := Now;
      FieldByName('SINC_TIPO').Value := '';
      FieldByName('SINC_REFERENCIA').Value := '';
      FieldByName('REPOSITORIO').Value := 1;
      TBlobField(FieldByName('IMAGEN')).LoadFromFile(nombre);
      Post;
      Refresh;
      SyS_Imagenes.Refresh;
      if not(QCabecera.State in [dsEdit]) then
        QCabecera.edit;

      QCabeceraIMAGEN.Value := UltimoCodigo;
    end;
  finally
    q.Free;
  end;
end;

procedure TDMArticulos.DataModuleDestroy(Sender: TObject);
begin
  OldArticulo.Free;
end;

procedure TDMArticulos.Filtra(AFiltro: string);
begin
  if (AFiltro <> '') then
    with QCabecera do
    begin
      begin
        Close;
        SQL.Clear;
        SQL := SQLBase;
        SQL.Add(' AND ' + AFiltro);
        SQL.Add(' ORDER BY ARTICULO ');
        Open;
      end;
    end;
end;

function TDMArticulos.DameConsultasReporte: TList<TFDQuery>;
begin
  Result := TList<TFDQuery>.create;
  Result.Add(QCabecera);
end;

end.
