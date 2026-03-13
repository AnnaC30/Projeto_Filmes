unit UnitReviews;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.Samples.Spin, Vcl.Dialogs,
  Generics.Collections,
  UnitModelos, UnitServicos;

type
  TFormReviews = class(TForm)
    pnlTopoReviews: TPanel;
    lblNomeFilme:   TLabel;
    lblMediaNotas:  TLabel;
    bvlSeparador:   TBevel;
    lblListaTitle:  TLabel;
    lvReviews:      TListView;
    btnEditar:      TButton;
    btnExcluir:     TButton;
    bvlSeparador2:  TBevel;
    lblNovaTitle:   TLabel;
    lblNota:        TLabel;
    speNota:        TSpinEdit;
    lblEstrelas:    TLabel;
    lblOpiniao:     TLabel;
    memOpiniao:     TMemo;
    btnSalvar:      TButton;
    btnLimpar:      TButton;
    btnVoltar:      TButton;
    procedure btnSalvarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnVoltarClick(Sender: TObject);
    procedure speNotaChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FReviewEditandoId: Integer;
    procedure CarregarReviews;
    procedure AtualizarMedia;
    procedure LimparCampos;
  public
    FilmeId: Integer;
  end;

var
  FormReviews: TFormReviews;

implementation

uses UnitCatalogo;

{$R *.dfm}

procedure TFormReviews.FormShow(Sender: TObject);
var
  Servico: TFilmeServico;
  Filme:   TFilme;
begin
  FReviewEditandoId := 0;

  Servico := TFilmeServico.Create(FormCatalogo.FDConnection1);
  try
    Filme := Servico.BuscarPorId(FilmeId);
    if Assigned(Filme) then
    begin
      lblNomeFilme.Caption := Filme.Titulo + ' (' + IntToStr(Filme.Ano) + ')';
      Filme.Free;
    end;
  finally
    Servico.Free;
  end;

  CarregarReviews;
  AtualizarMedia;
  LimparCampos;
end;

procedure TFormReviews.CarregarReviews;
var
  Servico: TReviewServico;
  Lista:   TObjectList<TReview>;
  Rev:     TReview;
  Item:    TListItem;
begin
  lvReviews.Items.Clear;

  if lvReviews.Columns.Count = 0 then
  begin
    with lvReviews.Columns.Add do begin Caption := 'ID';      Width := 40;  end;
    with lvReviews.Columns.Add do begin Caption := 'Nota';    Width := 80;  end;
    with lvReviews.Columns.Add do begin Caption := 'Opinião'; Width := 250; end;
    with lvReviews.Columns.Add do begin Caption := 'Data';    Width := 100; end;
  end;

  Servico := TReviewServico.Create(FormCatalogo.FDConnection1);
  try
    Lista := Servico.ListarPorFilme(FilmeId);
    try
      for Rev in Lista do
      begin
        Item         := lvReviews.Items.Add;
        Item.Caption := IntToStr(Rev.Id);
        Item.SubItems.Add(Rev.NotaEmEstrelas);
        Item.SubItems.Add(Rev.Opiniao);
        Item.SubItems.Add(DateToStr(Rev.Data));
        Item.Data    := Pointer(Rev.Id);
      end;
    finally
      Lista.Free;
    end;
  finally
    Servico.Free;
  end;
end;

procedure TFormReviews.AtualizarMedia;
var
  Servico:  TReviewServico;
  Media:    Double;
  Estrelas: string;
  i:        Integer;
begin
  Servico := TReviewServico.Create(FormCatalogo.FDConnection1);
  try
    Media    := Servico.MediaNotas(FilmeId);
    Estrelas := '';
    for i := 1 to Round(Media)   do Estrelas := Estrelas + '★';
    for i := Round(Media)+1 to 5 do Estrelas := Estrelas + '☆';
    lblMediaNotas.Caption := Format('Média: %s  (%.1f)', [Estrelas, Media]);
  finally
    Servico.Free;
  end;
end;

procedure TFormReviews.speNotaChange(Sender: TObject);
var
  Rev: TReview;
begin
  Rev := TReview.Create(0, speNota.Value, '');
  try
    lblEstrelas.Caption := Rev.NotaEmEstrelas;
  finally
    Rev.Free;
  end;
end;

procedure TFormReviews.btnSalvarClick(Sender: TObject);
var
  Servico: TReviewServico;
  Rev:     TReview;
begin
  if Trim(memOpiniao.Text) = '' then
  begin
    ShowMessage('Por favor, escreva sua opinião!');
    Exit;
  end;

  Servico := TReviewServico.Create(FormCatalogo.FDConnection1);
  try
    Rev := TReview.Create(FilmeId, speNota.Value, memOpiniao.Text);
    try
      if FReviewEditandoId = 0 then
      begin
        Servico.Inserir(Rev);
        ShowMessage('Review salva com sucesso!');
      end
      else
      begin
        Rev.Id            := FReviewEditandoId;
        Servico.Atualizar(Rev);
        ShowMessage('Review atualizada!');
        FReviewEditandoId := 0;
      end;
    finally
      Rev.Free;
    end;
  finally
    Servico.Free;
  end;

  CarregarReviews;
  AtualizarMedia;
  LimparCampos;
end;

procedure TFormReviews.btnEditarClick(Sender: TObject);
begin
  if lvReviews.Selected = nil then
  begin
    ShowMessage('Selecione uma review para editar!');
    Exit;
  end;

  FReviewEditandoId  := Integer(lvReviews.Selected.Data);
  memOpiniao.Text    := lvReviews.Selected.SubItems[1];
  btnSalvar.Caption  := '💾 Atualizar Review';
end;

procedure TFormReviews.btnExcluirClick(Sender: TObject);
var
  Servico:  TReviewServico;
  ReviewId: Integer;
begin
  if lvReviews.Selected = nil then
  begin
    ShowMessage('Selecione uma review para excluir!');
    Exit;
  end;

  if MessageDlg('Deseja excluir esta review?',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    ReviewId := Integer(lvReviews.Selected.Data);
    Servico  := TReviewServico.Create(FormCatalogo.FDConnection1);
    try
      Servico.Excluir(ReviewId);
    finally
      Servico.Free;
    end;
    CarregarReviews;
    AtualizarMedia;
  end;
end;

procedure TFormReviews.btnLimparClick(Sender: TObject);
begin
  LimparCampos;
end;

procedure TFormReviews.LimparCampos;
begin
  speNota.Value       := 1;
  memOpiniao.Text     := '';
  lblEstrelas.Caption := '★☆☆☆☆';
  btnSalvar.Caption   := '💾 Salvar Review';
  FReviewEditandoId   := 0;
end;

procedure TFormReviews.btnVoltarClick(Sender: TObject);
begin
  FormCatalogo.Show;
  Self.Hide;
end;

end.
