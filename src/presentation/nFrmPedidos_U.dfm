object nFrmPedidos: TnFrmPedidos
  Left = 0
  Top = 0
  Caption = 'Pedidos'
  ClientHeight = 496
  ClientWidth = 640
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  Visible = True
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 162
    Top = 51
    Width = 56
    Height = 15
    Caption = 'Data Inicio'
  end
  object pnlFiltro: TPanel
    Left = 0
    Top = 0
    Width = 640
    Height = 97
    Align = alTop
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 0
    object lblCliente: TLabel
      Left = 11
      Top = 6
      Width = 42
      Height = 15
      Caption = 'Clientes'
    end
    object lblStatus: TLabel
      Left = 167
      Top = 6
      Width = 32
      Height = 15
      Caption = 'Status'
    end
    object lblDe: TLabel
      Left = 323
      Top = 6
      Width = 56
      Height = 15
      Caption = 'Data Inicio'
    end
    object lblAte: TLabel
      Left = 474
      Top = 6
      Width = 47
      Height = 15
      Caption = 'Data Fim'
    end
    object btnFiltrar: TButton
      Left = 553
      Top = 61
      Width = 66
      Height = 25
      Caption = 'Filtrar'
      TabOrder = 0
      OnClick = btnFiltrarClick
    end
    object cbStatus: TComboBox
      Left = 167
      Top = 22
      Width = 145
      Height = 23
      TabOrder = 1
    end
    object dtInicio: TDateTimePicker
      Left = 323
      Top = 22
      Width = 145
      Height = 23
      Date = 45956.000000000000000000
      Time = 0.394683993057697100
      TabOrder = 2
    end
    object txtBusca: TEdit
      Left = 11
      Top = 62
      Width = 526
      Height = 23
      TabOrder = 3
    end
    object cbClientes: TComboBox
      Left = 11
      Top = 22
      Width = 145
      Height = 23
      TabOrder = 4
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 431
    Width = 640
    Height = 65
    Align = alBottom
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 1
    ExplicitLeft = 8
    DesignSize = (
      640
      65)
    object btnNovoPedido: TButton
      Left = 152
      Top = 21
      Width = 85
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Novo Pedido'
      TabOrder = 0
      OnClick = btnNovoPedidoClick
    end
    object btnFaturar: TButton
      Left = 243
      Top = 21
      Width = 66
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Faturar'
      TabOrder = 1
      OnClick = btnFaturarClick
    end
    object btnExportarCSV: TButton
      Left = 387
      Top = 21
      Width = 80
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Exportar CSV'
      TabOrder = 2
      OnClick = btnExportarCSVClick
    end
    object btnExportarJSON: TButton
      Left = 473
      Top = 21
      Width = 80
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Exportar JSON'
      TabOrder = 3
      OnClick = btnExportarJSONClick
    end
    object btnSqlPreview: TButton
      Left = 559
      Top = 21
      Width = 80
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'SQL Preview'
      TabOrder = 4
      OnClick = btnSqlPreviewClick
    end
    object btnExcluir: TButton
      Left = 315
      Top = 21
      Width = 66
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Excluir'
      TabOrder = 5
      OnClick = btnExcluirClick
    end
  end
  object dtFim: TDateTimePicker
    Left = 474
    Top = 22
    Width = 145
    Height = 23
    Date = 45956.000000000000000000
    Time = 0.394683993057697100
    TabOrder = 2
  end
  object dbgPedidos: TDBGrid
    Left = 0
    Top = 97
    Width = 640
    Height = 334
    Align = alClient
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnCellClick = dbgPedidosCellClick
    OnDblClick = dbgPedidosDblClick
  end
end
