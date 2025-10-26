unit nFrmPedidos_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.StrUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls,  System.TypInfo,
  Data.DB, Vcl.Grids, Vcl.DBGrids, nRepositorioMem_U, nPedido_U, nCliente_U,
  nProduto_U, Datasnap.DBClient, System.JSON, System.IOUtils, System.SysUtils,
  nSqlBuilder_U, nFrmSqlPreview_U, nFrmPedidoCadastro_U;

type
  TnFrmPedidos = class(TForm)
    pnlFiltro: TPanel;
    lblCliente: TLabel;
    lblStatus: TLabel;
    btnFiltrar: TButton;
    Panel1: TPanel;
    btnNovoPedido: TButton;
    cbStatus: TComboBox;
    dtInicio: TDateTimePicker;
    lblDe: TLabel;
    dtFim: TDateTimePicker;
    Label1: TLabel;
    lblAte: TLabel;
    txtBusca: TEdit;
    btnFaturar: TButton;
    btnExportarCSV: TButton;
    btnExportarJSON: TButton;
    dbgPedidos: TDBGrid;
    btnSqlPreview: TButton;
    cbClientes: TComboBox;
    btnExcluir: TButton;
    procedure btnSqlPreviewClick(Sender: TObject);
    procedure btnNovoPedidoClick(Sender: TObject);
    procedure dbgPedidosDblClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure dbgPedidosCellClick(Column: TColumn);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnExportarCSVClick(Sender: TObject);
    procedure btnExportarJSONClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    FRepoPedidos: TnRepositorioMem<TnPedido>;
    FRepoClientes: TnRepositorioMem<TnCliente>;
    FRepoProdutos: TnRepositorioMem<TnProduto>;

    cdsPedidos: TClientDataSet;
    dsPedidos: TDataSource;

    procedure CriarEstruturaCds;
    procedure RecarregarGrid;
    procedure AplicarFiltros;
    procedure FaturarPedidoSelecionado;
    procedure ExportarPedidos(const _AFormato: string);
    procedure CarregarClientes;
  public
    constructor Create(AOwner: TComponent; const _ARepoPed: TnRepositorioMem<TnPedido>;
                                           const _ARepoCli: TnRepositorioMem<TnCliente>;
                                           const _ARepoProd: TnRepositorioMem<TnProduto>);
  end;

var
  nFrmPedidos: TnFrmPedidos;

implementation

{$R *.dfm}

{ TnFrmPedidos }

procedure TnFrmPedidos.AplicarFiltros;
var
  AFiltroStatus, AFiltroCliente, AFiltroTexto: string;
  ADataIni, ADataFim: TDateTime;
begin
  cdsPedidos.Filtered := False;
  cdsPedidos.Filter := '';

  AFiltroStatus := Trim(cbStatus.Text);
  AFiltroTexto := Trim(txtBusca.Text);
  ADataIni := dtInicio.Date;
  ADataFim := dtFim.Date;

  if cbClientes.ItemIndex >= 0 then
    AFiltroCliente := TnCliente(cbClientes.Items.Objects[cbClientes.ItemIndex]).Nome
  else
    AFiltroCliente := '';

  // Filtros dinâmicos
  if AFiltroStatus <> '' then
    cdsPedidos.Filter := cdsPedidos.Filter + Format('Status = ''%s''', [AFiltroStatus]);

  if AFiltroCliente <> '' then
  begin
    if cdsPedidos.Filter <> '' then
      cdsPedidos.Filter := cdsPedidos.Filter + ' AND ';
    cdsPedidos.Filter := cdsPedidos.Filter + Format('Cliente LIKE ''%%%s%%''', [AFiltroCliente]);
  end;

  if AFiltroTexto <> '' then
  begin
    if cdsPedidos.Filter <> '' then
      cdsPedidos.Filter := cdsPedidos.Filter + ' AND ';
    cdsPedidos.Filter := cdsPedidos.Filter +
      Format('(Numero LIKE ''%%%s%%'' OR Cliente LIKE ''%%%s%%'')', [AFiltroTexto, AFiltroTexto]);
  end;

  // Filtro de data
  if (ADataIni <= ADataFim) then
  begin
    if cdsPedidos.Filter <> '' then
      cdsPedidos.Filter := cdsPedidos.Filter + ' AND ';
    cdsPedidos.Filter := cdsPedidos.Filter +
      Format('(DataEmissao >= ''%s'' AND DataEmissao <= ''%s'')',
      [FormatDateTime('yyyy-mm-dd', ADataIni), FormatDateTime('yyyy-mm-dd', ADataFim)]);
  end;

  // 🔹 Se não houver nenhum filtro, mantém todos os pedidos
  if cdsPedidos.Filter = '' then
  begin
    cdsPedidos.Filtered := False;
    Exit;
  end;

  cdsPedidos.Filtered := True;
