unit UDMTiposActuacion;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMTiposActuacion = class(TDataModule)
    QCabecera: TFDQuery;
    DSQCabecera: TDataSource;
    TUpdate: TFDTransaction;
    TLocal: TFDTransaction;
    QCabeceraTIPO: TIntegerField;
    QCabeceraTITULO: TStringField;
    QCabeceraDESCRIPCION: TMemoField;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTiposActuacion: TDMTiposActuacion;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMTiposActuacion.DataModuleCreate(Sender: TObject);
begin
   //TranslateComponent(Self); //IDIOMA_CODE
  if not TLocal.Active then
    TLocal.StartTransaction;

  QCabecera.Open;
end;

end.
