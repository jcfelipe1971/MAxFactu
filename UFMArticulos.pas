unit UFMArticulos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UFMMantenimientoSimpe, Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.ToolWin, UDMArticulos, Vcl.StdCtrls, Vcl.Mask;

type
  TFMArticulos = class(TFMMantenimientoSimpe)
    Label1: TLabel;
    Label4: TLabel;
    DBEArticulo: TDBEdit;
    DBETitulo: TDBEdit;
    Label3: TLabel;
    DBLCBFamilia: TDBLookupComboBox;
    DBEFamilia: TDBEdit;
    DSFamilia: TDataSource;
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
  private
    { Private declarations }
    DM: TDMArticulos;
  public
    { Public declarations }
  end;

var
  FMArticulos: TFMArticulos;

implementation

{$R *.dfm}

uses UEntorno, UFMMain, UUtiles;

procedure TFMArticulos.FormCreate(Sender: TObject);
begin
  inherited;
  // Creo Modulo de datos
  DM := TDMArticulos.Create(Self);

  // Conecto DataSets a DataSources
  DSCabecera.DataSet := DM.TCabecera;
  DSFamilia.DataSet := DM.QFamilia;
end;

procedure TFMArticulos.FormDestroy(Sender: TObject);
begin
  inherited;
  DM.Free;
end;

end.
