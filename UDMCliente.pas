unit UDMCliente;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, FireDAC.Stan.ExprFuncs, frxClass, frxDBSet,
{$IFDEF FASTREPORTDESIGNER}
  frCoreClasses,
{$ENDIF}
  System.Generics.Collections;

type
  TDMCliente = class(TDataModule)
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabecera: TFDQuery;
    QTarifa: TFDQuery;
    QFormaPago: TFDQuery;
    QModoIVA: TFDQuery;
    DSQAgentes: TDataSource;
    DSQCabecera: TDataSource;
    QAgentesMostrar: TFDQuery;
    SmallintField1: TSmallintField;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    CurrencyField1: TCurrencyField;
    IntegerField3: TIntegerField;
    DSQAgentesMostrar: TDataSource;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraCLIENTE: TIntegerField;
    QCabeceraTERCERO: TIntegerField;
    QCabeceraTARIFA: TStringField;
    QCabeceraFORMA_PAGO: TStringField;
    QCabeceraRIESGO_EMP: TFloatField;
    QCabeceraRIESGO_CYC: TFloatField;
    QCabeceraRIESGO_FACTOR: TFloatField;
    QCabeceraRIESGO_AUT: TFloatField;
    QCabeceraRIESGO_ACT: TFloatField;
    QCabeceraMODO_IVA: TSmallintField;
    QCabeceraDIA_PAGO_1: TSmallintField;
    QCabeceraDIA_PAGO_2: TSmallintField;
    QCabeceraDIA_PAGO_3: TSmallintField;
    QCabeceraDESCUENTO_PP: TCurrencyField;
    QCabeceraDESCUENTO_CIAL: TCurrencyField;
    QCabeceraAGENTE: TIntegerField;
    QCabeceraNOTAS: TMemoField;
    QCabeceraCUENTA: TStringField;
    QCabeceraTITULO: TStringField;
    QCabeceraPERFIL: TStringField;
    QCabeceraTIPO_IRPF: TSmallintField;
    QCabeceraPAIS: TStringField;
    QCabeceraTIPO: TSmallintField;
    QCabeceraPORTES: TSmallintField;
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraUSAR_ANTICIPOS: TSmallintField;
    QCabeceraSU_PROVEEDOR: TStringField;
    QCabeceraEVAL_FEB: TSmallintField;
    QCabeceraEVAL_FEB_SI: TSmallintField;
    QCabeceraMONEDA: TStringField;
    QCabeceraFINANCIACION: TSmallintField;
    QCabeceraFACTURAR_AGENTE: TSmallintField;
    QCabeceraFACTURAR_TRANSPORTISTA: TSmallintField;
    QCabeceraFACTURAR_REFERENCIA: TSmallintField;
    QCabeceraFACTURAR_DIRECCION: TSmallintField;
    QCabeceraFACTURAR_SERIE: TSmallintField;
    QCabeceraSERIE_A_FACTURAR: TStringField;
    QCabeceraALBARANAR_SERIE: TSmallintField;
    QCabeceraSERIE_A_ALBARANAR: TStringField;
    QCabeceraFACTURAR_ALMACEN: TSmallintField;
    QCabeceraTRANSPORTISTA: TIntegerField;
    QCabeceraFACTURA_DIRECCION_ADMTVA: TSmallintField;
    QCabeceraALBARAN_DIRECCION_ENVIO: TSmallintField;
    QCabeceraPOR_FINANCIACION: TCurrencyField;
    QCabeceraNO_ALB_FAC: TSmallintField;
    QCabeceraNO_VENTA_RIESGO: TSmallintField;
    QCabeceraSU_REFERENCIA: TStringField;
    QCabeceraRIESGO_FAC: TFloatField;
    QCabeceraRIESGO_ALB: TFloatField;
    QCabeceraRIESGO_CAR: TFloatField;
    QCabeceraRIESGO_REM: TFloatField;
    QCabeceraMOROSO: TSmallintField;
    QCabeceraCREDITO_Y_CAUCION: TSmallintField;
    QCabeceraNRO_EMPLEADOS: TIntegerField;
    QCabeceraFACTURACION_TOTAL: TFloatField;
    QCabeceraCONSUMO_MATERIAL: TFloatField;
    QCabeceraPROVEEDORES_HABITUALES: TStringField;
    QCabeceraRUTA: TIntegerField;
    QCabeceraRUTA_ORDEN: TIntegerField;
    QCabeceraCLIENTE_POTENCIAL: TSmallintField;
    QCabeceraTIPO_CLIENTE: TStringField;
    QCabeceraNO_CALC_DESC_KRI: TSmallintField;
    QCabeceraNO_AGRUPAR_PED_KRI: TSmallintField;
    QCabeceraPOTENCIAL_DE_COMPRA: TFloatField;
    QCabeceraNOTAS_FACTURACION_KRI: TMemoField;
    QCabeceraINTRA: TSmallintField;
    QCabeceraINTRA_TRANS: TSmallintField;
    QCabeceraFACTURAR_TARIFA: TSmallintField;
    QCabeceraPAIS_C2: TStringField;
    QCabeceraTIT_LOCALIDAD: TStringField;
    QCabeceraCODIGO_POSTAL: TStringField;
    QCabeceraCUENTA_DTOPP: TStringField;
    QCabeceraCUENTA_DTOCIAL: TStringField;
    QCabeceraCUENTA_IRPF: TStringField;
    QCabeceraDIAS_ENTREGA: TIntegerField;
    QCabeceraIDIOMA: TStringField;
    QCabeceraAPLICAR_PTO_VERDE: TSmallintField;
    QCabeceraCOD_CREDITO_Y_CAUCION: TIntegerField;
    QCabeceraFACTURAS_POR_EMAIL_KRI: TSmallintField;
    QCabeceraTIPO_PORTES: TSmallintField;
    QCabeceraPOR_PORTES: TFloatField;
    QCabeceraI_PORTES: TFloatField;
    QCabeceraRANGO: TIntegerField;
    QCabeceraINDICE: TIntegerField;
    QCabeceraFRECUENCIA: TIntegerField;
    QCabeceraZONA: TStringField;
    QCabeceraTITULO_ZONA: TStringField;
    QCabeceraPROTOCOLO: TStringField;
    QCabeceraBLOQUEO: TSmallintField;
    QCabeceraMOTIVO_BLOQUEO: TStringField;
    QCabeceraCODIGO_INCOTERM: TStringField;
    QCabeceraDIR_DEFECTO_VENTAS: TSmallintField;
    QCabeceraDIRECCION_DEFECTO: TSmallintField;
    QCabeceraDIR_COMPLETA_N: TStringField;
    QCabeceraFECHA_ENTREGA_X_STOCK: TSmallintField;
    QCabeceraSIN_DESCUENTOS: TSmallintField;
    QCabeceraUTILIZA_F_PAGO_ALTERNATIVA: TSmallintField;
    QCabeceraBAJA: TSmallintField;
    QCabeceraFECHA_BAJA: TSQLTimeStampField;
    QCabeceraMOTIVO_BAJA: TStringField;
    QCabeceraTELEFONO: TStringField;
    QCabeceraTELEFONO02: TStringField;
    QCabeceraTELEFAX: TStringField;
    QCabeceraTIPO_NCF: TSmallintField;
    QCabeceraCUENTA_COMPRA: TStringField;
    QCabeceraCUENTA_VENTA: TStringField;
    QCabeceraDTO_CIAL_LINEA: TCurrencyField;
    QCabeceraDTO_CIAL_LINEA_2: TCurrencyField;
    QCabeceraDTO_CIAL_LINEA_3: TCurrencyField;
    QCabeceraFEC_PROP_CREDITO_Y_CAUCION: TSQLTimeStampField;
    QCabeceraRECC: TSmallintField;
    QCabeceraEXPORTAR: TSmallintField;
    QCabeceraBANCO_PAGOS: TIntegerField;
    QCabeceraPEDIDO_VALORADO: TSmallintField;
    QCabeceraALBARAN_VALORADO: TSmallintField;
    QCabeceraPERIODO_FACTURACION: TStringField;
    QCabeceraCLIENTE_PADRE: TIntegerField;
    QCabeceraGRUPO_CUENTAS: TIntegerField;
    QCabeceraTIPO_DOC_IDENT: TStringField;
    QCabeceraNIF: TStringField;
    QCabeceraSEPARAR_DTO_CIAL: TSmallintField;
    QCabeceraID_CLIENTE: TIntegerField;
    QCabeceraDIA_SEMANA_PAGO: TStringField;
    QCabeceraCATEGORIA: TStringField;
    QCabeceraCANAL_DST_PEC: TSmallintField;
    QCabeceraSERIE_DST_PEC: TStringField;
    QCabeceraTIPO_DST_PEC: TStringField;
    QCabeceraIMPORTE_MINIMO_PORTE: TFloatField;
    QCabeceraFECHA_ALTA: TSQLTimeStampField;
    QCabeceraNO_AGRUPAR_ALBARANES: TSmallintField;
    QCabeceraEMAIL: TStringField;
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
    FDUCabecera: TFDUpdateSQL;
    QCabeceraPAIS_TERCERO: TStringField;
    QCabeceraPROYECTO: TIntegerField;
    QCabeceraGIRO_CLIENTE: TStringField;
    QCabeceraENTRADA: TIntegerField;
    QCabeceraTituloAgente: TStringField;
    QRedes: TFDQuery;
    QRedesTERCERO: TIntegerField;
    QRedesROL: TStringField;
    QRedesID_RED_SOCIAL: TIntegerField;
    QRedesNOMBRE: TStringField;
    QRedesHANDLE: TStringField;
    QRedesURL_BASE: TStringField;
    QRedesRED_SOCIAL_ACTIVA: TSmallintField;
    QRedesURL: TStringField;
    QAgentes: TFDQuery;
    QAgentesEMPRESA: TSmallintField;
    QAgentesAGENTE: TIntegerField;
    QAgentesTERCERO: TIntegerField;
    QAgentesTITULO: TStringField;
    QAgentesCOMISION: TCurrencyField;
    QAgentesID_AGENTE: TIntegerField;
    FDURedes: TFDUpdateSQL;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure QCabeceraTIPOChange(Sender: TField);
    procedure QCabeceraBeforeEdit(DataSet: TDataSet);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
    procedure QCabeceraTERCEROChange(Sender: TField);
    procedure QCabeceraAfterPost(DataSet: TDataSet);
    procedure QRedesNewRecord(DataSet: TDataSet);
    procedure QRedesID_RED_SOCIALChange(Sender: TField);
  private
    { Private declarations }
    TransportistaDefecto: Integer;
    Cambiar: boolean;
    cuentaold: string;
    Ruta_old: Integer;
    RutaOrden_old: Integer;
  public
    { Public declarations }
    procedure FiltraCliente(Filtro: string);
    procedure CambiarTercero(Tercero: Integer);
    function DameConsultasReporte: TList<TFDQuery>;
  end;

