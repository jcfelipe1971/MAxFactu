unit UDMAcreedores;

interface

uses  {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet, UDMMain;

type
  TDMAcreedores = class(TDataModule)
    DSQCabecera: TDataSource;
    TUpdate: TFDTransaction;
    TLocal: TFDTransaction;
    QFormaPago: TFDQuery;
    QModoIVA: TFDQuery;
    QCabecera: TFDQuery;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraACREEDOR: TIntegerField;
    QCabeceraTIPO: TSmallintField;
    QCabeceraTERCERO: TIntegerField;
    QCabeceraFORMA_PAGO: TStringField;
    QCabeceraDIA_PAGO_1: TSmallintField;
    QCabeceraDIA_PAGO_2: TSmallintField;
    QCabeceraDIA_PAGO_3: TSmallintField;
    QCabeceraDESCUENTO_PP: TCurrencyField;
    QCabeceraNOTAS: TMemoField;
    QCabeceraMODO_IVA: TSmallintField;
    QCabeceraCUENTA: TStringField;
    QCabeceraTITULO: TStringField;
    QCabeceraTIPO_IRPF: TSmallintField;
    QCabeceraPAIS: TStringField;
    QCabeceraNOMBRE_R_SOCIAL: TStringField;
    QCabeceraUSAR_ANTICIPOS: TSmallintField;
    QCabeceraEVAL_FEB: TSmallintField;
    QCabeceraEVAL_FEB_SI: TSmallintField;
    QCabeceraMONEDA: TStringField;
    QCabeceraCUENTA_GASTOS: TStringField;
    QCabeceraFINANCIACION: TSmallintField;
    QCabeceraPOR_FINANCIACION: TCurrencyField;
    QCabeceraTIT_LOCALIDAD: TStringField;
    QCabeceraCODIGO_POSTAL: TStringField;
    QCabeceraCUENTA_DTOPP: TStringField;
    QCabeceraCUENTA_IRPF: TStringField;
    QCabeceraTRANSPORTE_RAPIDO_KRI: TSmallintField;
    QCabeceraGENERA_TALONES: TSmallintField;
    QCabeceraBAJA: TSmallintField;
    QCabeceraFECHA_BAJA: TSQLTimeStampField;
    QCabeceraMOTIVO_BAJA: TStringField;
    QCabeceraTIPO_NCF: TSmallintField;
    QCabeceraIDIOMA: TStringField;
    QCabeceraRECC: TSmallintField;
    QCabeceraBANCO_PAGOS: TIntegerField;
    QCabeceraINTRA: TSmallintField;
    QCabeceraINTRA_TRANS: TSmallintField;
    QCabeceraPAIS_C2: TStringField;
    QCabeceraTRANSPORTISTA_CREA_RUTA: TSmallintField;
    QCabeceraBLOQUEO: TSmallintField;
    QCabeceraMOTIVO_BLOQUEO: TStringField;
    QCabeceraGENERA_ENVIO: TSmallintField;
    QCabeceraNIF: TStringField;
    QCabeceraID_ACREEDOR: TIntegerField;
    QCabeceraFECHA_ALTA: TSQLTimeStampField;
    QCabeceraALFA_1: TStringField;
    QCabeceraALFA_2: TStringField;
    QCabeceraALFA_3: TStringField;
    QCabeceraALFA_4: TStringField;
    QCabeceraALFA_5: TStringField;
    QCabeceraALFA_6: TStringField;
    QCabeceraALFA_7: TStringField;
    QCabeceraALFA_8: TStringField;
    QCabeceraTITULO_REGION: TStringField;
    QCabeceraTITULO_PROVINCIA: TStringField;
    QCabeceraTITULO_POBLACION: TStringField;
    QCabeceraTITULO_CODIGO_POSTAL: TStringField;
    QCabeceraTituloModoIVA: TStringField;
    QCabeceraTituloFormaPago: TStringField;
    FDUCabecera: TFDUpdateSQL;
    QCabeceraPROYECTO: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QCabeceraBeforeEdit(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
    cuentaold :string;
  public
    { Public declarations }
    procedure FiltraAcreedor(Filtro: string);
    procedure CambiarTercero(Tercero: integer);
  end;

var
  DMAcreedores: TDMAcreedores;
  SQLBase: TStrings;

implementation
                uses UEntorno,UUtiles, Vcl.Controls;
{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMAcreedores.DataModuleCreate(Sender: TObject);
begin
   if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  with SQLBase do
  begin
    Add(' SELECT * FROM VER_ACREEDORES_CUENTAS ');
    Add(' WHERE ');
    Add(FiltroEntorno('1110'));
  end;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM VER_ACREEDORES_CUENTAS ');
    SQL.Add(' WHERE ');
    SQL.Add(FiltroEntorno('1110'));
    SQL.Add(' ORDER BY ACREEDOR ');
    Open;
  end;
end;


procedure TDMAcreedores.FiltraAcreedor(Filtro: string);
begin
  if (Filtro <> '') then
    with QCabecera do
    begin
      begin
        Close;
        SQL.Clear;
        SQL.Text := SQLBase.Text;
        SQL.Add(' AND ' + Filtro);
        SQL.Add(' ORDER BY ACREEDOR ');
      end;
      Open;
    end;
end;

procedure TDMAcreedores.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QModoIVA.Open;
  QFormaPago.open;
end;

procedure TDMAcreedores.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
   if MuestraMensaje('Confirmar', '¿Desea eliminar el acreedor ' + QCabeceraACREEDOR.AsString + ' ?', 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end;
end;

procedure TDMAcreedores.QCabeceraBeforeEdit(DataSet: TDataSet);
begin
  cuentaold := QCabeceraCUENTA.AsString;
end;

procedure TDMAcreedores.QCabeceraBeforePost(DataSet: TDataSet);
var
  Semilla, Cuenta : string;
  Existe : boolean;
  Crea : boolean;
begin
  Semilla := DMMain.DameSemillaCuentaGestion(SemAcreedores, 1);
  Cuenta := QCabeceraCUENTA.AsString;
  if (DataSet.State = dsInsert) then
  begin
     // Calculo el nro de acreedor
     if DMMain.EstadoKri(116) = 1 then
     begin
        with DameQueryRO(nil, DMMain.DB) do
        begin
           try
              SQL.Text := 'SELECT MAX(ACREEDOR) AS MAXIMO FROM EMP_ACREEDORES WHERE EMPRESA = :EMPRESA AND ACREEDOR < 400000000';
              ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
              Open;
              QCabeceraACREEDOR.AsInteger := FieldByName('MAXIMO').AsInteger + 1;
           finally
              Free;
           end;
        end;
     end
     else
        QCabeceraACREEDOR.AsInteger := DMMain.Contador_Libre('XAC',
           QCabeceraACREEDOR.AsInteger);
  end;

  if (Length(Cuenta) < Entorno.DigitosSub) or (Cuenta = '') then
  begin
     // Si en cuenta estan los primeros digitos de la cuenta, los utilizo como semilla
     if (Length(Cuenta + '.') = Length(Semilla)) then
        Semilla := Cuenta + '.';

     Cuenta := ExpandirCadena(Semilla + QCabeceraACREEDOR.AsString);
     // Si el interfijo es diferente del nro de cliente, utilizo solo los 3 primeros numeros de la semilla
     if (DMMain.EstadoKri(326) = 1) then
     begin
        if (StrToInt(Copy(Cuenta, Length(cuenta) - Length(QCabeceraACREEDOR.AsString) + 1,
           Length(QCabeceraACREEDOR.AsString))) <> QCabeceraACREEDOR.AsInteger) then
           Cuenta := ExpandirCadena(Copy(Semilla, 1, 3) + '.' + QCabeceraACREEDOR.AsString);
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

     if (Crea) then
     begin
        with DameQueryRW(nil, DMMain.DB) do
        begin
           try
              SQL.Text := 'EXECUTE PROCEDURE C_CUENTAS_GES_EXISTE(:EMPRESA, :EJERCICIO, :CANAL, :CUENTA, 2)';
              ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
              ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
              ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
              ParamByName('CUENTA').AsString := QCabeceraCUENTA.AsString;
              ExecSQL;
              Transaction.CommitRetaining;
              Open;
              Existe := FieldByName('EXISTE').AsInteger >= 1;
           finally
              Free;
           end;
        end;

        if (Existe) then
           Crea := MuestraMensaje('Confirmar', _('La cuenta ya esta usada por otro Acreedor, ¿quiere realmente crearlo?'), 'Cancelar',
        'Aceptar', 0) = 1;
     end;

     if not (Crea) then
        raise Exception.Create(_('El Acreedor no ha sido creado'));
  end;
end;


procedure TDMAcreedores.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloModoIVA.AsString := DMMain.DameTitulo('SYS_MODO_IVA','TITULO','MODO','', '',QCabeceraMODO_IVA.AsInteger);
  QCabeceraTituloFormaPago.AsString := DMMain.DameTitulo('CON_CUENTAS_GES_FP','TITULO','FORMA_PAGO','1110', '', QCabeceraFORMA_PAGO.AsString);
end;

procedure TDMAcreedores.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraFORMA_PAGO.AsString := 'CON';
  QCabeceraTIPO.AsInteger := 1;
  QCabeceraPAIS.AsString := Entorno.Pais;
  QCabeceraTIPO_IRPF.AsInteger := DMMain.DameMinIRPF;
  QCabeceraMODO_IVA.AsInteger := DMMain.DameModoIVACanal;
  QCabeceraTercero.AsInteger := Entorno.Tercero;
  // Rep. Dominicana no utilizará anticipos
  if (Entorno.Pais = 'DOM') then
     QCabeceraUSAR_ANTICIPOS.AsInteger := 0
  else
     QCabeceraUSAR_ANTICIPOS.AsInteger := 1;
  QCabeceraEVAL_FEB.AsInteger := 1; {dji lrk kri}
  QCabeceraEVAL_FEB_SI.AsInteger := 1; {dji lrk kri}
  QCabeceraFINANCIACION.AsInteger := 0;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  QCabeceraPOR_FINANCIACION.AsFloat := 0;
  QCabeceraGENERA_TALONES.AsInteger := 0; {dji lrk kri}
  QCabeceraRECC.AsInteger := Entorno.RECC;
  QCabeceraINTRA.AsInteger := 0;
  QCabeceraINTRA_TRANS.AsInteger := 0;
  QCabeceraPAIS_C2.AsString := DMMain.DamePaisC2(Entorno.Pais);

  QCabeceraCUENTA_GASTOS.AsString := DMMain.DameCuentaGestion(32);
  QCabeceraCUENTA_DTOPP.AsString := DMMain.DameCuentaGestion(14);
  QCabeceraBANCO_PAGOS.AsInteger := 0;
  QCabeceraTRANSPORTISTA_CREA_RUTA.AsInteger := 0;
  QCabeceraGENERA_ENVIO.AsInteger := 0;

  QCabeceraBLOQUEO.AsInteger := 0;
  QCabeceraMOTIVO_BLOQUEO.AsString := '';

  with DameQueryRW(nil, DMMain.DB) do
  begin
     try
        SQL.Text := 'SELECT FIRST 1 TIPO_NCF FROM Z_SYS_TIPO_NCF WHERE TIPO_DOCUMENTO = 1 AND DEFECTO = 1';
        Open;
        QCabeceraTIPO_NCF.AsInteger := FieldByName('TIPO_NCF').AsInteger;
     finally
        Free;
     end;
  end;

  with DameQueryRW(nil,DMMain.DB) do
  begin
     try
        SQL.Text := 'SELECT IDIOMA FROM SYS_IDIOMAS WHERE DEFECTO = 1';
        Open;
        QCabeceraIDIOMA.AsString := FieldByName('IDIOMA').AsString;
     finally
        Free;
     end;
  end;
  RellenaNulos(QCabecera,[]);
end;

procedure TDMAcreedores.CambiarTercero(Tercero: integer);
begin
  with QCabecera do
  begin
     Close;

     SQL.Clear;
     SQL.Text := SQLBase.Text;
     SQL.Add(' AND ACREEDOR < -1 ');
     Open;
     append;
     FieldByName('TERCERO').AsInteger := Tercero;
  end;
end;

end.
