unit nPedido_U;

interface

uses
  System.Generics.Collections, nPedidoItem_U, System.SysUtils;

type
  TnStatusPedido = (spAberto, spFaturado, spCancelado);

type
  TnPedido = class
  private
    FItens: TObjectList<TnPedidoItem>;
    FNumero: string;
    FStatus: TnStatusPedido;
    FValorTotal: Double;
    FDataEmissao: TDateTime;
    FCodigoPedido: Integer;
    FCodigoCliente: Integer;
    procedure SetCodigoCliente(const Value: Integer);
    procedure SetCodigoPedido(const Value: Integer);
    procedure SetDataEmissao(const Value: TDateTime);
    procedure SetItens(const Value: TObjectList<TnPedidoItem>);
    procedure SetNumero(const Value: string);
    procedure SetStatus(const Value: TnStatusPedido);
    procedure SetValorTotal(const Value: Double);
  public
    constructor Create;
    destructor Destroy; override;
    function CalcularTotal: Double;
    procedure ValidarSalvar;
    procedure Faturar;

    property CodigoPedido: Integer read FCodigoPedido write SetCodigoPedido;
    property Numero: string read FNumero write SetNumero;
    property CodigoCliente: Integer read FCodigoCliente write SetCodigoCliente;
    property DataEmissao: TDateTime read FDataEmissao write SetDataEmissao;
    property ValorTotal: Double read FValorTotal write SetValorTotal;
    property Status: TnStatusPedido read FStatus write SetStatus;
    property Itens: TObjectList<TnPedidoItem> read FItens write SetItens;
  end;

implementation

{ TnPedido }

function TnPedido.CalcularTotal: Double;
var
  AItem: TnPedidoItem;
begin
  FValorTotal := 0;
  for AItem in FItens do
    FValorTotal := FValorTotal + AItem.Total;
  Result := FValorTotal;
end;

constructor TnPedido.Create;
begin
  FItens := TObjectList<TnPedidoItem>.Create(True);
  FStatus := spAberto;
  FDataEmissao := Now;
end;

destructor TnPedido.Destroy;
begin
  FItens.Free;
  inherited;
end;

procedure TnPedido.Faturar;
begin
  if FStatus = spFaturado then
    raise Exception.Create('Pedido já está faturado.');

  if FItens.Count = 0 then
    raise Exception.Create('Não é possível faturar um pedido sem itens.');

  FStatus := spFaturado;
end;


procedure TnPedido.SetCodigoCliente(const Value: Integer);
begin
  FCodigoCliente := Value;
end;

procedure TnPedido.SetCodigoPedido(const Value: Integer);
begin
  FCodigoPedido := Value;
end;

procedure TnPedido.SetDataEmissao(const Value: TDateTime);
begin
  FDataEmissao := Value;
end;

procedure TnPedido.SetItens(const Value: TObjectList<TnPedidoItem>);
begin
  FItens := Value;
end;

procedure TnPedido.SetNumero(const Value: string);
begin
  FNumero := Value;
end;

procedure TnPedido.SetStatus(const Value: TnStatusPedido);
begin
  if (FStatus = spFaturado) and (Value <> spFaturado) then
    raise Exception.Create('Não e possível alterar pedidos já faturado!')
  else
    FStatus := Value;
end;

procedure TnPedido.SetValorTotal(const Value: Double);
begin
  FValorTotal := Value;
end;

procedure TnPedido.ValidarSalvar;
begin
  if FItens.Count = 0 then
    raise Exception.Create('Não e possível salvar pedidos sem itens!');
  for var AItem in FItens do
  begin
    if AItem.Qtde <= 0 then
      raise Exception.Create('Não e possível salvar pedidos com a quantidade de itens zerada!');
    if AItem.PrecoUnit <= 0 then
      raise Exception.Create('Não e possível salvar pedidos com produtos sem preço!');
  end;
end;

end.
