unit nFrmSqlPreview_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.StdCtrls,
  System.Generics.Collections;

type
  TnFrmSqlPreview = class(TForm)
    pnlRoot: TPanel;
    memSQL: TMemo;
    Splitter1: TSplitter;
    pnlParams: TPanel;
    lvParams: TListView;
  private
    { Private declarations }
  public
    procedure Exibir(const _ASql: string; const _AParams: TDictionary<string, string>);
    constructor Create(AOwner: TComponent; const _ASql: string; const _AParams: TDictionary<string, string>); reintroduce;
  end;

var
  nFrmSqlPreview: TnFrmSqlPreview;

implementation

{$R *.dfm}

{ TnFrmSqlPreview }

constructor TnFrmSqlPreview.Create(AOwner: TComponent; const _ASql: string;
  const _AParams: TDictionary<string, string>);
begin
  inherited Create(AOwner);
  Exibir(_ASql, _AParams);
end;

procedure TnFrmSqlPreview.Exibir(const _ASql: string; const _AParams: TDictionary<string, string>);
var
  APar: TPair<string, string>;
  AItem: TListItem;
begin
  memSQL.Lines.Text := _ASql;

  lvParams.Items.BeginUpdate;
  try
    lvParams.Items.Clear;
    if Assigned(_AParams) then
      for APar in _AParams do
      begin
        AItem := lvParams.Items.Add;
        AItem.Caption := APar.Key;        // Nome
        AItem.SubItems.Add(APar.Value);   // Valor
      end;
  finally
    lvParams.Items.EndUpdate;
  end;
end;

end.
