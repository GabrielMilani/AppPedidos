unit nProduto_U;

interface

type
  TnProduto = class
  private
    FAtivo: Boolean;
    FPrecoUnit: Double;
    FDescricao: string;
    FCodigoProduto: Integer;
    procedure SetAtivo(const Value: Boolean);
    procedure SetCodigoProduto(const Value: Integer);
    procedure SetDescricao(const Value: string);
    procedure SetPrecoUnit(const Value: Double);
  public
    property CodigoProduto: Integer read FCodigoProduto write SetCodigoProduto;
    property Descricao: string read FDescricao write SetDescricao;
    property PrecoUnit: Double read FPrecoUnit write SetPrecoUnit;
    property Ativo: Boolean read FAtivo write SetAtivo;
  end;

implementation

{ TnProduto }

procedure TnProduto.SetAtivo(const Value: Boolean);
begin
  FAtivo := Value;
end;

procedure TnProduto.SetCodigoProduto(const Value: Integer);
begin
  FCodigoProduto := Value;
end;

procedure TnProduto.SetDescricao(const Value: string);
begin
  FDescricao := Value;
end;

procedure TnProduto.SetPrecoUnit(const Value: Double);
begin
  FPrecoUnit := Value;
end;

end.
