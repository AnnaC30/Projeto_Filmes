unit UnitModelos;

interface

type
  TFilme = class
  private
    FId:      Integer;
    FTitulo:  string;
    FGenero:  string;
    FAno:     Integer;
    FSinopse: string;
    FCapaUrl: string;
  public
    constructor Create(AId: Integer; ATitulo, AGenero: string;
                       AAno: Integer; ASinopse, ACapaUrl: string);

    property Id:      Integer read FId      write FId;
    property Titulo:  string  read FTitulo  write FTitulo;
    property Genero:  string  read FGenero  write FGenero;
    property Ano:     Integer read FAno     write FAno;
    property Sinopse: string  read FSinopse write FSinopse;
    property CapaUrl: string  read FCapaUrl write FCapaUrl;

    function Descricao: string;
  end;

  TReview = class
  private
    FId:      Integer;
    FFilmeId: Integer;
    FNota:    Integer;
    FOpiniao: string;
    FData:    TDate;
  public
    constructor Create(AFilmeId, ANota: Integer; AOpiniao: string);

    property Id:      Integer read FId      write FId;
    property FilmeId: Integer read FFilmeId write FFilmeId;
    property Nota:    Integer read FNota    write FNota;
    property Opiniao: string  read FOpiniao write FOpiniao;
    property Data:    TDate   read FData    write FData;

    function NotaValida: Boolean;
    function NotaEmEstrelas: string;
  end;

implementation

uses SysUtils;


constructor TFilme.Create(AId: Integer; ATitulo, AGenero: string;
                          AAno: Integer; ASinopse, ACapaUrl: string);
begin
  FId      := AId;
  FTitulo  := ATitulo;
  FGenero  := AGenero;
  FAno     := AAno;
  FSinopse := ASinopse;
  FCapaUrl := ACapaUrl;
end;

function TFilme.Descricao: string;
begin
  Result := FTitulo + ' (' + IntToStr(FAno) + ') — ' + FGenero;
end;


constructor TReview.Create(AFilmeId, ANota: Integer; AOpiniao: string);
begin
  FFilmeId := AFilmeId;
  FNota    := ANota;
  FOpiniao := AOpiniao;
  FData    := Now;
end;

function TReview.NotaValida: Boolean;
begin
  Result := (FNota >= 1) and (FNota <= 5);
end;

function TReview.NotaEmEstrelas: string;
var
  i: Integer;
begin
  Result := '';
  for i := 1 to FNota       do Result := Result + '★';
  for i := FNota + 1 to 5   do Result := Result + '☆';
end;

end.
