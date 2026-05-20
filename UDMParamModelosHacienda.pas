unit UDMParamModelosHacienda;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMParamModelosHacienda = class(TDataModule)
    QModelos: TFDQuery;
    TUpdate: TFDTransaction;
    TLocal: TFDTransaction;
    QModelosEMPRESA: TSmallintField;
    QModelosEJERCICIO: TSmallintField;
    QModelosCANAL: TSmallintField;
    QModelosDELEGACION: TStringField;
    QModelosADMINISTRACION: TStringField;
    QModelosCOD_ADMINISTRACION: TIntegerField;
    QModelosDECLARANTE_NIF: TStringField;
    QModelosDECLARANTE_NOMBRE: TStringField;
    QModelosDECLARANTE_TIPO_CALLE: TStringField;
    QModelosDECLARANTE_CALLE: TStringField;
    QModelosDECLARANTE_NUMERO: TStringField;
    QModelosDECLARANTE_ESCALERA: TStringField;
    QModelosDECLARANTE_PISO: TStringField;
    QModelosDECLARANTE_PUERTA: TStringField;
    QModelosDECLARANTE_CODIGO_POSTAL: TStringField;
    QModelosDECLARANTE_MUNICIPIO: TStringField;
    QModelosDECLARANTE_PROVINCIA: TStringField;
    QModelosDECLARANTE_TELEFONO: TStringField;
    QModelosDECLARANTE_ENTIDAD: TStringField;
    QModelosDECLARANTE_SUCURSAL: TStringField;
    QModelosDECLARANTE_DC: TStringField;
    QModelosDECLARANTE_CUENTA: TStringField;
    QModelosM_110_EFECTIVO: TSmallintField;
    QModelosM_115_EFECTIVO: TSmallintField;
    QModelosM_300_EFECTIVO: TSmallintField;
    QModelosPRESENTADOR_NIF: TStringField;
    QModelosPRESENTADOR_NOMBRE: TStringField;
    QModelosPRESENTADOR_TIPO_CALLE: TStringField;
    QModelosPRESENTADOR_CALLE: TStringField;
    QModelosPRESENTADOR_NUMERO: TStringField;
    QModelosPRESENTADOR_ESCALERA: TStringField;
    QModelosPRESENTADOR_PISO: TStringField;
    QModelosPRESENTADOR_PUERTA: TStringField;
    QModelosPRESENTADOR_CODIGO_POSTAL: TStringField;
    QModelosPRESENTADOR_MUNICIPIO: TStringField;
    QModelosPRESENTADOR_PROVINCIA: TStringField;
    QModelosPRESENTADOR_TELEFONO: TStringField;
    QModelosDECLARANTE_IBAN: TStringField;
    QModelosDECLARANTE_BIC: TStringField;
    QModelosM_303_EFECTIVO: TSmallintField;
    QModelosDEVOLUCION_MENSUAL_M303: TSmallintField;
    QModelosDEVOLUCION_MENSUAL_M349: TSmallintField;
    QModelosCERTIFICADO: TStringField;
    QModelosCERTIFICADO_LROE_FICHERO: TStringField;
    QModelosCERTIFICADO_LROE_CLAVE: TStringField;
    QModelosDEVOLUCION_MENSUAL_M592: TSmallintField;
    QModelosUTILIZA_SII: TSmallintField;
    QModelosUTILIZA_TICKETBAI: TSmallintField;
    QModelosUTILIZA_VERIFACTU: TSmallintField;
    QModelosVERIFACTU_MODO_PRUEBAS: TSmallintField;
    FDUModelos: TFDUpdateSQL;
    procedure DataModuleCreate(Sender: TObject);
    procedure QModelosNewRecord(DataSet: TDataSet);
    procedure QModelosAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure SIIPruebas(ModoPruebas: boolean);
    procedure TBAIPruebas(ModoPruebas: boolean);
  end;

var
  DMParamModelosHacienda: TDMParamModelosHacienda;

implementation

