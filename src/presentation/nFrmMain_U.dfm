object nFrmMain: TnFrmMain
  Left = 0
  Top = 0
  Caption = 'nFrmMain'
  ClientHeight = 567
  ClientWidth = 846
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIForm
  Menu = MainMenu
  Position = poScreenCenter
  Visible = True
  WindowState = wsMaximized
  TextHeight = 15
  object MainMenu: TMainMenu
    Left = 32
    Top = 32
    object MenuCadastro: TMenuItem
      Caption = 'Cadastro'
      object MenuClientes: TMenuItem
        Caption = 'Clientes'
        OnClick = MenuClientesClick
      end
      object MenuProdutos: TMenuItem
        Caption = 'Produtos'
        OnClick = MenuProdutosClick
      end
    end
    object MenuMovimento: TMenuItem
      Caption = 'Movimento'
      object MenuPedidos: TMenuItem
        Caption = 'Pedidos'
        OnClick = MenuPedidosClick
      end
    end
    object MenuRelatorios: TMenuItem
      Caption = 'Relat'#243'rios'
      object MenuSQLPreview: TMenuItem
        Caption = 'SQL Preview'
        OnClick = MenuSQLPreviewClick
      end
    end
  end
end
