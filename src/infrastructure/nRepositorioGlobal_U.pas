unit nRepositorioGlobal_U;

interface

uses
  System.Generics.Collections, nRepositorioMem_U, nCliente_U, nProduto_U, nPedido_U;

type
  TnRepositorioGlobal = class
  private
    FClientes: TnRepositorioMem<TnCliente>;
    FProdutos: TnRepositorioMem<TnProduto>;
    FPedidos: TnRepositorioMem<TnPedido>;
  public
    constructor Create;
    destructor Destroy; override;

    property Clientes: TnRepositorioMem<TnCliente> read FClientes;
    property Produtos: TnRepositorioMem<TnProduto> read FProdutos;
    property Pedidos: TnRepositorioMem<TnPedido> read FPedidos;

  end;

implementation

{ TnRepositorioGlobal }

constructor TnRepositorioGlobal.Create;
begin
  inherited;
  FClientes := TnRepositorioMem<TnCliente>.Create;
  FProdutos := TnRepositorioMem<TnProduto>.Create;
  FPedidos := TnRepositorioMem<TnPedido>.Create;
end;

destructor TnRepositorioGlobal.Destroy;
begin
  FClientes.Free;
  FProdutos.Free;
  FPedidos.Free;
  inherited;
end;

end.