uses UDMMain, UUtiles,UEntorno;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMParamModelosHacienda.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  DMMain.FiltraTabla(QModelos, '11100', True);

  // Si no hay registros trato de copiar el del ejercicio anterior
  if (QModelos.RecordCount = 0) then
  begin
    with DameQueryRW(Self, DMMain.DB) do
    begin
      try
        SQL.Add(' INSERT INTO EMP_MODELOS_HACIENDA ');
        SQL.Add(' (EMPRESA,EJERCICIO,CANAL,DELEGACION,ADMINISTRACION,COD_ADMINISTRACION ');
        SQL.Add(' ,DECLARANTE_NIF,DECLARANTE_NOMBRE,DECLARANTE_TIPO_CALLE,DECLARANTE_CALLE ');
        SQL.Add(' ,DECLARANTE_NUMERO,DECLARANTE_ESCALERA,DECLARANTE_PISO,DECLARANTE_PUERTA ');
        SQL.Add(' ,DECLARANTE_CODIGO_POSTAL,DECLARANTE_MUNICIPIO,DECLARANTE_PROVINCIA ');
        SQL.Add(' ,DECLARANTE_TELEFONO,DECLARANTE_ENTIDAD,DECLARANTE_SUCURSAL,DECLARANTE_DC ');
        SQL.Add(' ,DECLARANTE_CUENTA,M_110_EFECTIVO,M_115_EFECTIVO,M_300_EFECTIVO ');
        SQL.Add(' ,PRESENTADOR_NIF,PRESENTADOR_NOMBRE,PRESENTADOR_TIPO_CALLE,PRESENTADOR_CALLE ');
        SQL.Add(' ,PRESENTADOR_NUMERO,PRESENTADOR_ESCALERA,PRESENTADOR_PISO,PRESENTADOR_PUERTA ');
        SQL.Add(' ,PRESENTADOR_CODIGO_POSTAL,PRESENTADOR_MUNICIPIO,PRESENTADOR_PROVINCIA ');
        SQL.Add(' ,PRESENTADOR_TELEFONO,DECLARANTE_IBAN,DECLARANTE_BIC,M_303_EFECTIVO ');
        SQL.Add(' ,DEVOLUCION_MENSUAL_M303, DEVOLUCION_MENSUAL_M349) ');
        SQL.Add(' SELECT ');
        SQL.Add(' EMPRESA,:EJERCICIO,CANAL,DELEGACION,ADMINISTRACION,COD_ADMINISTRACION ');
        SQL.Add(' ,DECLARANTE_NIF,DECLARANTE_NOMBRE,DECLARANTE_TIPO_CALLE,DECLARANTE_CALLE ');
        SQL.Add(' ,DECLARANTE_NUMERO,DECLARANTE_ESCALERA,DECLARANTE_PISO,DECLARANTE_PUERTA ');
        SQL.Add(' ,DECLARANTE_CODIGO_POSTAL,DECLARANTE_MUNICIPIO,DECLARANTE_PROVINCIA ');
        SQL.Add(' ,DECLARANTE_TELEFONO,DECLARANTE_ENTIDAD,DECLARANTE_SUCURSAL,DECLARANTE_DC ');
        SQL.Add(' ,DECLARANTE_CUENTA,M_110_EFECTIVO,M_115_EFECTIVO,M_300_EFECTIVO ');
        SQL.Add(' ,PRESENTADOR_NIF,PRESENTADOR_NOMBRE,PRESENTADOR_TIPO_CALLE,PRESENTADOR_CALLE ');
        SQL.Add(' ,PRESENTADOR_NUMERO,PRESENTADOR_ESCALERA,PRESENTADOR_PISO,PRESENTADOR_PUERTA ');
        SQL.Add(' ,PRESENTADOR_CODIGO_POSTAL,PRESENTADOR_MUNICIPIO,PRESENTADOR_PROVINCIA ');
        SQL.Add(' ,PRESENTADOR_TELEFONO,DECLARANTE_IBAN,DECLARANTE_BIC,M_303_EFECTIVO ');
        SQL.Add(' ,DEVOLUCION_MENSUAL_M303, DEVOLUCION_MENSUAL_M349 ');
        SQL.Add(' FROM EMP_MODELOS_HACIENDA ');
        SQL.Add(' WHERE ');
        SQL.Add(' EMPRESA=:EMPRESA AND ');
        SQL.Add(' EJERCICIO=:EJERCICIO - 1 AND');
        SQL.Add(' CANAL=:CANAL ');
        ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
        ParamByName('EJERCICIO').AsInteger := Entorno.Ejercicio;
        ParamByName('CANAL').AsInteger := Entorno.Canal;
        ExecSQL;
        Transaction.CommitRetaining;
        Close;
      finally
        Free;
      end;
    end;

    QModelos.Close;
    DMMain.FiltraTabla(QModelos, '11100', True);
  end;
