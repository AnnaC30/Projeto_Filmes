unit UnitCatalogo;

interface

uses
  Winapi.Windows, Winapi.ShellAPI, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Graphics, Vcl.Dialogs, Vcl.Imaging.Jpeg,
  FireDAC.Comp.Client,
  FireDAC.Phys.PG,
  FireDAC.Phys.PGDef,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Error,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.UI.Intf,
  FireDAC.Phys.Intf,
  FireDAC.Phys,
  FireDAC.VCLUI.Wait,
  FireDAC.Comp.UI,
  FireDAC.Phys.PGWrapper,
  FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet,
  UnitModelos, UnitServicos,
  Generics.Collections,
  System.Net.HttpClient, System.JSON, System.NetEncoding;

type
  TFormCatalogo = class(TForm)
    pnlTopo:             TPanel;
    lblTituloPagina:     TLabel;
    scbCatalogo:         TScrollBox;
    pnlRodape:           TPanel;
    lblFilmeSelecionado: TLabel;
    btnReviews:          TButton;
    btnBuscarOnline:     TButton;
    btnGerenciarFilmes:  TButton;
    btnVoltar:           TButton;
    FDConnection1:       TFDConnection;
    FDPhysPgDriverLink1: TFDPhysPgDriverLink;
    FDQueryFilmes:       TFDQuery;
    FDQueryReviews:      TFDQuery;
    procedure btnReviewsClick(Sender: TObject);
    procedure btnBuscarOnlineClick(Sender: TObject);
    procedure btnGerenciarFilmesClick(Sender: TObject);
    procedure btnVoltarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FFilmeSelecionadoId: Integer;
    FListaFilmes:        TObjectList<TFilme>;
    procedure CardFilmeClick(Sender: TObject);
  public
    procedure CarregarCatalogo;
  end;

var
  FormCatalogo: TFormCatalogo;

implementation

uses UnitReviews, UnitFilmes, UnitSplash;

{$R *.dfm}

procedure TFormCatalogo.FormShow(Sender: TObject);
begin
  FDPhysPgDriverLink1.VendorLib := 'C:\Program Files\PostgreSQL\17\bin\libpq.dll';
  FFilmeSelecionadoId := 0;
  btnReviews.Enabled  := False;
  CarregarCatalogo;
end;

procedure TFormCatalogo.CarregarCatalogo;
var
  Servico:              TFilmeServico;
  Filme:                TFilme;
  Card:                 TPanel;
  LblTitulo, LblGenero: TLabel;
  Img:                  TImage;
  Posicao:              Integer;
  CaminhoImagem:        string;
begin
  scbCatalogo.DestroyComponents;

  Servico := TFilmeServico.Create(FDConnection1);
  try
    FListaFilmes := Servico.ListarTodos;
    Posicao      := 0;

    for Filme in FListaFilmes do
    begin
      Card         := TPanel.Create(scbCatalogo);
      Card.Parent  := scbCatalogo;
      Card.Width   := 160;
      Card.Height  := 220;
      Card.Left    := (Posicao mod 4) * 175 + 10;
      Card.Top     := (Posicao div 4) * 235 + 10;
      Card.Caption := '';
      Card.Tag     := Filme.Id;
      Card.Cursor  := crHandPoint;
      Card.OnClick := CardFilmeClick;

      Img          := TImage.Create(Card);
      Img.Parent   := Card;
      Img.Left     := 0;
      Img.Top      := 0;
      Img.Width    := 160;
      Img.Height   := 160;
      Img.Stretch  := True;
      Img.OnClick  := CardFilmeClick;
      Img.Tag      := Filme.Id;

      CaminhoImagem := ExtractFilePath(Application.ExeName) +
                       'imagens\' + LowerCase(Filme.Titulo) + '.jpg';

      if FileExists(CaminhoImagem) then
        Img.Picture.LoadFromFile(CaminhoImagem);

      LblTitulo            := TLabel.Create(Card);
      LblTitulo.Parent     := Card;
      LblTitulo.Caption    := Filme.Titulo;
      LblTitulo.Top        := 165;
      LblTitulo.Left       := 5;
      LblTitulo.Width      := 150;
      LblTitulo.WordWrap   := True;
      LblTitulo.Font.Style := [fsBold];
      LblTitulo.OnClick    := CardFilmeClick;
      LblTitulo.Tag        := Filme.Id;

      LblGenero            := TLabel.Create(Card);
      LblGenero.Parent     := Card;
      LblGenero.Caption    := Filme.Genero;
      LblGenero.Top        := 195;
      LblGenero.Left       := 5;
      LblGenero.Width      := 150;
      LblGenero.Font.Color := clGray;
      LblGenero.OnClick    := CardFilmeClick;
      LblGenero.Tag        := Filme.Id;

      Inc(Posicao);
    end;
  finally
    Servico.Free;
  end;
end;

procedure TFormCatalogo.CardFilmeClick(Sender: TObject);
var
  Servico: TFilmeServico;
  Filme:   TFilme;
begin
  FFilmeSelecionadoId := (Sender as TControl).Tag;

  Servico := TFilmeServico.Create(FDConnection1);
  try
    Filme := Servico.BuscarPorId(FFilmeSelecionadoId);
    if Assigned(Filme) then
    begin
      lblFilmeSelecionado.Caption := 'Selecionado: ' + Filme.Descricao;
      btnReviews.Enabled          := True;
      Filme.Free;
    end;
  finally
    Servico.Free;
  end;
end;

procedure TFormCatalogo.btnReviewsClick(Sender: TObject);
begin
  FormReviews.FilmeId := FFilmeSelecionadoId;
  FormReviews.Show;
  Self.Hide;
end;

procedure TFormCatalogo.btnGerenciarFilmesClick(Sender: TObject);
begin
  FormFilmes.Show;
  Self.Hide;
end;

procedure TFormCatalogo.btnVoltarClick(Sender: TObject);
begin
  FormSplash.Show;
  Self.Hide;
end;

procedure TFormCatalogo.btnBuscarOnlineClick(Sender: TObject);
var
  Servico: TFilmeServico;
  Filme:   TFilme;
  URL:     string;
begin
  if FFilmeSelecionadoId = 0 then
  begin
    ShowMessage('Selecione um filme primeiro!');
    Exit;
  end;

  Servico := TFilmeServico.Create(FDConnection1);
  try
    Filme := Servico.BuscarPorId(FFilmeSelecionadoId);
    if Assigned(Filme) then
    begin
      URL := 'https://www.youtube.com/results?search_query=' +
             TNetEncoding.URL.Encode(Filme.Titulo + ' trailer oficial');
      ShellExecute(0, 'open', PChar(URL), nil, nil, SW_SHOWNORMAL);
      Filme.Free;
    end;
  finally
    Servico.Free;
  end;
end;

end.
