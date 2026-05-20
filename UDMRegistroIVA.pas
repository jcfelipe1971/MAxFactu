unit UDMRegistroIVA;

interface

uses {IDIOMA_CODE}gnugettext{IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMRegistroIVA = class(TDataModule)
    QCabecera: TFDQuery;
    DSQCabecera: TDataSource;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraSIGNO: TStringField;
    QCabeceraREGISTRO: TIntegerField;
    QCabeceraFECHA_REGISTRO: TSQLTimeStampField;
    QCabeceraCUENTA: TStringField;
    QCabeceraDOC_NUMERO: TIntegerField;
    QCabeceraDOC_SERIE: TStringField;
    QCabeceraDOC_FECHA: TSQLTimeStampField;
    QCabeceraDOC_TIPO: TStringField;
    QCabeceraMODO: TSmallintField;
    QCabeceraDESCRIPCION_CTA: TStringField;
    QCabeceraACTIVO: TSmallintField;
    QCabeceraENLACE_ASIENTO: TIntegerField;
    QCabeceraLIQUIDO: TFloatField;
    QCabeceraS_RECARGOS: TFloatField;
    QCabeceraS_BASES: TFloatField;
    QCabeceraS_IVAS: TFloatField;
    QCabeceraRIG_VISIBLE: TIntegerField;
    QCabeceraANYO_NATURAL: TIntegerField;
    QCabeceraTERCERO: TIntegerField;
    QCabeceraRETENCION: TFloatField;
    QCabeceraLIQUIDO_TOTAL: TFloatField;
    QCabeceraNIF: TStringField;
    QCabeceraADQUISICION: TSmallintField;
    QCabeceraID_I: TIntegerField;
    QCabeceraNOMBRE: TStringField;
    QCabeceraDIRECCION: TStringField;
    QCabeceraC_POSTAL: TStringField;
    QCabeceraPROVINCIA: TStringField;
    QCabeceraPAIS: TStringField;
    QCabeceraCUENTA_PGC: TIntegerField;
    QCabeceraRECC: TSmallintField;
    QCabeceraINVERSION_SUJETO_PASIVO: TSmallintField;
    QCabeceraNIF_347: TStringField;
    QCabeceraS_IMPUESTO_ADICIONAL: TFloatField;
    QCabeceraEMITIDA_POR_TERCEROS: TSmallintField;
    QCabeceraNUM_FACTURA: TStringField;
    QDetalle: TFDQuery;
    QDetalleEMPRESA: TSmallintField;
    QDetalleEJERCICIO: TSmallintField;
    QDetalleCANAL: TSmallintField;
    QDetalleSIGNO: TStringField;
    QDetalleREGISTRO: TIntegerField;
    QDetalleLINEA: TIntegerField;
    QDetalleTIPO_IVA: TSmallintField;
    QDetalleDEDUCIBLE: TSmallintField;
    QDetalleB_IMPONIBLE: TFloatField;
    QDetalleP_IVA: TCurrencyField;
    QDetalleP_REC: TCurrencyField;
    QDetalleI_IVA: TFloatField;
    QDetalleI_REC: TFloatField;
    QDetalleID_I: TIntegerField;
    QDetalleID_DETALLES_I: TIntegerField;
    QDetalleINVERSION_SUJETO_PASIVO: TSmallintField;
    QDetalleTIPO_IMPUESTO_ADICIONAL: TSmallintField;
    QDetalleP_IMPUESTO_ADICIONAL: TCurrencyField;
    QDetalleI_IMPUESTO_ADICIONAL: TFloatField;
    QModosIVA: TFDQuery;
    SmallintField1: TSmallintField;
    QCabeceraTITULO: TStringField;
    QCabeceraIVA: TSmallintField;
    QCabeceraRECARGO: TSmallintField;
    QCabeceraDEDUCIBLE: TSmallintField;
    QCabeceraTIPO_TRANSACCION: TSmallintField;
    QCabeceraULT_MODIFICACION: TSQLTimeStampField;
    QCabeceraDOC_TIPO_TITULO: TStringField;
    QTipoIVA: TFDQuery;
    QTipoIVATIPO: TSmallintField;
    QTipoIVATITULO: TStringField;
    QTipoIVAP_IVA: TCurrencyField;
    QTipoIVAP_RECARGO: TCurrencyField;
    DSQDetalle: TDataSource;
    QDetalleTIPO_IVA_TITULO: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraDOC_TIPO_TITULOGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
    procedure QDetalleTIPO_IVA_TITULOGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
  private
    { Private declarations }

  public
    { Public declarations }
    procedure FiltraRegistroIVA(AFiltro: string);
    var Signo:string;
  end;

var  DMRegistroIVA: TDMRegistroIVA;

implementation

uses UDMMain, UEntorno;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMRegistroIVA.DataModuleCreate(Sender: TObject);
begin
 // TranslateComponent(Self); //IDIOMA_CODE

  if not TLocal.Active then
    TLocal.StartTransaction;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM VER_EMP_REGISTRO_IVA ');
    SQL.Add(' WHERE ');
    SQL.Add(FiltroEntorno('1110'));
    SQL.Add(' AND SIGNO = :SIGNO ');
    SQL.Add(' ORDER BY RIG_VISIBLE ');
  end;
end;

procedure TDMRegistroIVA.FiltraRegistroIVA(AFiltro: string);
begin
  with QCabecera do
  begin
    DisableControls;
    try
      Close;
      SQL.Clear;
      if (AFiltro <> '') then
      begin
        SQL.Text := 'SELECT * FROM VER_EMP_REGISTRO_IVA WHERE ' + AFiltro ;
      end
      else
      begin
        SQL.Add(' SELECT * FROM VER_EMP_REGISTRO_IVA ');
        SQL.Add(' WHERE ');
        SQL.Add(FiltroEntorno('1110'));
        SQL.Add(' AND SIGNO = :SIGNO ');
        SQL.Add(' ORDER BY RIG_VISIBLE ');
        ParamByName('SIGNO').AsString := 'R';
      end;
      Open;
    finally
      EnableControls;
    end;
  end;
end;

procedure TDMRegistroIVA.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QModosIVA.Open;
  QDetalle.open;
  QTipoIVA.open;
end;

procedure TDMRegistroIVA.QCabeceraDOC_TIPO_TITULOGetText(Sender: TField;
  var Text: string; DisplayText: Boolean);
begin
   if QCabeceraDOC_TIPO.AsString = 'FAC' then
     Text := 'Factura Ventas'
  else
  begin
     if QCabeceraDOC_TIPO.AsString = 'FAP' then
        Text := _('Factura de Proveedor');
     if QCabeceraDOC_TIPO.AsString = 'FCR' then
        Text := _('Factura de Acreedor');
     if QCabeceraDOC_TIPO.AsString = 'GBA' then
        Text := _('Gastos Bancarios');
  end;
end;

procedure TDMRegistroIVA.QDetalleTIPO_IVA_TITULOGetText(Sender: TField;
  var Text: string; DisplayText: Boolean);
begin
  Text := QTipoIVATITULO.AsString;
end;

end.
