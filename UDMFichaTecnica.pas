unit UDMFichaTecnica;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMFichaTecnica = class(TDataModule)
    QCabecera: TFDQuery;
    DSCabecera: TDataSource;
    FDUCabecera: TFDUpdateSQL;
    TUpdate: TFDTransaction;
    TLocal: TFDTransaction;
    QMCabReparar: TFDQuery;
    QMarca: TFDQuery;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraID_FICHA_TECNICA: TIntegerField;
    QCabeceraTITULO: TStringField;
    QCabeceraMATRICULA: TStringField;
    QCabeceraCLIENTE: TIntegerField;
    QCabeceraNOMBRE_R_SOCIAL: TStringField;
    QCabeceraID_CLIENTE: TIntegerField;
    QCabeceraMARCA: TStringField;
    QCabeceraTITULO_MARCA: TStringField;
    QCabeceraID_MARCA: TIntegerField;
    QCabeceraMODELO: TStringField;
    QCabeceraBASTIDOR: TStringField;
    QCabeceraMOTOR: TStringField;
    QCabeceraKILOMETRAJE: TIntegerField;
    QCabeceraANYO_FABRICACION: TSmallintField;
    QCabeceraCOLOR: TStringField;
    QCabeceraMEDIDA_NEUMATICO: TStringField;
    QCabeceraID_IMAGEN: TIntegerField;
    QCabeceraID_GALERIA: TIntegerField;
    QCabeceraFECHA_COMPRA: TSQLTimeStampField;
    QCabeceraFECHA_ULTIMA_ITV: TSQLTimeStampField;
    QCabeceraFECHA_PROXIMA_ITV: TSQLTimeStampField;
    QCabeceraRENTING: TStringField;
    QCabeceraNOTAS: TMemoField;
    QMCabRepararIDCABREPARAR: TIntegerField;
    QMCabRepararEMPRESA: TSmallintField;
    QMCabRepararEJERCICIO: TSmallintField;
    QMCabRepararCLIENTE: TIntegerField;
    QMCabRepararTERCERO: TIntegerField;
    QMCabRepararEQUIPO: TStringField;
    QMCabRepararMARCA: TStringField;
    QMCabRepararMODELO: TStringField;
    QMCabRepararNUM_SERIE: TStringField;
    QMCabRepararCONDICION: TStringField;
    QMCabRepararOT: TStringField;
    QMCabRepararTECNICO: TStringField;
    QMCabRepararFECHA_AVISO: TSQLTimeStampField;
    QMCabRepararFECHA_ENTRADA: TSQLTimeStampField;
    QMCabRepararFECHA_SALIDA: TSQLTimeStampField;
    QMCabRepararOBSERVACIONES_CLIENTE: TMemoField;
    QMCabRepararTIPO_ACTUACION: TSmallintField;
    QMCabRepararTRABAJO_REALIZADO: TMemoField;
    QMCabRepararESTADO: TSmallintField;
    QMCabRepararCARGO_COSTE: TSmallintField;
    QMCabRepararID_NUM_SERIE: TIntegerField;
    QMCabRepararTOTAL_COSTE: TFloatField;
    QMCabRepararESTADO_REPAR: TSmallintField;
    QMCabRepararCANAL: TSmallintField;
    QMCabRepararREPARACION: TIntegerField;
    QMCabRepararID_FICHA_TECNICA: TIntegerField;
    QMCabRepararID_S: TIntegerField;
    QMCabRepararSERIE_DOC: TStringField;
    QMCabRepararKILOMETROS: TStringField;
    QMCabRepararSERIE: TStringField;
    QMCabRepararFECHA_PREV_SALIDA: TSQLTimeStampField;
    QMCabRepararCONTACTO_EMAIL: TStringField;
    QMCabRepararCONTACTO_NOMBRE: TStringField;
    QMCabRepararCONTACTO_TELEFONO: TStringField;
    QMCabRepararKILOMETROS_ENTRADA: TFloatField;
    QMCabRepararSITUACION: TSmallintField;
    QMCabRepararID_S_ORIGEN: TIntegerField;
    QMCabRepararPROYECTO: TIntegerField;
    QMCabRepararTIPO: TIntegerField;
    QMCabRepararCONTACTO_LATITUD: TFloatField;
    QMCabRepararCONTACTO_LONGITUD: TFloatField;
    QMCabRepararCONTACTO_LOCALIDAD: TStringField;
    QMCabRepararCONTACTO_DIR_NOMBRE: TStringField;
    QMCabRepararCONTACTO_DIR_NOMBRE_2: TStringField;
    QMCabRepararHORARIO_1_DESDE: TSQLTimeStampField;
    QMCabRepararHORARIO_1_HASTA: TSQLTimeStampField;
    QMCabRepararHORARIO_2_DESDE: TSQLTimeStampField;
    QMCabRepararHORARIO_2_HASTA: TSQLTimeStampField;
    QMCabRepararDIRECCION_DOCUMENTO: TSmallintField;
    QMCabRepararID_REP_RECEPCION: TIntegerField;
    QMCabRepararNOMBRE_COMERCIAL: TStringField;
    QMCabRepararNOMBRE_R_SOCIAL: TStringField;
    QMCabRepararTITULO_ESTADO: TStringField;
    QMCabRepararTITULO_SITUACION: TStringField;
    QMCabRepararTITULO_TIPO_REPARACION: TStringField;
    QMCabRepararTITULO_TIPO_ACTUACION: TStringField;
    QMCabRepararTITULO_PROYECTO: TStringField;
    QMCabRepararTITULO_LOCALIDAD: TStringField;
    QMCabRepararCODIGO_POSTAL: TStringField;
    QMCabRepararEJERCICIO_ORIGEN: TSmallintField;
    QMCabRepararCANAL_ORIGEN: TSmallintField;
    QMCabRepararSERIE_ORIGEN: TStringField;
    QMCabRepararTIPO_ORIGEN: TStringField;
    QMCabRepararRIG_ORIGEN: TIntegerField;
    QMCabRepararEJERCICIO_DESTINO: TSmallintField;
    QMCabRepararCANAL_DESTINO: TSmallintField;
    QMCabRepararSERIE_DESTINO: TStringField;
    QMCabRepararTIPO_DESTINO: TStringField;
    QMCabRepararRIG_DESTINO: TIntegerField;
    QMCabRepararMATRICULA: TStringField;
    QMCabRepararCOMBUSTIBLE: TFloatField;
    QMCabRepararID_EMPLEADO: TIntegerField;
    QMCabRepararEMPLEADO: TIntegerField;
    QMCabRepararNOMBRE_EMPLEADO: TStringField;
    QMCabRepararFECHA: TSQLTimeStampField;
    QMCabRepararTESTIGO_AVERIA: TSmallintField;
    QMCabRepararESTADO_PLACAS_MATRICULA: TSmallintField;
    QMCabRepararESTADO_CRISTALES: TSmallintField;
    QMCabRepararANTENA: TSmallintField;
    QMCabRepararPILOTOS_Y_FAROS: TSmallintField;
    QMCabRepararAPERTURA_PUERTAS_DELANTERAS: TSmallintField;
    QMCabRepararAPERTURA_PUERTAS_TRASERAS: TSmallintField;
    QMCabRepararELEVALUNAS_DELATEROS: TSmallintField;
    QMCabRepararELEVALUNAS_TRASEROS: TSmallintField;
    QMCabRepararRETROVISORES: TSmallintField;
    QMCabRepararCOMENTARIO_ESTADO: TMemoField;
    QMCabRepararTRABAJOS_A_REALIZAR: TMemoField;
    QMCabRepararID_GALERIA_RECEPCION: TIntegerField;
    QMCabRepararCOMENTARIOS_CLIENTE: TMemoField;
    QMCabRepararAUTORIZA_PRESUPUESTO: TSmallintField;
    QMCabRepararAUTORIZA_PRUEBAS: TSmallintField;
    QMCabRepararPIEZAS_DEL_CLIENTE: TSmallintField;
    QMCabRepararRECOGER_PIEZAS_SUSTITUIDAS: TSmallintField;
    QMCabRepararID_FIRMA: TIntegerField;
    Qimagenes: TFDQuery;
    QClientes: TFDQuery;
    QClientesEMPRESA: TSmallintField;
    QClientesCLIENTE: TIntegerField;
    QClientesNOMBRE_COMERCIAL: TStringField;
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraAfterClose(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure FiltraFicha(Filtro: string);
  end;

var
  DMFichaTecnica: TDMFichaTecnica;
  SQLBase: TStringList;

implementation

uses UDMMain, UEntorno, UUtiles, Vcl.Controls, System.Threading, UFMMain;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMFichaTecnica.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  with SQLBase do
  begin
    Add(' SELECT * FROM VER_FICHA_TECNICA ');
    Add(' WHERE ');
    Add(FiltroEntorno('1000'));
  end;

  with QCabecera do
  begin
    SQL := SQLBase;
    Open;
  end;

end;

procedure TDMFichaTecnica.QCabeceraAfterClose(DataSet: TDataSet);
begin
  QMCabReparar.Close;
end;

procedure TDMFichaTecnica.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QMCabReparar.Open;
  QMarca.Open;
  Qimagenes.Open;
   TThread.CreateAnonymousThread(
    procedure
    begin
      with QClientes do
      begin
        Close;
        ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
        Open;
      end;
    end).Start;
end;

procedure TDMFichaTecnica.QCabeceraBeforePost(DataSet: TDataSet);
begin
  DMMain.Contador_Gen(DataSet, 'CONTA_FICHA_TECNICA', 'ID_FICHA_TECNICA');
end;

procedure TDMFichaTecnica.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraCLIENTE.AsInteger := -1;
  QCabeceraID_IMAGEN.AsInteger := 0;
  QCabeceraID_GALERIA.AsInteger := 0;
  QCabeceraFECHA_COMPRA.AsDateTime := Entorno.FechaTrab;
  QCabeceraFECHA_PROXIMA_ITV.AsDateTime := Entorno.FechaTrab;
end;

procedure TDMFichaTecnica.FiltraFicha(Filtro: string);
begin
  if (Filtro <> '') then
    with QCabecera do
    begin
      begin
        Close;
        SQL.Clear;
        SQL.Text := SQLBase.Text;
        SQL.Add(' AND ' + Filtro);
      end;
      Open;
    end;
end;

end.
