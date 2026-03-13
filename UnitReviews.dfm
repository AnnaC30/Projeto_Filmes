object FormReviews: TFormReviews
  Left = 0
  Top = 0
  Caption = 'CineApp '#8212' Reviews'
  ClientHeight = 524
  ClientWidth = 525
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object bvlSeparador: TBevel
    Left = 0
    Top = 70
    Width = 525
    Height = 203
    Align = alTop
    ExplicitWidth = 618
  end
  object lblListaTitle: TLabel
    Left = 8
    Top = 76
    Width = 123
    Height = 27
    Caption = 'Reviews existentes:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
  end
  object bvlSeparador2: TBevel
    Left = 0
    Top = 272
    Width = 618
    Height = 249
    Shape = bsTopLine
  end
  object lblNovaTitle: TLabel
    Left = 8
    Top = 288
    Width = 140
    Height = 27
    Caption = 'Escrever nova review:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
  end
  object lblNota: TLabel
    Left = 8
    Top = 328
    Width = 101
    Height = 27
    Caption = 'Sua nota (1 a 5):'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
  end
  object lblEstrelas: TLabel
    Left = 151
    Top = 328
    Width = 100
    Height = 37
    Caption = #9733#9734#9734#9734#9734
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
  end
  object lblOpiniao: TLabel
    Left = 8
    Top = 361
    Width = 81
    Height = 27
    Caption = 'Sua opini'#227'o:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
  end
  object pnlTopoReviews: TPanel
    Left = 0
    Top = 0
    Width = 525
    Height = 70
    Align = alTop
    TabOrder = 0
    object lblNomeFilme: TLabel
      Left = 8
      Top = 10
      Width = 111
      Height = 37
      Caption = 'Nome Filme'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'Reem Kufi'
      Font.Style = []
      ParentFont = False
    end
    object lblMediaNotas: TLabel
      Left = 378
      Top = 17
      Width = 136
      Height = 28
      Caption = 'M'#233'dia: '#9733#9733#9733#9734#9734
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Reem Kufi'
      Font.Style = []
      ParentFont = False
    end
  end
  object lvReviews: TListView
    Left = 8
    Top = 109
    Width = 250
    Height = 150
    Columns = <>
    TabOrder = 1
    ViewStyle = vsReport
  end
  object btnEditar: TButton
    Left = 344
    Top = 241
    Width = 75
    Height = 25
    Caption = 'Editar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = btnEditarClick
  end
  object btnExcluir: TButton
    Left = 442
    Top = 241
    Width = 75
    Height = 25
    Caption = 'Excluir'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = btnExcluirClick
  end
  object speNota: TSpinEdit
    Left = 115
    Top = 334
    Width = 30
    Height = 24
    MaxValue = 5
    MinValue = 1
    TabOrder = 4
    Value = 1
  end
  object memOpiniao: TMemo
    Left = 8
    Top = 391
    Width = 185
    Height = 80
    TabOrder = 5
  end
  object btnSalvar: TButton
    Left = 8
    Top = 490
    Width = 123
    Height = 25
    Caption = 'Salvar Review'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnClick = btnSalvarClick
  end
  object btnLimpar: TButton
    Left = 137
    Top = 491
    Width = 75
    Height = 25
    Caption = 'Limpar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 7
    OnClick = btnLimparClick
  end
  object btnVoltar: TButton
    Left = 371
    Top = 490
    Width = 146
    Height = 25
    Caption = #8592' Voltar ao Cat'#225'logo'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Reem Kufi'
    Font.Style = []
    ParentFont = False
    TabOrder = 8
    OnClick = btnVoltarClick
  end
end
