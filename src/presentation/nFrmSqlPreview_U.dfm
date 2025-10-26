object nFrmSqlPreview: TnFrmSqlPreview
  Left = 0
  Top = 0
  Caption = 'SQL Preview'
  ClientHeight = 561
  ClientWidth = 884
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object pnlRoot: TPanel
    Left = 0
    Top = 0
    Width = 884
    Height = 561
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 558
      Top = 0
      Width = 6
      Height = 561
      Align = alRight
      ExplicitLeft = 624
      ExplicitHeight = 441
    end
    object memSQL: TMemo
      Left = 0
      Top = 0
      Width = 558
      Height = 561
      Align = alClient
      Lines.Strings = (
        'memSQL')
      ScrollBars = ssBoth
      TabOrder = 0
      WordWrap = False
    end
    object pnlParams: TPanel
      Left = 564
      Top = 0
      Width = 320
      Height = 561
      Align = alRight
      BevelOuter = bvNone
      Caption = 'pnlParams'
      TabOrder = 1
      object lvParams: TListView
        Left = 0
        Top = 0
        Width = 320
        Height = 561
        Align = alClient
        Columns = <
          item
            Caption = 'Nome'
            Width = 140
          end
          item
            Caption = 'Valor'
            Width = 160
          end>
        GridLines = True
        ReadOnly = True
        RowSelect = True
        TabOrder = 0
        ViewStyle = vsReport
      end
    end
  end
end
