unit UDMRecepcionFichaTecnica;

interface

uses  {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TDMRecepcionFichaTecnica = class(TDataModule)
    QCabecera: TFDQuery;
    DSCabecera: TDataSource;
    FDUCabecera: TFDUpdateSQL;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraID_REP_RECEPCION: TIntegerField;
    QCabeceraID_FICHA_TECNICA: TIntegerField;
    QCabeceraMATRICULA: TStringField;
    QCabeceraTITULO_VEHICULO: TStringField;
    QCabeceraKILOMETRAJE: TIntegerField;
    QCabeceraCOMBUSTIBLE: TFloatField;
    QCabeceraID_CLIENTE: TIntegerField;
    QCabeceraCLIENTE: TIntegerField;
    QCabeceraNOMBRE_R_SOCIAL: TStringField;
    QCabeceraID_REPARACION: TIntegerField;
    QCabeceraID_EMPLEADO: TIntegerField;
    QCabeceraEMPLEADO: TIntegerField;
    QCabeceraNOMBRE_EMPLEADO: TStringField;
    QCabeceraFECHA: TSQLTimeStampField;
    QCabeceraTESTIGO_AVERIA: TSmallintField;
    QCabeceraESTADO_PLACAS_MATRICULA: TSmallintField;
    QCabeceraESTADO_CRISTALES: TSmallintField;
    QCabeceraESTADO_ESCOBILLAS: TSmallintField;
    QCabeceraANTENA: TSmallintField;
    QCabeceraPILOTOS_Y_FAROS: TSmallintField;
    QCabeceraAPERTURA_PUERTAS_DELANTERAS: TSmallintField;
    QCabeceraAPERTURA_PUERTAS_TRASERAS: TSmallintField;
    QCabeceraELEVALUNAS_DELATEROS: TSmallintField;
    QCabeceraELEVALUNAS_TRASEROS: TSmallintField;
    QCabeceraRETROVISORES: TSmallintField;
    QCabeceraCOMENTARIO_ESTADO: TMemoField;
    QCabeceraTRABAJOS_A_REALIZAR: TMemoField;
    QCabeceraID_GALERIA_RECEPCION: TIntegerField;
    QCabeceraCOMENTARIOS_CLIENTE: TMemoField;
    QCabeceraAUTORIZA_PRESUPUESTO: TSmallintField;
    QCabeceraAUTORIZA_PRUEBAS: TSmallintField;
    QCabeceraPIEZAS_DEL_CLIENTE: TSmallintField;
    QCabeceraRECOGER_PIEZAS_SUSTITUIDAS: TSmallintField;
    QCabeceraID_FIRMA: TIntegerField;
    QFichaTecnica: TFDQuery;
    QFichaTecnicaEMPRESA: TSmallintField;
    QFichaTecnicaID_FICHA_TECNICA: TIntegerField;
    QFichaTecnicaTITULO: TStringField;
    QFichaTecnicaMATRICULA: TStringField;
    QFichaTecnicaCLIENTE: TIntegerField;
    QFichaTecnicaNOMBRE_R_SOCIAL: TStringField;
    QFichaTecnicaID_CLIENTE: TIntegerField;
    QFichaTecnicaMARCA: TStringField;
    QFichaTecnicaTITULO_MARCA: TStringField;
    QFichaTecnicaID_MARCA: TIntegerField;
    QFichaTecnicaMODELO: TStringField;
    QFichaTecnicaBASTIDOR: TStringField;
    QFichaTecnicaMOTOR: TStringField;
    QFichaTecnicaKILOMETRAJE: TIntegerField;
    QFichaTecnicaANYO_FABRICACION: TSmallintField;
    QFichaTecnicaCOLOR: TStringField;
    QFichaTecnicaMEDIDA_NEUMATICO: TStringField;
    QFichaTecnicaID_IMAGEN: TIntegerField;
    QFichaTecnicaID_GALERIA: TIntegerField;
    QFichaTecnicaFECHA_COMPRA: TSQLTimeStampField;
    QFichaTecnicaFECHA_ULTIMA_ITV: TSQLTimeStampField;
    QFichaTecnicaFECHA_PROXIMA_ITV: TSQLTimeStampField;
    QFichaTecnicaRENTING: TStringField;
    QFichaTecnicaNOTAS: TMemoField;
    QEmpleadosMostrar: TFDQuery;
    QEmpleadosMostrarEMPRESA: TSmallintField;
    QEmpleadosMostrarEMPLEADO: TIntegerField;
    QEmpleadosMostrarTERCERO: TIntegerField;
    QEmpleadosMostrarTITULO: TStringField;
    QEmpleadosMostrarID_EMPLEADO: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure FiltraFicha(Filtro: string);
  end;

var
  DMRecepcionFichaTecnica: TDMRecepcionFichaTecnica;
  SQLBase :TStrings;
implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
         uses UDMMain, UEntorno, UUtiles, Vcl.Controls, System.Threading, Vcl.Dialogs;
{$R *.dfm}



procedure TDMRecepcionFichaTecnica.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  with  SQLBase do
  begin
    Add(' SELECT * FROM VER_REP_RECEPCION ');
    Add(' WHERE ');
    Add(FiltroEntorno('1000'));
  end;


  with QCabecera do
  begin
    SQL := SQLBase;
    Open;
  end;

  with QFichaTecnica do
  begin
    close;
    SQL.clear;
    SQL.Add(' SELECT * FROM VER_FICHA_TECNICA ');
    SQL.Add(' WHERE ');
    SQL.Add(FiltroEntorno('1000'));
    Open;
  end;


end;

procedure TDMRecepcionFichaTecnica.FiltraFicha(Filtro: string);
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

    RellenaNulos(QCabecera,[]);
end;

procedure TDMRecepcionFichaTecnica.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QEmpleadosMostrar.Open;
end;

procedure TDMRecepcionFichaTecnica.QCabeceraBeforePost(DataSet: TDataSet);
begin
 DMMain.Contador_Gen(DataSet, 'CONTA_REP_RECEPCIONES', 'ID_REP_RECEPCION');
end;

procedure TDMRecepcionFichaTecnica.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraFECHA.AsDateTime := Now;
  QCabeceraCOMBUSTIBLE.AsFloat := 0;
  QCabeceraTESTIGO_AVERIA.AsInteger := 0;
  QCabeceraESTADO_PLACAS_MATRICULA.AsInteger := 0;
  QCabeceraESTADO_CRISTALES.AsInteger := 0;
  QCabeceraANTENA.AsInteger := 0;
  QCabeceraPILOTOS_Y_FAROS.AsInteger := 0;
  QCabeceraAPERTURA_PUERTAS_DELANTERAS.AsInteger := 0;
  QCabeceraAPERTURA_PUERTAS_TRASERAS.AsInteger := 0;
  QCabeceraELEVALUNAS_DELATEROS.AsInteger := 0;
  QCabeceraELEVALUNAS_TRASEROS.AsInteger := 0;
  QCabeceraRETROVISORES.AsInteger := 0;
  QCabeceraAUTORIZA_PRESUPUESTO.AsInteger := 0;
  QCabeceraAUTORIZA_PRUEBAS.AsInteger := 0;
  QCabeceraPIEZAS_DEL_CLIENTE.AsInteger := 0;
  QCabeceraRECOGER_PIEZAS_SUSTITUIDAS.AsInteger := 0;
  QCabeceraESTADO_ESCOBILLAS.AsInteger := 0;
end;

end.
