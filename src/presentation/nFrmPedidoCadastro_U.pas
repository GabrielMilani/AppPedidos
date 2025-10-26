unit nFrmPedidoCadastro_U;

interface

uses
  Winapi.Windows, System.SysUtils, System.StrUtils, System.Classes, Vcl.Forms, Vcl.Controls,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, Datasnap.DBClient, Data.DB,
  nPedido_U, nPedidoItem_U, nCliente_U, nProduto_U, nRepositorioMem_U,
  Vcl.ComCtrls, Vcl.Dialogs, System.Generics.Collections;

type
  TnFrmPedidoCadastro = class(TForm)
    pnlFiltro: TPanel;
    lblCliente: TLabel;
    lblStatus: TLabel;
    lblQtde: TLabel;
    cbProduto: TComboBox;
    cbClientes: TComboBox;
    txtQtde: TEdit;
    txtPreco: TEdit;
    lblPreco: TLabel;
    btnAdicionar: TButton;
    Panel1: TPanel;
    btnSalvar: TButton;
    dbgItens: TDBGrid;
    lblTotal: TLabel;
    txtTotal: TEdit;
    cbStatus: TComboBox;
    Label1: TLabel;
    dtEmissao: TDateTimePicker;
    lbldata: TLabel;
    txtNumero: TEdit;
    lblNumPedido: TLabel;
    procedure btnSalvarClick(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure cbProdutoChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FPedido: TnPedido;
    FRepoClientes: TnRepositorioMem<TnCliente>;
    FRepoProdutos: TnRepositorioMem<TnProduto>;
    FRepoPedidos: TnRepositorioMem<TnPedido>;

    cdsItens: TClientDataSet;
    dsItens: TDataSource;

    procedure CriarDatasetItens;
    procedure AtualizarGrid;
    procedure CalcularTotal;
    procedure CarregarClientes;
    procedure CarregarProdutos;
    procedure PreencherCampos(const _APedido: TnPedido);
    function GetNextPedidoId(const _ARepo: TnRepositorioMem<TnPedido>): Integer;
    procedure SincronizarItensDoGrid;
  public
    constructor Create(AOwner: TComponent;
      const _ARepoPedidos: TnRepositorioMem<TnPedido>;
      const _ARepoClientes: TnRepositorioMem<TnCliente>;
      const _ARepoProdutos: TnRepositorioMem<TnProduto>;
      const _APedido: TnPedido = nil); reintroduce;
    destructor destroy; override;
    property Pedido: TnPedido read FPedido;
  end;

implementation

{$R *.dfm}

constructor TnFrmPedidoCadastro.Create(AOwner: TComponent;
  const _ARepoPedidos: TnRepositorioMem<TnPedido>;
  const _ARepoClientes: TnRepositorioMem<TnCliente>;
  const _ARepoProdutos: TnRepositorioMem<TnProduto>;
  const _APedido: TnPedido);
begin
inherited Create(AOwner);

  FRepoPedidos := _ARepoPedidos;
  FRepoClientes := _ARepoClientes;
  FRepoProdutos := _ARepoProdutos;

  if Assigned(_APedido) then
  begin
    FPedido := _APedido;
  end
  else
  begin
    FPedido := TnPedido.Create;
    FPedido.CodigoPedido := GetNextPedidoId(FRepoPedidos);
    FPedido.DataEmissao  := Date;
    FPedido.Status       := spAberto;
  end;

  CriarDatasetItens;
  CarregarClientes;
  CarregarProdutos;

  if Assigned(_APedido) then
    PreencherCampos(_APedido);
end;

procedure TnFrmPedidoCadastro.CriarDatasetItens;
begin
  cdsItens := TClientDataSet.Create(Self);
  cdsItens.FieldDefs.Add('CodigoProduto', ftInteger);
  cdsItens.FieldDefs.Add('Produto', ftString, 75);
  cdsItens.FieldDefs.Add('Qtde', ftFloat);
  cdsItens.FieldDefs.Add('PrecoUnit', ftFloat);
  cdsItens.FieldDefs.Add('Total', ftFloat);
  cdsItens.CreateDataSet;

  dsItens := TDataSource.Create(Self);
  dsItens.DataSet := cdsItens;

  dbgItens.DataSource := dsItens;

  if dbgItens.Columns.Count > 0 then
    for var I := 0 to dbgItens.Columns.Count - 1 do
      if SameText(dbgItens.Columns[I].FieldName, 'CodigoProduto') then
        dbgItens.Columns[I].Visible := False;
end;

destructor TnFrmPedidoCadastro.destroy;
begin
  if not FRepoPedidos.Listar.Contains(FPedido) then
    FPedido.Free;
  inherited;
end;

procedure TnFrmPedidoCadastro.FormShow(Sender: TObject);
begin
  CarregarClientes;
  CarregarProdutos;

  if cbStatus.Items.Count = 0 then
  begin
    cbStatus.Items.Add('Aberto');
    cbStatus.Items.Add('Faturado');
    cbStatus.Items.Add('Cancelado');
  end;

  if FPedido.CodigoPedido = 0 then
  begin
    cbStatus.ItemIndex := Ord(spAberto);
    dtEmissao.Date     := Date;
    if txtNumero.Text = '' then
      txtNumero.Text := '';
  end
  else
  begin
    cbStatus.ItemIndex := Ord(FPedido.Status);
    dtEmissao.Date     := FPedido.DataEmissao;
    txtNumero.Text     := FPedido.Numero;
  end;

  CalcularTotal;
end;

function TnFrmPedidoCadastro.GetNextPedidoId(
  const _ARepo: TnRepositorioMem<TnPedido>): Integer;
var
  P: TnPedido;
  AMax: Integer;
begin
  AMax := 0;
  for P in _ARepo.Listar do
    if P.CodigoPedido > AMax then
      AMax := P.CodigoPedido;
  Result := AMax + 1;
end;

procedure TnFrmPedidoCadastro.PreencherCampos(const _APedido: TnPedido);
var
  AItem: TnPedidoItem;
  AProd: TnProduto;
begin
  txtNumero.Text   := _APedido.Numero;
  dtEmissao.Date   := _APedido.DataEmissao;
  cbStatus.ItemIndex := Ord(_APedido.Status);

  for var I := 0 to cbClientes.Items.Count - 1 do
    if TnCliente(cbClientes.Items.Objects[I]).CodigoCliente = _APedido.CodigoCliente then
    begin
      cbClientes.ItemIndex := I;
      Break;
    end;

  cdsItens.DisableControls;
  try
    cdsItens.EmptyDataSet;
    for AItem in _APedido.Itens do
    begin
      AProd := nil;
      for var P in FRepoProdutos.Listar do
        if P.CodigoProduto = AItem.CodigoProduto then
        begin
          AProd := P;
          Break;
        end;

      cdsItens.Append;
      cdsItens.FieldByName('CodigoProduto').AsInteger := AItem.CodigoProduto;
      cdsItens.FieldByName('Produto').AsString        := IfThen(Assigned(AProd), AProd.Descricao, '');
      cdsItens.FieldByName('Qtde').AsFloat            := AItem.Qtde;
      cdsItens.FieldByName('PrecoUnit').AsFloat       := AItem.PrecoUnit;
      cdsItens.FieldByName('Total').AsFloat           := AItem.Total;
      cdsItens.Post;
    end;
  finally
    cdsItens.EnableControls;
  end;

  CalcularTotal;
end;

procedure TnFrmPedidoCadastro.SincronizarItensDoGrid;
var
  It: TnPedidoItem;
begin
  FPedido.Itens.Clear;

  cdsItens.First;
  while not cdsItens.Eof do
  begin
    if (cdsItens.FieldByName('Qtde').AsFloat > 0) and
       (cdsItens.FieldByName('PrecoUnit').AsFloat > 0) then
    begin
      It := TnPedidoItem.Create;
      if cdsItens.FindField('CodigoProduto') <> nil then
        It.CodigoProduto := cdsItens.FieldByName('CodigoProduto').AsInteger
      else
        It.CodigoProduto := 0;

      It.Qtde      := cdsItens.FieldByName('Qtde').AsFloat;
      It.PrecoUnit := cdsItens.FieldByName('PrecoUnit').AsFloat;
      It.Total     := It.Qtde * It.PrecoUnit;

      FPedido.Itens.Add(It);
    end;

    cdsItens.Next;
  end;
end;

procedure TnFrmPedidoCadastro.AtualizarGrid;
var
  Item: TnPedidoItem;
  Produto: TnProduto;
begin
  cdsItens.DisableControls;
  try
    cdsItens.EmptyDataSet;
    for Item in FPedido.Itens do
    begin
      Produto := nil;
      for var P in FRepoProdutos.Listar do
        if P.CodigoProduto = Item.CodigoProduto then
        begin
          Produto := P;
          Break;
        end;

      cdsItens.Append;
      cdsItens.FieldByName('CodigoProduto').AsInteger := Item.CodigoProduto;
      cdsItens.FieldByName('Produto').AsString        := IfThen(Assigned(Produto), Produto.Descricao, '');
      cdsItens.FieldByName('Qtde').AsFloat            := Item.Qtde;
      cdsItens.FieldByName('PrecoUnit').AsFloat       := Item.PrecoUnit;
      cdsItens.FieldByName('Total').AsFloat           := Item.Total;
      cdsItens.Post;
    end;
  finally
    cdsItens.EnableControls;
  end;
end;

procedure TnFrmPedidoCadastro.btnAdicionarClick(Sender: TObject);
var
  AProduto: TnProduto;
  AItem: TnPedidoItem;
  AQtd, APreco: Double;
begin
  if cbProduto.ItemIndex < 0 then
  begin
    ShowMessage('Selecione um produto.');
    Exit;
  end;

  AQtd := StrToFloatDef(txtQtde.Text, 0);
  APreco := StrToFloatDef(txtPreco.Text, 0);

  if (AQtd <= 0) or (APreco <= 0) then
  begin
    ShowMessage('Quantidade e preço devem ser maiores que zero.');
    Exit;
  end;

  AProduto := TnProduto(cbProduto.Items.Objects[cbProduto.ItemIndex]);

  AItem := TnPedidoItem.Create;
  AItem.CodigoProduto := AProduto.CodigoProduto;
  AItem.Qtde := AQtd;
  AItem.PrecoUnit := APreco;
  AItem.Total := AQtd * APreco;
  AItem.CodigoPedido := FPedido.CodigoPedido;

  FPedido.Itens.Add(AItem);

  AtualizarGrid;
  CalcularTotal;
end;

procedure TnFrmPedidoCadastro.btnSalvarClick(Sender: TObject);
var
  AItem: TnPedidoItem;
  PedidoExistente: TnPedido;
  Existe: Boolean;
  ListaTemp: TObjectList<TnPedidoItem>;
begin
  if FPedido.Itens.Count = 0 then
  begin
    ShowMessage('O pedido deve conter pelo menos um item.');
    Exit;
  end;

  for AItem in FPedido.Itens do
  begin
    if (AItem.Qtde <= 0) or (AItem.PrecoUnit <= 0) then
    begin
      ShowMessage(Format('Item inválido: Qtde=%.2f, Preço=%.2f. Corrija antes de salvar.',
        [AItem.Qtde, AItem.PrecoUnit]));
      Exit;
    end;
  end;

  if (cbClientes.ItemIndex >= 0) and Assigned(cbClientes.Items.Objects[cbClientes.ItemIndex]) then
  begin
    FPedido.CodigoCliente := TnCliente(cbClientes.Items.Objects[cbClientes.ItemIndex]).CodigoCliente;
  end
  else if FPedido.CodigoCliente = 0 then
  begin
    ShowMessage('Selecione um cliente.');
    Exit;
  end;
  FPedido.DataEmissao := dtEmissao.Date;
  FPedido.Status := TnStatusPedido(cbStatus.ItemIndex);
  FPedido.ValorTotal := FPedido.CalcularTotal;

  if FPedido.CodigoPedido = 0 then
    FPedido.CodigoPedido := FRepoPedidos.Listar.Count + 1;

  if FPedido.Numero = '' then
    FPedido.Numero := 'PED-' + FormatFloat('0000', FPedido.CodigoPedido);

  Existe := False;
  for PedidoExistente in FRepoPedidos.Listar do
  begin
    if PedidoExistente.CodigoPedido = FPedido.CodigoPedido then
    begin
      PedidoExistente.Numero := FPedido.Numero;
      PedidoExistente.CodigoCliente := FPedido.CodigoCliente;
      PedidoExistente.DataEmissao := FPedido.DataEmissao;
      PedidoExistente.Status := FPedido.Status;
      PedidoExistente.ValorTotal := FPedido.ValorTotal;

      ListaTemp := TObjectList<TnPedidoItem>.Create;
      try
        for AItem in FPedido.Itens do
        begin
          var Novo := TnPedidoItem.Create;
          Novo.CodigoProduto := AItem.CodigoProduto;
          Novo.Qtde := AItem.Qtde;
          Novo.PrecoUnit := AItem.PrecoUnit;
          Novo.Total := AItem.Total;
          ListaTemp.Add(Novo);
        end;

        PedidoExistente.Itens.Clear;
        PedidoExistente.Itens.AddRange(ListaTemp);
      finally
        ListaTemp.Free;
      end;

      Existe := True;
      Break;
    end;
  end;

  if not Existe then
    FRepoPedidos.Adicionar(FPedido);

  ShowMessage('Pedido salvo com sucesso!');
  ModalResult := mrOk;
end;

procedure TnFrmPedidoCadastro.CalcularTotal;
begin
  FPedido.ValorTotal := FPedido.CalcularTotal;
  txtTotal.Text := FormatFloat('0.00', FPedido.ValorTotal);
end;

procedure TnFrmPedidoCadastro.CarregarClientes;
var
  ACliente: TnCliente;
begin
  cbClientes.Items.Clear;
  for ACliente in FRepoClientes.Listar do
    if ACliente.Ativo then
      cbClientes.Items.AddObject(ACliente.Nome, TObject(ACliente));
end;
procedure TnFrmPedidoCadastro.CarregarProdutos;
var
  AProduto: TnProduto;
begin
  cbProduto.Items.Clear;
  for AProduto in FRepoProdutos.Listar do
    if AProduto.Ativo then
      cbProduto.Items.AddObject(AProduto.Descricao, TObject(AProduto));
end;

procedure TnFrmPedidoCadastro.cbProdutoChange(Sender: TObject);
var
  AProduto: TnProduto;
begin
  if cbProduto.ItemIndex < 0 then Exit;

  AProduto := TnProduto(cbProduto.Items.Objects[cbProduto.ItemIndex]);
  txtPreco.Text := FloatToStr(AProduto.PrecoUnit);
end;

end.
