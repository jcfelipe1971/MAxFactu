unit UDMEmpresas;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMEmpresas = class(TDataModule)
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabecera: TFDQuery;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraTITULO: TStringField;
    QCabeceraTERCERO: TIntegerField;
    QCabeceraFECHA_ALTA: TSQLTimeStampField;
    QCabeceraAPERTURA: TSQLTimeStampField;
    QCabeceraDURACION: TSmallintField;
    QCabeceraMONEDA: TStringField;
    QCabeceraABIERTA: TSmallintField;
    QCabeceraMODO_IVA: TSmallintField;
    QCabeceraIMPRIME_CABECERA: TSmallintField;
    QCabeceraCLIENTE_AUT: TSmallintField;
    QCabeceraPMP_CERO: TSmallintField;
    QCabeceraFECHA_CONTABILIZACION_COMPRAS: TSmallintField;
    QCabeceraCIERRE_CONTABLE: TSmallintField;
    QCabeceraFECHA_VENTAS: TSmallintField;
    QCabeceraLISTAR_PEDIDOS: TSmallintField;
    QCabeceraSERIE_AUTOFAC: TStringField;
    QCabeceraE_IMAGEN: TIntegerField;
    QCabeceraCIERRA_DOC_CERO: TSmallintField;
    QCabeceraREG_MERCANTIL: TMemoField;
    QCabeceraE_MAIL: TStringField;
    QCabeceraSERIALIZADO_AUTO: TSmallintField;
    QCabeceraMOV_STOCK_ANULA_VENTAS: TSmallintField;
    QCabeceraMOV_STOCK_ANULA_COMPRAS: TSmallintField;
    QCabeceraNO_CONTABILIZAR_FECHA_KRI: TSmallintField;
    QCabeceraFECHA_NO_CONTABILIZACION_KRI: TSQLTimeStampField;
    QCabeceraPORTES_VENTAS: TSmallintField;
    QCabeceraPORTES_COMPRAS: TSmallintField;
    QCabeceraSEPARAR_APUNTES_REMESAS: TSmallintField;
    QCabeceraSEPARAR_PEDIDOS_RECEPCION: TSmallintField;
    QCabeceraCONTROL_STOCK_NEG: TSmallintField;
    QCabeceraCONTROL_ASIENTO_NEG: TSmallintField;
    QCabeceraIMPORTE_MAX_PEP: TFloatField;
    QCabeceraIMPORTE_LETRAS: TSmallintField;
    QCabeceraSEPARAR_DTO_CIAL: TSmallintField;
    QCabeceraRECC: TSmallintField;
    QCabeceraINVENTARIO_PERMANENTE: TSmallintField;
    QCabeceraNOTAS_PIE_EMAIL: TMemoField;
    QCabeceraTEXTO_LOPD: TMemoField;
    QCabeceraTEXTO_LOPD_PIE_DOCUMENTO: TMemoField;
    QCabeceraTAMANYO_EMPRESA: TStringField;
    QCabeceraAGENCIA_TRIBUTARIA: TStringField;
    QCabeceraGS1_COMPANY_PREFIX: TStringField;
    QCabeceraTEXTO_EMAIL_DOCUMENTO: TMemoField;
    QCabeceraPROVEEDOR_AUT: TSmallintField;
    QCabeceraACREEDOR_AUT: TSmallintField;
    QCabeceraF_IMAGEN: TIntegerField;
    SyS_Imagenes: TFDQuery;
    QModoIVA: TFDQuery;
    QCabeceraTituloTercero: TStringField;
    QCabeceraTituloModoIVA: TStringField;
    QMonedas: TFDQuery;
    QMonedasMONEDA: TStringField;
    QMonedasTITULO: TStringField;
    QCabeceraTituloMoneda: TStringField;
    QTerceros: TFDQuery;
    QTercerosTERCERO: TIntegerField;
    QTercerosNOMBRE_COMERCIAL: TStringField;
    QTercerosNOMBRE_R_SOCIAL: TStringField;
    QTercerosTIPO_RAZON: TStringField;
    QTercerosNIF: TStringField;
    QTercerosFECHA_ALTA: TSQLTimeStampField;
    QTercerosNOTAS: TMemoField;
    QTercerosTELEFONO01: TStringField;
    QTercerosTELEFONO02: TStringField;
    QTercerosTELEFAX: TStringField;
    QTercerosEMAIL: TStringField;
    QTercerosWEB: TStringField;
    QTercerosCLIENTE_POTENCIAL: TSmallintField;
    QTercerosIMAGEN: TIntegerField;
    QTercerosCODIGO_EDI: TStringField;
    QTercerosREGISTRO_MERCANTIL: TStringField;
    QTercerosCOD_CREDITO_Y_CAUCION: TIntegerField;
    QTercerosULT_MODIFICACION: TSQLTimeStampField;
    QTercerosID_REGISTRO: TIntegerField;
    QTercerosFEC_PROP_CREDITO_Y_CAUCION: TSQLTimeStampField;
    QTercerosFECHA_NACIMIENTO: TSQLTimeStampField;
    QTercerosCARNET_APLICADOR: TStringField;
    QTercerosFECHA_VALIDEZ_CARNET_APLICADOR: TSQLTimeStampField;
    QTercerosPAIS_TERCERO: TStringField;
    QTercerosTIPO_DOC_IDENT: TStringField;
    QTercerosCOMO_NOS_CONOCIERON: TIntegerField;
    SPJustificaDomicilio: TFDQuery;
    SPJustificaDomicilioNUM: TIntegerField;
    SPJustificaDomicilioNOMBRE: TStringField;
    SPJustificaDomicilioDIRECCION: TStringField;
    SPJustificaDomicilioCODPOB: TStringField;
    SPJustificaDomicilioPROVINCIA: TStringField;
    SPJustificaDomicilioCOLONIA: TStringField;
    SPJustificaDomicilioPAIS: TStringField;
    SPJustificaDomicilioDIR_NOMBRE_2: TStringField;
    SPJustificaDomicilioDIR_NOMBRE_3: TStringField;
    SPJustificaDomicilioDIR_TELEFONO01: TStringField;
    SPJustificaDomicilioDIR_TELEFONO02: TStringField;
    SPJustificaDomicilioDIR_TELEFAX: TStringField;
    SPJustificaDomicilioEMAIL: TStringField;
    SPJustificaDomicilioNOTAS: TMemoField;
    SPJustificaDomicilioDIR_DEFECTO: TSmallintField;
    SPJustificaDomicilioDIR_CLASE: TSmallintField;
    SPJustificaDomicilioNIF: TStringField;
    SPJustificaDomicilioHORARIO: TStringField;
    SPJustificaDomicilioMEDIOS: TStringField;
    SPJustificaDomicilioCODIGO_POSTAL: TStringField;
    SPJustificaDomicilioLOCALIDAD: TStringField;
    SPJustificaDomicilioPOBLACION: TStringField;
    SPJustificaDomicilioTITULO_COD_POSTAL: TStringField;
    SPJustificaDomicilioREGION: TStringField;
    SPChangeMoneda: TFDQuery;
    DSQCabecera: TDataSource;
    QSeries: TFDQuery;
    QCabeceraTituloSerie: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    RegistroModificado: boolean;
    MonedaOld: string;
    ChgMoneda: boolean;
  public
    { Public declarations }
  end;

