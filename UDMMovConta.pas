unit UDMMovConta;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMMovConta = class(TDataModule)
    DSCabecera: TDataSource;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabecera: TFDQuery;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraRIC: TIntegerField;
    QCabeceraTIPO: TStringField;
    QCabeceraFECHA: TSQLTimeStampField;
    QCabeceraDEBE: TFloatField;
    QCabeceraHABER: TFloatField;
    QCabeceraTITULO: TStringField;
    QCabeceraFIRME: TSmallintField;
    QCabeceraLINEAS: TIntegerField;
    QCabeceraENTRADA: TIntegerField;
    QCabeceraASIENTO: TIntegerField;
    QCabeceraTIPO_ASIENTO_KRI: TStringField;
    QCabeceraAGRUPACION_GENERAL: TIntegerField;
    QCabeceraSALDO: TFloatField;
    QCabeceraID_ASIENTO: TIntegerField;
    QDetalle: TFDQuery;
    QDetalleEMPRESA: TSmallintField;
    QDetalleEJERCICIO: TSmallintField;
    QDetalleCANAL: TSmallintField;
    QDetalleRIC: TIntegerField;
    QDetalleLINEA: TIntegerField;
    QDetalleCUENTA: TStringField;
    QDetalleSIGNO: TStringField;
    QDetalleTEXTO: TStringField;
    QDetalleIMPORTE: TFloatField;
    QDetalleENTRADA: TIntegerField;
    QDetalleDOC_NUMERO: TIntegerField;
    QDetalleDOC_SERIE: TStringField;
    QDetalleDOC_FECHA: TSQLTimeStampField;
    QDetallePUNTEO: TSmallintField;
    QDetalleTIPO: TStringField;
    QDetalleCENTRO_COSTE: TSmallintField;
    QDetallePROYECTO: TIntegerField;
    QDetalleCUENTA_PGC: TIntegerField;
    QDetalleFECHA_PUNTEO: TSQLTimeStampField;
    QCabeceraTipoAsiento: TStringField;
    QDetalleTituloCuenta: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraTipoAsientoGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure QDetalleTituloCuentaGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure ActualizaDetalle;
    procedure QCabeceraAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Filtra(Filtro: string);
  end;

var
  DMMovConta: TDMMovConta;
  SQLBase,SQLBaseDetalle: TStrings;

implementation

uses UDMMain, UEntorno, UUtiles;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMMovConta.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQLBase := TStringList.Create;
    SQLBase.Add(' SELECT * FROM CON_CUENTAS_ASIENTOS ');
    SQLBase.Add(' WHERE ');
    SQLBase.Add(FiltroEntorno('1110'));

    SQL.Assign(SQLBase);
    SQL.Add(' ORDER BY ASIENTO ');

    Open;
  end;




end;

procedure TDMMovConta.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  with QDetalle do
  begin
    Close;
    SQL.Clear;
    SQLBaseDetalle := TStringList.Create;
    SQLBaseDetalle.Add(' SELECT * FROM CON_CUENTAS_APUNTES ');
    SQLBaseDetalle.Add(' WHERE ');
    SQLBaseDetalle.Add(FiltroEntorno('1110'));
    SQLBaseDetalle.Add(' AND RIC = :RIC ');


    SQL.Assign(SQLBaseDetalle);
    SQL.Add(' ORDER BY LINEA ');

    Open;
  end;
end;

procedure TDMMovConta.QCabeceraAfterScroll(DataSet: TDataSet);
begin
  ActualizaDetalle;
end;

procedure TDMMovConta.QCabeceraTipoAsientoGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
  Text := DMMain.DameTitulo('SYS_TIPO_ASIENTO', 'TITULO', 'TIPO', '','', QCabeceraTIPO.AsString);
end;

procedure TDMMovConta.QDetalleTituloCuentaGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
  Text := DMMain.DameTitulo('VER_SUBCUENTAS', 'TITULO', 'CUENTA', '1110','', QDetalleCUENTA.AsString);
end;

procedure TDMMovConta.ActualizaDetalle;
begin
  with QDetalle do
  begin
    begin
      Close;
      SQL.Clear;
      SQL.Text := SQLBaseDetalle.Text;
      SQL.Add(' ORDER BY LINEA ');
      ParamByName('RIC').AsInteger := QCabeceraRIC.AsInteger;

    end;
    Open;
  end;
end;

procedure TDMMovConta.Filtra(Filtro: string);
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
