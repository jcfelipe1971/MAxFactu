unit UDMModosIVA;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMModosIVA = class(TDataModule)
    QCabecera: TFDQuery;
    QCabeceraMODO: TSmallintField;
    QCabeceraTITULO: TStringField;
    QCabeceraIVA: TSmallintField;
    QCabeceraRECARGO: TSmallintField;
    QCabeceraDEDUCIBLE: TSmallintField;
    QCabeceraTIPO_TRANSACCION: TSmallintField;
    QCabeceraULT_MODIFICACION: TSQLTimeStampField;
    DSQCabecera: TDataSource;
    QTipoTransaccion: TFDQuery;
    QTipoTransaccionMostrar: TFDQuery;
    TUpdate: TFDTransaction;
    TLocal: TFDTransaction;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMModosIVA: TDMModosIVA;
  SQLBase : TStrings;


implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}


procedure TDMModosIVA.DataModuleCreate(Sender: TObject);
begin
   if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  SQLBase.Add(' SELECT * FROM SYS_MODO_IVA ');

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM SYS_MODO_IVA ');
    SQL.Add(' ORDER BY MODO ');
    Open;
  end;
end;

procedure TDMModosIVA.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QTipoTransaccion.Open;
  QTipoTransaccionMostrar.Open;
end;

end.