var
  DMEmpresas: TDMEmpresas;

implementation

uses UDMMain, UEntorno, Vcl.Controls, UUtiles;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMEmpresas.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  QCabecera.open;
  MonedaOld := '';
  ChgMoneda := False;
end;

procedure TDMEmpresas.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QModoIVA.open;
  QTerceros.open;
  QMonedas.open;
  SyS_Imagenes.open;
  with QSeries do
   begin
    ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
    ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
    ParamByName('CANAL').AsInteger := Entorno.Canal;
    Open;
   end;

end;

procedure TDMEmpresas.QCabeceraAfterPost(DataSet: TDataSet);
begin
  // ¿Es la empresa abierta la modificada? Entonces se reinicia la aplicación...
  if (QCabeceraEMPRESA.AsInteger = Entorno.Empresa) and RegistroModificado then
  begin
    with SPJustificaDomicilio do
    begin
      Close;
      ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
      open;
      Entorno.Tercero := QCabeceraTERCERO.AsInteger;
      Entorno.NombreEmpresa := QCabeceraTITULO.AsString;
      Entorno.TipoRazon := QTerceros.FieldByName('TIPO_RAZON').AsString;
      Entorno.ImagenEmpresa := QCabeceraE_IMAGEN.AsInteger;
      Entorno.ImagenFondo := QCabeceraF_IMAGEN.AsInteger;
      Entorno.DirEmpresa := FieldByName('DIRECCION').AsString;
      Entorno.PobEmpresa := FieldByName('CODPOB').AsString;
      Entorno.ProvEmpresa := FieldByName('PROVINCIA').AsString;
      Entorno.ColoniaEmpresa := FieldByName('COLONIA').AsString;
      Entorno.NombreEmpCom := QTerceros.FieldByName('NOMBRE_COMERCIAL').AsString;
      Entorno.CifEmpresa := QTerceros.FieldByName('NIF').AsString;
      Entorno.Tel1Empresa := QTerceros.FieldByName('TELEFONO01').AsString;
      Entorno.Tel2Empresa := QTerceros.FieldByName('TELEFONO02').AsString;
      Entorno.FaxEmpresa := QTerceros.FieldByName('TELEFAX').AsString;
      Entorno.EmailEmpresa := QTerceros.FieldByName('EMAIL').AsString;
      Entorno.WebEmpresa := QTerceros.FieldByName('WEB').AsString;
      Entorno.Riesgo := 0;
    end;

    Entorno.Cliente_aut := (QCabeceraCLIENTE_AUT.AsInteger = 1);
    Entorno.Proveedor_aut := (QCabeceraPROVEEDOR_AUT.AsInteger = 1);
    Entorno.Acreedor_aut := (QCabeceraACREEDOR_AUT.AsInteger = 1);
    Entorno.ListaPedCompra := QCabeceraLISTAR_PEDIDOS.AsInteger;
  end;

  if ChgMoneda then
  begin
    ChgMoneda := False;
    with SPChangeMoneda do
    begin
      Close;
      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('ORIGEN').AsString := MonedaOld;
      ParamByName('DESTINO').AsString := QCabeceraMONEDA.AsString;
      ParamByName('FECHA').AsDateTime := Entorno.FechaTrab;
      ParamByName('ENTRADA').AsInteger := Entorno.Entrada;
      ExecSQL;
      if QCabeceraEMPRESA.AsInteger = Entorno.Empresa then
      begin
        Entorno.MonedaEmpresa := QCabeceraMONEDA.AsString;
        DMMain.AjustaMascaraMoneda;
      end;
    end;
  end;
