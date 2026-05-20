unit UFMCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDMCliente, UFMMantenimientoSimpe, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.ToolWin, Vcl.StdCtrls, Vcl.Mask;

type
  TFMCliente = class(TFMMantenimientoSimpe)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label3: TLabel;
    DBLCBTarifa: TDBLookupComboBox;
    DSTarifa: TDataSource;
    DBEdit3: TDBEdit;
    DSFormaPago: TDataSource;
    Label6: TLabel;
    DBLCBFormaPago: TDBLookupComboBox;
    DBEdit6: TDBEdit;
    DSModoIVA: TDataSource;
    Label7: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBENIF: TDBEdit;
    Label9: TLabel;
    DBECuenta: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label10: TLabel;
    DBEdit8: TDBEdit;
    Label11: TLabel;
    DBEdit10: TDBEdit;
    Label12: TLabel;
    DBEdit11: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure DBENIFChange(Sender: TObject);
    procedure DBECuentaChange(Sender: TObject);
  private
    { Private declarations }
    DM: TDMCliente;
  public
    { Public declarations }
  end;

var
  FMCliente: TFMCliente;

implementation

{$R *.dfm}

uses UEntorno, UFMMain, UUtiles;

procedure TFMCliente.DBECuentaChange(Sender: TObject);
begin
  inherited;
  EstiloInactivo(DBECuenta);
end;

procedure TFMCliente.DBENIFChange(Sender: TObject);
begin
  inherited;
  if DBENIF.Text = '' then
  begin
    EstiloError(DBENIF);
  end
  else
  begin
    EstiloNormal(DBENIF);
  end;
end;

procedure TFMCliente.FormCreate(Sender: TObject);
begin
  // Creo Modulo de datos
  DM := TDMCliente.Create(Self);

  // Conecto DataSets a DataSources
  DSCabecera.DataSet := DM.TCabecera;
end;

procedure TFMCliente.FormDestroy(Sender: TObject);
begin
  DM.Free;
end;

end.
