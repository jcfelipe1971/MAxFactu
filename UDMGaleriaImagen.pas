unit UDMGaleriaImagen;

interface

uses {IDIOMA_CODE} gnugettext {IDIOMA_CODE} ,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Param,
  FireDAC.Phys.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, UDMMain, Vcl.ComCtrls, Vcl.Controls, Vcl.Dialogs,
  Vcl.Graphics, System.ImageList, Vcl.ImgList;

type
  TDMGaleriaImagen = class(TDataModule)
    TLocal: TFDTransaction;
    TUpdate: TFDTransaction;
    FDUCabecera: TFDUpdateSQL;
    DSQCabecera: TDataSource;
    QGaleriaImagen: TFDQuery;
    FDUQGaleriaImagen: TFDUpdateSQL;
    QCabecera: TFDQuery;
    QCabeceraID: TIntegerField;
    QCabeceraTITULO: TStringField;
    QCabeceraSINC_TIPO: TStringField;
    QCabeceraSINC_REFERENCIA: TStringField;
    QGaleriaImagenID: TIntegerField;
    QGaleriaImagenID_GALERIA: TIntegerField;
    QGaleriaImagenCODIGO: TIntegerField;
    QGaleriaImagenIMAGEN: TBlobField;
    QGaleriaImagenNOMBRE: TStringField;
    QGaleriaImagenFORMATO: TStringField;
    QGaleriaImagenREPOSITORIO: TSmallintField;
    QGaleriaImagenRUTA: TStringField;
    QGaleriaImagenORDEN: TIntegerField;
    ILGaleria: TImageList;
    procedure DataModuleCreate(Sender: TObject);
    procedure QCabeceraAfterOpen(DataSet: TDataSet);
    procedure QCabeceraBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    Tamano: integer;
  public
    { Public declarations }
    procedure AgregarImagen;
    procedure InsertaImagenesGaleria(Galeria: integer);
    procedure InsertaCodigoGaleria(Galeria, Codigo: integer);
    procedure CargaImageList(Lista: TListView);
    procedure CargarGaleriaDesdeBD(Lista: TListView);
  end;

var
  DMGaleriaImagen: TDMGaleriaImagen;

implementation

