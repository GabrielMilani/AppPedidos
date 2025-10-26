object nFrmClientes: TnFrmClientes
  Left = 0
  Top = 0
  Caption = 'Clientes'
  ClientHeight = 441
  ClientWidth = 566
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  Visible = True
  WindowState = wsMaximized
  TextHeight = 15
  object pnlTopo: TPanel
    Left = 0
    Top = 0
    Width = 566
    Height = 64
    Align = alTop
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 0
    object lblNome: TLabel
      Left = 11
      Top = 9
      Width = 33
      Height = 15
      Caption = 'Nome'
    end
    object lblDocumento: TLabel
      Left = 266
      Top = 9
      Width = 53
      Height = 15
      Caption = 'CPF/CNPJ'
    end
    object txtNome: TEdit
      Left = 11
      Top = 26
      Width = 249
      Height = 23
      TabOrder = 0
    end
    object txtDocumento: TEdit
      Left = 266
      Top = 26
      Width = 146
      Height = 23
      NumbersOnly = True
      TabOrder = 1
    end
    object cbAtivo: TCheckBox
      Left = 418
      Top = 29
      Width = 63
      Height = 17
      Caption = 'Ativo'
      Checked = True
      State = cbChecked
      TabOrder = 2
    end
    object btnAdicionar: TButton
      Left = 479
      Top = 24
      Width = 66
      Height = 25
      Caption = 'Adicionar'
      TabOrder = 3
      OnClick = btnAdicionarClick
    end
  end
  object dbgClientes: TDBGrid
    Left = 0
    Top = 64
    Width = 566
    Height = 377
    Align = alClient
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
end
