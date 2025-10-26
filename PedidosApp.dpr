program PedidosApp;

uses
  Vcl.Forms,
  nFrmMain_U in 'src\presentation\nFrmMain_U.pas' {nFrmMain},
  nRepositorioMem_U in 'src\infrastructure\nRepositorioMem_U.pas',
  nRepositorioGlobal_U in 'src\infrastructure\nRepositorioGlobal_U.pas',
  nCliente_U in 'src\domain\nCliente_U.pas',
  nProduto_U in 'src\domain\nProduto_U.pas',
  nPedidoItem_U in 'src\domain\nPedidoItem_U.pas',
  nPedido_U in 'src\domain\nPedido_U.pas',
  nFrmClientes_U in 'src\presentation\nFrmClientes_U.pas' {nFrmClientes},
  nFrmProdutos_U in 'src\presentation\nFrmProdutos_U.pas' {nFrmProdutos},
  nFrmPedidos_U in 'src\presentation\nFrmPedidos_U.pas' {nFrmPedidos},
  nSqlBuilder_U in 'src\infrastructure\nSqlBuilder_U.pas',
  nFrmSqlPreview_U in 'src\presentation\nFrmSqlPreview_U.pas' {nFrmSqlPreview},
  nFrmPedidoCadastro_U in 'src\presentation\nFrmPedidoCadastro_U.pas' {nFrmPedidoCadastro};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TnFrmMain, nFrmMain);
  Application.Run;
end.
