unit UnitSplash;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Imaging.jpeg;

type
  TFormSplash = class(TForm)
    lblTitulo: TLabel;
    lblSubtitulo: TLabel;
    Image1: TImage;
    btnAcessar: TButton;
    procedure btnAcessarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormSplash: TFormSplash;

implementation

uses UnitCatalogo;

{$R *.dfm}

procedure TFormSplash.btnAcessarClick(Sender: TObject);
begin
  FormCatalogo.Show;
  Self.Hide;
end;

end.
