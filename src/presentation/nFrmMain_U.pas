unit nFrmMain_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes, Vcl.Forms,
  Vcl.Controls, Vcl.Dialogs, Vcl.Menus,
  nRepositorioGlobal_U, nFrmClientes_U, nFrmProdutos_U, nFrmPedidos_U, nFrmSqlPreview_U;

type
  TnFrmMain = class(TForm)
    MainMenu: TMainMenu;
    MenuCadastro: TMenuItem;
    MenuClientes: TMenuItem;
    MenuProdutos: TMenuItem;
    MenuMovimento: TMenuItem;
    MenuPedidos: TMenuItem;
    MenuRelatorios: TMenuItem;
    MenuSQLPreview: TMenuItem;
    procedure MenuClientesClick(Sender: TObject);
    procedure MenuProdutosClick(Sender: TObject);
    procedure MenuPedidosClick(Sender: TObject);
    procedure MenuSQLPreviewClick(Sender: TObject);
  private
    FRepository: TnRepositorioGlobal;
  public
    constructor Create(AOwner: TComponent); override;
    destructor destroy; override;
  end;

var
  nFrmMain: TnFrmMain;

implementation

{$R *.dfm}

constructor TnFrmMain.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FRepository := TnRepositorioGlobal.Create;
end;

destructor TnFrmMain.destroy;
begin
  FRepository.Free;
  inherited;
end;

procedure TnFrmMain.MenuClientesClick(Sender: TObject);
var
  F: TnFrmClientes;
begin
  // evita duplicar
  for var I := 0 to MDIChildCount - 1 do
    if MDIChildren[I] is TnFrmClientes then
    begin
      MDIChildren[I].BringToFront;
      Exit;
    end;

  F := TnFrmClientes.Create(Self, FRepository.Clientes);
  F.Show;
end;

procedure TnFrmMain.MenuPedidosClick(Sender: TObject);
var
  F: TnFrmPedidos;
begin
  for var I := 0 to MDIChildCount - 1 do
    if MDIChildren[I] is TnFrmPedidos then
    begin
      MDIChildren[I].BringToFront;
      Exit;
    end;

  F := TnFrmPedidos.Create(Self,
    FRepository.Pedidos,
    FRepository.Clientes,
    FRepository.Produtos);
  F.Show;
end;

procedure TnFrmMain.MenuProdutosClick(Sender: TObject);
var
  F: TnFrmProdutos;
begin
  for var I := 0 to MDIChildCount - 1 do
    if MDIChildren[I] is TnFrmProdutos then
    begin
      MDIChildren[I].BringToFront;
      Exit;
    end;

  F := TnFrmProdutos.Create(Self, FRepository.Produtos);
  F.Show;
end;

procedure TnFrmMain.MenuSQLPreviewClick(Sender: TObject);
var
  I: Integer;
  AForm: TnFrmSqlPreview;
  AParams: TStringList;
begin
  for I := 0 to MDIChildCount - 1 do
    if MDIChildren[I] is TnFrmSqlPreview then
    begin
      MDIChildren[I].BringToFront;
      Exit;
    end;

  AParams := TStringList.Create;
  try
    AForm := TnFrmSqlPreview.Create(Self, '', nil);
    AForm.FormStyle := fsMDIChild;
    AForm.WindowState := wsMaximized;
    AForm.Show;
  finally

  end;
end;

end.
