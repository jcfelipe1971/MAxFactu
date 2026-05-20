inherited FMCliente: TFMCliente
  Caption = 'Clientes'
  ClientWidth = 963
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  ExplicitWidth = 975
  ExplicitHeight = 471
  TextHeight = 15
  inherited TBMain: TToolBar
    Width = 963
    ExplicitWidth = 959
    inherited NavMain: TDBNavigator
      Hints.Strings = ()
    end
  end
  inherited PNLMain: TPanel
    Width = 963
    ExplicitWidth = 959
    inherited PCMain: TPageControl
      Width = 961
      ExplicitWidth = 957
      inherited TSFicha: TTabSheet
        ExplicitWidth = 953
        object Label1: TLabel
          Left = 47
          Top = 24
          Width = 37
          Height = 15
          Alignment = taRightJustify
          Caption = 'Cliente'
          FocusControl = DBEdit1
        end
        object Label3: TLabel
          Left = 56
          Top = 82
          Width = 28
          Height = 15
          Alignment = taRightJustify
          Caption = 'Tarifa'
        end
        object Label6: TLabel
          Left = 45
          Top = 111
          Width = 39
          Height = 15
          Alignment = taRightJustify
          Caption = 'F. Pago'
        end
        object Label7: TLabel
          Left = 32
          Top = 140
          Width = 52
          Height = 15
          Alignment = taRightJustify
          Caption = 'Modo IVA'
        end
        object Label8: TLabel
          Left = 468
          Top = 24
          Width = 18
          Height = 15
          Alignment = taRightJustify
          Caption = 'NIF'
          FocusControl = DBENIF
        end
        object Label9: TLabel
          Left = 669
          Top = 24
          Width = 38
          Height = 15
          Alignment = taRightJustify
          Caption = 'Cuenta'
          FocusControl = DBECuenta
        end
        object Label5: TLabel
          Left = 54
          Top = 169
          Width = 30
          Height = 15
          Alignment = taRightJustify
          Caption = 'Alfa 1'
          FocusControl = DBEdit5
        end
        object Label10: TLabel
          Left = 54
          Top = 198
          Width = 30
          Height = 15
          Alignment = taRightJustify
          Caption = 'Alfa 2'
          FocusControl = DBEdit8
        end
        object Label11: TLabel
          Left = 54
          Top = 227
          Width = 30
          Height = 15
          Alignment = taRightJustify
          Caption = 'Alfa 3'
          FocusControl = DBEdit10
        end
        object Label12: TLabel
          Left = 54
          Top = 256
          Width = 30
          Height = 15
          Alignment = taRightJustify
          Caption = 'Alfa 4'
          FocusControl = DBEdit11
        end
        object DBEdit1: TDBEdit
          Left = 90
          Top = 21
          Width = 95
          Height = 23
          DataField = 'CLIENTE'
          DataSource = DSCabecera
          TabOrder = 0
        end
        object DBLCBTarifa: TDBLookupComboBox
          Left = 90
          Top = 79
          Width = 95
          Height = 23
          DataField = 'TARIFA'
          DataSource = DSCabecera
          DropDownRows = 10
          DropDownWidth = 400
          KeyField = 'TARIFA'
          ListField = 'TARIFA;TITULO'
          ListSource = DSTarifa
          TabOrder = 3
        end
        object DBEdit3: TDBEdit
          Left = 191
          Top = 79
          Width = 303
          Height = 23
          DataField = 'TITULO'
          DataSource = DSTarifa
          ReadOnly = True
          TabOrder = 4
        end
        object DBEdit6: TDBEdit
          Left = 191
          Top = 108
          Width = 303
          Height = 23
          DataField = 'TITULO'
          DataSource = DSFormaPago
          ReadOnly = True
          TabOrder = 6
        end
        object DBLCBFormaPago: TDBLookupComboBox
          Left = 90
          Top = 108
          Width = 95
          Height = 23
          DataField = 'FORMA_PAGO'
          DataSource = DSCabecera
          DropDownRows = 10
          DropDownWidth = 400
          KeyField = 'FORMA'
          ListField = 'FORMA;TITULO'
          ListSource = DSFormaPago
          TabOrder = 5
        end
        object DBLookupComboBox1: TDBLookupComboBox
          Left = 90
          Top = 137
          Width = 95
          Height = 23
          DataField = 'MODO_IVA'
          DataSource = DSCabecera
          DropDownRows = 10
          DropDownWidth = 400
          KeyField = 'MODO'
          ListField = 'MODO;TITULO'
          ListSource = DSModoIVA
          TabOrder = 7
        end
        object DBEdit7: TDBEdit
          Left = 191
          Top = 137
          Width = 303
          Height = 23
          DataField = 'TITULO'
          DataSource = DSModoIVA
          ReadOnly = True
          TabOrder = 8
        end
        object DBENIF: TDBEdit
          Left = 492
          Top = 21
          Width = 95
          Height = 23
          DataField = 'NIF'
          DataSource = DSCabecera
          ReadOnly = True
          TabOrder = 1
          OnChange = DBENIFChange
        end
        object DBECuenta: TDBEdit
          Left = 713
          Top = 21
          Width = 119
          Height = 23
          DataField = 'CUENTA'
          DataSource = DSCabecera
          ReadOnly = True
          TabOrder = 2
          OnChange = DBECuentaChange
        end
        object DBEdit5: TDBEdit
          Left = 90
          Top = 166
          Width = 742
          Height = 23
          DataField = 'ALFA_1'
          DataSource = DSCabecera
          TabOrder = 9
        end
        object DBEdit8: TDBEdit
          Left = 90
          Top = 195
          Width = 742
          Height = 23
          DataField = 'ALFA_2'
          DataSource = DSCabecera
          TabOrder = 10
        end
        object DBEdit10: TDBEdit
          Left = 90
          Top = 224
          Width = 742
          Height = 23
          DataField = 'ALFA_3'
          DataSource = DSCabecera
          TabOrder = 11
        end
        object DBEdit11: TDBEdit
          Left = 90
          Top = 253
          Width = 742
          Height = 23
          DataField = 'ALFA_4'
          DataSource = DSCabecera
          TabOrder = 12
        end
      end
      inherited TSTabla: TTabSheet
        ExplicitWidth = 953
        inherited DBGMain: TDBGrid
          Width = 953
          Columns = <
            item
              Expanded = False
              FieldName = 'EMPRESA'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EJERCICIO'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CANAL'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CLIENTE'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TERCERO'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TITULO'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ALFA_1'
              Width = 64
              Visible = True
            end>
        end
      end
    end
  end
  inherited DSCabecera: TDataSource
    DataSet = DMCliente.TCabecera
    Left = 864
  end
  object DSTarifa: TDataSource
    DataSet = DMCliente.QTarifa
    Left = 864
    Top = 72
  end
  object DSFormaPago: TDataSource
    DataSet = DMCliente.QFormaPago
    Left = 864
    Top = 144
  end
  object DSModoIVA: TDataSource
    DataSet = DMCliente.QModoIVA
    Left = 864
    Top = 216
  end
end
