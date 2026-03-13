program CineApp;

uses
  Vcl.Forms,
  UnitSplash   in 'UnitSplash.pas'   {FormSplash},
  UnitCatalogo in 'UnitCatalogo.pas' {FormCatalogo},
  UnitReviews  in 'UnitReviews.pas'  {FormReviews},
  UnitFilmes   in 'UnitFilmes.pas'   {FormFilmes},
  UnitModelos  in 'UnitModelos.pas',
  UnitServicos in 'UnitServicos.pas',
  FireDAC.Phys.PG,
  FireDAC.Phys.PGDef;

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormSplash, FormSplash);
  Application.CreateForm(TFormCatalogo, FormCatalogo);
  Application.CreateForm(TFormReviews, FormReviews);
  Application.CreateForm(TFormFilmes, FormFilmes);
  Application.Run;
end.
