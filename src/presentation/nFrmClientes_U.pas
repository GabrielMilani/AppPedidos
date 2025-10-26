unit nFrmClientes_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Datasnap.DBClient, nCliente_U, nRepositorioMem_U;

type
  TnFrmClientes = class(TForm)
    pnlTopo: TPanel;
    lblNome: TLabel;
    txtNome: TEdit;
    txtDocumento: TEdit;
    lblDocumento: TLabel;
    cbAtivo: TCheckBox;
    btnAdicionar: TButton;
    dbgClientes: TDBGrid;
    procedure btnAdicionarClick(Sender: TObject);
  private
    FRepoClientes: TnRepositorioMem<TnCliente>;
    FcdsClientes: TClientDataSet;
    FDataSource: TDataSource;
    procedure CriarDados;
    procedure RecarregarGrid;
    procedure LimparCampos;
    procedure ValidarEntrada;
  public
    constructor Create(AOwner: TComponent; const _ARepo: TnRepositorioMem<TnCliente>); reintroduce;
    destructor destroy; override;
  end;

var
  nFrmClientes: TnFrmClientes;

implementation

{$R *.dfm}

{ TnFrmClientes }

procedure TnFrmClientes.btnAdicionarClick(Sender: TObject);
var
  ACliente: TnCliente;
begin
  ValidarEntrada;

  for ACliente in FRepoClientes.Listar do
  begin
    if SameText(Trim(ACliente.CpfCnpj), txtDocumento.text) then
    begin
      ShowMessage('Este CPF/CNPJ já está cadastrado.');
      Exit; // sai sem adicionar de novo
    end;
  end;

  ACliente := TnCliente.Create;
  ACliente.CodigoCliente := FRepoClientes.Listar.Count + 1;
  ACliente.Nome := Trim(txtNome.Text);
  ACliente.CpfCnpj := Trim(txtDocumento.Text);
  ACliente.Ativo := cbAtivo.Checked;

  FRepoClientes.Adicionar(ACliente);
  RecarregarGrid;
  LimparCampos;
end;

constructor TnFrmClientes.Create(AOwner: TComponent; const _ARepo: TnRepositorioMem<TnCliente>);
begin
  inherited Create(AOwner);
  if not Assigned(_ARepo) then
    raise Exception.Create('Erro no Repositorio');
  FRepoClientes := _ARepo;
  if not Assigned(FcdsClientes) then
    CriarDados;
  RecarregarGrid;
end;

procedure TnFrmClientes.CriarDados;
begin
  FcdsClientes := TClientDataSet.Create(Self);
  FcdsClientes.FieldDefs.Clear;
  FcdsClientes.FieldDefs.Add('Codigo',   ftInteger);
  FcdsClientes.FieldDefs.Add('Nome',     ftString, 150);
  FcdsClientes.FieldDefs.Add('CpfCnpj',  ftString, 50);
  FcdsClientes.FieldDefs.Add('Ativo',    ftBoolean);
  FcdsClientes.CreateDataSet;

  FDataSource := TDataSource.Create(Self);
  FDataSource.DataSet := FcdsClientes;
  dbgClientes.DataSource := FDataSource;
end;

destructor TnFrmClientes.destroy;
begin
  FcdsClientes.Free;
  inherited;
end;

procedure TnFrmClientes.LimparCampos;
begin
  txtNome.Clear;
  txtDocumento.Clear;
  cbAtivo.Checked := True;
end;

procedure TnFrmClientes.RecarregarGrid;
var
  AItem: TnCliente;
begin
  FcdsClientes.DisableControls;
  try
    FcdsClientes.EmptyDataSet;
    for AItem in FRepoClientes.Listar do
    begin
      FcdsClientes.Append;
      FcdsClientes.FieldByName('Codigo').AsInteger  := AItem.CodigoCliente;
      FcdsClientes.FieldByName('Nome').AsString     := AItem.Nome;
      FcdsClientes.FieldByName('CpfCnpj').AsString  := AItem.CpfCnpj;
      FcdsClientes.FieldByName('Ativo').AsBoolean   := AItem.Ativo;
      FcdsClientes.Post;
    end;
    FcdsClientes.First;
  finally
    FcdsClientes.EnableControls;
  end;
end;

procedure TnFrmClientes.ValidarEntrada;
begin
  if txtNome.Text = '' then
    raise Exception.Create('Nome vazio!');
  if txtDocumento.Text = '' then
    raise Exception.Create('Documento vazio!');
end;

end.
