unit UFRMProveedores;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UFRMMantenimientoSimple, Data.DB,
  Vcl.Menus, Vcl.StdCtrls, Vcl.Buttons, Vcl.DBCtrls, Vcl.ToolWin, Vcl.ComCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, Vcl.Mask, UDMProveedores,
  System.Actions, Vcl.ActnList, System.ImageList, Vcl.ImgList, UUtilGuardaConfiguracion;

type
  TFRMProveedores = class(TFRMMantenimientoSimple)
    LProveedor: TLabel;
    DBEProveedor: TDBEdit;
    DBEProveedorTitulo: TDBEdit;
    LIva: TLabel;
    DBCBIva: TDBLookupComboBox;
    DBEIvaTitulo: TDBEdit;
    LNIF: TLabel;
    DBENIF: TDBEdit;
    DBECuenta: TDBEdit;
    LCuenta: TLabel;
    DSModoIVA: TDataSource;
    DSFormaPago: TDataSource;
    LFPago: TLabel;
    DBCBFPago: TDBLookupComboBox;
    DBEFPago: TDBEdit;
    DBEDiasPago1: TDBEdit;
    LDBEDiasPago: TLabel;
    DBEDiasPago2: TDBEdit;
    DBEDiasPago3: TDBEdit;
    LAlfa1: TLabel;
    DBEAlfa1: TDBEdit;
    LAlfa3: TLabel;
    DBEAlfa2: TDBEdit;
    LAlfa2: TLabel;
    DBEAlfa3: TDBEdit;
    LAlfa4: TLabel;
    DBEAlfa4: TDBEdit;
    LNotas: TLabel;
    DBMNotas: TDBMemo;
    AAdjuntos: TAction;
    Adjuntos1: TMenuItem;
    AListadoProveedores: TAction;
    AEditarListadoProveedores: TAction;
    DBLETercero: TDBLabeledEdit;
    DBETituloTercero: TDBEdit;
    procedure AAdjuntosExecute(Sender: TObject);
    procedure AListadoProveedoresExecute(Sender: TObject);
    procedure AEditarListadoProveedoresExecute(Sender: TObject);
    procedure NavMainClick(Sender: TObject; Button: TNavigateBtn);
    procedure CerrarVentana;
    procedure RefrescaBotonesTerceros;
    procedure DBETituloTerceroDblClick(Sender: TObject);
  private
    { Private declarations }
    DM: TDMProveedores;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Filtra(Filtro: string);
    procedure Tercero_a_Proveedor(Tercero: integer);
     var
      FVentanaContenedor: TForm;
    property VentanaContenedor: TForm read FVentanaContenedor write FVentanaContenedor;
  end;

var
  FRMProveedores: TFRMProveedores;

implementation

uses System.Threading, UUtiles, UDMMain, UFMMain, UFRMTerceros;
{$R *.dfm}

Constructor TFRMProveedores.Create(AOwner: TComponent);
begin
  inherited;

  // Creo Modulo de datos
  DM := TDMProveedores.Create(Self);

  // Conecto DataSets a DataSources
  DSCabecera.DataSet := DM.QCabecera;
  DSModoIVA.DataSet := DM.QModoIVA;
  DSFormaPago.DataSet := DM.QFormaPago;
  CargaIniFRame(Self);
  PCMain.ActivePageIndex := 0;

  EstiloEnlace(DBETituloTercero);
  EstiloInactivo(DBLETercero);
end;

procedure TFRMProveedores.DBETituloTerceroDblClick(Sender: TObject);
begin
   FMMain.EjecutaAccionFiltro(FMMain.ATerceros, ' TERCERO = ' + DM.QCabeceraTERCERO.AsString, True)
end;

destructor TFRMProveedores.Destroy;
begin
  RefrescaBotonesTerceros;
  GuardaFrame(Self);
  DM.Free;
  inherited;
end;

procedure TFRMProveedores.RefrescaBotonesTerceros;
var
  Ta: Tframe;
  TabActivo: TTabSheet;
begin
  TabActivo := FMMain.DameTabActivo;
  if Contiene('TERCERO', UpperCase(TabActivo.Caption)) then
   begin
      FMMain.LlamaProveedor := true;
      (DameInstanciaFrame(DameFormdelTab(TabActivo)) as TFRMTerceros).ResaltaBotones;
   end;

end;

procedure TFRMProveedores.AAdjuntosExecute(Sender: TObject);
begin
  TTask.Run(
    procedure
    begin
      TThread.Synchronize(nil,
        procedure
        begin
          MuestraAdjuntos(StrToInt(DMMain.DameTitulo('EMP_PROVEEDORES', 'ID_PROVEEDOR', 'PROVEEDOR', '1000', '',
            DM.QCabeceraPROVEEDOR.AsInteger)), 'PRO', DM.QCabeceraPROVEEDOR.AsString + ' ' +
            DM.QCabeceraNOMBRE_R_SOCIAL.AsString);
        end);
    end);
end;

procedure TFRMProveedores.AEditarListadoProveedoresExecute(Sender: TObject);
begin
  EditarReporte((Sender as TAction).tag, (Sender as TAction).hint, DM.DameConsultasReporte);
end;

procedure TFRMProveedores.AListadoProveedoresExecute(Sender: TObject);
begin
  MostrarReporte((Sender as TAction).tag, (Sender as TAction).hint, DM.DameConsultasReporte);
end;

procedure TFRMProveedores.Filtra(Filtro: string);
begin
  DM.FiltraProveedor(Filtro);
  PCMain.ActivePageIndex := 1;
end;

procedure TFRMProveedores.NavMainClick(Sender: TObject; Button: TNavigateBtn);
begin
  if Button = nbPost then
  begin
   if FMMain.LlamaProveedor then
    begin
      FMMain.LlamaProveedor  := false;
      CerrarVentana;
    end;
  end;
  if Button = nbInsert then
    PCMain.TabIndex := 1;

end;

procedure TFRMProveedores.Tercero_a_Proveedor(Tercero: integer);
begin
  DM.CambiarTercero(Tercero);
  PCMain.ActivePageIndex := 1;
end;

procedure TFRMProveedores.CerrarVentana;
begin
  if Assigned(FVentanaContenedor) then
    FVentanaContenedor.Close;
end;

end.
