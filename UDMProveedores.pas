unit UDMProveedores;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet, UDMMain, frxClass,
{$IFDEF FASTREPORTDESIGNER}
  frCoreClasses,
{$ENDIF}
  frxDBSet, System.Generics.Collections;

type
  TDMProveedores = class(TDataModule)
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabecera: TFDQuery;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraPROVEEDOR: TIntegerField;
    QCabeceraTERCERO: TIntegerField;
    QCabeceraDESCUENTO: TCurrencyField;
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
    QCabeceraTIPO: TSmallintField;
    QCabeceraPORTES: TSmallintField;
    QCabeceraNOMBRE_R_SOCIAL: TStringField;
    QCabeceraMONEDA: TStringField;
    QCabeceraUSAR_ANTICIPOS: TSmallintField;
    QCabeceraEVAL_FEB: TSmallintField;
    QCabeceraEVAL_FEB_SI: TSmallintField;
    QCabeceraISO9000: TSmallintField;
    QCabeceraFECHA_ISO9000: TSQLTimeStampField;
    QCabeceraFINANCIACION: TSmallintField;
    QCabeceraPOR_FINANCIACION: TCurrencyField;
    QCabeceraFACTURAR_SERIE: TSmallintField;
    QCabeceraSERIE_A_FACTURAR: TStringField;
    QCabeceraFACTURAR_ALMACEN: TSmallintField;
    QCabeceraINTRA: TSmallintField;
    QCabeceraINTRA_TRANS: TSmallintField;
    QCabeceraPAIS_C2: TStringField;
    QCabeceraDIAS_ENTREGA: TIntegerField;
    QCabeceraTIT_LOCALIDAD: TStringField;
    QCabeceraCODIGO_POSTAL: TStringField;
    QCabeceraCUENTA_DTOPP: TStringField;
    QCabeceraCUENTA_IRPF: TStringField;
    QCabeceraTRANSPORTISTA: TIntegerField;
    QCabeceraTRANSPORTISTA_RAPIDO: TIntegerField;
    QCabeceraDIAS_TRANSPORTE: TIntegerField;
    QCabeceraDIAS_TRANSPORTE_RAPIDO: TIntegerField;
    QCabeceraDIAS_CONFIRM_TRANSPORTE: TIntegerField;
    QCabeceraTIPO_PORTES: TSmallintField;
    QCabeceraPOR_PORTES: TFloatField;
    QCabeceraI_PORTES: TFloatField;
    QCabeceraDISTINGUE_REFERENCIA: TSmallintField;
    QCabeceraBLOQUEO: TSmallintField;
    QCabeceraMOTIVO_BLOQUEO: TStringField;
    QCabeceraCODIGO_INCOTERM: TStringField;
    QCabeceraBAJA: TSmallintField;
    QCabeceraFECHA_BAJA: TSQLTimeStampField;
    QCabeceraMOTIVO_BAJA: TStringField;
    QCabeceraTIPO_NCF: TSmallintField;
    QCabeceraIDIOMA: TStringField;
    QCabeceraRECC: TSmallintField;
    QCabeceraBANCO_PAGOS: TIntegerField;
    QCabeceraPEDIDO_VALORADO: TSmallintField;
    QCabeceraALBARAN_VALORADO: TSmallintField;
    QCabeceraGRUPO_CUENTAS: TIntegerField;
    QCabeceraNIF: TStringField;
    QCabeceraIMPORTE_MINIMO_PORTE: TFloatField;
    QCabeceraID_PROVEEDOR: TIntegerField;
    QCabeceraFECHA_ALTA: TSQLTimeStampField;
    QCabeceraCUENTA_GASTOS: TStringField;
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
    DSQCabecera: TDataSource;
    QModoIVA: TFDQuery;
    QFormaPago: TFDQuery;
    QTerceros: TFDQuery;
    QTercerosTERCERO: TIntegerField;
    QTercerosNOMBRE_COMERCIAL: TStringField;
    QTercerosNOMBRE_R_SOCIAL: TStringField;
    QTercerosTIPO_RAZON: TStringField;
    QTercerosNIF: TStringField;
    QTercerosDIR_CLASE: TSmallintField;
    QTercerosDIR_TIPO: TStringField;
    QTercerosDIR_NOMBRE: TStringField;
    QTercerosDIR_NOMBRE_2: TStringField;
    QTercerosDIR_NOMBRE_3: TStringField;
    QTercerosDIR_NUMERO: TStringField;
    QTercerosDIR_BLOQUE_ESCALERA: TStringField;
    QTercerosDIR_PISO: TStringField;
    QTercerosDIR_PUERTA: TStringField;
    QTercerosDIR_LOCALIDAD: TStringField;
    QTercerosCOLONIA: TStringField;
    QTercerosDIR_DEFECTO: TSmallintField;
    QTercerosFECHA_ALTA: TSQLTimeStampField;
    QTercerosNOTAS: TMemoField;
    QTercerosTELEFONO01: TStringField;
    QTercerosTELEFONO02: TStringField;
    QTercerosTELEFAX: TStringField;
    QTercerosEMAIL: TStringField;
    QTercerosWEB: TStringField;
    QTercerosIMAGEN: TIntegerField;
    QTercerosCLIENTE_POTENCIAL: TSmallintField;
    QTercerosCODIGO_EDI: TStringField;
    QTercerosREGISTRO_MERCANTIL: TStringField;
    QTercerosTIT_LOCALIDAD: TStringField;
    QTercerosCODIGO_POSTAL: TStringField;
    QTercerosID_LOCAL: TIntegerField;
    QTercerosFECHA_NACIMIENTO: TSQLTimeStampField;
    QTercerosCARNET_APLICADOR: TStringField;
    QTercerosFECHA_VALIDEZ_CARNET_APLICADOR: TSQLTimeStampField;
    QTercerosLATITUD: TFloatField;
    QTercerosLONGITUD: TFloatField;
    QTercerosPAIS_TERCERO: TStringField;
    QTercerosTIPO_DOC_IDENT: TStringField;
    QTercerosPAIS_DIRECCION: TStringField;
    QTercerosPROVINCIA_DIRECCION: TStringField;
    QTercerosREGION_DIRECCION: TStringField;
    QTercerosPOBLACION_DIRECCION: TStringField;
    QTercerosDIRECCION: TSmallintField;
    QTercerosDIR_TRANSPORTISTA: TIntegerField;
    QTercerosDIRECCION_LITERAL: TMemoField;
    QTercerosDIRECCION_CODIGO_POSTAL: TStringField;
    QTercerosTITULO_REGION: TStringField;
    QTercerosTITULO_PROVINCIA: TStringField;
    QTercerosTITULO_POBLACION: TStringField;
    QTercerosTITULO_CODIGO_POSTAL: TStringField;
    QTercerosTITULO_PROVINCIA_LOC: TStringField;
    QTercerosCOMO_NOS_CONOCIERON: TIntegerField;
    FDUCabecera: TFDUpdateSQL;
    QCabeceraPROYECTO: TIntegerField;
    QCabeceraFACTORING: TSmallintField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraBeforeEdit(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure QCabeceraTERCEROChange(Sender: TField);
  private
    { Private declarations }
    cambiar: boolean;
    cuentaold: string;
  public
    { Public declarations }
    procedure FiltraProveedor(Filtro: string);
    procedure CambiarTercero(Tercero: integer);
    function DameConsultasReporte: TList<TFDQuery>;
  end;

var
  DMProveedores: TDMProveedores;
  SQLBase: TStrings;

implementation

uses UEntorno, UUtiles, Vcl.Controls;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMProveedores.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  with SQLBase do
  begin
    Add(' SELECT * FROM VER_PROVEEDORES_CUENTAS ');
    Add(' WHERE ');
    Add(FiltroEntorno('1110'));
  end;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM VER_PROVEEDORES_CUENTAS ');
    SQL.Add(' WHERE ');
    SQL.Add(FiltroEntorno('1110'));
    SQL.Add(' ORDER BY PROVEEDOR ');
    Open;
  end;

  cambiar := False;
end;

procedure TDMProveedores.FiltraProveedor(Filtro: string);
begin
  if (Filtro <> '') then
    with QCabecera do
    begin
      begin
        Close;
        SQL.Clear;
        SQL.Text := SQLBase.Text;
        SQL.Add(' AND ' + Filtro);
        SQL.Add(' ORDER BY PROVEEDOR ');
      end;
      Open;
    end;
end;

procedure TDMProveedores.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QModoIVA.Open;
  QFormaPago.Open;
  QTerceros.Open;
end;

procedure TDMProveedores.QCabeceraAfterPost(DataSet: TDataSet);
begin
  FiltraProveedor(' PROVEEDOR =' + QCabeceraPROVEEDOR.AsString);
end;

procedure TDMProveedores.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
  if MuestraMensaje('Confirmar', '¿Desea eliminar el proveedor ' + QCabeceraPROVEEDOR.AsString + ' ?', 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end;
end;

procedure TDMProveedores.QCabeceraBeforeEdit(DataSet: TDataSet);
begin
  cambiar := True;
  cuentaold := QCabeceraCUENTA.AsString;
end;

procedure TDMProveedores.QCabeceraBeforePost(DataSet: TDataSet);
var
  Semilla, Cuenta: string;
  Tipo: integer;
  Existe: boolean;
  Crea: boolean;
begin
  Tipo := QCabeceraTIPO.AsInteger;
  Semilla := DMMain.DameSemillaCuentaGestion(SemProveedores, Tipo);
  Cuenta := QCabeceraCUENTA.AsString;
  if (DataSet.State = dsInsert) then
    QCabeceraPROVEEDOR.AsInteger := DMMain.Contador_Libre('XPR', QCabeceraPROVEEDOR.AsInteger);

  if (Length(Cuenta) < Entorno.DigitosSub) or (Cuenta = '') then
  begin
    // Si en cuenta estan los primeros digitos de la cuenta, los utilizo como semilla
    if (Length(Cuenta + '.') = Length(Semilla)) then
      Semilla := Cuenta + '.';

    Cuenta := ExpandirCadena(Semilla + QCabeceraPROVEEDOR.AsString);
    // Si el interfijo es diferente del nro de cliente, utilizo solo los 3 primeros numeros de la semilla
    if (DMMain.EstadoKri(326) = 1) then
    begin
      if (StrToInt(Copy(Cuenta, Length(Cuenta) - Length(QCabeceraPROVEEDOR.AsString) + 1,
        Length(QCabeceraPROVEEDOR.AsString))) <> QCabeceraPROVEEDOR.AsInteger) then
        Cuenta := ExpandirCadena(Copy(Semilla, 1, 3) + '.' + QCabeceraPROVEEDOR.AsString);
    end;
  end;

  if (QCabeceraCUENTA.AsString <> Cuenta) then
    QCabeceraCUENTA.AsString := Cuenta;
  // cambiar := False;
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
          SQL.Text := 'EXECUTE PROCEDURE C_CUENTAS_GES_EXISTE(:EMPRESA, :EJERCICIO, :CANAL, :CUENTA, 1)';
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
      begin
         Crea := MuestraMensaje('Confirmar', _('La cuenta ya esta usada por otro proveedor, ¿quiere realmente crearlo?'), 'Cancelar',
        'Aceptar', 0) = 1;
      end;
    end;

    if not(Crea) then
      raise Exception.Create(_('El Proveedor no ha sido creado'));
  end;
end;

procedure TDMProveedores.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraFORMA_PAGO.AsString := 'CON';
  QCabeceraMODO_IVA.AsInteger := DMMain.DameModoIVACanal;
  QCabeceraPAIS.AsString := Entorno.Pais;
  QCabeceraTIPO_IRPF.AsInteger := DMMain.DameMinIRPF;
  QCabeceraTIPO.AsInteger := 1;
  QCabeceraTercero.AsInteger := Entorno.Tercero;
  QCabeceraPORTES.AsInteger := 0;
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
  QCabeceraFecha_ISO9000.AsDateTime := Entorno.FechaTrabSH;
  cambiar := False;
  QCabeceraFACTURAR_SERIE.AsInteger := 0;
  QCabeceraSERIE_A_FACTURAR.AsString := Entorno.Serie;
  QCabeceraFACTURAR_ALMACEN.AsInteger := 0;
  QCabeceraISO9000.AsInteger := 0;
  QCabeceraINTRA.AsInteger := 0;
  QCabeceraINTRA_TRANS.AsInteger := 0;
  //Portes
  QCabeceraTIPO_PORTES.AsInteger := 0;
  QCabeceraPOR_PORTES.AsFloat := 0;
  QCabeceraI_PORTES.AsFloat := 0;
  QCabeceraCODIGO_INCOTERM.AsString := 'EXW';
  QCabeceraPAIS_C2.AsString := DMMain.DamePaisC2(Entorno.Pais);
  QCabeceraRECC.AsInteger := Entorno.RECC;

  QCabeceraCUENTA_GASTOS.AsString := '';
  QCabeceraCUENTA_DTOPP.AsString := DMMain.DameCuentaGestion(14);
  QCabeceraBANCO_PAGOS.AsInteger := 0;
  QCabeceraIMPORTE_MINIMO_PORTE.AsInteger := 0;
  QCabeceraPROYECTO.AsInteger := 0;
  QCabeceraFACTORING.AsInteger := 0;

  with DameQueryRO(nil,DMMain.DB) do
  begin
     try
        SQL.Text := 'SELECT FIRST 1 TIPO_NCF FROM Z_SYS_TIPO_NCF WHERE TIPO_DOCUMENTO = 1 AND DEFECTO = 1';
        Open;
        QCabeceraTIPO_NCF.AsInteger := FieldByName('TIPO_NCF').AsInteger;
     finally
        Free;
     end;
  end;

  with DameQueryRO(nil,DMMain.DB) do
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



procedure TDMProveedores.QCabeceraTERCEROChange(Sender: TField);
begin
   QCabeceraTITULO.AsString :=  DMMain.DameTitulo('SYS_TERCEROS', 'NOMBRE_R_SOCIAL', 'TERCERO', '', '',
    QCabeceraTERCERO.AsInteger);

  with DameQueryRO(nil, DMMain.DB) do
  begin
     try
        SQL.Add(' SELECT P.PAIS_C2 FROM SYS_TERCEROS_DIRECCIONES D ');
        SQL.Add(' JOIN SYS_LOCALIDADES L ON (D.ID_LOCAL = L.ID_LOCAL) ');
        SQL.Add(' JOIN SYS_PAISES P ON (P.PAIS = L.PAIS) ');
        SQL.Add(' WHERE ');
        SQL.Add(' D.TERCERO = :TERCERO AND ');
        SQL.Add(' D.DIR_DEFECTO = 1 ');
        ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
        Open;
        QCabeceraPAIS_C2.AsString := FieldByName('PAIS_C2').AsString;
     finally
        Free;
     end;
  end;
end;

procedure TDMProveedores.CambiarTercero(Tercero: integer);
begin
  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Text := SQLBase.Text;
    SQL.Add(' AND PROVEEDOR < -1 ');
    Open;
    append;
    FieldByName('TERCERO').AsInteger := Tercero;
  end;
end;



function TDMProveedores.DameConsultasReporte: TList<TFDQuery>;
begin
  Result := TList<TFDQuery>.Create;
  Result.Add(QCabecera);
  Result.Add(QTerceros);
end;

end.