end;

procedure TDMParamModelosHacienda.QModelosAfterPost(DataSet: TDataSet);
begin
  TFDQuery(DataSet).Transaction.CommitRetaining;
end;

procedure TDMParamModelosHacienda.QModelosNewRecord(DataSet: TDataSet);
begin
  QModelosEMPRESA.AsInteger := Entorno.Empresa;
  QModelosEJERCICIO.AsInteger := Entorno.Ejercicio;
  QModelosCANAL.AsInteger := Entorno.Canal;
  QModelosDEVOLUCION_MENSUAL_M303.AsInteger := 0;
  QModelosDEVOLUCION_MENSUAL_M349.AsInteger := 0;
end;


procedure TDMParamModelosHacienda.SIIPruebas(ModoPruebas: boolean);
begin
  if (ModoPruebas) then
  begin
     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''EMI'', ''https://www7.aeat.es/wlpl/SSII-FACT/ws/fe/SiiFactFEV1SOAP'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
           ExecSQL;
           Transaction.Commit;
           Close;
        finally
           Free;
        end;
     end;

     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''REC'', ''https://www7.aeat.es/wlpl/SSII-FACT/ws/fr/SiiFactFRV1SOAP'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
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
     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''EMI'', ''https://www1.agenciatributaria.gob.es/wlpl/SSII-FACT/ws/fe/SiiFactFEV1SOAP'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
           ExecSQL;
           Transaction.Commit;
           Close;
        finally
           Free;
        end;
     end;

     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''REC'', ''https://www1.agenciatributaria.gob.es/wlpl/SSII-FACT/ws/fr/SiiFactFRV1SOAP'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
           ExecSQL;
           Transaction.Commit;
           Close;
        finally
           Free;
        end;
     end;
  end;
end;

procedure TDMParamModelosHacienda.TBAIPruebas(ModoPruebas: boolean);
begin
  if (ModoPruebas) then
  begin
     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''TBA'', ''https://tbai-prep.egoitza.gipuzkoa.eus/WAS/HACI/HTBRecepcionFacturasWEB/rest/recepcionFacturas/alta'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
           ExecSQL;
           Transaction.Commit;
           Close;
        finally
           Free;
        end;
     end;

     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''TBB'', ''https://tbai-prep.egoitza.gipuzkoa.eus/WAS/HACI/HTBRecepcionFacturasWEB/rest/recepcionFacturas/anulacion'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
           ExecSQL;
           Transaction.Commit;
           Close;
        finally
           Free;
        end;
     end;

     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''LRA'', ''https://pruesarrerak.bizkaia.eus/N3B4000M/aurkezpena'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
           ExecSQL;
           Transaction.Commit;
           Close;
        finally
           Free;
        end;
     end;

     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''LRC'', ''https://pruesarrerak.bizkaia.eus/N3B4001M/kontsulta'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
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
     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''TBA'', ''https://tbai-z.egoitza.gipuzkoa.eus/sarrerak/alta'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
           ExecSQL;
           Transaction.Commit;
           Close;
        finally
           Free;
        end;
     end;

     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''TBB'', ''https://tbai-z.egoitza.gipuzkoa.eus/sarrerak/baja'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
           ExecSQL;
           Transaction.Commit;
           Close;
        finally
           Free;
        end;
     end;

     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''LRA'', ''https://sarrerak.bizkaia.eus/N3B4000M/aurkezpena'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
           ExecSQL;
           Transaction.Commit;
           Close;
        finally
           Free;
        end;
     end;

     with DameQueryRW(Self, DMMain.DB) do
     begin
        try
           SQL.Add(' UPDATE OR INSERT INTO SII_URL_ENDPOINT (TIPO, URL, PAIS) ');
           SQL.Add(' VALUES (''LRC'', ''https://sarrerak.bizkaia.eus/N3B4001M/kontsulta'', ''ESP'') ');
           SQL.Add(' MATCHING (TIPO, PAIS) ');
           ExecSQL;
           Transaction.Commit;
           Close;
        finally
           Free;
        end;
     end;
  end;
end;




end.
