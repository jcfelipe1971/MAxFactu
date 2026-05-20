unit UDMTarifas;

interface

uses {IDIOMA_CODE}gnugettext{IDIOMA_CODE},
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMTarifas = class(TDataModule)
    QCabecera: TFDQuery;
    TUpdate: TFDTransaction;
    TLocal: TFDTransaction;
    DSQCabecera: TDataSource;
    QDetalle: TFDQuery;
    QDetalleEMPRESA: TSmallintField;
    QDetalleTARIFA: TStringField;
    QDetalleLINEA: TIntegerField;
    QDetalleCALCULO: TSmallintField;
    QDetalleTIT_CALCULO: TStringField;
    QDetalleUNID_MINIMAS: TFloatField;
    QDetalleUNID_MAXIMAS: TFloatField;
    QMonedas: TFDQuery;
    QMonedasMONEDA: TStringField;
    QMonedasTITULO: TStringField;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraTARIFA: TStringField;
    QCabeceraTITULO: TStringField;
    QCabeceraMONEDA: TStringField;
    QCabeceraACTIVA: TSmallintField;
    QCabeceraIVA_INCLUIDO: TSmallintField;
    QCabeceraBIENES_USADOS_KRI: TSmallintField;
    QCabeceraULT_MODIFICACION: TSQLTimeStampField;
    QCabeceraTituloMoneda: TStringField;
    FDUCabecera: TFDUpdateSQL;
    FDUDetalle: TFDUpdateSQL;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure AbreDetalle;
    procedure QCabeceraAfterScroll(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
    procedure QDetalleNewRecord(DataSet: TDataSet);
    procedure QDetalleAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTarifas: TDMTarifas;

implementation
                  uses UDMMain, UEntorno,UUtiles,Vcl.Controls;
{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMTarifas.DataModuleCreate(Sender: TObject);
begin
   if not TLocal.Active then
    TLocal.StartTransaction;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM ART_TARIFAS_C ');
    SQL.Add(' WHERE ');
    SQL.Add('EMPRESA=:EMPRESA');
    SQL.Add(' ORDER BY TARIFA ');
    Params.ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
    Open;
  end;


end;

procedure TDMTarifas.QCabeceraAfterOpen(DataSet: TDataSet);
begin
   AbreDetalle;
   QMonedas.open;
end;

procedure TDMTarifas.QCabeceraAfterScroll(DataSet: TDataSet);
begin
  AbreDetalle;
end;

procedure TDMTarifas.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
   if MuestraMensaje('Confirmar', '¿Desea eliminar la Tarifa ' + QCabeceraTITULO.AsString + ' ?', 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end;
end;

procedure TDMTarifas.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloMoneda.AsString := DMMain.DameTitulo('SYS_MONEDAS','TITULO','MONEDA','', '',QCabeceraMONEDA.AsString);
end;

procedure  TDMTarifas.AbreDetalle;
begin
  with QDetalle do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM VER_ART_TARIFAS_D ');
    SQL.Add(' WHERE ');
    SQL.Add('EMPRESA=:EMPRESA AND');
    SQL.Add('TARIFA=:TARIFA');
    SQL.Add(' ORDER BY UNID_MINIMAS ');
    Params.ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    Params.ParamByName('TARIFA').AsString := QCabeceraTARIFA.AsString ;
    Open;
  end;
end;

procedure TDMTarifas.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraACTIVA.AsInteger := 1;
  QCabeceraIVA_INCLUIDO.AsInteger := 0;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  RellenaNulos(QCabecera,[]);
end;

procedure TDMTarifas.QDetalleAfterPost(DataSet: TDataSet);
begin
  Refrescar(QDetalle, 'LINEA', QDetalleLINEA.AsInteger, False, True);
end;

procedure TDMTarifas.QDetalleNewRecord(DataSet: TDataSet);
begin
   if ((QCabecera.State = dsInsert) or (QCabecera.State = dsEdit)) then
  begin
     QDetalle.Cancel;
     QCabecera.Post;
     QCabecera.Refresh;
     QDetalle.Edit;
  end;

  QDetalleEMPRESA.AsInteger := Entorno.Empresa;
  QDetalleTARIFA.AsString := QCabeceraTARIFA.AsString;

  with DameQueryRW(Self, DMMain.DB) do
  begin
     try
        SQL.Text := 'EXECUTE PROCEDURE A_ART_TARIFAS_D_LINEA(:EMPRESA, :TARIFA)';
        ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
        ParamByName('TARIFA').AsString := QCabeceraTARIFA.AsString;
        ExecSQL;
        Transaction.Commit;
        Open;
        QDetalleLINEA.AsInteger := FieldByName('LINEA').AsInteger;
     finally
        Free;
     end;
  end;

  RellenaNulos(QDetalle,[]);
end;


end.
