object nFrmProdutos: TnFrmProdutos
  Left = 0
  Top = 0
  Caption = 'Produtos'
  ClientHeight = 441
  ClientWidth = 572
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  Visible = True
  WindowState = wsMaximized
  TextHeight = 15
  object pnlTopo: TPanel
    Left = 0
    Top = 0
    Width = 572
    Height = 65
    Align = alTop
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 0
    object lblDescricao: TLabel
      Left = 11
      Top = 9
      Width = 51
      Height = 15
      Caption = 'Descri'#231#227'o'
    end
    object lblPreco: TLabel
      Left = 351
      Top = 9
      Width = 30
      Height = 15
      Caption = 'Pre'#231'o'
    end
    object txtDescricao: TEdit
      Left = 11
      Top = 26
      Width = 334
      Height = 23
      TabOrder = 0
    end
    object txtPreco: TEdit
      Left = 351
      Top = 26
      Width = 78
      Height = 23
      NumbersOnly = True
      TabOrder = 1
    end
    object cbAtivo: TCheckBox
      Left = 434
      Top = 30
      Width = 63
      Height = 17
      Caption = 'Ativo'
      Checked = True
      State = cbChecked
      TabOrder = 2
    end
    object btnAdicionar: TButton
      Left = 495
      Top = 24
      Width = 66
      Height = 25
      Caption = 'Adicionar'
      TabOrder = 3
      OnClick = btnAdicionarClick
    end
  end
  object dbgProdutos: TDBGrid
    Left = 0
    Top = 65
    Width = 572
    Height = 376
    Align = alClient
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
end
