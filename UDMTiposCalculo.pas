unit UDMTiposCalculo;

interface

uses {IDIOMA_CODE}gnugettext{IDIOMA_CODE},
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMTiposCalculo = class(TDataModule)
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    DSQCabecera: TDataSource;
    QCabecera: TFDQuery;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraCALCULO: TSmallintField;
    QCabeceraTITULO: TStringField;
    QCabeceraTIPO_REDONDEO: TSmallintField;
    QCabeceraCOMISION: TCurrencyField;
    QCabeceraCARGO_PORCENTUAL: TCurrencyField;
    QCabeceraCARGO_LINEAL: TFloatField;
    QCabeceraDESCUENTO: TCurrencyField;
    QCabeceraCARGO_COMERCIAL: TCurrencyField;
    QCabeceraPRECIO_PUNTOS: TFloatField;
    QCabeceraRE_INCLUIDO: TSmallintField;
    QCabeceraTIPO_PRECIO_BASE: TSmallintField;
    QCabeceraULT_MODIFICACION: TSQLTimeStampField;
    QCabeceraFACTOR: TFloatField;
    QPrecioBase: TFDQuery;
    SmallintField1: TSmallintField;
    StringField1: TStringField;
    QCabeceraTituloPrecioBase: TStringField;
    QTipoRedondeo: TFDQuery;
    SmallintField2: TSmallintField;
    StringField2: TStringField;
    QCabeceraSISTEMA: TSmallintField;
    QCabeceraUSO_TRUNCA: TSmallintField;
    QCabeceraUSO_MULT: TSmallintField;
    QCabeceraVALOR: TFloatField;
    QCabeceraDECIMALES: TIntegerField;
    QCabeceraALZA_BAJA_TERMINACION: TSmallintField;
    QCabeceraTIPO_TERMINACION: TSmallintField;
    QCabeceraTituloTipoRedondeo: TStringField;
    FDUCabecera: TFDUpdateSQL;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTiposCalculo: TDMTiposCalculo;

implementation
                   uses UDMMain, UEntorno,UUtiles,Vcl.Controls;
{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMTiposCalculo.DataModuleCreate(Sender: TObject);
begin
   if not TLocal.Active then
    TLocal.StartTransaction;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM ART_TARIFAS_CALCULOS ');
    SQL.Add(' WHERE ');
    SQL.Add('EMPRESA=:EMPRESA');
    SQL.Add(' ORDER BY CALCULO ');
    Params.ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
    Open;
  end;

end;

procedure TDMTiposCalculo.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QPrecioBase.open;
end;

procedure TDMTiposCalculo.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
   if MuestraMensaje('Confirmar', '¿Desea eliminar el tipo ' + QCabeceraTITULO.AsString + ' ?', 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end;
end;

procedure TDMTiposCalculo.QCabeceraBeforePost(DataSet: TDataSet);
begin
   if ((DataSet.State = dsInsert) and
     ((QCabeceraCALCULO.AsInteger = 0) or (QCabeceraCALCULO.IsNull))) then
     QCabeceraCALCULO.AsInteger := DMMain.Contador_E('XCT');
end;

procedure TDMTiposCalculo.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloPrecioBase.AsString := DMMain.DameTitulo('SYS_TIPO_PRECIO_BASE','TITULO','TIPO_PRECIO_BASE','', '', QCabeceraTIPO_PRECIO_BASE.AsString);
  QCabeceraTituloTipoRedondeo.AsString := DMMain.DameTitulo('SYS_TIPO_REDONDEOS','TITULO','TIPO_REDONDEO', '', '',QCabeceraTIPO_REDONDEO.AsString);
end;

procedure TDMTiposCalculo.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraTIPO_REDONDEO.AsInteger := 0;
  QCabeceraCOMISION.AsFloat := 0;
  QCabeceraCARGO_PORCENTUAL.AsFloat := 0;
  QCabeceraCARGO_LINEAL.AsFloat := 0;
  QCabeceraDESCUENTO.AsFloat := 0;
  QCabeceraCARGO_COMERCIAL.AsFloat := 0;
  QCabeceraPRECIO_PUNTOS.AsFloat := 0;
  QCabeceraTIPO_PRECIO_BASE.AsInteger := 0;
  QCabeceraFACTOR.AsFloat := 1;
  RellenaNulos(QCabecera,[]);
end;

end.
