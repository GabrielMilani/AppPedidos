unit nFrmProdutos_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids, nRepositorioMem_U, nProduto_U, Datasnap.DBClient;

type
  TnFrmProdutos = class(TForm)
    pnlTopo: TPanel;
    lblDescricao: TLabel;
    lblPreco: TLabel;
    txtDescricao: TEdit;
    txtPreco: TEdit;
    cbAtivo: TCheckBox;
    btnAdicionar: TButton;
    dbgProdutos: TDBGrid;
    procedure btnAdicionarClick(Sender: TObject);
  private
    FRepoProdutos: TnRepositorioMem<TnProduto>;
    FcdsProdutos: TClientDataSet;
    FDataSource: TDataSource;
    procedure CriarDados;
    procedure RecarregarGrid;
    procedure LimparCampos;
    procedure ValidarEntrada;
  public
    constructor Create(AOwner: TComponent; const _ARepo: TnRepositorioMem<TnProduto>); reintroduce;
    destructor destroy; override;
  end;

var
  nFrmProdutos: TnFrmProdutos;

implementation

{$R *.dfm}

{ TnFrmProdutos }

procedure TnFrmProdutos.btnAdicionarClick(Sender: TObject);
var
  AProduto: TnProduto;
begin
  ValidarEntrada;

  for AProduto in FRepoProdutos.Listar do
  begin
    if SameText(Trim(AProduto.Descricao), txtDescricao.text) then
    begin
      ShowMessage('Este CPF/CNPJ já está cadastrado.');
      Exit;
    end;
  end;

  AProduto := TnProduto.Create;
  AProduto.CodigoProduto := FRepoProdutos.Listar.Count + 1;
  AProduto.Descricao := Trim(txtDescricao.Text);
  AProduto.PrecoUnit := StrToFloat(txtPreco.Text);
  AProduto.Ativo := cbAtivo.Checked;

  FRepoProdutos.Adicionar(AProduto);
  RecarregarGrid;
  LimparCampos;
end;

constructor TnFrmProdutos.Create(AOwner: TComponent; const _ARepo: TnRepositorioMem<TnProduto>);
begin
  inherited Create(AOwner);
  if not Assigned(_ARepo) then
    raise Exception.Create('Erro no Repositorio TnProduto');
  FRepoProdutos := _ARepo;
  if not Assigned(FcdsProdutos) then
    CriarDados;
  RecarregarGrid;
end;

procedure TnFrmProdutos.CriarDados;
begin
  FcdsProdutos := TClientDataSet.Create(Self);
  FcdsProdutos.FieldDefs.Clear;
  FcdsProdutos.FieldDefs.Add('Codigo', ftInteger);
  FcdsProdutos.FieldDefs.Add('Descricao', ftString, 150);
  FcdsProdutos.FieldDefs.Add('Preco', ftFloat);
  FcdsProdutos.FieldDefs.Add('Ativo', ftBoolean);
  FcdsProdutos.CreateDataSet;

  FDataSource := TDataSource.Create(Self);
  FDataSource.DataSet := FcdsProdutos;
  dbgProdutos.DataSource := FDataSource;
end;

destructor TnFrmProdutos.destroy;
begin
  FcdsProdutos.Free;
  inherited;
end;

procedure TnFrmProdutos.LimparCampos;
begin
  txtDescricao.Clear;
  txtPreco.Clear;
  cbAtivo.Checked := True;
end;

procedure TnFrmProdutos.RecarregarGrid;
var
  AItem: TnProduto;
begin
  FcdsProdutos.DisableControls;
  try
    FcdsProdutos.EmptyDataSet;
    for AItem in FRepoProdutos.Listar do
    begin
      FcdsProdutos.Append;
      FcdsProdutos.FieldByName('Codigo').AsInteger := AItem.CodigoProduto;
      FcdsProdutos.FieldByName('Descricao').AsString := AItem.Descricao;
      FcdsProdutos.FieldByName('Preco').AsFloat := AItem.PrecoUnit;
      FcdsProdutos.FieldByName('Ativo').AsBoolean := AItem.Ativo;
      FcdsProdutos.Post;
    end;
    FcdsProdutos.First;
  finally
    FcdsProdutos.EnableControls;
  end;
end;

procedure TnFrmProdutos.ValidarEntrada;
begin
  if txtDescricao.Text = '' then
    raise Exception.Create('Descrição vazia!');
  if (StrToFloat(txtPreco.Text) = 0) or (txtPreco.Text = '') then
    raise Exception.Create('Preço zerado!');
end;

end.