end;

procedure TnFrmPedidos.btnExcluirClick(Sender: TObject);
var
  ACodigo: Integer;
  APedido: TnPedido;
begin
  if cdsPedidos.IsEmpty then
  begin
    ShowMessage('Nenhum pedido selecionado.');
    Exit;
  end;

  if MessageDlg('Confirma a exclusão do pedido selecionado?', mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  ACodigo := cdsPedidos.FieldByName('CodigoPedido').AsInteger;
  APedido := nil;
  for var P in FRepoPedidos.Listar do
    if P.CodigoPedido = ACodigo then
    begin
      APedido := P;
      Break;
    end;

  if not Assigned(APedido) then
  begin
    ShowMessage('Pedido não encontrado no repositório.');
    Exit;
  end;

  if APedido.Status = spFaturado then
  begin
    ShowMessage('Não é possível excluir um pedido já faturado.');
    Exit;
  end;

  FRepoPedidos.Excluir(APedido);

  RecarregarGrid;

  ShowMessage('Pedido excluído com sucesso.');
end;

procedure TnFrmPedidos.btnExportarCSVClick(Sender: TObject);
begin
  ExportarPedidos('CSV');
end;

procedure TnFrmPedidos.btnExportarJSONClick(Sender: TObject);
begin
  ExportarPedidos('JSON');
end;

procedure TnFrmPedidos.btnFaturarClick(Sender: TObject);
begin
  if cdsPedidos.IsEmpty then
  begin
    ShowMessage('Nenhum pedido selecionado.');
    Exit;
  end;

  if SameText(cdsPedidos.FieldByName('Status').AsString, 'spFaturado') then
  begin
    ShowMessage('Este pedido já está faturado.');
    Exit;
  end;

  FaturarPedidoSelecionado;
end;

procedure TnFrmPedidos.btnFiltrarClick(Sender: TObject);
begin
  AplicarFiltros;
end;

procedure TnFrmPedidos.btnNovoPedidoClick(Sender: TObject);
var
  ACadastro: TnFrmPedidoCadastro;
begin
  ACadastro := TnFrmPedidoCadastro.Create(Self, FRepoPedidos, FRepoClientes, FRepoProdutos);
  try
    ACadastro.ShowModal;
    RecarregarGrid;
  finally
    ACadastro.Free;
  end;
end;

procedure TnFrmPedidos.btnSqlPreviewClick(Sender: TObject);
var
  AFiltro: TnSqlFiltro;
  ABuilder: TnSqlBuilder;
  AForm: TnFrmSqlPreview;
begin

  FillChar(AFiltro, SizeOf(AFiltro), 0);
  AFiltro.DataInicio  := dtInicio.Date;
  AFiltro.DataFim     := dtFim.Date;
   if cbClientes.ItemIndex >= 0 then
    AFiltro.ClienteNome := TnCliente(cbClientes.Items.Objects[cbClientes.ItemIndex]).Nome
  else
    AFiltro.ClienteNome := '';
  AFiltro.Status      := cbStatus.Text;
  AFiltro.TextoLivre  := Trim(txtBusca.Text);
  AFiltro.OrderBy     := obData;
  AFiltro.Ascendente  := True;

  ABuilder := TnSqlBuilder.Create(AFiltro);
  try
    ABuilder.GerarSelect;

    AForm := TnFrmSqlPreview.Create(Self, ABuilder.Sql, ABuilder.Params);
    AForm.ShowModal;
  finally
    ABuilder.Free;
  end;
end;

procedure TnFrmPedidos.CarregarClientes;
var
  ACliente: TnCliente;
begin
  cbClientes.Items.Clear;
  for ACliente in FRepoClientes.Listar do
    if ACliente.Ativo then
      cbClientes.Items.AddObject(ACliente.Nome, TObject(ACliente));
end;

constructor TnFrmPedidos.Create(AOwner: TComponent; const _ARepoPed: TnRepositorioMem<TnPedido>;
                                                    const _ARepoCli: TnRepositorioMem<TnCliente>;
                                                    const _ARepoProd: TnRepositorioMem<TnProduto>);
begin
  inherited Create(AOwner);
  cbStatus.Items.Clear;
  cbStatus.Items.Add('Aberto');
  cbStatus.Items.Add('Faturado');
  cbStatus.Items.Add('Cancelado');
  cbStatus.ItemIndex := -1;


  FRepoPedidos := _ARepoPed;
  FRepoClientes := _ARepoCli;
  FRepoProdutos := _ARepoProd;

  CriarEstruturaCds;
  RecarregarGrid;

end;

procedure TnFrmPedidos.CriarEstruturaCds;
begin
  cdsPedidos := TClientDataSet.Create(Self);
  dsPedidos := TDataSource.Create(Self);

  cdsPedidos.FieldDefs.Add('CodigoPedido', ftInteger);
  cdsPedidos.FieldDefs.Add('Numero', ftString, 30);
  cdsPedidos.FieldDefs.Add('Cliente', ftString, 150);
  cdsPedidos.FieldDefs.Add('DataEmissao', ftDateTime);
  cdsPedidos.FieldDefs.Add('ValorTotal', ftFloat);
  cdsPedidos.FieldDefs.Add('Status', ftString, 15);
  cdsPedidos.CreateDataSet;

  dsPedidos.DataSet := cdsPedidos;
  dbgPedidos.DataSource := dsPedidos;
end;

procedure TnFrmPedidos.dbgPedidosCellClick(Column: TColumn);
begin
  if cdsPedidos.IsEmpty then
    Exit;

  btnFaturar.Enabled := not SameText(cdsPedidos.FieldByName('Status').AsString, 'spFaturado');
end;

procedure TnFrmPedidos.dbgPedidosDblClick(Sender: TObject);
var
  ACodigo: Integer;
  APedido: TnPedido;
  ACadastro: TnFrmPedidoCadastro;
begin
  if cdsPedidos.IsEmpty then Exit;

  ACodigo := cdsPedidos.FieldByName('CodigoPedido').AsInteger;

  APedido := nil;
  for var P in FRepoPedidos.Listar do
    if P.CodigoPedido = ACodigo then
    begin
      APedido := P;
      Break;
    end;

  if not Assigned(APedido) then
  begin
    ShowMessage('Pedido não encontrado.');
    Exit;
  end;

  ACadastro := TnFrmPedidoCadastro.Create(Self, FRepoPedidos, FRepoClientes, FRepoProdutos, APedido);
  try
    ACadastro.ShowModal;
    RecarregarGrid;
  finally
    ACadastro.Free;
  end;
end;

procedure TnFrmPedidos.ExportarPedidos(const _AFormato: string);
var
  ALista: TJSONArray;
  AObj: TJSONObject;
  APedido: TnPedido;
  ACliente: TnCliente;
  APath: string;
  SL: TStringList;
begin
  if FRepoPedidos.Listar.Count = 0 then
  begin
    ShowMessage('Não há pedidos para exportar.');
    Exit;
  end;

  if SameText(_AFormato, 'JSON') then
  begin
    ALista := TJSONArray.Create;
    try
      for APedido in FRepoPedidos.Listar do
      begin
        ACliente := nil;
        for var C in FRepoClientes.Listar do
          if C.CodigoCliente = APedido.CodigoCliente then
            ACliente := C;

        AObj := TJSONObject.Create;
        AObj.AddPair('Codigo', TJSONNumber.Create(APedido.CodigoPedido));
        AObj.AddPair('Numero', APedido.Numero);
        AObj.AddPair('Cliente', IfThen(Assigned(ACliente), ACliente.Nome, ''));
        AObj.AddPair('DataEmissao', DateToStr(APedido.DataEmissao));
        AObj.AddPair('ValorTotal', TJSONNumber.Create(APedido.ValorTotal));
        AObj.AddPair('Status', GetEnumName(TypeInfo(TnStatusPedido), Ord(APedido.Status)));
        ALista.AddElement(AObj);
      end;

      APath := TPath.Combine(ExtractFilePath(Application.ExeName), 'Pedidos.json');
      TFile.WriteAllText(APath, ALista.Format);
      ShowMessage('Exportado: ' + APath);
    finally
      ALista.Free;
    end;
  end
  else // CSV
  begin
    SL := TStringList.Create;
    try
      SL.Add('Codigo;Numero;Cliente;DataEmissao;ValorTotal;Status');

      for APedido in FRepoPedidos.Listar do
      begin
        ACliente := nil;
        for var C in FRepoClientes.Listar do
          if C.CodigoCliente = APedido.CodigoCliente then
            ACliente := C;

        SL.Add(Format('%d;%s;%s;%s;%.2f;%s', [
          APedido.CodigoPedido,
          APedido.Numero,
          IfThen(Assigned(ACliente), ACliente.Nome, ''),
          DateToStr(APedido.DataEmissao),
          APedido.ValorTotal,
          GetEnumName(TypeInfo(TnStatusPedido), Ord(APedido.Status))
        ]));
      end;

      APath := TPath.Combine(ExtractFilePath(Application.ExeName), 'Pedidos.csv');
      SL.SaveToFile(APath, TEncoding.UTF8);
      ShowMessage('Exportado: ' + APath);
    finally
      SL.Free;
    end;
  end;
end;

procedure TnFrmPedidos.FaturarPedidoSelecionado;
var
  APedido: TnPedido;
  ACodigo: Integer;
begin
  if cdsPedidos.IsEmpty then
    Exit;

  ACodigo := cdsPedidos.FieldByName('CodigoPedido').AsInteger;

  for APedido in FRepoPedidos.Listar do
  begin
    if APedido.CodigoPedido = ACodigo then
    begin
      APedido.Faturar;
      Break;
    end;
  end;

  RecarregarGrid;
  ShowMessage('Pedido faturado com sucesso.');
end;

procedure TnFrmPedidos.FormShow(Sender: TObject);
begin
  CarregarClientes;
end;

procedure TnFrmPedidos.RecarregarGrid;
var
  APedido: TnPedido;
  ACliente: TnCliente;
begin
  cdsPedidos.DisableControls;
  try
    cdsPedidos.EmptyDataSet;

    for APedido in FRepoPedidos.Listar do
    begin
      // procura nome do cliente
      ACliente := nil;
      for var C in FRepoClientes.Listar do
        if C.CodigoCliente = APedido.CodigoCliente then
          ACliente := C;

      cdsPedidos.Append;
      cdsPedidos.FieldByName('CodigoPedido').AsInteger := APedido.CodigoPedido;
      cdsPedidos.FieldByName('Numero').AsString := APedido.Numero;
      cdsPedidos.FieldByName('Cliente').AsString := IfThen(Assigned(ACliente), ACliente.Nome, '');
      cdsPedidos.FieldByName('DataEmissao').AsDateTime := APedido.DataEmissao;
      cdsPedidos.FieldByName('ValorTotal').AsFloat := APedido.ValorTotal;
      cdsPedidos.FieldByName('Status').AsString := GetEnumName(TypeInfo(TnStatusPedido), Ord(APedido.Status));
      cdsPedidos.Post;
    end;

    cdsPedidos.First;
  finally
    cdsPedidos.EnableControls;
  end;
end;

end.
