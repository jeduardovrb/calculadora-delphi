object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 264
  ClientWidth = 489
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 72
    Top = 48
    Width = 46
    Height = 13
    Caption = 'Numero 1'
  end
  object Label2: TLabel
    Left = 72
    Top = 80
    Width = 46
    Height = 13
    Caption = 'Numero 2'
  end
  object Label3: TLabel
    Left = 70
    Top = 171
    Width = 48
    Height = 13
    Caption = 'Resultado'
  end
  object Label4: TLabel
    Left = 48
    Top = 110
    Width = 70
    Height = 13
    Caption = 'Tipo Operacao'
  end
  object edtNumero1: TEdit
    Left = 136
    Top = 48
    Width = 121
    Height = 21
    Color = clInactiveCaption
    TabOrder = 0
    OnKeyPress = edtNumero1KeyPress
  end
  object edtNumero2: TEdit
    Left = 136
    Top = 77
    Width = 121
    Height = 21
    TabOrder = 1
    OnKeyPress = edtNumero1KeyPress
  end
  object edtResultado: TEdit
    Left = 136
    Top = 165
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 3
  end
  object BitBtn1: TBitBtn
    Left = 136
    Top = 134
    Width = 121
    Height = 25
    Caption = 'Calcular'
    TabOrder = 2
    OnClick = BitBtn1Click
  end
  object cbTipoOperacao: TComboBox
    Left = 136
    Top = 107
    Width = 121
    Height = 21
    TabOrder = 4
    Text = 'Somar'
    Items.Strings = (
      'Somar'
      'Subtrair'
      'Multiplicar'
      'Divis'#227'o')
  end
end
