object FormFilmes: TFormFilmes
  Left = 0
  Top = 0
  Caption = 'CineApp '#8212' Gerenciar Filmes'
  ClientHeight = 526
  ClientWidth = 442
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object lblCampoTitulo: TLabel
    Left = 10
    Top = 65
    Width = 41
    Height = 27
    Caption = 'T'#237'tulo:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
  end
  object lblCampoGenero: TLabel
    Left = 10
    Top = 95
    Width = 52
    Height = 27
    Caption = 'G'#234'nero:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
  end
  object lblCampoAno: TLabel
    Left = 10
    Top = 125
    Width = 29
    Height = 27
    Caption = 'Ano:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
  end
  object lblCampoSinopse: TLabel
    Left = 10
    Top = 155
    Width = 55
    Height = 27
    Caption = 'Sinopse:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
  end
  object pnlTopo: TPanel
    Left = 0
    Top = 0
    Width = 442
    Height = 50
    Align = alTop
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 10
      Top = 12
      Width = 193
      Height = 37
      Caption = #55356#57260' Gerenciar Filmes'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'Reem Kufi'
      Font.Style = []
      ParentFont = False
    end
  end
  object edtTitulo: TEdit
    Left = 57
    Top = 71
    Width = 250
    Height = 23
    TabOrder = 1
  end
  object edtGenero: TEdit
    Left = 68
    Top = 100
    Width = 250
    Height = 23
    TabOrder = 2
  end
  object edtAno: TEdit
    Left = 57
    Top = 132
    Width = 250
    Height = 23
    TabOrder = 3
  end
  object memSinopse: TMemo
    Left = 68
    Top = 161
    Width = 253
    Height = 60
    TabOrder = 4
  end
  object btnSalvar: TButton
    Left = 340
    Top = 70
    Width = 93
    Height = 24
    Caption = 'Salvar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnClick = btnSalvarClick
  end
  object btnEditar: TButton
    Left = 340
    Top = 100
    Width = 93
    Height = 25
    Caption = 'Editar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnClick = btnEditarClick
  end
  object btnExcluir: TButton
    Left = 340
    Top = 132
    Width = 93
    Height = 25
    Caption = 'Excluir'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 7
    OnClick = btnExcluirClick
  end
  object btnLimpar: TButton
    Left = 341
    Top = 199
    Width = 93
    Height = 25
    Caption = 'Limpar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 8
    OnClick = btnLimparClick
  end
  object lvFilmes: TListView
    Left = 10
    Top = 230
    Width = 423
    Height = 200
    Columns = <>
    ReadOnly = True
    RowSelect = True
    TabOrder = 9
    ViewStyle = vsReport
  end
  object btnVoltar: TButton
    Left = 0
    Top = 486
    Width = 442
    Height = 40
    Align = alBottom
    Caption = #8592' Voltar ao Cat'#225'logo'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 10
    OnClick = btnVoltarClick
  end
  object btnSelecionarImagem: TButton
    Left = 8
    Top = 444
    Width = 169
    Height = 25
    Caption = #55357#56764#65039' Selecionar Imagem'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 11
    OnClick = btnSelecionarImagemClick
  end
  object lblImagemSelecionada: TButton
    Left = 219
    Top = 444
    Width = 215
    Height = 25
    Caption = 'Nenhuma imagem selecionada'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 12
    OnClick = btnSelecionarImagemClick
  end
end
