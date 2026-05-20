unit UDMVerifactu;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Stan.StorageBin;

type
  TDMVerifactu = class(TDataModule)
    FDUCabecera: TFDUpdateSQL;
    DSxRegFacturas: TDataSource;
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    xRegFactAlta: TFDQuery;
    xRegFactAltaID_SECUENCIA: TIntegerField;
    xRegFactAltaID_I: TIntegerField;
    xRegFactAltaID_S: TIntegerField;
    xRegFactAltaIDVERSION: TStringField;
    xRegFactAltaIDFACTURA_IDEMISORFACTURA: TStringField;
    xRegFactAltaIDFACTURA_NUMSERIEFACTURA: TStringField;
    xRegFactAltaIDFACTURA_FECHAEXPEDICIONFAC: TSQLTimeStampField;
    xRegFactAltaREFEXTERNA: TStringField;
    xRegFactAltaNOMBRERAZONEMISOR: TStringField;
    xRegFactAltaSUBSANACION: TStringField;
    xRegFactAltaRECHAZOPREVIO: TStringField;
    xRegFactAltaTIPOFACTURA: TStringField;
    xRegFactAltaTIPORECTIFICATIVA: TStringField;
    xRegFactAltaFR_IDFR_IDEMISORFACTURA: TStringField;
    xRegFactAltaFR_IDFR_NUMSERIEFACTURA: TStringField;
    xRegFactAltaFR_IDFR_FECHAEXPEDICIONFAC: TSQLTimeStampField;
    xRegFactAltaFS_IDFS_IDEMISORFACTURA: TStringField;
    xRegFactAltaFS_IDFS_NUMSERIEFACTURA: TStringField;
    xRegFactAltaFS_IDFS_FECHAEXPEDICIONFAC: TSQLTimeStampField;
    xRegFactAltaIMPORTERECT_BASERECTIFICADA: TFloatField;
    xRegFactAltaIMPORTERECT_CUOTARECTIFICADA: TFloatField;
    xRegFactAltaIMPORTERECT_CUOTARECARGORECT: TFloatField;
    xRegFactAltaFECHAOPERACION: TSQLTimeStampField;
    xRegFactAltaDESCRIPCIONOPERACION: TStringField;
    xRegFactAltaFACTURASIMPLIFICADAART7273: TStringField;
    xRegFactAltaFACTURASINIDENTIFDEST: TStringField;
    xRegFactAltaMACRODATO: TStringField;
    xRegFactAltaEMITIDAPORTERCEROODEST: TStringField;
    xRegFactAltaTERCERO_NOMBRERAZON: TStringField;
    xRegFactAltaTERCERO_NIF: TStringField;
    xRegFactAltaTERCERO_IDOTRO_CODIGOPAIS: TStringField;
    xRegFactAltaTERCERO_IDOTRO_IDTYPE: TStringField;
    xRegFactAltaTERCERO_IDOTRO_ID: TStringField;
    xRegFactAltaDEST_IDD_NOMBRERAZON: TStringField;
    xRegFactAltaDEST_IDD_NIF: TStringField;
    xRegFactAltaDEST_IDD_IDOTRO_CODIGOPAIS: TStringField;
    xRegFactAltaDEST_IDD_IDOTRO_IDTYPE: TStringField;
    xRegFactAltaDEST_IDD_IDOTRO_ID: TStringField;
    xRegFactAltaCUPON: TStringField;
    xRegFactAltaCUOTATOTAL: TFloatField;
    xRegFactAltaIMPORTETOTAL: TFloatField;
    xRegFactAltaNUMREGISTROACUERDOFACTURACION: TStringField;
    xRegFactAltaIDACUERDOSISTEMAINFORMATICO: TStringField;
    xRegFactAltaINFO_QR: TStringField;
    xRegFactAltaEMPRESA: TSmallintField;
    xRegFactAltaCANAL: TSmallintField;
    xRegFactAltaDesg: TFDQuery;
    xRegFactAltaDesgID_SECUENCIA: TIntegerField;
    xRegFactAltaDesgIMPUESTO: TStringField;
    xRegFactAltaDesgCLAVEREGIMEN: TStringField;
    xRegFactAltaDesgCALIFICACIONOPERACION: TStringField;
    xRegFactAltaDesgOPERACIONEXENTA: TStringField;
    xRegFactAltaDesgTIPOIMPOSITIVO: TFloatField;
    xRegFactAltaDesgBASEIMPONIBLEOIMPORTENOSUJETO: TFloatField;
    xRegFactAltaDesgBASEIMPONIBLEACOSTE: TFloatField;
    xRegFactAltaDesgCUOTAREPERCUTIDA: TFloatField;
    xRegFactAltaDesgTIPORECARGOEQUIVALENCIA: TFloatField;
    xRegFactAltaDesgCUOTARECARGOEQUIVALENCIA: TFloatField;
    xRegFactAnulacion: TFDQuery;
    xRegFactAnulacionID_SECUENCIA: TIntegerField;
    xRegFactAnulacionID_I: TIntegerField;
    xRegFactAnulacionID_S: TIntegerField;
    xRegFactAnulacionIDVERSION: TStringField;
    xRegFactAnulacionIDEMISORFACTURAANULADA: TStringField;
    xRegFactAnulacionNUMSERIEFACTURAANULADA: TStringField;
    xRegFactAnulacionFECHAEXPEDICIONFACTURAANULADA: TSQLTimeStampField;
    xRegFactAnulacionREFEXTERNA: TStringField;
    xRegFactAnulacionSINREGISTROPREVIO: TStringField;
    xRegFactAnulacionRECHAZOPREVIO: TStringField;
    xRegFactAnulacionGENERADOPOR: TStringField;
    xRegFactAnulacionGENERADOR_NOMBRERAZON: TStringField;
    xRegFactAnulacionGENERADOR_NIF: TStringField;
    xRegFactAnulacionGENERADOR_IDOTRO_CODIGOPAIS: TStringField;
    xRegFactAnulacionGENERADOR_IDOTRO_IDTYPE: TStringField;
    xRegFactAnulacionGENERADOR_IDOTRO_ID: TStringField;
    xRegFactAnulacionEMPRESA: TSmallintField;
    xRegFactAnulacionCANAL: TSmallintField;
    xRemision: TFDQuery;
    xRemisionEMPRESA: TSmallintField;
    xRemisionCANAL: TSmallintField;
    xRemisionTIPO: TStringField;
    xRemisionID_REMISION: TIntegerField;
    xRemisionOBLIGADOEMISION_NOMBRERAZON: TStringField;
    xRemisionOBLIGADOEMISION_NIF: TStringField;
    xRemisionREPRESENTANTE_NOMBRERAZON: TStringField;
    xRemisionREPRESENTANTE_NIF: TStringField;
    xRemisionREMISIONVOL_FECHAFINVERIFACTU: TSQLTimeStampField;
    xRemisionREMISIONVOL_INCIDENCIA: TStringField;
    xRemisionREMISIONREQUERIMIENTO_REFREQ: TStringField;
    xRemisionREMISIONREQUERIMIENTO_FINREQ: TStringField;
    xRemisionSOAP_REQUEST: TMemoField;
    xRemisionSOAP_RESPONSE: TMemoField;
    xRemisionCSV: TStringField;
    xRemisionTIMESTAMPPRESENTACION: TStringField;
    xRemisionESTADO_ENVIO: TStringField;
    xRegFacturas: TFDQuery;
    MTTipoFactura: TFDMemTable;
    MTTipoFacturaTIPOFACTURA: TStringField;
    MTTipoFacturaDESCRIPCION: TStringField;
    MTTipoRectificativa: TFDMemTable;
    StringField1: TStringField;
    StringField2: TStringField;
    MTEmitidaTerceroDestinatario: TFDMemTable;
    StringField3: TStringField;
    StringField4: TStringField;
    xRemisionSOAP: TFDQuery;
    xRegFacturasID_SECUENCIA: TIntegerField;
    xRegFacturasTIPO_REGISTRO: TStringField;
    xRegFacturasENCADENAMIENTO_PRIMERREG: TStringField;
    xRegFacturasENC_RA_IDEMISORFACTURA: TStringField;
    xRegFacturasENC_RA_NUMSERIEFACTURA: TStringField;
    xRegFacturasENC_RA_FECHAEXPEDICIONFACTURA: TSQLTimeStampField;
    xRegFacturasENC_RA_HUELLA: TStringField;
    xRegFacturasFECHAHORAHUSOGENREGISTRO: TStringField;
    xRegFacturasID_SISTEMAINFORMATICO: TIntegerField;
    xRegFacturasTIPOHUELLA: TStringField;
    xRegFacturasINFO_HUELLA: TStringField;
    xRegFacturasHUELLA: TStringField;
    xRegFacturasID_REMISION: TIntegerField;
    xRegFacturasEMPRESA: TSmallintField;
    xRegFacturasCANAL: TSmallintField;
    xRegFacturasESTADO_REGISTRO: TStringField;
    xRegFacturasCODIGO_ERROR_REGISTRO: TStringField;
    xRegFacturasDESCRIPCIONERRORREGISTRO: TStringField;
    xRegFacturasACTIVO: TSmallintField;
    DSRemision: TDataSource;
    xConfiguracion: TFDQuery;
    xConfiguracionEMPRESA: TSmallintField;
    xConfiguracionCANAL: TSmallintField;
    xConfiguracionCERTIFICADO: TBlobField;
    xConfiguracionCLAVE: TStringField;
    xConfiguracionNOMBRERAZON: TStringField;
    xConfiguracionNIF: TStringField;
    xConfiguracionIDOTRO_CODIGOPAIS: TStringField;
    xConfiguracionIDOTRO_IDTYPE: TStringField;
    xConfiguracionIDOTRO_ID: TStringField;
    xConfiguracionNOMBRESISTEMAINFORMATICO: TStringField;
    xConfiguracionIDSISTEMAINFORMATICO: TStringField;
    xConfiguracionNUMEROINSTALACION: TStringField;
    xConfiguracionTIPOUSOPOSIBLESOLOVERIFACTU: TStringField;
    xConfiguracionTIPOUSOPOSIBLEMULTIOT: TStringField;
    xConfiguracionINDICADORMULTIPLESOT: TStringField;
    xConfiguracionENTORNO_PREUBAS: TSmallintField;
    xConfiguracionINTERVALO_REFRESCO: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
    procedure xRegFacturasAfterOpen(DataSet: TDataSet);
    procedure xRegFacturasBeforeClose(DataSet: TDataSet);
    procedure DataModuleDestroy(Sender: TObject);
    procedure xRegFactAltaAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure MuestraRegistrosPendientes;
    procedure MuestraRegistrosRemision;
    procedure CargaCertificado(Archivo: string);
  end;

