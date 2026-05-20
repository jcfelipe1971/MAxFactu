unit UDMFamilias;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client, Data.DB,
  FireDAC.Comp.DataSet,
{$IFDEF FASTREPORTDESIGNER}
  frCoreClasses,
{$ENDIF}
  frxClass, frxDBSet, System.Generics.Collections, Vcl.Dialogs;

type
  TDMFamilias = class(TDataModule)
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabecera: TFDQuery;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraFAMILIA: TStringField;
    QCabeceraTITULO: TStringField;
    QCabeceraPAIS: TStringField;
    QCabeceraTIPO_IVA: TSmallintField;
    QCabeceraCTA_COMPRAS: TStringField;
    QCabeceraCTA_VENTAS: TStringField;
    QCabeceraCTA_DEVOLUCION_COMPRAS: TStringField;
    QCabeceraCTA_DEVOLUCION_VENTAS: TStringField;
    QCabeceraCTA_ABONO_COMPRAS: TStringField;
    QCabeceraCTA_ABONO_VENTAS: TStringField;
    QCabeceraVENTA: TSmallintField;
    QCabeceraPTO_VERDE: TFloatField;
    QCabeceraMARGEN: TCurrencyField;
    QCabeceraTIPO_REDONDEO: TSmallintField;
    QCabeceraACT_TAR_AUTOM: TSmallintField;
    QCabeceraTITULO_WEB: TStringField;
    QCabeceraWEB: TSmallintField;
    QCabeceraID_FAMILIA: TIntegerField;
    QCabeceraORDEN: TSmallintField;
    QCabeceraTIPO_PRECIO_BASE: TSmallintField;
    QCabeceraTIPO_REGISTRO_FITOSANITARIO: TStringField;
    QCabeceraDISPONIBILIDAD: TSmallintField;
    QCabeceraACTUALIZA_VENTA: TSmallintField;
    QCabeceraSECCION: TStringField;
    QCabeceraID_IMAGEN: TIntegerField;
    QCabeceraULT_MODIFICACION: TSQLTimeStampField;
    QCabeceraPCOSTE_CERO_EN_VENTAS: TSmallintField;
    DSQCabecera: TDataSource;
    DSSyS_Imagenes: TDataSource;
    QCabeceraIMAGEN: TBlobField;
    QCabeceraTITULO_EMPRESA: TStringField;
    QCabeceraP_IVA: TCurrencyField;
    QCabeceraP_RECARGO: TCurrencyField;
    QCabeceraTITULO_IVA: TStringField;
    QCtasCompraVenta: TFDQuery;
    QTipoIVA: TFDQuery;
    QTipoIVATIPO: TSmallintField;
    QTipoIVATITULO: TStringField;
    QTipoIVAP_IVA: TCurrencyField;
    QTipoIVAP_RECARGO: TCurrencyField;
    SyS_Imagenes: TFDQuery;
    FDUCabecera: TFDUpdateSQL;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure CargaImagen;
    procedure QCabeceraAfterScroll(DataSet: TDataSet);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure QCabeceraPostError(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
  private
    { Private declarations }
  public
    { Public declarations }
    function DameConsultasReporte: TList<TFDQuery>;
  end;

var
  DMFamilias: TDMFamilias;
  DiasMin, DiasMax: Integer;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMMain, UEntorno, Vcl.ExtCtrls, UUtiles, Vcl.Controls, UMensajesDeError;

{$R *.dfm}

procedure TDMFamilias.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  QCabeceraPTO_VERDE.DisplayFormat := MascaraE;
  QCabeceraMARGEN.DisplayFormat := MascaraP;

  // Filtrar Familias
  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT F.*,I.IMAGEN,E.TITULO AS TITULO_EMPRESA,V.TITULO AS TITULO_IVA, V.P_IVA, V.P_RECARGO  FROM VER_FAMILIAS_CUENTAS F');
    SQL.Add(' JOIN SYS_EMPRESAS E ON  E.empresa =F.EMPRESA ');
    SQL.Add(' JOIN SYS_IMAGENES I on  E.E_IMAGEN=I.CODIGO ');
    SQL.Add(' JOIN SYS_TIPO_IVA V on  V.TIPO=F.TIPO_IVA ');
    SQL.Add(' WHERE ');
    SQL.Add(FiltroEntorno('1110'));
    SQL.Add(' AND F.FAMILIA <> :FAMILIA_SYS ');
    SQL.Add(' AND V.PAIS=:PAIS ');
    SQL.Add(' ORDER BY FAMILIA ');
    Params.ParamByName('FAMILIA_SYS').AsString := 'SYS';
    Params.ParamByName('PAIS').AsString := Entorno.Pais;
    Open;
  end;
end;

procedure TDMFamilias.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QTipoIVA.Open;
  CargaImagen;
end;

procedure TDMFamilias.QCabeceraAfterPost(DataSet: TDataSet);
begin
  (DataSet as TFDQuery).Transaction.CommitRetaining;

  with DameQueryRW(nil, DMMain.DB) do
  begin
    try
      SQL.Text :=
        'UPDATE ART_FAMILIAS SET DIAS_MIN = :DIAS_MIN, DIAS_MAX = :DIAS_MAX WHERE EMPRESA = :EMPRESA AND FAMILIA = :FAMILIA';
      ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
      ParamByName('FAMILIA').AsString := QCabeceraFAMILIA.AsString;
      ParamByName('DIAS_MIN').AsInteger := DiasMin;
      ParamByName('DIAS_MAX').AsInteger := DiasMax;
      ExecSQL;
      Transaction.CommitRetaining;
    finally
      Free;
    end;
  end;
  Refrescar(QCabecera, 'FAMILIA', QCabeceraFAMILIA.AsString);
end;

procedure TDMFamilias.QCabeceraAfterScroll(DataSet: TDataSet);
begin
  CargaImagen;
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT DIAS_MIN, DIAS_MAX FROM ART_FAMILIAS WHERE EMPRESA = :EMPRESA AND FAMILIA = :FAMILIA';
      ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
      ParamByName('FAMILIA').AsString := QCabeceraFAMILIA.AsString;
      Open;
      DiasMin := FieldByName('DIAS_MIN').AsInteger;
      DiasMax := FieldByName('DIAS_MAX').AsInteger;
    finally
      Free;
    end;
  end;
end;

procedure TDMFamilias.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
  if MuestraMensaje('Confirmar', '¿Desea eliminar la Familia ' + QCabeceraTITULO.AsString + ' ?', 'Cancelar', 'Aceptar',
    0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end;
end;

procedure TDMFamilias.CargaImagen;
begin
  with SyS_Imagenes do
  begin
    Close;
    ParamByName('CODIGO').AsInteger := QCabeceraID_IMAGEN.AsInteger;
    Open;
  end;
end;

procedure TDMFamilias.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraPAIS.AsString := Entorno.Pais;
  // Selecciona el tipo de IVA por defecto del canal
  with DameQueryRO(nil, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT TIPO_IVA FROM EMP_CANALES WHERE EMPRESA=' + Entorno.Empresa.ToString + ' AND EJERCICIO=' +
        Entorno.Ejercicio.ToString + ' AND CANAL=' + Entorno.Canal.ToString;
      Open;
      QCabeceraTIPO_IVA.AsInteger := FieldByName('TIPO_IVA').AsInteger;
    finally
      Free;
    end;
  end;

  QCabeceraVENTA.AsInteger := 0; // No permitir stock negativo
  QCabeceraACTUALIZA_VENTA.AsInteger := 1;
  QCabeceraDISPONIBILIDAD.AsInteger := 1;
  QCabeceraPTO_VERDE.AsFloat := 0;
  QCabeceraACT_TAR_AUTOM.AsInteger := 1;
  QCabeceraMARGEN.AsFloat := 0;
  QCabeceraTIPO_REDONDEO.AsInteger := -1;
  QCabeceraID_IMAGEN.AsInteger := 0;

  if (DMMain.EstadoKri(489) = 0) then
    QCabeceraTIPO_PRECIO_BASE.AsInteger := -1
  else
    QCabeceraTIPO_PRECIO_BASE.AsInteger := 2;

  QCabeceraWEB.AsInteger := 1;
  QCabeceraORDEN.AsInteger := 0;
  QCabeceraTIPO_REGISTRO_FITOSANITARIO.AsString := 'Z';
  QCabeceraSECCION.AsString := 'DES';

  // Cuentas
  with QCtasCompraVenta do
  begin
    Close;
    ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
    ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
    ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
    ExecSQL;
    Open;
    QCabeceraCTA_COMPRAS.AsString := FieldByName('CTA_COMPRAS').AsString;
    QCabeceraCTA_VENTAS.AsString := FieldByName('CTA_VENTAS').AsString;
    QCabeceraCTA_DEVOLUCION_COMPRAS.AsString := FieldByName('CTA_DEV_COMPRAS').AsString;
    QCabeceraCTA_DEVOLUCION_VENTAS.AsString := FieldByName('CTA_DEV_VENTAS').AsString;
    QCabeceraCTA_ABONO_COMPRAS.AsString := FieldByName('CTA_COMPRAS').AsString;
    QCabeceraCTA_ABONO_VENTAS.AsString := FieldByName('CTA_VENTAS').AsString;
  end;
  RellenaNulos(QCabecera, ['TITULO_EMPRESA', 'P_IVA', 'P_RECARGO', 'TITULO_IVA']);
end;

procedure TDMFamilias.QCabeceraPostError(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
var
  ErrorCode: Integer;
  ErrorMsg, FriendlyMsg, DetailMsg: string;
  UserCancel: Boolean;

begin
  ErrorCode := 0;
  ErrorMsg := E.Message;
  FriendlyMsg := GetFriendlyErrorMessage(E);

  // Intentar extraer código de error de FireDAC
  if E is EFDException then
    ErrorCode := EFDException(E).FDCode
  else if E is EFDDBEngineException then
  begin
    if EFDDBEngineException(E).ErrorCount > 0 then
    begin
      ErrorCode := EFDDBEngineException(E).Errors[0].ErrorCode;
      ErrorMsg := EFDDBEngineException(E).Errors[0].Message;
    end;
  end;

  case ErrorCode of
    400, 312:
      begin
        MuestraMensaje('No se puede modificar', 'El registro ha sido modificado por otro usuario ', '', 'Aceptar', 0);
        if DataSet.State in [dsEdit, dsInsert] then
          DataSet.Cancel;
        Action := daAbort;
      end;
      1400:
      begin
        MuestraMensaje('Existe', 'La Familia ya existe ', '', 'Aceptar', 0);
        if DataSet.State in [dsEdit, dsInsert] then
          DataSet.Cancel;
        Action := daAbort;
      end
  else //otros codigos de error
    begin

    end;
  end;
end;


function TDMFamilias.DameConsultasReporte: TList<TFDQuery>;
begin
  Result := TList<TFDQuery>.Create;
  Result.Add(QCabecera);
end;


end.
