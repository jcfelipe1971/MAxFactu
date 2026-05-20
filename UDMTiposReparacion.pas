unit UDMTiposReparacion;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMTiposReparacion = class(TDataModule)
    QCabecera: TFDQuery;
    DSQCabecera: TDataSource;
    TUpdate: TFDTransaction;
    TLocal: TFDTransaction;
    QCabeceraTIPO: TIntegerField;
    QCabeceraTITULO: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTiposReparacion: TDMTiposReparacion;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMMain, UEntorno, UUtiles;
{$R *.dfm}

procedure TDMTiposReparacion.DataModuleCreate(Sender: TObject);
begin
  //TranslateComponent(Self); //IDIOMA_CODE
  if not TLocal.Active then
    TLocal.StartTransaction;

  QCabecera.Open;
end;

procedure TDMTiposReparacion.QCabeceraNewRecord(DataSet: TDataSet);
begin
   with DameQueryRO(nil, DMMain.DB) do
  begin
     try
        SQL.Text := 'SELECT MAX(TIPO) FROM SYS_TIPO_REPARACION';
        Open;
        QCabeceraTIPO.AsInteger := FieldByName('MAX').AsInteger + 1;
     finally
        Free;
     end;
  end;
end;

end.
