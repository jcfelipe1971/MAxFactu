unit UDMConfiguracion;

interface

uses
  System.SysUtils, System.Classes;

type
  TDMConfiguracion = class(TDataModule)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMConfiguracion: TDMConfiguracion;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
