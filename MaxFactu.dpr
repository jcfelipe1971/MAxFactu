
program MaxFactu;

uses
  Vcl.Forms,
  System.SysUtils,
  System.Threading,
  System.Classes,
  UFMMain in 'UFMMain.pas' {FMMain},
  UDMMain in 'UDMMain.pas' {DMMain: TDataModule},
  UUtiles in 'UUtiles.pas',
  ULog in 'ULog.pas',
  UEntorno in 'UEntorno.pas',
  UFRMSimple in 'UFRMSimple.pas' {FRMSimple: TFrame},
  UFRMNavegador in 'UFRMNavegador.pas' {FRMNavegador: TFrame},
  UFRMMantenimientoSimple in 'UFRMMantenimientoSimple.pas' {FRMMantenimientoSimple: TFrame},
  UFRMMantenimientoDetalle in 'UFRMMantenimientoDetalle.pas' {FRMMantenimientoDetalle: TFrame},
  Vcl.Themes,
  Vcl.Styles,
  UDMTerceros in 'UDMTerceros.pas' {DMTerceros: TDataModule},
  UFRMTerceros in 'UFRMTerceros.pas' {FRMTerceros: TFrame},
  UDMCliente in 'UDMCliente.pas' {DMCliente: TDataModule},
  UFRMClientes in 'UFRMClientes.pas' {FRMClientes: TFrame},
  UDMFamilias in 'UDMFamilias.pas' {DMFamilias: TDataModule},
  UFRMFamilias in 'UFRMFamilias.pas' {FRMFamilias: TFrame},
  UDMArticulos in 'UDMArticulos.pas' {DMArticulos: TDataModule},
  UFRMArticulos in 'UFRMArticulos.pas' {FRMArticulos: TFrame},
  UDMFacturas in 'UDMFacturas.pas' {DMFacturas: TDataModule},
  UFRMFacturas in 'UFRMFacturas.pas' {FRMFacturas: TFrame},
  UDMPedidos in 'UDMPedidos.pas' {DMPedidos: TDataModule},
  UFRMPedidos in 'UFRMPedidos.pas' {FRMPedidos: TFrame},
  UFMMensajes in 'UFMMensajes.pas' {FMMensajes},
  UFMAdjuntos in 'UFMAdjuntos.pas' {FMAdjuntos},
  UDMAdjuntos in 'UDMAdjuntos.pas' {DMAdjuntos: TDataModule},
  UFMSplash in 'UFMSplash.pas' {FMSplash},
  UFMLogin in 'UFMLogin.pas' {FMLogin},
  UFRMFamiliasSplit in 'UFRMFamiliasSplit.pas' {FRMFamiliasSplit},
  UFMColumnas in 'UFMColumnas.pas' {FMColumnas},
  UUtilGuardaConfiguracion in 'UUtilGuardaConfiguracion.pas',
  UFRMProveedores in 'UFRMProveedores.pas' {FRMProveedores: TFrame},
  UDMProveedores in 'UDMProveedores.pas' {DMProveedores: TDataModule},
  UFRMAcreedores in 'UFRMAcreedores.pas' {FRMAcreedores: TFrame},
  UDMAcreedores in 'UDMAcreedores.pas' {DMAcreedores: TDataModule},
  UFRMAgentes in 'UFRMAgentes.pas' {FRMAgentes: TFrame},
  UDMAgentes in 'UDMAgentes.pas' {DMAgentes: TDataModule},
  UFRMTiposIVA in 'UFRMTiposIVA.pas' {FRMTiposIVA: TFrame},
  UDMTiposIVA in 'UDMTiposIVA.pas' {DMTiposIVA: TDataModule},
  UFRMModosIVA in 'UFRMModosIVA.pas' {FRMModosIVA: TFrame},
  UDMModosIVA in 'UDMModosIVA.pas' {DMModosIVA: TDataModule},
  UFRMFormasPago in 'UFRMFormasPago.pas' {FRMFormasPago: TFrame},
  UDMFormasPago in 'UDMFormasPago.pas' {DMFormasPago: TDataModule},
  gnugettext in 'Utilidades\gnugettext.pas',
  UDMRegistroIVA in 'UDMRegistroIVA.pas' {DMRegistroIVA: TDataModule},
  UFRMRegistroIVA in 'UFRMRegistroIVA.pas' {FRMRegistroIVA: TFrame},
  UDMCartera in 'UDMCartera.pas',
  UFRMCartera in 'UFRMCartera.pas',
  UFRMEmpresas in 'UFRMEmpresas.pas' {FRMEmpresas: TFrame},
  UDMEmpresas in 'UDMEmpresas.pas' {DMEmpresas: TDataModule},
  UFMFiltrar in 'UFMFiltrar.pas' {FMFiltrar},
  UDMTarifas in 'UDMTarifas.pas' {DMTarifas: TDataModule},
  UFRMTarifas in 'UFRMTarifas.pas' {FRMTarifas: TFrame},
  UDMTiposCalculo in 'UDMTiposCalculo.pas' {DMTiposCalculo: TDataModule},
  UFRMTiposCalculo in 'UFRMTiposCalculo.pas' {FRMTiposCalculo: TFrame},
  DelphiZXIngQRCode in 'Utilidades\DelphiZXIngQRCode.pas',
  uMakerAi.Chat in 'Utilidades\uMakerAi.Chat.pas',
  uMakerAi.Core in 'Utilidades\uMakerAi.Core.pas',
  uMakerAi.ToolFunctions in 'Utilidades\uMakerAi.ToolFunctions.pas',
  UDMUsuarios in 'UDMUsuarios.pas' {DMUsuarios: TDataModule},
  UFRMUsuarios in 'UFRMUsuarios.pas' {FRMUsuarios: TFrame},
  UDMMovConta in 'UDMMovConta.pas' {DMMovConta: TDataModule},
  UFRMMovConta in 'UFRMMovConta.pas' {FRMMovConta: TFrame},
  UFRMAlbaranes in 'UFRMAlbaranes.pas',
  UDMAlbaranes in 'UDMAlbaranes.pas',
  UFMDatos in 'UFMDatos.pas' {FMDatos},
  UFMEspera in 'UFMEspera.pas' {FMEspera},
  UFRMOfertas in 'UFRMOfertas.pas',
  UDMOfertas in 'UDMOfertas.pas',
  UDMFacturasAProveedor in 'UDMFacturasAProveedor.pas' {DMFacturasAProveedor: TDataModule},
  UFRMFacturasAProveedor in 'UFRMFacturasAProveedor.pas' {FRMFacturasAProveedor: TFrame},
  UDMReparaciones in 'UDMReparaciones.pas' {DMReparaciones: TDataModule},
  UFRMReparaciones in 'UFRMReparaciones.pas' {FRMReparaciones: TFrame},
  UFRMRecepcionFichaTecnica in 'UFRMRecepcionFichaTecnica.pas',
  UFRMFichaTecnica in 'UFRMFichaTecnica.pas',
  UDMFichaTecnica in 'UDMFichaTecnica.pas',
  UDMRecepcionFichaTecnica in 'UDMRecepcionFichaTecnica.pas',
  UDMConfiguracion in 'UDMConfiguracion.pas' {DMConfiguracion: TDataModule},
  UFRMConfiguracion in 'UFRMConfiguracion.pas' {FRMConfiguracion: TFrame},
  UDMGaleriaImagen in 'UDMGaleriaImagen.pas' {DMGaleriaImagen: TDataModule},
  UFRMGaleriaImagen in 'UFRMGaleriaImagen.pas' {FRMGaleriaImagen: TFrame},
  UFRMTiposReparacion in 'UFRMTiposReparacion.pas' {FRMTiposReparacion: TFrame},
  UDMTiposReparacion in 'UDMTiposReparacion.pas' {DMTiposReparacion: TDataModule},
  UFRMTiposActuacion in 'UFRMTiposActuacion.pas' {FRMTiposActuacion: TFrame},
  UDMTiposActuacion in 'UDMTiposActuacion.pas' {DMTiposActuacion: TDataModule},
  UFMBuscar in 'UFMBuscar.pas' {FMBuscar},
  UDateTimePickerHelper in 'UDateTimePickerHelper.pas',
  UDMENCFDOM in 'UDMENCFDOM.pas',
  uLkJSON in 'uLkJSON.pas',
  UFMInformacionEnvioDte in 'UFMInformacionEnvioDte.pas' {FMInformacionEnvioDte},
  UFRMVerifactu in 'UFRMVerifactu.pas' {FRMVerifactu: TFrame},
  UDMVerifactu in 'UDMVerifactu.pas',
  UFRMAlbaranesAProveedor in 'UFRMAlbaranesAProveedor.pas' {FRMAlbaranesAProveedor: TFrame},
  UDMAlbaranesAProveedor in 'UDMAlbaranesAProveedor.pas' {DMAlbaranesAProveedor: TDataModule},
  UFRMPedidosAProveedor in 'UFRMPedidosAProveedor.pas' {FRMPedidosAProveedor: TFrame},
  UDMPedidosAProveedor in 'UDMPedidosAProveedor.pas' {DMPedidosAProveedor: TDataModule},
  UDMFacturasAAcreedor in 'UDMFacturasAAcreedor.pas' {DMFacturasAAcreedor: TDataModule},
  UFRMFacturasAAcreedor in 'UFRMFacturasAAcreedor.pas' {FRMFacturasAAcreedor: TFrame},
  SpeechLib_TLB in 'Utilidades\SpeechLib_TLB.pas',
  UFMVozIa in 'UFMVozIa.pas' {FMVozIa},
  UDMParamModelosHacienda in 'UDMParamModelosHacienda.pas' {DMParamModelosHacienda: TDataModule},
  UFRMParamModelosHacienda in 'UFRMParamModelosHacienda.pas' {FRMParamModelosHacienda: TFrame},
  UFMProgreso in 'UFMProgreso.pas' {FMProgreso},
  UFMAcerca in 'UFMAcerca.pas' {FMAcerca},
  WbemScripting_TLB in 'Utilidades\WbemScripting_TLB.pas',
  UTicketBAI in 'UTicketBAI.pas',
  UMensajesDeError in 'UMensajesDeError.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'MaxFactu';

  // Entorno
  UEntorno.CrearRegistroEntorno;
  Entorno.Estilo := LeeDatoIni('Entorno', 'Estilo', '');

  FMSplash := TFMSplash.Create(Application);
  try
{$IFNDEF Debug}
    FMSplash.Show;
{$ENDIF}
    FMSplash.ConfiguraProgreso(3);

    FMSplash.ActualizaProgreso('Cargando configuracion de usuario...', 1);
{$IFNDEF Debug}
    // Pausa dramatica ;-)
    Sleep(3000);
{$ENDIF}
    FMSplash.ActualizaProgreso('Cargando configurancion datos...', 2);
    Application.CreateForm(TDMMain, DMMain);
  FMSplash.ActualizaProgreso('Cargando librerias...', 2);
{$IFNDEF Debug}
    // Pausa dramatica ;-)
    Sleep(3000);
{$ENDIF}
    FMSplash.ActualizaProgreso('Cargando formulario principal...', 3);
    Application.CreateForm(TFMMain, FMMain);

    FMMain.Enabled := False;
    FMMain.WindowState := TWindowState.wsMaximized;
  finally
    FMSplash.Free;
    // FMMain.Check_Registration;
    // FMMain.Checking_Internet_Proc;
    FMMain.Enabled := True;
    // Main_Form.sStatusBar1.Panels[0].Text := 'Ready...';
    Application.ProcessMessages;
    // FMMain.DSiTrimWorkingSet;
  end;

  Application.Run;

  UEntorno.DestruirRegistroEntorno;

end.
