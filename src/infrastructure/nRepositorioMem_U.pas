unit nRepositorioMem_U;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TnRepositorioMem<T: class> = class
  private
    FLista: TObjectList<T>;
  public
    constructor Create;
    destructor Destroy; override;

    function Listar: TObjectList<T>;
    procedure Adicionar(const _AItem: T);
    procedure Excluir(const _AItem: T);
    procedure Limpar;
  end;

implementation

{ TnRepositorioMem<T> }

procedure TnRepositorioMem<T>.Adicionar(const _AItem: T);
begin
  if not Assigned(_AItem) then
    raise Exception.Create('Tentativa de adicionar objeto nulo.');
  FLista.Add(_AItem);
end;

constructor TnRepositorioMem<T>.Create;
begin
  inherited Create;
  FLista := TObjectList<T>.Create(True);
end;

destructor TnRepositorioMem<T>.Destroy;
begin
  FLista.Free;
  inherited;
end;

procedure TnRepositorioMem<T>.Excluir(const _AItem: T);
begin
  if Assigned(_AItem) then
    FLista.Remove(_AItem);
end;

procedure TnRepositorioMem<T>.Limpar;
begin
  FLista.Clear;
end;

function TnRepositorioMem<T>.Listar: TObjectList<T>;
begin
  Result := FLista;
end;

end.
