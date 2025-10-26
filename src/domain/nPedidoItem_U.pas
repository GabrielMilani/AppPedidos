unit nPedidoItem_U;

interface

type
  TnPedidoItem = class
  private
    FCodigoPedidoItem: Integer;
    FPrecoUnit: Double;
    FCodigoProduto: Integer;
    FTotal: Double;
    FQtde: Double;
    FCodigoPedido: Integer;
    procedure SetCodigoPedido(const Value: Integer);
    procedure SetCodigoPedidoItem(const Value: Integer);
    procedure SetCodigoProduto(const Value: Integer);
    procedure SetPrecoUnit(const Value: Double);
    procedure SetQtde(const Value: Double);
    procedure SetTotal(const Value: Double);
  public
    property CodigoPedidoItem: Integer read FCodigoPedidoItem write SetCodigoPedidoItem;
    property CodigoPedido: Integer read FCodigoPedido write SetCodigoPedido;
    property CodigoProduto: Integer read FCodigoProduto write SetCodigoProduto;
    property Qtde: Double read FQtde write SetQtde;
    property PrecoUnit: Double read FPrecoUnit write SetPrecoUnit;
    property Total: Double read FTotal write SetTotal;
  end;

implementation

{ TnPedidoItem }

procedure TnPedidoItem.SetCodigoPedido(const Value: Integer);
begin
  FCodigoPedido := Value;
end;

procedure TnPedidoItem.SetCodigoPedidoItem(const Value: Integer);
begin
  FCodigoPedidoItem := Value;
end;

procedure TnPedidoItem.SetCodigoProduto(const Value: Integer);
begin
  FCodigoProduto := Value;
end;

procedure TnPedidoItem.SetPrecoUnit(const Value: Double);
begin
  FPrecoUnit := Value;
  FTotal := FQtde * FPrecoUnit;
end;

procedure TnPedidoItem.SetQtde(const Value: Double);
begin
  FQtde := Value;
  FTotal := FQtde * FPrecoUnit;
end;

procedure TnPedidoItem.SetTotal(const Value: Double);
begin
  FTotal := Value;
end;

end.
