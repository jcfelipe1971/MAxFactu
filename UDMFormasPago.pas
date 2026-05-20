unit UDMFormasPago;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMFormasPago = class(TDataModule)
    QCabecera: TFDQuery;
    DSQCabecera: TDataSource;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabeceraFORMA: TStringField;
    QCabeceraTITULO: TStringField;
    QCabeceraPLAZOS: TSmallintField;
    QCabeceraDIAS_1_PLAZO: TSmallintField;
    QCabeceraDIAS_E_PLAZOS: TSmallintField;
    QCabeceraTIPO_EFECTO: TStringField;
    QCabeceraREMESAR: TSmallintField;
    QCabeceraPRONTO_PAGO: TSmallintField;
    QCabeceraPAGO_AUTOMATICO: TSmallintField;
    QCabeceraACEPTAR: TSmallintField;
    QCabeceraDATOS_BANCARIOS: TStringField;
    QCabeceraHEREDA_FINANCIACION: TSmallintField;
    QCabeceraORDENAR_PAGO: TSmallintField;
    QCabeceraMES_NATURAL: TSmallintField;
    QCabeceraID_REGISTRO: TIntegerField;
    QCabeceraPEDIR_DETALLE_PAGO: TSmallintField;
    QCabeceraTITULO_LARGO: TStringField;
    QCabeceraSIN_RECIBOS: TSmallintField;
    QTipoEfecto: TFDQuery;
    QTipoEfectoTIPO: TStringField;
    QTipoEfectoTITULO: TStringField;
    QTipoEfectoTIPO_EFECTO_FACTURAE: TSmallintField;
    QTipoEfectoMEDIO_PAGO_FACTURAE_CL: TStringField;
    QTipoEfectoMostrar: TFDQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    SmallintField1: TSmallintField;
    StringField3: TStringField;
    QFormasPagoIdioma: TFDQuery;
    QIdiomas: TFDQuery;
    QIdiomasIDIOMA: TStringField;
    QIdiomasTITULO: TStringField;
    QIdiomasDEFECTO: TSmallintField;
    QIdiomasNOTAS_KRI: TMemoField;
    QIdiomasNOTAS_INTERNAS_KRI: TMemoField;
    QIdiomasCOD_IDI_IPAD: TStringField;
    DSQFormasPagoIdioma: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMFormasPago: TDMFormasPago;
  SQLBase: TStrings;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMFormasPago.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  SQLBase.Add(' SELECT * FROM SYS_FORMAS_PAGO ');

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM SYS_FORMAS_PAGO ');
    SQL.Add(' ORDER BY FORMA ');
    Open;
  end;
end;

procedure TDMFormasPago.QCabeceraAfterOpen(DataSet: TDataSet);
begin
   QTipoEfecto.Open;
   QTipoEfectoMostrar.Open;
   QFormasPagoIdioma.Open;
   QIdiomas.Open;
end;

end.