var
  DMCliente: TDMCliente;
  SQLBase: TStrings;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMMain, UEntorno, UUtiles, Dialogs, Vcl.Controls, UFMMain;
{$R *.dfm}

procedure TDMCliente.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  with SQLBase do
  begin
    Add(' SELECT * FROM VER_CLIENTES_CUENTAS ');
    Add(' WHERE ');
    Add(FiltroEntorno('1110'));
  end;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM VER_CLIENTES_CUENTAS ');
    SQL.Add(' WHERE ');
    SQL.Add(FiltroEntorno('1110'));
    SQL.Add(' ORDER BY CLIENTE ');
    Open;
  end;

  with QTarifa do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT TARIFA, TITULO FROM ART_TARIFAS_C ');
    SQL.Add(' WHERE ');
    SQL.Add(FiltroEntorno('1000'));
    SQL.Add(' AND ACTIVA=1 ');
    SQL.Add(' ORDER BY TARIFA ');
    Open;
  end;

  with QFormaPago do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT FORMA, TITULO FROM VER_FORMAS_PAGO_EMP ');
    SQL.Add(' WHERE ');
    SQL.Add(FiltroEntorno('1110'));
    SQL.Add(' ORDER BY FORMA ');
    Open;
  end;

  with QModoIVA do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT MODO, TITULO FROM SYS_MODO_IVA ');
    SQL.Add(' ORDER BY MODO ');
    Open;
  end;

  TransportistaDefecto := StrToIntDef(LeeParametro('CLITRAN001'), 0);
  if (TransportistaDefecto = 0) then
  begin
    with DameQueryRO(nil, DMMain.DB) do
    begin
      try
        SQL.Text := 'SELECT MIN(TRANSPORTISTA) FROM VER_TRANSPORTISTAS WHERE EMPRESA = :EMPRESA ';
        ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
        Open;
        TransportistaDefecto := FieldByName('MIN').AsInteger;
      finally
        Free;
      end;
    end;
  end;