uses UEntorno, Vcl.ExtCtrls, System.Types, UUtiles, System.StrUtils;
{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDMGaleriaImagen.DataModuleCreate(Sender: TObject);
begin
  if not TLocal.Active then
    TLocal.StartTransaction;

  Tamano := 100;

  with QCabecera do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT * FROM SYS_GALERIA ');
    SQL.Add(' WHERE ID <> 0 ');
    SQL.Add(' ORDER BY ID ');
    Open;
  end;
end;

procedure TDMGaleriaImagen.QCabeceraAfterOpen(DataSet: TDataSet);
begin
  QGaleriaImagen.Open;
end;

procedure TDMGaleriaImagen.QCabeceraBeforePost(DataSet: TDataSet);
begin
  DMMain.Contador_Gen(QCabecera, 'CONTA_GALERIA', 'ID');
end;

procedure TDMGaleriaImagen.AgregarImagen;
var
  Codigo: integer;
begin
  Codigo := DMMain.InsertaImagenNueva;

  with DameQueryRW(Self, DMMain.DB) do
    try
      SQL.Text := 'INSERT INTO SYS_GALERIA_IMAGEN (ID_GALERIA, ID_IMAGEN) VALUES (:ID_GALERIA, :ID_IMAGEN)';
      ParamByName('ID_GALERIA').AsInteger := QCabeceraID.AsInteger;
      ParamByName('ID_IMAGEN').AsInteger := Codigo;
      ExecSQL;
      Transaction.Commit;
    finally
      Free;
    end;
end;

procedure TDMGaleriaImagen.InsertaImagenesGaleria(Galeria: integer);
var
  OpenDialog: TOpenDialog;
  i: integer;
  Ruta, Extension, CaminoyNombre, Nombre: string;
  ImageStream: TMemoryStream;
  ImageCode: integer;
begin
  OpenDialog := TOpenDialog.Create(nil);
  try
    OpenDialog.Options := [ofAllowMultiSelect, ofPathMustExist, ofFileMustExist];
    OpenDialog.Filter := 'Imágenes|*.jpg;*.jpeg;*.png;*.bmp';

    if OpenDialog.Execute then
    begin
      for i := 0 to OpenDialog.Files.Count - 1 do
      begin
        Nombre := ExtractFileName(OpenDialog.Files[i]);
        CaminoyNombre := OpenDialog.Files[i];
        Ruta := ExtractFilePath(OpenDialog.Files[i]);
        Extension := UpperCase(RightStr(ExtractFileExt(Nombre), 3));
        ImageStream := TMemoryStream.Create;
        try
          ImageStream.LoadFromFile(CaminoyNombre);
          with DameQueryRW(Self, DMMain.DB) do
          begin
            try
              ImageCode := DMMain.ContadorGen('CONTA_IMAGENES');

              SQL.Add(' INSERT INTO SYS_IMAGENES ( ');
              SQL.Add(' CODIGO,IMAGEN,NOMBRE,FORMATO,RUTA,ULT_MODIFICACION,SINC_TIPO,SINC_REFERENCIA,REPOSITORIO) ');
              SQL.Add(' VALUES ( ');
              SQL.Add(' :CODIGO,:IMAGEN,:NOMBRE,:FORMATO,:RUTA,:ULT_MODIFICACION,:SINC_TIPO,:SINC_REFERENCIA,:REPOSITORIO) ');

              ParamByName('NOMBRE').AsString := LeftStr(Nombre, 35);
              ParamByName('FORMATO').Value := Extension;
              ParamByName('RUTA').Value := Ruta;
              ParamByName('ULT_MODIFICACION').AsDateTime := Now;
              ParamByName('SINC_TIPO').Value := '';
              ParamByName('SINC_REFERENCIA').Value := '';
              ParamByName('REPOSITORIO').Value := 1;

              ParamByName('CODIGO').AsInteger := ImageCode;
              ParamByName('IMAGEN').LoadFromStream(ImageStream, ftBlob);

              ExecSQL;
              Close;
              Transaction.Commit;
              InsertaCodigoGaleria(Galeria, ImageCode);
            except
              on E: Exception do
                showmessage('Error al intentar guardar Imagen ' + #13#10 + E.Message);
            end;
          end;
        finally
          ImageStream.Free;
        end;
      end;
    end;

  finally
    showmessage('Insertadas ' + OpenDialog.Files.Count.ToString + ' Imagenes ');
    OpenDialog.Free;
  end;

end;

procedure TDMGaleriaImagen.InsertaCodigoGaleria(Galeria, Codigo: integer);

begin
  with DameQueryRW(Self, DMMain.DB) do
  begin
    try
      SQL.Add(' INSERT INTO SYS_GALERIA_IMAGEN ( ');
      SQL.Add(' ID_GALERIA,ID_IMAGEN ) ');
      SQL.Add(' VALUES ( ');
      SQL.Add(' :ID_GALERIA,:ID_IMAGEN ) ');

      ParamByName('ID_GALERIA').AsInteger := Galeria;
      ParamByName('ID_IMAGEN').AsInteger := Codigo;

      ExecSQL;
      Close;
      Transaction.Commit;
    except
      on E: Exception do
        showmessage('Error al intentar guardar Imagen en SYS_GALERIA_IMAGEN ' + #13#10 + E.Message);
    end;
  end;

end;

procedure TDMGaleriaImagen.CargaImageList(Lista: TListView);
var
  Imagen: TImage;
  Item: TListItem;
  RDim: TRect;
begin
  Lista.Clear;
  ILGaleria.Clear;
  ILGaleria.Height := Tamano;
  ILGaleria.Width := Tamano;

  RDim.Left := 0;
  RDim.Top := 0;
  RDim.Right := ILGaleria.Height;
  RDim.Bottom := ILGaleria.Width;

  Imagen := TImage.Create(Self);
  try
    with QGaleriaImagen do
    begin
      Close;
      Open;
      First;
      while not EOF do
      begin
        Item := Lista.Items.Add;
        Item.Caption := QGaleriaImagen.FieldByName('NOMBRE').AsString;
        Item.Data := Pointer(QGaleriaImagen.FieldByName('CODIGO').AsInteger);

        Imagen.Picture := nil;
        DMMain.RefrescarImagen(Imagen, QGaleriaImagenCODIGO.AsInteger);
        Imagen.Picture.Bitmap.Canvas.StretchDraw(RDim, Imagen.Picture.Graphic);
        Imagen.Picture.Bitmap.Height := ILGaleria.Height;
        Imagen.Picture.Bitmap.Width := ILGaleria.Width;
        Item.ImageIndex := ILGaleria.Add(Imagen.Picture.Bitmap, nil);

        Next;
      end;
      Close;
    end;
  finally
    Imagen.Free;
  end;
end;

procedure TDMGaleriaImagen.CargarGaleriaDesdeBD(Lista: TListView);
var
  Stream: TMemoryStream;
  BMP: TBitmap;
  ListItem: TListItem;
begin
  // Limpiar galería existente
  Lista.Clear;
  Lista.Items.Clear;

   with QGaleriaImagen do
    begin
      Close;
      Open;
      First;
      while not EOF do
      begin
        // Crear nuevo ítem en el ListView
        ListItem := Lista.Items.Add;
        ListItem.Caption := FieldByName('NOMBRE').AsString;
        ListItem.Data := Pointer(FieldByName('CODIGO').AsInteger);

        // Cargar miniatura desde el BLOB
        Stream := TMemoryStream.Create;
        try
          TBlobField(FieldByName('IMAGEN')).SaveToStream(Stream);
          Stream.Position := 0;

          BMP := TBitmap.Create;
          try
            BMP.LoadFromStream(Stream);
            ListItem.ImageIndex := ILGaleria.Add(BMP, nil);
          finally
            BMP.Free;
          end;
        finally
          Stream.Free;
        end;

        Next;
      end;
  end;
end;



end.
