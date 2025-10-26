unit nSqlBuilder_U;

interface

uses
  System.SysUtils, System.Generics.Collections, System.StrUtils,
  System.Classes;

type
  TnOrderBy = (obData, obNumero);

  TnSqlFiltro = record
    DataInicio: TDateTime;
    DataFim: TDateTime;
    ClienteNome: string;
    Status: string;
    TextoLivre: string;
    OrderBy: TnOrderBy;
    Ascendente: Boolean;
  end;

  TnSqlBuilder = class
  private
    FFiltro: TnSqlFiltro;
    FSql: string;
    FParams: TDictionary<string, string>;
    function MontarWhere: string;
  public
    constructor Create(const _AFiltro: TnSqlFiltro);
    destructor Destroy; override;

    function GerarSelect: string;
    property Sql: string read FSql;
    property Params: TDictionary<string, string> read FParams;
  end;

implementation

{ TnSqlBuilder }

constructor TnSqlBuilder.Create(const _AFiltro: TnSqlFiltro);
begin
  FFiltro := _AFiltro;
  FParams := TDictionary<string, string>.Create;
end;

destructor TnSqlBuilder.Destroy;
begin
  FParams.Free;
  inherited;
end;

function TnSqlBuilder.MontarWhere: string;
var
  Lista: TStringList;
begin
  Lista := TStringList.Create;
  try
    if FFiltro.DataInicio > 0 then
    begin
      Lista.Add('p.data_emissao >= :data_inicio');
      FParams.Add('data_inicio', DateToStr(FFiltro.DataInicio));
    end;

    if FFiltro.DataFim > 0 then
    begin
      Lista.Add('p.data_emissao <= :data_fim');
      FParams.Add('data_fim', DateToStr(FFiltro.DataFim));
    end;

    if FFiltro.ClienteNome <> '' then
    begin
      Lista.Add('c.nome ILIKE :cliente_nome');
      FParams.Add('cliente_nome', '%' + FFiltro.ClienteNome + '%');
    end;

    if FFiltro.Status <> '' then
    begin
      Lista.Add('p.status = :status');
      FParams.Add('status', FFiltro.Status);
    end;

    if FFiltro.TextoLivre <> '' then
    begin
      Lista.Add('(p.numero ILIKE :texto OR c.nome ILIKE :texto)');
      FParams.Add('texto', '%' + FFiltro.TextoLivre + '%');
    end;

    if Lista.Count > 0 then
      Result := 'WHERE ' + StringReplace(Lista.Text, sLineBreak, ' AND ', [rfReplaceAll])
    else
      Result := '';
  finally
    Lista.Free;
  end;
end;

function TnSqlBuilder.GerarSelect: string;
var
  AOrder: string;
begin
  Params.Clear;
  FSql := 'SELECT p.codigo_pedido, p.numero, c.nome AS cliente, ' +
          'p.data_emissao, p.valor_total, p.status ' +
          'FROM pedidos p ' +
          'JOIN clientes c ON c.codigo_cliente = p.codigo_cliente ' +
          MontarWhere;

  if FFiltro.OrderBy = obNumero then
    AOrder := 'p.numero'
  else
    AOrder := 'p.data_emissao';

  if FFiltro.Ascendente then
    FSql := FSql + Format(' ORDER BY %s ASC', [AOrder])
  else
    FSql := FSql + Format(' ORDER BY %s DESC', [AOrder]);

  Result := FSql;
end;

end.
