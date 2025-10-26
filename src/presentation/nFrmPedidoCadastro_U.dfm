object nFrmPedidoCadastro: TnFrmPedidoCadastro
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Cadastro de Pedido'
  ClientHeight = 615
  ClientWidth = 908
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlFiltro: TPanel
    Left = 0
    Top = 0
    Width = 908
    Height = 105
    Align = alTop
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 0
    object lblCliente: TLabel
      Left = 7
      Top = 6
      Width = 37
      Height = 15
      Caption = 'Cliente'
    end
    object lblStatus: TLabel
      Left = 98
      Top = 46
      Width = 48
      Height = 15
      Caption = 'Produtos'
    end
    object lblQtde: TLabel
      Left = 373
      Top = 46
      Width = 62
      Height = 15
      Caption = 'Quantidade'
    end
    object lblPreco: TLabel
      Left = 482
      Top = 46
      Width = 30
      Height = 15
      Caption = 'Pre'#231'o'
    end
    object Label1: TLabel
      Left = 282
      Top = 6
      Width = 32
      Height = 15
      Caption = 'Status'
    end
    object lbldata: TLabel
      Left = 433
      Top = 6
      Width = 70
      Height = 15
      Caption = 'Data Emiss'#227'o'
    end
    object lblNumPedido: TLabel
      Left = 7
      Top = 46
      Width = 67
      Height = 15
      Caption = 'Num Pedido'
    end
    object cbProduto: TComboBox
      Left = 98
      Top = 62
      Width = 269
      Height = 23
      TabOrder = 0
      OnChange = cbProdutoChange
    end
    object cbClientes: TComboBox
      Left = 7
      Top = 22
      Width = 269
      Height = 23
      TabOrder = 1
    end
    object txtQtde: TEdit
      Left = 373
      Top = 62
      Width = 103
      Height = 23
      NumbersOnly = True
      TabOrder = 2
    end
    object txtPreco: TEdit
      Left = 482
      Top = 62
      Width = 96
      Height = 23
      NumbersOnly = True
      TabOrder = 3
    end
    object btnAdicionar: TButton
      Left = 584
      Top = 61
      Width = 66
      Height = 25
      Caption = 'Adicionar'
      TabOrder = 4
      OnClick = btnAdicionarClick
    end
    object cbStatus: TComboBox
      Left = 282
      Top = 22
      Width = 145
      Height = 23
      TabOrder = 5
    end
    object dtEmissao: TDateTimePicker
      Left = 433
      Top = 22
      Width = 145
      Height = 23
      Date = 45956.000000000000000000
      Time = 0.394683993057697100
      TabOrder = 6
    end
    object txtNumero: TEdit
      Left = 7
      Top = 62
      Width = 85
      Height = 23
      NumbersOnly = True
      ReadOnly = True
      TabOrder = 7
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 550
    Width = 908
    Height = 65
    Align = alBottom
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 1
    DesignSize = (
      908
      65)
    object lblTotal: TLabel
      Left = 11
      Top = 25
      Width = 26
      Height = 15
      Caption = 'Total'
    end
    object btnSalvar: TButton
      Left = 813
      Top = 21
      Width = 80
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Salvar'
      TabOrder = 0
      OnClick = btnSalvarClick
    end
    object txtTotal: TEdit
      Left = 47
      Top = 22
      Width = 78
      Height = 23
      TabOrder = 1
    end
  end
  object dbgItens: TDBGrid
    Left = 0
    Top = 105
    Width = 908
    Height = 445
    Align = alClient
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
end
