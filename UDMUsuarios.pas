unit UDMUsuarios;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMUsuarios = class(TDataModule)
    DSCabecera: TDataSource;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    QCabecera: TFDQuery;
    QCabeceraUSUARIO: TSmallintField;
    QCabeceraNOMBRE: TStringField;
    QCabeceraCLAVE: TStringField;
    QCabeceraNIVEL: TSmallintField;
    QCabeceraEMPRESA: TSmallintField;
    QCabeceraCANAL: TSmallintField;
    QCabeceraEJERCICIO: TSmallintField;
    QCabeceraICONOS_SIMPLES: TSmallintField;
    QCabeceraFECHA_TRABAJO: TSQLTimeStampField;
    QCabeceraMEMORIZAR_FECHA: TSmallintField;
    QCabeceraLENGUA: TStringField;
    QCabeceraACTIVO: TSmallintField;
    QCabeceraMENU_LEFT: TSmallintField;
    QCabeceraMENU_TOP: TSmallintField;
    QCabeceraPERFIL: TSmallintField;
    QCabeceraMODO_CIERRA_FORM: TSmallintField;
    QCabeceraMODO_ENTER: TSmallintField;
    QCabeceraCOLOR_NAV_ACTIVO: TFloatField;
    QCabeceraCOLOR_NAV_INACTIVO: TFloatField;
    QCabeceraCOLOR_MENU_1_ON: TFloatField;
    QCabeceraCOLOR_MENU_1_OFF: TFloatField;
    QCabeceraCOLOR_MENU_2_ON: TFloatField;
    QCabeceraCOLOR_MENU_2_OFF: TFloatField;
    QCabeceraNOMBRE_CORREO: TStringField;
    QCabeceraDIR_CORREO: TStringField;
    QCabeceraCOLOR_ENLACE_ACTIVO: TFloatField;
    QCabeceraDELEGACION: TSmallintField;
    QCabeceraEDI_HABILIDADO: TSmallintField;
    QCabeceraAGENTE: TIntegerField;
    QCabeceraMODIFICA_DOC: TIntegerField;
    QCabeceraCONTABILIDAD_RESTRINGIDA: TSmallintField;
    QCabeceraALBARAN_RESTRINGIDO: TSmallintField;
    QCabeceraCUENTA_NUNCA_CADUCA: TSmallintField;
    QCabeceraCUENTA_DESHABILITADA: TSmallintField;
    QCabeceraFECHA_CAMBIO_PASSW: TSQLTimeStampField;
    QCabeceraDIAS_CADUCIDAD: TSmallintField;
    QCabeceraTACTIL: TSmallintField;
    QCabeceraRESTRINGIR_IMPORTE_MAX_PEP: TSmallintField;
    QCabeceraEMPLEADO: TIntegerField;
    QCabeceraULT_MODIFICACION: TSQLTimeStampField;
    QCabeceraRESTRINGIR_AGENTE: TSmallintField;
    QCabeceraFICHERO_FIRMA: TBlobField;
    QCabeceraCLAVE_FIRMA: TStringField;
    QCabeceraPUEDE_FIRMAR: TSmallintField;
    QCabeceraSMTP_SERVIDOR: TStringField;
    QCabeceraSMTP_USUARIO: TStringField;
    QCabeceraSMTP_PASSWORD: TStringField;
    QCabeceraSMTP_AUTENTIFICAR: TSmallintField;
    QCabeceraSMTP_TSL: TSmallintField;
    QCabeceraVER_SOLO_ART_DISPONIBLE: TSmallintField;
    QCabeceraGUARDA_FILTROS: TSmallintField;
    QCabeceraDATOS_ABIERTOS: TSmallintField;
    QCabeceraACCION_INICIO: TStringField;
    QCabeceraALMACEN: TStringField;
    QCabeceraSERIE: TStringField;
    QCabeceraSMTP_PUERTO: TSmallintField;
    QCabeceraCOLOR_CAMPO_ID: TFloatField;
    QCabeceraNET2PHONE_EXTENSION: TIntegerField;
    QCabeceraNET2PHONE_TOKEN: TStringField;
    FDUCabecera: TFDUpdateSQL;
    QPerfiles: TFDQuery;
    QPerfilesPERFIL: TSmallintField;
    QPerfilesTITULO: TStringField;
    QPerfilesPROTECCION: TMemoField;
    QPerfilesPERFIL_DE_AGENTE: TSmallintField;
    QPerfilesAGENTE: TIntegerField;
    QPerfilesSUPERIOR: TSmallintField;
    QPerfilesCONTABILIDAD_ANALITICA: TSmallintField;
    QPerfilesTACTIL: TSmallintField;
    QPerfilesULT_MODIFICACION: TSQLTimeStampField;
    QPerfilesPUEDE_ABRIR_FACTURA_VENTA: TSmallintField;
    QCabeceraTituloPerfil: TStringField;
    QAgentes: TFDQuery;
    QAgentesEMPRESA: TSmallintField;
    QAgentesAGENTE: TIntegerField;
    QAgentesTERCERO: TIntegerField;
    QAgentesTITULO: TStringField;
    QAgentesCOMISION: TCurrencyField;
    QAgentesID_AGENTE: TIntegerField;
    QCabeceraTituloAgente: TStringField;
    QCabeceraTituloEmpresa: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMUsuarios: TDMUsuarios;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMMain, UEntorno, UUtiles;
{$R *.dfm}

procedure TDMUsuarios.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM SYS_USUARIOS ');
    SQL.Add(' WHERE ');
    SQL.Add(' ACTIVO = 1  ');
    SQL.Add(' ORDER BY USUARIO ');
    Open;
  end;
end;

procedure TDMUsuarios.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QPerfiles.Open;
  QAgentes.Open;
end;

procedure TDMUsuarios.QCabeceraCalcFields(DataSet: TDataSet);
begin
  QCabeceraTituloPerfil.AsString := DMMain.DameTitulo('SYS_USUARIOS_PERFIL', 'TITULO', 'PERFIL', '', '',
    QCabeceraPERFIL.AsInteger);
  QCabeceraTituloAgente.AsString := DMMain.DameTitulo('VER_AGENTES', 'TITULO', 'AGENTE', '1000', '',
    QCabeceraAGENTE.AsString);
  QCabeceraTituloEmpresa.AsString := DMMain.DameTitulo('SYS_EMPRESAS', 'TITULO', 'EMPRESA', '1000', '',
    QCabeceraEMPRESA.AsInteger);
end;

end.
