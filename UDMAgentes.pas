unit UDMAgentes;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet, UDMMain, frxClass, frxDBSet, 
  {$IFDEF FASTREPORTDESIGNER}
  frCoreClasses,
  {$ENDIF}
  System.Generics.Collections;

type
  TDMAgentes = class(TDataModule)
    DSQCabecera: TDataSource;
    TUpdate: TFDTransaction;
    TLocal: TFDTransaction;
    QCabecera: TFDQuery;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraAGENTE: TIntegerField;
    QCabeceraP_COMISION: TCurrencyField;
    QCabeceraTERCERO: TIntegerField;
    QCabeceraNOTAS: TMemoField;
    QCabeceraCUENTA: TStringField;
    QCabeceraCUENTA_PAGO: TStringField;
    QCabeceraCUENTA_PGC: TIntegerField;
    QCabeceraTITULO: TStringField;
    QCabeceraTIT_LOCALIDAD: TStringField;
    QCabeceraCODIGO_POSTAL: TStringField;
    QCabeceraBAJA: TSmallintField;
    QCabeceraFECHA_BAJA: TSQLTimeStampField;
    QCabeceraMOTIVO_BAJA: TStringField;
    QCabeceraWEB_LOGIN: TStringField;
    QCabeceraWEB_PASS: TStringField;
    QCabeceraENTRADA_WEB: TSmallintField;
    QCabeceraENVIAR_COPIA_OFC: TSmallintField;
    QCabeceraENVIAR_COPIA_PEC: TSmallintField;
    QCabeceraENVIAR_COPIA_ALB: TSmallintField;
    QCabeceraENVIAR_COPIA_FAC: TSmallintField;
    QCabeceraFECHA_ALTA: TSQLTimeStampField;
    QCabeceraCODIGO_NTV: TStringField;
    QCabeceraTITULO_REGION: TStringField;
    QCabeceraTITULO_PROVINCIA: TStringField;
    QCabeceraTITULO_POBLACION: TStringField;
    QCabeceraTITULO_CODIGO_POSTAL: TStringField;
    FDUCabecera: TFDUpdateSQL;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraBeforeEdit(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    cuentaold: string;
  public
    { Public declarations }
    procedure FiltraAgente(Filtro: string);
    procedure CambiarTercero(Tercero: integer);
    function DameConsultasReporte:TList<TFDQuery>;
  end;

var
  DMAgentes: TDMAgentes;
  SQLBase: TStrings;

implementation

uses UEntorno,UUtiles,Vcl.Controls,UUtilGuardaConfiguracion;


{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMAgentes.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  with SQLBase do
  begin
    Add(' SELECT * FROM VER_AGENTES_CUENTAS ');
    Add(' WHERE ');
    Add(FiltroEntorno('1110'));
  end;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM VER_AGENTES_CUENTAS ');
    SQL.Add(' WHERE ');
    SQL.Add(FiltroEntorno('1110'));
    SQL.Add(' ORDER BY AGENTE ');
    Open;
  end;
end;

procedure TDMAgentes.FiltraAgente(Filtro: string);
begin
  if (Filtro <> '') then
    with QCabecera do
    begin
      begin
        Close;
        SQL.Clear;
        SQL.Text := SQLBase.Text;
        SQL.Add(' AND ' + Filtro);
        SQL.Add(' ORDER BY AGENTE ');
      end;
      Open;
    end;
end;

procedure TDMAgentes.QCabeceraAfterPost(DataSet: TDataSet);
begin
  FiltraAgente(' AGENTE =' + QCabeceraAGENTE.AsString);
end;

procedure TDMAgentes.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
    if MuestraMensaje('Confirmar', '¿Desea eliminar el agente ' + QCabeceraAGENTE.AsString + ' ?', 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end;
end;

procedure TDMAgentes.QCabeceraBeforeEdit(DataSet: TDataSet);
begin
   cuentaold := QCabeceraCUENTA.AsString;
end;

procedure TDMAgentes.QCabeceraBeforePost(DataSet: TDataSet);
var
  Semilla, Cuenta : string;
  Existe : boolean;
  Crea : boolean;
begin
  Semilla := DMMain.DameSemillaCuentaGestion(SemComisionistas, 1);
  Cuenta := QCabeceraCUENTA.AsString;
  if (DataSet.State = dsInsert) then
     QCabeceraAGENTE.AsInteger := DMMain.Contador_Libre('XAG', QCabeceraAGENTE.AsInteger);

  if (Length(Cuenta) < Entorno.DigitosSub) or (Cuenta = '') then
  begin
     // Si en cuenta estan los primeros digitos de la cuenta, los utilizo como semilla
     if (Length(Cuenta + '.') = Length(Semilla)) then
        Semilla := Cuenta + '.';

     Cuenta := ExpandirCadena(Semilla + QCabeceraAGENTE.AsString);
     // Si el interfijo es diferente del nro de cliente, utilizo solo los 3 primeros numeros de la semilla
     if (DMMain.EstadoKri(326) = 1) then
     begin
        if (StrToInt(Copy(Cuenta, Length(cuenta) - Length(QCabeceraAGENTE.AsString) + 1,
           Length(QCabeceraAGENTE.AsString))) <> QCabeceraAGENTE.AsInteger) then
           Cuenta := ExpandirCadena(Copy(Semilla, 1, 3) + '.' + QCabeceraAGENTE.AsString);
     end;
  end;

  if (QCabeceraCUENTA.AsString <> Cuenta) then
     QCabeceraCUENTA.AsString := Cuenta;

  if (Length(Cuenta) > Entorno.DigitosSub) then
     raise Exception.Create(_('La cuenta generada excede de la estructura contable actual'));
  if (Length(Cuenta) < Entorno.DigitosSub) then
     raise Exception.Create(_('La cuenta generada tiene menos dígitos que la estructura contable actual'));

  // Control de que la cuenta ya existe
  if (DataSet.State = dsInsert) then
     cuentaold := '';

  if (cuentaold <> QCabeceraCUENTA.AsString) then
  begin
     Crea := True;
     Existe := (DMMain.DameTituloCuenta(QCabeceraCUENTA.AsString) > '');

     if (Existe) then
      Crea := MuestraMensaje('Confirmar', _('La cuenta ya existe, ¿quiere realmente utilizarla?'), 'Cancelar',
        'Aceptar', 0) = 1;
;

     if (Crea) then
     begin
        with DameQueryRW(nil,DMMain.DB) do
        begin
           try
              SQL.Text := 'EXECUTE PROCEDURE C_CUENTAS_GES_EXISTE(:EMPRESA, :EJERCICIO, :CANAL, :CUENTA, 3)';
              ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
              ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
              ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
              ParamByName('CUENTA').AsString := QCabeceraCUENTA.AsString;
              ExecSQL;
              Open;
              Existe := (FieldByName('EXISTE').AsInteger >= 1);
           finally
              Free;
           end;
        end;

        if (Existe) then
         Crea := MuestraMensaje('Confirmar', _('La cuenta ya esta usada por otro agente, ¿quiere realmente crearlo?'), 'Cancelar',
        'Aceptar', 0) = 1;
     end;

     if not (Crea) then
        raise Exception.Create(_('El Agente no ha sido creado'));
  end;
end;

procedure TDMAgentes.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraP_COMISION.AsFloat := 0;
  QCabeceraTERCERO.AsInteger := Entorno.Tercero;
  QCabeceraENVIAR_COPIA_FAC.AsInteger := 0;
  RellenaNulos(QCabecera,[]);
end;

procedure TDMAgentes.CambiarTercero(Tercero: integer);
begin
  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Text := SQLBase.Text;
    SQL.Add(' AND AGENTE = 0 ');
    Open;
    append;
    FieldByName('TERCERO').AsInteger := Tercero;
  end;
end;


function TDMAgentes.DameConsultasReporte:TList<TFDQuery>;
begin
  Result  := TList<TFDQuery>.Create;
  Result.Add(QCabecera);
end;


end.
