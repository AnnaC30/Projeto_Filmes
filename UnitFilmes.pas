unit UnitFilmes;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.Dialogs,
  Vcl.Imaging.Jpeg,
  System.IOUtils,
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  Generics.Collections,
  UnitModelos, UnitServicos;

type
  TFormFilmes = class(TForm)
    pnlTopo:              TPanel;
    lblTitulo:            TLabel;
    lblCampoTitulo:       TLabel;
    edtTitulo:            TEdit;
    lblCampoGenero:       TLabel;
    edtGenero:            TEdit;
    lblCampoAno:          TLabel;
    edtAno:               TEdit;
    lblCampoSinopse:      TLabel;
    memSinopse:           TMemo;
    btnSelecionarImagem:  TButton;
    lblImagemSelecionada: TButton;
    btnSalvar:            TButton;
    btnEditar:            TButton;
    btnExcluir:           TButton;
    btnLimpar:            TButton;
    lvFilmes:             TListView;
    btnVoltar:            TButton;
    procedure FormShow(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnVoltarClick(Sender: TObject);
    procedure btnSelecionarImagemClick(Sender: TObject);
  private
    FFilmeEditandoId:   Integer;
    FCaminhoImagemTemp: string;
    procedure CarregarFilmes;
    procedure LimparCampos;
  public
  end;

var
  FormFilmes: TFormFilmes;

implementation

uses UnitCatalogo;

{$R *.dfm}

procedure TFormFilmes.FormShow(Sender: TObject);
begin
  FFilmeEditandoId   := 0;
  FCaminhoImagemTemp := '';
  CarregarFilmes;
  LimparCampos;
end;

procedure TFormFilmes.CarregarFilmes;
var
  Servico: TFilmeServico;
  Lista:   TObjectList<TFilme>;
  Filme:   TFilme;
  Item:    TListItem;
begin
  lvFilmes.Items.Clear;

  if lvFilmes.Columns.Count = 0 then
  begin
    with lvFilmes.Columns.Add do begin Caption := 'ID';     Width := 40;  end;
    with lvFilmes.Columns.Add do begin Caption := 'Título'; Width := 200; end;
    with lvFilmes.Columns.Add do begin Caption := 'Gênero'; Width := 120; end;
    with lvFilmes.Columns.Add do begin Caption := 'Ano';    Width := 60;  end;
  end;

  Servico := TFilmeServico.Create(FormCatalogo.FDConnection1);
  try
    Lista := Servico.ListarTodos;
    try
      for Filme in Lista do
      begin
        Item         := lvFilmes.Items.Add;
        Item.Caption := IntToStr(Filme.Id);
        Item.SubItems.Add(Filme.Titulo);
        Item.SubItems.Add(Filme.Genero);
        Item.SubItems.Add(IntToStr(Filme.Ano));
        Item.Data    := Pointer(Filme.Id);
      end;
    finally
      Lista.Free;
    end;
  finally
    Servico.Free;
  end;
end;

procedure TFormFilmes.btnSelecionarImagemClick(Sender: TObject);
var
  Dialogo: TOpenDialog;
begin
  Dialogo := TOpenDialog.Create(nil);
  try
    Dialogo.Title  := 'Selecionar imagem do filme';
    Dialogo.Filter := 'Imagens JPEG|*.jpg;*.jpeg';
    if Dialogo.Execute then
    begin
      FCaminhoImagemTemp           := Dialogo.FileName;
      lblImagemSelecionada.Caption := ExtractFileName(Dialogo.FileName);
    end;
  finally
    Dialogo.Free;
  end;
end;

procedure TFormFilmes.btnSalvarClick(Sender: TObject);
var
  Qry: TFDQuery;
begin
  if Trim(edtTitulo.Text) = '' then
  begin
    ShowMessage('Por favor, preencha o título!');
    Exit;
  end;
  if Trim(edtAno.Text) = '' then
  begin
    ShowMessage('Por favor, preencha o ano!');
    Exit;
  end;

  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FormCatalogo.FDConnection1;

    if FFilmeEditandoId = 0 then
    begin
      Qry.SQL.Text :=
        'INSERT INTO filmes (titulo, genero, ano, sinopse) ' +
        'VALUES (:titulo, :genero, :ano, :sinopse)';
    end
    else
    begin
      Qry.SQL.Text :=
        'UPDATE filmes SET titulo = :titulo, genero = :genero, ' +
        'ano = :ano, sinopse = :sinopse WHERE id = :id';
      Qry.ParamByName('id').AsInteger := FFilmeEditandoId;
    end;

    Qry.ParamByName('titulo').AsString  := edtTitulo.Text;
    Qry.ParamByName('genero').AsString  := edtGenero.Text;
    Qry.ParamByName('ano').AsInteger    := StrToInt(edtAno.Text);
    Qry.ParamByName('sinopse').AsString := memSinopse.Text;
    Qry.ExecSQL;

    if FFilmeEditandoId = 0 then
      ShowMessage('Filme cadastrado com sucesso!')
    else
      ShowMessage('Filme atualizado com sucesso!');

  finally
    Qry.Free;
  end;

  if FCaminhoImagemTemp <> '' then
  begin
    TFile.Copy(
      FCaminhoImagemTemp,
      ExtractFilePath(Application.ExeName) + 'imagens\' +
      LowerCase(edtTitulo.Text) + '.jpg',
      True
    );
    FCaminhoImagemTemp := '';
  end;

  CarregarFilmes;
  LimparCampos;
end;

procedure TFormFilmes.btnEditarClick(Sender: TObject);
begin
  if lvFilmes.Selected = nil then
  begin
    ShowMessage('Selecione um filme para editar!');
    Exit;
  end;

  FFilmeEditandoId  := Integer(lvFilmes.Selected.Data);
  edtTitulo.Text    := lvFilmes.Selected.SubItems[0];
  edtGenero.Text    := lvFilmes.Selected.SubItems[1];
  edtAno.Text       := lvFilmes.Selected.SubItems[2];
  btnSalvar.Caption := '💾 Atualizar Filme';
end;

procedure TFormFilmes.btnExcluirClick(Sender: TObject);
var
  Qry:     TFDQuery;
  FilmeId: Integer;
begin
  if lvFilmes.Selected = nil then
  begin
    ShowMessage('Selecione um filme para excluir!');
    Exit;
  end;

  if MessageDlg('Deseja excluir este filme? Todas as reviews também serão excluídas!',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    FilmeId := Integer(lvFilmes.Selected.Data);
    Qry     := TFDQuery.Create(nil);
    try
      Qry.Connection := FormCatalogo.FDConnection1;
      Qry.SQL.Text   := 'DELETE FROM filmes WHERE id = :id';
      Qry.ParamByName('id').AsInteger := FilmeId;
      Qry.ExecSQL;
      ShowMessage('Filme excluído com sucesso!');
    finally
      Qry.Free;
    end;
    CarregarFilmes;
    LimparCampos;
  end;
end;

procedure TFormFilmes.btnLimparClick(Sender: TObject);
begin
  LimparCampos;
end;

procedure TFormFilmes.LimparCampos;
begin
  edtTitulo.Text               := '';
  edtGenero.Text               := '';
  edtAno.Text                  := '';
  memSinopse.Text              := '';
  lblImagemSelecionada.Caption := 'Nenhuma imagem selecionada';
  FCaminhoImagemTemp           := '';
  btnSalvar.Caption            := '💾 Salvar';
  FFilmeEditandoId             := 0;
end;

procedure TFormFilmes.btnVoltarClick(Sender: TObject);
begin
  FormCatalogo.CarregarCatalogo;
  FormCatalogo.Show;
  Self.Hide;
end;

end.
