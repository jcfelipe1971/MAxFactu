unit UDMTiposIVA;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet,UDMMain;

type
  TDMTiposIVA = class(TDataModule)
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QTipoRegimen: TFDQuery;
    DSQCabecera: TDataSource;
    QTipoRegimenMostrar: TFDQuery;
    QCabecera: TFDQuery;
    QCabeceraPAIS: TStringField;
    QCabeceraTIPO: TSmallintField;
    QCabeceraTITULO: TStringField;
    QCabeceraP_IVA: TCurrencyField;
    QCabeceraP_RECARGO: TCurrencyField;
    QCabeceraACTIVO: TSmallintField;
    QCabeceraDEFECTO: TSmallintField;
    QCabeceraREGIMEN: TSmallintField;
    QCabeceraTIPO_IVA_KRI: TSmallintField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  DMTiposIVA: TDMTiposIVA;
  SQLBase : TStrings;
implementation
                   uses UEntorno;
{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMTiposIVA.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  SQLBase.Add(' SELECT * FROM SYS_TIPO_IVA ');

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM SYS_TIPO_IVA ');
    SQL.Add(' ORDER BY TIPO ');
    Open;
  end;
end;

procedure TDMTiposIVA.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QTipoRegimen.Open;
  QTipoRegimenMostrar.Open;
end;

end.
