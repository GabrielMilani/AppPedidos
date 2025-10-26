unit nCliente_U;

interface

type
  TnCliente = class
  private
    FAtivo: Boolean;
    FCpfCnpj: string;
    FCodigoCliente: Integer;
    FNome: string;
    procedure SetAtivo(const Value: Boolean);
    procedure SetCodigoCliente(const Value: Integer);
    procedure SetCpfCnpj(const Value: string);
    procedure SetNome(const Value: string);
  public
    property CodigoCliente: Integer read FCodigoCliente write SetCodigoCliente;
    property Nome: string read FNome write SetNome;
    property CpfCnpj: string read FCpfCnpj write SetCpfCnpj;
    property Ativo: Boolean read FAtivo write SetAtivo;

  end;

implementation

{ TnCliente }

procedure TnCliente.SetAtivo(const Value: Boolean);
begin
  FAtivo := Value;
end;

procedure TnCliente.SetCodigoCliente(const Value: Integer);
begin
  FCodigoCliente := Value;
end;

procedure TnCliente.SetCpfCnpj(const Value: string);
begin
  FCpfCnpj := Value;
end;

procedure TnCliente.SetNome(const Value: string);
begin
  FNome := Value;
end;

end.