end;

procedure TDMEmpresas.QCabeceraBeforePost(DataSet: TDataSet);
begin
  DMMain.Contador_GEN(QCabecera, 'Conta_empresas', 'Empresa');
  RegistroModificado := QCabecera.Modified;

  if RegistroModificado then
    if MonedaOld <> '' then
      if MonedaOld <> QCabeceraMONEDA.AsString then
      begin
        if MuestraMensaje(_('El cambio de Moneda de la empresa es peligroso y afecta ' +
          'a todas las tarifas y precios de los artículos ...'), 'Esta Seguro ?', 'Cancelar', 'Aceptar', 0) = mrok then
          DataSet.Cancel;

        ChgMoneda := True;
      end;
end;

procedure TDMEmpresas.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloTercero.AsString := DMMain.DameTitulo('SYS_MODO_IVA','TITULO','MODO','', '',QCabeceraMODO_IVA.AsInteger);
  QCabeceraTituloMoneda.AsString := DMMain.DameTitulo('SYS_MONEDAS','TITULO','MONEDA','', '',QCabeceraMONEDA.AsString);
  QCabeceraTituloSerie.AsString := DMMain.DameTitulo('VER_CANALES_SERIES','TITULO','SERIE','1110', '',QCabeceraSERIE_AUTOFAC.AsString);
end;
procedure TDMEmpresas.QCabeceraNewRecord(DataSet: TDataSet);
begin
  RellenaNulos(QCabecera,[]);
  QCabeceraEMPRESA.AsInteger := 0;
  QCabeceraTERCERO.AsInteger := 1;
  QCabeceraDURACION.AsInteger := 1;
  QCabeceraABIERTA.AsInteger := 1;
  QCabeceraAPERTURA.AsDateTime := Entorno.FechaTrabSH;
  QCabeceraFECHA_ALTA.AsDateTime := Entorno.FechaTrabSH;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  QCabeceraMODO_IVA.AsInteger := 1;
  QCabeceraCLIENTE_AUT.AsInteger := 1;
  QCabeceraPROVEEDOR_AUT.AsInteger := 1;
  QCabeceraACREEDOR_AUT.AsInteger := 1;
  QCabeceraPMP_CERO.AsInteger := 0;
  MonedaOld := '';
  QCabeceraFECHA_CONTABILIZACION_COMPRAS.AsInteger := 0;
  QCabeceraCIERRE_CONTABLE.AsInteger := 0;
  QCabeceraFECHA_VENTAS.AsInteger := 0;
  QCabeceraLISTAR_PEDIDOS.AsInteger := 0;
  QCabeceraSERIE_AUTOFAC.AsString := Entorno.Serie;
  QCabeceraE_IMAGEN.AsInteger := 0;
  QCabeceraF_IMAGEN.AsInteger := -2;
  QCabeceraCIERRA_DOC_CERO.AsInteger := 0;
  QCabeceraSEPARAR_PEDIDOS_RECEPCION.AsInteger := 0;
  QCabeceraCONTROL_STOCK_NEG.AsInteger := 1;
  QCabeceraCONTROL_ASIENTO_NEG.AsInteger := 0;
  QCabeceraIMPORTE_MAX_PEP.AsFloat := 0;
  QCabeceraRECC.AsInteger := 0;
  QCabeceraINVENTARIO_PERMANENTE.AsInteger := 0;
  QCabeceraGS1_COMPANY_PREFIX.AsString := '';
  QCabeceraFECHA_NO_CONTABILIZACION_KRI.AsDateTime := Now;

end;

end.