end;

procedure TDMCliente.FiltraCliente(Filtro: string);
begin
  if (Filtro <> '') then
    with QCabecera do
    begin
      begin
        Close;
        SQL.Clear;
        SQL.Text := SQLBase.Text;
        SQL.Add(' AND ' + Filtro);
        SQL.Add(' ORDER BY CLIENTE ');
      end;
      Open;
    end;
end;

procedure TDMCliente.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QAgentes.Open;
  QAgentesMostrar.Open;
  QRedes.open;
end;

procedure TDMCliente.QCabeceraAfterPost(DataSet: TDataSet);
begin
  FiltraCliente(' CLIENTE =' + QCabeceraCLIENTE.AsString);
end;

procedure TDMCliente.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
  if MuestraMensaje('Confirmar', '¿Desea eliminar el cliente ' + QCabeceraCLIENTE.AsString + ' ?', 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end;
end;

procedure TDMCliente.QCabeceraBeforeEdit(DataSet: TDataSet);
begin
  Cambiar := True;
  cuentaold := QCabeceraCUENTA.AsString;
  Ruta_old := QCabeceraRUTA.AsInteger;
  RutaOrden_old := QCabeceraRUTA_ORDEN.AsInteger;
end;

procedure TDMCliente.QCabeceraBeforePost(DataSet: TDataSet);
var
  Semilla, Cuenta: string;
  Tipo: Integer;
  Existe: boolean;
  Crea: boolean;
begin
  Tipo := QCabeceraTIPO.AsInteger;
  Semilla := DMMain.DameSemillaCuentaGestion(SemClientes, Tipo);
  Cuenta := QCabeceraCUENTA.AsString;

  if ((DataSet.State = dsInsert) and (QCabeceraCLIENTE.AsInteger = 0)) then
    QCabeceraCLIENTE.AsInteger := DMMain.Contador_E('XCL');

  // Si la cuenta está vacía o son solo los primeros dígitos
  if (Length(Cuenta) < Entorno.DigitosSub) or (Cuenta = '') then
  begin
    // Si en cuenta estan los primeros dígitos de la cuenta, los utilizo como semilla
    if (Length(Cuenta + '.') = Length(Semilla)) then
      Semilla := Cuenta + '.';

    Cuenta := ExpandirCadena(Semilla + QCabeceraCLIENTE.AsString);
    // ... resto del código ...
  end
  else
  begin
    // Si 1, no verifica que la cuenta empiece por la semilla.
    if (DMMain.EstadoKri(325) <> 1) then
    begin
      if ((Copy(Cuenta, 1, Length(Semilla) - 1)) <> (Copy(Semilla, 1, Length(Semilla) - 1))) then
        raise Exception.Create(_('La cuenta introducida no es correcta'));
    end;
  end;

  QCabeceraCUENTA.AsString := Cuenta;
  Cambiar := False;

  // IMPORTANTE: Añade validaciones con mensajes antes de las excepciones
  if (Length(Cuenta) > Entorno.DigitosSub) then
  begin
    ShowMessage('Error: La cuenta generada excede de la estructura contable actual');
    Abort; // Usa Abort en lugar de Exception.Create
  end;

  if (Length(Cuenta) < Entorno.DigitosSub) then
  begin
    ShowMessage('Error: La cuenta generada tiene menos dígitos que la estructura contable actual');
    Abort;
  end;

  // Control de que la cuenta ya existe
  if (DataSet.State = dsInsert) then
    cuentaold := '';

  if (cuentaold <> QCabeceraCUENTA.AsString) then
  begin
    Crea := True;
    Existe := (DMMain.DameTituloCuenta(QCabeceraCUENTA.AsString) > '');

    if (Existe) and (LeeParametro('CLICUEN000') = '') then
    begin
      Crea := MuestraMensaje('Confirmar', _('La cuenta ya existe, ¿quiere realmente utilizarla?'), 'Cancelar',
        'Aceptar', 0) = 1
    end;

    if (Crea) then
    begin
      with DameQueryRW(nil, DMMain.DB) do
      begin
        try
          SQL.Text := 'EXECUTE PROCEDURE C_CUENTAS_GES_EXISTE(:EMPRESA, :EJERCICIO, :CANAL, :CUENTA, 0)';
          ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
          ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
          ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
          ParamByName('CUENTA').AsString := QCabeceraCUENTA.AsString;
          ExecSQL;
          Open;
          Existe := (FieldByName('EXISTE').AsInteger >= 1);
          Transaction.Commit;
        finally
          Free;
        end;
      end;

      if (Existe) and (LeeParametro('CLICUEN000') = '') then
      begin
        Crea := MuestraMensaje('Confirmar', _('La cuenta ya esta usada por otro cliente, ¿quiere realmente crearlo?'),
          'Cancelar', 'Aceptar', 0) = 1;
        if not Crea then
        begin
          ShowMessage('Error: La cuenta ya está siendo utilizada por otro cliente');
          Abort;
        end;
      end;
    end;

    if not(Crea) then
    begin
      ShowMessage('Error: El Cliente no ha sido creado');
      Abort; // Usa Abort en lugar de Exception.Create
    end;
  end;

  QCabeceraENTRADA.AsInteger := Entorno.Entrada;
end;

procedure TDMCliente.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloAgente.AsString := DMMain.DameTitulo('VER_AGENTES', 'TITULO', 'AGENTE', '1000', '',
    QCabeceraAGENTE.AsString);
end;

procedure TDMCliente.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraEMPRESA.AsInteger := Entorno.Empresa;
  QCabeceraEJERCICIO.AsInteger := Entorno.Ejercicio;
  QCabeceraCANAL.AsInteger := Entorno.Canal;
  QCabeceraFORMA_PAGO.AsString := LeeParametro('CLIFPAG001'); // 'CON';
  QCabeceraTARIFA.AsString := Entorno.TarifaDefecto;
  QCabeceraMODO_IVA.AsInteger := DMMain.DameModoIVACanal;
  // QCabeceraPERFIL.AsString := Entorno.Perfil;
  QCabeceraPAIS.AsString := Entorno.Pais;
  QCabeceraTIPO_IRPF.AsInteger := DMMain.DameMinIRPF;
  if (DMMain.DameRestriccionAgenteUsuario(Entorno.IdUsuario)) then
    QCabeceraAGENTE.AsInteger := DMMain.DameAgenteUsuario(Entorno.IdUsuario)
  else
    QCabeceraAGENTE.AsInteger := 1;
  QCabeceraTIPO.AsInteger := 1;
  QCabeceraTERCERO.AsInteger := Entorno.Tercero;
  QCabeceraPORTES.AsInteger := StrToIntDef(LeeParametro('CLIPORT001'), 0); // 0;
  // Rep. Dominicana no utilizará anticipos
  if ((Entorno.Pais = 'DOM') or (Entorno.Pais = 'USA')) then
    QCabeceraUSAR_ANTICIPOS.AsInteger := 0
  else
    QCabeceraUSAR_ANTICIPOS.AsInteger := 1;
  QCabeceraEVAL_FEB.AsInteger := 1; { dji lrk kri }
  QCabeceraEVAL_FEB_SI.AsInteger := 1; { dji lrk kri }
  QCabeceraFINANCIACION.AsInteger := 0;
  QCabeceraMONEDA.AsString := Entorno.Moneda;
  QCabeceraFACTURAR_DIRECCION.AsInteger := StrToIntDef(LeeParametro('CLIFDIR001'), 1); // 1;
  QCabeceraFACTURAR_AGENTE.AsInteger := StrToIntDef(LeeParametro('CLIFAGE001'), 1); // 1;
  QCabeceraFACTURAR_TRANSPORTISTA.AsInteger := StrToIntDef(LeeParametro('CLIFTRA001'), 1); // 1;
  QCabeceraFACTURAR_REFERENCIA.AsInteger := StrToIntDef(LeeParametro('CLIFREF001'), 1); // 0;
  QCabeceraFACTURAR_ALMACEN.AsInteger := 0;
  QCabeceraFACTURAR_TARIFA.AsInteger := StrToIntDef(LeeParametro('CLIFTAR001'), 1); // 1;
  QCabeceraPOR_FINANCIACION.AsFloat := 0;
  QCabeceraNO_VENTA_RIESGO.AsInteger := StrToIntDef(LeeParametro('CLIFRIE001'), 1); // 1;
  QCabeceraNO_AGRUPAR_PED_KRI.AsInteger := 0;
  QCabeceraFACTURA_DIRECCION_ADMTVA.AsInteger := 1;
  QCabeceraMOROSO.AsInteger := 0;
  QCabeceraCLIENTE_POTENCIAL.AsInteger := 0;
  QCabeceraCREDITO_Y_CAUCION.AsInteger := 0;
  QCabeceraAPLICAR_PTO_VERDE.AsInteger := 0;
  QCabeceraRIESGO_FACTOR.AsFloat := 1;
  QCabeceraSIN_DESCUENTOS.AsInteger := 0;
  QCabeceraINTRA.AsInteger := 0;
  QCabeceraINTRA_TRANS.AsInteger := 0;
  QCabeceraCODIGO_INCOTERM.AsString := 'EXW';
  QCabeceraUTILIZA_F_PAGO_ALTERNATIVA.AsInteger := 0;
  QCabeceraSIN_DESCUENTOS.AsInteger := 0;
  // QCabeceraRECC.AsInteger := Entorno.RECC;
  QCabeceraEXPORTAR.AsInteger := 0;
  QCabeceraPERIODO_FACTURACION.AsString := '00';
  QCabeceraCLIENTE_PADRE.AsInteger := 0;
  QCabeceraGRUPO_CUENTAS.AsInteger := 0;
  QCabeceraCANAL_DST_PEC.AsInteger := 0;
  QCabeceraSERIE_DST_PEC.AsString := '';
  QCabeceraTIPO_DST_PEC.AsString := '';
  QCabeceraIMPORTE_MINIMO_PORTE.AsFloat := 0;
  QCabeceraALBARAN_VALORADO.AsInteger := BoolToInt(LeeParametro('CLIAVAL000') = 'S');
  QCabeceraPEDIDO_VALORADO.AsInteger := BoolToInt(LeeParametro('CLIPVAL000') = 'S');
  QCabeceraRUTA.AsInteger := 0;
  QCabeceraRUTA_ORDEN.AsInteger := 0;
  QCabeceraFACTURAS_POR_EMAIL_KRI.AsInteger := BoolToInt(LeeParametro('CLIEMLF000') = 'S');
  QCabeceraPROYECTO.AsInteger := 0;
  QCabeceraNO_AGRUPAR_ALBARANES.AsInteger := BoolToInt(LeeParametro('CLINAGA001') = 'S');

  // Portes
  QCabeceraTIPO_PORTES.AsInteger := DMMain.EstadoKri(508);
  QCabeceraI_PORTES.AsFloat := 0;
  QCabeceraPOR_PORTES.AsFloat := 0;
  QCabeceraBANCO_PAGOS.AsInteger := 0;
  // Cambiar := False;

  QCabeceraTRANSPORTISTA.AsInteger := TransportistaDefecto;

  QCabeceraPAIS_C2.AsString := DMMain.DamePaisC2(Entorno.Pais);
  QCabeceraCUENTA_DTOPP.AsString := DMMain.DameCuentaGestion(15, 1);
  QCabeceraCUENTA_DTOCIAL.AsString := DMMain.DameCuentaGestion(25);
  QCabeceraCUENTA.AsString := LeeParametro('CLICUEN000');

  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT ZONA FROM SYS_ZONAS WHERE DEFECTO=1';
      Open;
      QCabeceraZONA.AsString := FieldByName('ZONA').AsString;
    finally
      Free;
    end;
  end;

  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT FIRST 1 TIPO_NCF FROM Z_SYS_TIPO_NCF WHERE TIPO_DOCUMENTO = 2 AND DEFECTO = 1';
      Open;
      QCabeceraTIPO_NCF.AsInteger := FieldByName('TIPO_NCF').AsInteger;
    finally
      Free;
    end;
  end;

  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT IDIOMA FROM SYS_IDIOMAS WHERE DEFECTO = 1';
      Open;
      QCabeceraIDIOMA.AsString := FieldByName('IDIOMA').AsString;
    finally
      Free;
    end;
  end;

  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT CTA_COMPRAS, CTA_VENTAS FROM DAME_CUENTAS_COMPRA_VENTA (:EMPRESA, :EJERCICIO, :CANAL)';
      ParamByName('EMPRESA').AsInteger := QCabeceraEMPRESA.AsInteger;
      ParamByName('EJERCICIO').AsInteger := QCabeceraEJERCICIO.AsInteger;
      ParamByName('CANAL').AsInteger := QCabeceraCANAL.AsInteger;
      Open;
      QCabeceraCUENTA_COMPRA.AsString := FieldByName('CTA_COMPRAS').AsString;
      QCabeceraCUENTA_VENTA.AsString := FieldByName('CTA_VENTAS').AsString;
    finally
      Free;
    end;
  end;

  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Add(' SELECT SEPARAR_DTO_CIAL FROM SYS_EMPRESAS ');
      SQL.Add(' WHERE EMPRESA = :EMPRESA ');
      ParamByName('EMPRESA').AsInteger := Entorno.Empresa;
      Open;
      QCabeceraSEPARAR_DTO_CIAL.AsInteger := FieldByName('SEPARAR_DTO_CIAL').AsInteger;
    finally
      Free;
    end;
  end;

  RellenaNulos(QCabecera, []);

end;

procedure TDMCliente.QCabeceraTERCEROChange(Sender: TField);
begin
  QCabeceraTITULO.AsString := DMMain.DameTitulo('SYS_TERCEROS', 'NOMBRE_R_SOCIAL', 'TERCERO', '', '',
    QCabeceraTERCERO.AsInteger);

  with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Add(' SELECT P.PAIS_C2 ');
      SQL.Add(' FROM SYS_TERCEROS_DIRECCIONES D ');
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

procedure TDMCliente.QCabeceraTIPOChange(Sender: TField);
begin
  if Cambiar then
    QCabeceraCUENTA.AsString := LeeParametro('CLICUEN000');
end;

procedure TDMCliente.QRedesID_RED_SOCIALChange(Sender: TField);
begin
  QRedesNOMBRE.AsString := DMMain.DameTitulo('SYS_REDES_SOCIALES','NOMBRE','ID_RED_SOCIAL','','',QRedesID_RED_SOCIAL.AsInteger);
end;

procedure TDMCliente.QRedesNewRecord(DataSet: TDataSet);
begin
  QRedesTERCERO.AsInteger := QCabeceraTERCERO.AsInteger;
  QRedesROL.AsString := 'CLI';
  QRedesURL.AsString := '';
end;

procedure TDMCliente.CambiarTercero(Tercero: Integer);
begin
  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Text := SQLBase.Text;
    SQL.Add(' AND CLIENTE = 0 ');
    Open;
    append;
    FieldByName('TERCERO').AsInteger := Tercero;
  end;
end;

function TDMCliente.DameConsultasReporte: TList<TFDQuery>;
begin
  Result := TList<TFDQuery>.Create;
  Result.Add(QCabecera);
end;

end.
