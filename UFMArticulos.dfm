inherited FMArticulos: TFMArticulos
  Caption = 'Articulos'
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  ExplicitWidth = 634
  ExplicitHeight = 471
  TextHeight = 15
  inherited TBMain: TToolBar
    inherited NavMain: TDBNavigator
      Hints.Strings = ()
    end
  end
  inherited PNLMain: TPanel
    inherited PCMain: TPageControl
      inherited TSFicha: TTabSheet
        object Label1: TLabel
          Left = 42
          Top = 24
          Width = 42
          Height = 15
          Alignment = taRightJustify
          Caption = 'Articulo'
          FocusControl = DBEArticulo
        end
        object Label4: TLabel
          Left = 54
          Top = 53
          Width = 30
          Height = 15
          Alignment = taRightJustify
          Caption = 'Titulo'
          FocusControl = DBETitulo
        end
        object Label3: TLabel
          Left = 46
          Top = 82
          Width = 38
          Height = 15
          Alignment = taRightJustify
          Caption = 'Familia'
        end
        object Label5: TLabel
          Left = 54
          Top = 111
          Width = 30
          Height = 15
          Alignment = taRightJustify
          Caption = 'Alfa 1'
          FocusControl = DBEdit5
        end
        object Label10: TLabel
          Left = 54
          Top = 140
          Width = 30
          Height = 15
          Alignment = taRightJustify
          Caption = 'Alfa 2'
          FocusControl = DBEdit8
        end
        object Label11: TLabel
          Left = 54
          Top = 169
          Width = 30
          Height = 15
          Alignment = taRightJustify
          Caption = 'Alfa 3'
          FocusControl = DBEdit10
        end
        object Label12: TLabel
          Left = 54
          Top = 198
          Width = 30
          Height = 15
          Alignment = taRightJustify
          Caption = 'Alfa 4'
          FocusControl = DBEdit11
        end
        object DBEArticulo: TDBEdit
          Left = 90
          Top = 21
          Width = 95
          Height = 23
          DataField = 'ARTICULO'
          DataSource = DSCabecera
          TabOrder = 0
        end
        object DBETitulo: TDBEdit
          Left = 90
          Top = 50
          Width = 435
          Height = 23
          DataField = 'TITULO_LARGO'
          DataSource = DSCabecera
          TabOrder = 1
        end
        object DBLCBFamilia: TDBLookupComboBox
          Left = 90
          Top = 79
          Width = 95
          Height = 23
          DataField = 'FAMILIA'
          DataSource = DSCabecera
          DropDownRows = 10
          DropDownWidth = 400
          KeyField = 'FAMILIA'
          ListField = 'FAMILIA;TITULO'
          ListSource = DSFamilia
          TabOrder = 2
        end
        object DBEFamilia: TDBEdit
          Left = 191
          Top = 79
          Width = 334
          Height = 23
          DataField = 'TITULO'
          DataSource = DSFamilia
          ReadOnly = True
          TabOrder = 3
        end
        object DBEdit5: TDBEdit
          Left = 90
          Top = 108
          Width = 435
          Height = 23
          DataField = 'ALFA_1'
          DataSource = DSCabecera
          TabOrder = 4
        end
        object DBEdit8: TDBEdit
          Left = 90
          Top = 137
          Width = 435
          Height = 23
          DataField = 'ALFA_2'
          DataSource = DSCabecera
          TabOrder = 5
        end
        object DBEdit10: TDBEdit
          Left = 90
          Top = 166
          Width = 435
          Height = 23
          DataField = 'ALFA_3'
          DataSource = DSCabecera
          TabOrder = 6
        end
        object DBEdit11: TDBEdit
          Left = 90
          Top = 195
          Width = 435
          Height = 23
          DataField = 'ALFA_4'
          DataSource = DSCabecera
          TabOrder = 7
        end
      end
    end
  end
  inherited DSCabecera: TDataSource
    DataSet = DMArticulos.TCabecera
  end
  object DSFamilia: TDataSource
    DataSet = DMArticulos.QFamilia
    Left = 536
    Top = 80
  end
end