var
  DMVerifactu: TDMVerifactu;
  SQLBase : TStrings;
implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

uses UDMMain, UEntorno, UUtiles;

procedure TDMVerifactu.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  SQLBase := TStringList.Create;

  with SQLBase do
  begin
    Add(' SELECT * FROM VF_SECUENCIA ');
    Add(' WHERE ');
    Add(FiltroEntorno('1010'));
  end;

  with xRegFacturas do
  begin
    sql.Clear;
    SQL := SQLBase;
    SQL.Add('AND  ID_REMISION = :ID_REMISION ');
    SQL.Add(' ORDER BY ID_SECUENCIA ');
  end;

  AsignaDisplayFormat(xRegFacturas, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  AsignaDisplayFormat(xRegFactAlta, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  AsignaDisplayFormat(xRegFactAltaDesg, MascaraN, MascaraI, FormatSettings.ShortDateFormat);
  AsignaDisplayFormat(xRegFactAnulacion, MascaraN, MascaraI, FormatSettings.ShortDateFormat);

  AsignaDisplayFormat(xRemision, MascaraN, MascaraI, FormatSettings.ShortDateFormat);

  DMMain.FiltraTabla(xConfiguracion, '10100');

  MuestraRegistrosPendientes;
end;


procedure TDMVerifactu.CargaCertificado(Archivo: string);
var
  m, f : TStream;
begin
  if not (xConfiguracion.State = dsEdit) then
     xConfiguracion.Edit;

  m := xConfiguracion.CreateBlobStream(xConfiguracionCERTIFICADO, bmWrite);
  try
     f := TFileStream.Create(Archivo, fmOpenRead);
     try
        m.CopyFrom(f, f.Size);
     finally
        f.Free;
     end;
  finally
     m.Free;
  end;
end;



procedure TDMVerifactu.xRegFactAltaAfterOpen(DataSet: TDataSet);
begin
  xRegFactAltaDesg.open;
end;

procedure TDMVerifactu.xRegFacturasAfterOpen(DataSet: TDataSet);
begin
  xRegFactAlta.open;
  xRegFactAnulacion.open;
  MTTipoFactura.open;//MamTable para los tipos de facturas
  MTTipoRectificativa.open; //MamTable para los tipos Rectificativa
  MTEmitidaTerceroDestinatario.open; //MamTable para los Emitida por Tercero o Destinatario
end;

procedure TDMVerifactu.xRegFacturasBeforeClose(DataSet: TDataSet);
begin
  xRegFactAlta.close;
  xRegFactAnulacion.close;
  MTTipoFactura.close;
  MTTipoRectificativa.close;
  MTEmitidaTerceroDestinatario.close;
end;

procedure TDMVerifactu.DataModuleDestroy(Sender: TObject);
begin
 // SQLBase.Free;
end;

procedure TDMVerifactu.MuestraRegistrosPendientes;
begin
  with xRegFacturas do
  begin
    close;
    DataSource := nil;
    ParamByName('ID_REMISION').AsInteger := 0;
    Open;
  end;
end;

procedure TDMVerifactu.MuestraRegistrosRemision;
begin
  with xRegFacturas do
  begin
    close;
    DataSource := DSRemision;
    Open;
  end;
  DMMain.FiltraTabla(xRemision, '10100');
  xRegFacturas.Open;
end;



end.
