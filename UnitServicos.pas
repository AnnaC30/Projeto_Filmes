unit UnitServicos;

interface

uses
  FireDAC.Comp.Client,
  UnitModelos,
  Generics.Collections;

type
  TFilmeServico = class
  private
    FConexao: TFDConnection;
  public
    constructor Create(AConexao: TFDConnection);

    function ListarTodos: TObjectList<TFilme>;
    function BuscarPorId(AId: Integer): TFilme;
  end;

  TReviewServico = class
  private
    FConexao: TFDConnection;
  public
    constructor Create(AConexao: TFDConnection);

    function  ListarPorFilme(AFilmeId: Integer): TObjectList<TReview>;
    procedure Inserir(AReview: TReview);
    procedure Atualizar(AReview: TReview);
    procedure Excluir(AId: Integer);
    function  MediaNotas(AFilmeId: Integer): Double;
  end;

implementation

uses SysUtils, FireDAC.Stan.Param;


constructor TFilmeServico.Create(AConexao: TFDConnection);
begin
  FConexao := AConexao;
end;

function TFilmeServico.ListarTodos: TObjectList<TFilme>;
var
  Qry:   TFDQuery;
  Filme: TFilme;
begin
  Result := TObjectList<TFilme>.Create;
  Qry    := TFDQuery.Create(nil);
  try
    Qry.Connection := FConexao;
    Qry.SQL.Text   := 'SELECT * FROM filmes ORDER BY titulo';
    Qry.Open;
    while not Qry.Eof do
    begin
      Filme := TFilme.Create(
        Qry.FieldByName('id').AsInteger,
        Qry.FieldByName('titulo').AsString,
        Qry.FieldByName('genero').AsString,
        Qry.FieldByName('ano').AsInteger,
        Qry.FieldByName('sinopse').AsString,
        Qry.FieldByName('capa_url').AsString
      );
      Result.Add(Filme);
      Qry.Next;
    end;
  finally
    Qry.Free;
  end;
end;

function TFilmeServico.BuscarPorId(AId: Integer): TFilme;
var
  Qry: TFDQuery;
begin
  Result := nil;
  Qry    := TFDQuery.Create(nil);
  try
    Qry.Connection := FConexao;
    Qry.SQL.Text   := 'SELECT * FROM filmes WHERE id = :id';
    Qry.ParamByName('id').AsInteger := AId;
    Qry.Open;
    if not Qry.IsEmpty then
      Result := TFilme.Create(
        Qry.FieldByName('id').AsInteger,
        Qry.FieldByName('titulo').AsString,
        Qry.FieldByName('genero').AsString,
        Qry.FieldByName('ano').AsInteger,
        Qry.FieldByName('sinopse').AsString,
        Qry.FieldByName('capa_url').AsString
      );
  finally
    Qry.Free;
  end;
end;


constructor TReviewServico.Create(AConexao: TFDConnection);
begin
  FConexao := AConexao;
end;

function TReviewServico.ListarPorFilme(AFilmeId: Integer): TObjectList<TReview>;
var
  Qry: TFDQuery;
  Rev: TReview;
begin
  Result := TObjectList<TReview>.Create;
  Qry    := TFDQuery.Create(nil);
  try
    Qry.Connection := FConexao;
    Qry.SQL.Text   :=
      'SELECT * FROM reviews WHERE filme_id = :fid ORDER BY data_review DESC';
    Qry.ParamByName('fid').AsInteger := AFilmeId;
    Qry.Open;
    while not Qry.Eof do
    begin
      Rev          := TReview.Create(
        Qry.FieldByName('filme_id').AsInteger,
        Qry.FieldByName('nota').AsInteger,
        Qry.FieldByName('opiniao').AsString
      );
      Rev.Id   := Qry.FieldByName('id').AsInteger;
      Rev.Data := Qry.FieldByName('data_review').AsDateTime;
      Result.Add(Rev);
      Qry.Next;
    end;
  finally
    Qry.Free;
  end;
end;

procedure TReviewServico.Inserir(AReview: TReview);
var
  Qry: TFDQuery;
begin
  if not AReview.NotaValida then
    raise Exception.Create('A nota deve ser entre 1 e 5!');

  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConexao;
    Qry.SQL.Text   :=
      'INSERT INTO reviews (filme_id, nota, opiniao) VALUES (:fid, :nota, :op)';
    Qry.ParamByName('fid').AsInteger  := AReview.FilmeId;
    Qry.ParamByName('nota').AsInteger := AReview.Nota;
    Qry.ParamByName('op').AsString    := AReview.Opiniao;
    Qry.ExecSQL;
  finally
    Qry.Free;
  end;
end;

procedure TReviewServico.Atualizar(AReview: TReview);
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConexao;
    Qry.SQL.Text   :=
      'UPDATE reviews SET nota = :nota, opiniao = :op WHERE id = :id';
    Qry.ParamByName('nota').AsInteger := AReview.Nota;
    Qry.ParamByName('op').AsString    := AReview.Opiniao;
    Qry.ParamByName('id').AsInteger   := AReview.Id;
    Qry.ExecSQL;
  finally
    Qry.Free;
  end;
end;

procedure TReviewServico.Excluir(AId: Integer);
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConexao;
    Qry.SQL.Text   := 'DELETE FROM reviews WHERE id = :id';
    Qry.ParamByName('id').AsInteger := AId;
    Qry.ExecSQL;
  finally
    Qry.Free;
  end;
end;

function TReviewServico.MediaNotas(AFilmeId: Integer): Double;
var
  Qry: TFDQuery;
begin
  Result := 0;
  Qry    := TFDQuery.Create(nil);
  try
    Qry.Connection := FConexao;
    Qry.SQL.Text   :=
      'SELECT AVG(nota) as media FROM reviews WHERE filme_id = :fid';
    Qry.ParamByName('fid').AsInteger := AFilmeId;
    Qry.Open;
    if not Qry.IsEmpty then
      Result := Qry.FieldByName('media').AsFloat;
  finally
    Qry.Free;
  end;
end;

end.
