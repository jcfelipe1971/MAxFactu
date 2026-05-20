unit UDMTerceros;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client, Data.DB,
  FireDAC.Comp.DataSet,
  {$IFDEF FASTREPORTDESIGNER}
  frCoreClasses,
  {$ENDIF}
  frxClass, frxDBSet, System.Generics.Collections;

type
  TDMTerceros = class(TDataModule)
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QTarifa: TFDQuery;
    QPaises: TFDQuery;
    DSQPaisesMostrar: TDataSource;
    QPaisesMostrar: TFDQuery;
    DSQCabecera: TDataSource;
    DSQPaises: TDataSource;
    DSQDirecciones: TDataSource;
    DSQClaseDireccion: TDataSource;
    QClaseDireccion: TFDQuery;
    QClaseDireccionCLASE: TSmallintField;
    QClaseDireccionTITULO: TStringField;
    QDirecciones: TFDQuery;
    DSQContactos: TDataSource;
    QContactos: TFDQuery;
    QContactosTERCERO: TIntegerField;
    QContactosCONTACTO: TSmallintField;
    QContactosNOMBRE: TStringField;
    QContactosAPELLIDOS: TStringField;
    QContactosMOVIL: TStringField;
    QContactosTELEFONO: TStringField;
    QContactosFAX: TStringField;
    QContactosEXTENSION: TStringField;
    QContactosCORREO: TStringField;
    QContactosNOTAS: TMemoField;
    QContactosAGENTE: TIntegerField;
    QContactosZONA: TStringField;
    QContactosDIRECCION: TSmallintField;
    QContactosPADRE: TSmallintField;
    QContactosDEPARTAMENTO: TStringField;
    QContactosULT_MODIFICACION: TSQLTimeStampField;
    QContactosID_FORCEMANAGER: TIntegerField;
    QContactosEMAIL_OFC: TSmallintField;
    QContactosEMAIL_PEC: TSmallintField;
    QContactosEMAIL_ALB: TSmallintField;
    QContactosEMAIL_FAC: TSmallintField;
    QContactosEMAIL_OFP: TSmallintField;
    QContactosEMAIL_OCP: TSmallintField;
    QContactosEMAIL_PEP: TSmallintField;
    QContactosEMAIL_ALP: TSmallintField;
    QContactosEMAIL_FAP: TSmallintField;
    QContactosEMAIL_FCR: TSmallintField;
    QContactosENTRADA: TIntegerField;
    QContactosID_USUARIO_WEB: TIntegerField;
    DSSyS_Imagenes: TDataSource;
    QCabecera: TFDQuery;
    QCabeceraTERCERO: TIntegerField;
    QCabeceraNOMBRE_COMERCIAL: TStringField;
    QCabeceraNOMBRE_R_SOCIAL: TStringField;
    QCabeceraTIPO_RAZON: TStringField;
    QCabeceraNIF: TStringField;
    QCabeceraDIR_CLASE: TSmallintField;
    QCabeceraDIR_TIPO: TStringField;
    QCabeceraDIR_NOMBRE: TStringField;
    QCabeceraDIR_NOMBRE_2: TStringField;
    QCabeceraDIR_NOMBRE_3: TStringField;
    QCabeceraDIR_NUMERO: TStringField;
    QCabeceraDIR_BLOQUE_ESCALERA: TStringField;
    QCabeceraDIR_PISO: TStringField;
    QCabeceraDIR_PUERTA: TStringField;
    QCabeceraDIR_LOCALIDAD: TStringField;
    QCabeceraCOLONIA: TStringField;
    QCabeceraDIR_DEFECTO: TSmallintField;
    QCabeceraFECHA_ALTA: TSQLTimeStampField;
    QCabeceraNOTAS: TMemoField;
    QCabeceraTELEFONO01: TStringField;
    QCabeceraTELEFONO02: TStringField;
    QCabeceraTELEFAX: TStringField;
    QCabeceraEMAIL: TStringField;
    QCabeceraWEB: TStringField;
    QCabeceraIMAGEN: TIntegerField;
    QCabeceraCLIENTE_POTENCIAL: TSmallintField;
    QCabeceraCODIGO_EDI: TStringField;
    QCabeceraREGISTRO_MERCANTIL: TStringField;
    QCabeceraTIT_LOCALIDAD: TStringField;
    QCabeceraCODIGO_POSTAL: TStringField;
    QCabeceraID_LOCAL: TIntegerField;
    QCabeceraFECHA_NACIMIENTO: TSQLTimeStampField;
    QCabeceraCARNET_APLICADOR: TStringField;
    QCabeceraFECHA_VALIDEZ_CARNET_APLICADOR: TSQLTimeStampField;
    QCabeceraLATITUD: TFloatField;
    QCabeceraLONGITUD: TFloatField;
    QCabeceraPAIS_TERCERO: TStringField;
    QCabeceraTIPO_DOC_IDENT: TStringField;
    QCabeceraPAIS_DIRECCION: TStringField;
    QCabeceraPROVINCIA_DIRECCION: TStringField;
    QCabeceraREGION_DIRECCION: TStringField;
    QCabeceraPOBLACION_DIRECCION: TStringField;
    QCabeceraDIRECCION: TSmallintField;
    QCabeceraDIR_TRANSPORTISTA: TIntegerField;
    QCabeceraDIRECCION_LITERAL: TMemoField;
    QCabeceraDIRECCION_CODIGO_POSTAL: TStringField;
    QCabeceraTITULO_REGION: TStringField;
    QCabeceraTITULO_PROVINCIA: TStringField;
    QCabeceraTITULO_POBLACION: TStringField;
    QCabeceraTITULO_CODIGO_POSTAL: TStringField;
    QCabeceraTITULO_PROVINCIA_LOC: TStringField;
    SyS_Imagenes: TFDQuery;
    FDUCabecera: TFDUpdateSQL;
    QCabeceraCOMO_NOS_CONOCIERON: TIntegerField;
    xLoc_t: TFDQuery;
    xLoc_tLOCALIDAD: TStringField;
    xLoc_tPAIS: TStringField;
    xLoc_tCODPOSTAL: TStringField;
    xLoc_tTITULO: TStringField;
    xLoc_tPROVINCIA: TStringField;
    xLoc_tID_LOCAL: TIntegerField;
    xLoc_tC_PAIS: TStringField;
    FDUDirecciones: TFDUpdateSQL;
    QDireccionesTERCERO: TIntegerField;
    QDireccionesDIRECCION: TSmallintField;
    QDireccionesDIR_TIPO: TStringField;
    QDireccionesDIR_NOMBRE: TStringField;
    QDireccionesDIR_NOMBRE_2: TStringField;
    QDireccionesDIR_NUMERO: TStringField;
    QDireccionesDIR_BLOQUE_ESCALERA: TStringField;
    QDireccionesDIR_PISO: TStringField;
    QDireccionesDIR_PUERTA: TStringField;
    QDireccionesDIR_LOCALIDAD: TStringField;
    QDireccionesDIR_CLASE: TSmallintField;
    QDireccionesDIR_TELEFONO01: TStringField;
    QDireccionesDIR_TELEFONO02: TStringField;
    QDireccionesDIR_TELEFAX: TStringField;
    QDireccionesCODIGO_EDI: TStringField;
    QDireccionesDIR_DEFECTO: TSmallintField;
    QDireccionesID_LOCAL: TIntegerField;
    QDireccionesULT_MODIFICACION: TSQLTimeStampField;
    QDireccionesDIR_TRANSPORTISTA: TIntegerField;
    QDireccionesCOLONIA: TStringField;
    QDireccionesDIR_NOMBRE_3: TStringField;
    QDireccionesACTIVO: TSmallintField;
    QDireccionesID_FORCEMANAGER: TIntegerField;
    QDireccionesDIR_COMPLETA: TStringField;
    QDireccionesDIR_COMPLETA_N: TStringField;
    QDireccionesNOTAS: TMemoField;
    QDireccionesBANCO: TSmallintField;
    QDireccionesPOBLACION: TStringField;
    QDireccionesREGION: TStringField;
    QDireccionesCODIGO_POSTAL: TStringField;
    QDireccionesID_CODIGO_POSTAL: TIntegerField;
    QDireccionesLATITUD: TFloatField;
    QDireccionesLONGITUD: TFloatField;
    QDireccionesPAIS_DIRECCION: TStringField;
    QDireccionesDIRECCION_LITERAL: TMemoField;
    QDireccionesPROVINCIA: TStringField;
    QDireccionesHORARIO: TStringField;
    QDireccionesMEDIOS: TStringField;
    QDireccionesDIR_CORREO: TStringField;
    QDireccionesDIR_CONTACTO: TStringField;
    QDireccionesTITULO_POBLACION: TStringField;
    QDireccionesTITULO_PROVINCIA: TStringField;
    QDireccionesTITULO_PAIS: TStringField;
    QDireccionesTITULO_COD_POSTAL: TStringField;
    QDireccionesTIT_LOCALIDAD: TStringField;
    QDireccionesTIT_PROVINCIA_LOC: TStringField;
    QDireccionesTituloCLase: TStringField;
    FDUContactos: TFDUpdateSQL;
    xLoc_D: TFDQuery;
    xLoc_DLOCALIDAD: TStringField;
    xLoc_DPAIS: TStringField;
    xLoc_DCODPOSTAL: TStringField;
    xLoc_DTITULO: TStringField;
    xLoc_DPROVINCIA: TStringField;
    xLoc_DC_PAIS: TStringField;
    xLoc_DID_LOCAL: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    function CodigosAuxiliares(Modo: smallint): integer;
    procedure QContactosBeforePost(DataSet: TDataSet);
    procedure QContactosNewRecord(DataSet: TDataSet);
    procedure CargaImagen;
    procedure QCabeceraAfterScroll(DataSet: TDataSet);
    procedure QCabeceraBeforeDelete(DataSet: TDataSet);
    procedure QCabeceraNewRecord(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
    procedure CheckDuplicateNif;
    procedure QDireccionesAfterPost(DataSet: TDataSet);
    procedure QDireccionesCalcFields(DataSet: TDataSet);
    procedure QDireccionesNewRecord(DataSet: TDataSet);
    procedure QDireccionesBeforePost(DataSet: TDataSet);
    procedure QDireccionesAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
     nombreold: string;
     nifold: string;
  public
    { Public declarations }
    function DameConsultasReporte:TList<TFDQuery>;
    procedure Filtra(Filtro: string);

  end;

const
  mc_Bancos = 1;
  mc_Contactos = 2;
  mc_Direcciones = 3;

var
  DMTerceros: TDMTerceros;
  SQLBase : TStrings;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMMain, UEntorno, UUtiles,Vcl.Controls;

{$R *.dfm}

procedure TDMTerceros.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;
  SQLBase.Text := ' SELECT * FROM VER_TERCEROS_EDICION ';

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL :=  SQLBase;
    SQL.Add(' ORDER BY TERCERO ');
    Open;
  end;
end;

procedure TDMTerceros.Filtra(Filtro: string);
begin
  if (Filtro <> '') then
    with QCabecera do
    begin
      begin
        Close;
        SQL.Clear;
        SQL.Text := SQLBase.Text;
        SQL.Add(' WHERE ' + Filtro);
        SQL.Add(' ORDER BY TERCERO ');
      end;
      Open;
    end;
end;

procedure TDMTerceros.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QPaisesMostrar.Open;
  QPaises.Open;
  QDirecciones.Open;
  QClaseDireccion.Open;
  QContactos.Open;
  CargaImagen;
end;

procedure TDMTerceros.QCabeceraAfterScroll(DataSet: TDataSet);
begin
  CargaImagen;
end;

procedure TDMTerceros.QCabeceraBeforeDelete(DataSet: TDataSet);
begin
    if MuestraMensaje('Confirmar', '¿Desea eliminar el tercero ' + QCabeceraTERCERO.AsString + ' ?', 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
  begin
    Abort
  end;
end;

procedure TDMTerceros.CheckDuplicateNif;
var
  Duplicado : boolean;
begin
   with DameQueryRO(Self, DMMain.DB) do
  begin
    try
      SQL.Text := 'SELECT COUNT(*) FROM SYS_TERCEROS WHERE NIF = :NIF';
      ParamByName('NIF').AsString := QCabeceraNIF.AsString;
      open;
      Duplicado := (FieldByName('COUNT').AsInteger > 0);
    finally
      Free;
    end;
  end;

  if (Duplicado) then
  begin
    if MuestraMensaje('Confirmar',_('El numero de identificacion esta siendo utilizado por otro Tercero, ¿desea continuar?'), 'Cancelar',
    'Aceptar', 0) = mrCancel then // 1 = Aceptar 2- Cancelar
       raise Exception.Create(_('Proceda a modificar el NIF'));
  end;
end;

procedure TDMTerceros.QCabeceraBeforePost(DataSet: TDataSet);
var
  MensajeError : string;
  Valido : boolean;
begin
  if (DataSet.State = dsInsert) then
  begin
     nombreold := QCabeceraNOMBRE_R_SOCIAL.AsString;
     nifold := QCabeceraNIF.AsString;
  end;

  if (LeeParametro('TERLNIF001') = 'S') then
     QCabeceraNIF.AsString := LimpiaNIF(QCabeceraPAIS_TERCERO.AsString, QCabeceraNIF.AsString);

  // CONTROL DE NIF DUPLICADOS
  if ((DataSet.State = dsInsert) or
     ((DataSet.State = dsEdit) and (nifold <> QCabeceraNIF.AsString))) then
     CheckDuplicateNif;

  if (not xLoc_T.Active) then
     xLoc_T.Open;

  QCabeceraID_LOCAL.AsInteger := xLoc_T.FieldByName('ID_LOCAL').AsInteger;
  if (Entorno.Pais = 'CHL') then
  begin
     QCabeceraID_LOCAL.AsInteger := 1;
     QCabeceraDIR_LOCALIDAD.AsString := '99999999';
  end;

  // Verificamos numero de documento
  DMMain.VerificaDocumentoIdentificacion(QCabeceraPAIS_TERCERO.AsString, QCabeceraTIPO_DOC_IDENT.AsString, QCabeceraNIF.AsString, Valido, MensajeError);
  if (not Valido) then
     // Si el pais es Chile validamos que el NIF sea correcto
     if ((QCabeceraPAIS_TERCERO.AsString = 'CHL') and (QCabeceraTIPO_DOC_IDENT.AsString > '') and (QCabeceraNIF.AsString > '')) then
        raise Exception.Create(MensajeError)
     else
       MuestraMensaje('Documento', MensajeError, '','Aceptar', 0);

  if (LeeParametro('TEROEML001') = 'S') and (Trim(QCabeceraEMAIL.AsString) <= '') then
     raise Exception.Create(_('Es obligatorio rellenar el campo e-mail'));

  DMMain.Contador_Gen(DataSet, 'CONTA_TERCEROS', 'TERCERO');

  // Se regenera en trigger
  QCabeceraDIRECCION_LITERAL.AsString := '';
end;

procedure TDMTerceros.QCabeceraNewRecord(DataSet: TDataSet);
begin
  QCabeceraFECHA_ALTA.AsDateTime := Entorno.FechaTrabSH;
  QCabeceraTIPO_RAZON.AsString := 'DE';
  QCabeceraDIR_TIPO.AsString := 'CL';
  QCabeceraFECHA_ALTA.AsDateTime := Entorno.FechaTrabSH;
  // QCabeceraNOMBRE_R_SOCIAL.Value := 'Desconocido';
  QCabeceraNOMBRE_COMERCIAL.AsString := _('Desconocido');
  QCabeceraDIR_DEFECTO.AsInteger := 1;
  QCabeceraIMAGEN.AsInteger := 0;
  // Asignamos por defecto al pais del entorno
  QCabeceraPAIS_TERCERO.AsString := Entorno.Pais;
  // Obtenemos el tipo de documento del pais del entorno
  QCabeceraTIPO_DOC_IDENT.AsString := DMMain.DameTitulo('SYS_TIPO_DOC_IDENT_PAIS', 'TIPO_DOC_IDENT', 'PAIS', '','AND DEFECTO = 1', Entorno.Pais);
  QCabeceraDIR_CLASE.AsInteger := 1; // Ponemos por defecto el tipo Calle
  QCabeceraDIR_LOCALIDAD.AsString := '99999999';
  if ((Entorno.Pais = 'CHL') or (Entorno.Pais = 'BOL')) then
     QCabeceraPAIS_DIRECCION.AsString := Entorno.Pais;
  QCabeceraCOMO_NOS_CONOCIERON.AsInteger := 0;
  RellenaNulos(QCabecera,[]);
end;

procedure TDMTerceros.QContactosBeforePost(DataSet: TDataSet);
begin
  QContactosENTRADA.AsInteger := Entorno.Entrada;
  if (DataSet.State = dsInsert) then
  begin
    QContactosCONTACTO.AsInteger := Self.CodigosAuxiliares(mc_Contactos);
    QContactosTERCERO.AsInteger := QCabeceraTERCERO.AsInteger;
    QContactosMOVIL.Value := '';
    QContactosFAX.Value := '';
    QContactosEXTENSION.Value := '';
  end;
end;

procedure TDMTerceros.QContactosNewRecord(DataSet: TDataSet);
begin
  QContactosTERCERO.AsInteger := QCabeceraTERCERO.AsInteger;
  QContactosEMAIL_OFC.AsInteger := 0;
  QContactosEMAIL_PEC.AsInteger := 0;
  QContactosEMAIL_ALB.AsInteger := 0;
  QContactosEMAIL_FAC.AsInteger := 0;
  QContactosEMAIL_OFP.AsInteger := 0;
  QContactosEMAIL_OCP.AsInteger := 0;
  QContactosEMAIL_PEP.AsInteger := 0;
  QContactosEMAIL_ALP.AsInteger := 0;
  QContactosEMAIL_FAP.AsInteger := 0;
  QContactosEMAIL_FCR.AsInteger := 0;
  QContactosID_USUARIO_WEB.AsInteger := 0;
end;

function TDMTerceros.CodigosAuxiliares(Modo: smallint): integer;
begin
  with DameQueryRW(Self, DMMain.DB) do
  begin
    try
      SQL.Add('EXECUTE PROCEDURE COD_TERCERO_AUX(:TERCERO, :MODO)');
      ParamByName('TERCERO').AsInteger := QCabeceraTERCERO.AsInteger;
      ParamByName('MODO').AsInteger := Modo;
      ExecSQL;
      Close;
      Transaction.Commit;
    finally
      Free;
    end;
  end;
end;

procedure TDMTerceros.QDireccionesAfterOpen(DataSet: TDataSet);
begin
  xLoc_D.Open;
end;

procedure TDMTerceros.QDireccionesAfterPost(DataSet: TDataSet);
begin
  Graba(DataSet);
  Refrescar(QDirecciones, 'DIRECCION', QDireccionesDIRECCION.AsInteger);
end;

procedure TDMTerceros.QDireccionesBeforePost(DataSet: TDataSet);
begin
 if (DataSet.State = dsInsert) then
  begin
     QDireccionesTERCERO.AsInteger := QCabeceraTERCERO.AsInteger;
     if (QDireccionesDIRECCION.AsInteger = 0) then {dji lrk kri - Mirko quiere poner el nro de direccion}
        QDireccionesDIRECCION.AsInteger := CodigosAuxiliares(mc_Direcciones);
  end;

  QDireccionesDIR_BLOQUE_ESCALERA.AsString :=
     UpperCase(QDireccionesDIR_BLOQUE_ESCALERA.AsString);

  nombreold := QCabeceraNOMBRE_R_SOCIAL.AsString;
  nifold := QCabeceraNIF.AsString;

  if (Entorno.Pais = 'CHL') then
  begin
     QDireccionesID_LOCAL.AsInteger := 1;
     QDireccionesDIR_LOCALIDAD.AsString := '99999999';
  end
  else
  begin
     QDireccionesID_LOCAL.AsInteger := xLoc_D.FieldByName('ID_LOCAL').AsInteger;
     QDireccionesPAIS_DIRECCION.AsString := xLoc_D.FieldByName('C_PAIS').AsString;
  end;

  // Se regenera en trigger
  QDireccionesDIRECCION_LITERAL.AsString := '';
end;

procedure TDMTerceros.QDireccionesCalcFields(DataSet: TDataSet);
begin
  QDireccionesTituloCLase.AsString := DMMain.DameTitulo('SYS_CLASE_DIRECCION', 'TITULO', 'CLASE', '', '',
    QDireccionesDIR_CLASE.AsString);
end;

procedure TDMTerceros.QDireccionesNewRecord(DataSet: TDataSet);
begin
  QDireccionesDIR_TIPO.AsString := 'CL';
  QDireccionesDIR_CLASE.AsInteger := 1;
  QDireccionesCODIGO_EDI.AsString := '';
  QDireccionesDIR_DEFECTO.AsInteger := 0;
  QDireccionesACTIVO.AsInteger := 1;
  QDireccionesBANCO.AsInteger := 0;
  QDireccionesPAIS_DIRECCION.AsString := Entorno.Pais;
  QDireccionesDIR_LOCALIDAD.AsString := '99999999';
  RellenaNulos(QDirecciones,['TIT_PROVINCIA_LOC','TIT_LOCALIDAD','TITULO_COD_POSTAL','TITULO_POBLACION','TITULO_PAIS','TITULO_PROVINCIA'])
end;

function TDMTerceros.DameConsultasReporte:TList<TFDQuery>;
begin
  Result  := TList<TFDQuery>.Create;
  Result.Add(QCabecera);
  Result.Add(QDirecciones);
end;

procedure TDMTerceros.CargaImagen;
begin
 with SyS_Imagenes do
  begin
    close;
    ParamByName('CODIGO').AsInteger := QCabeceraIMAGEN.AsInteger;
    open;
  end;
end;



end.
