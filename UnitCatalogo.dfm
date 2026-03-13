object FormCatalogo: TFormCatalogo
  Left = 0
  Top = 0
  Caption = 'CineApp '#8212' Cat'#225'logo'
  ClientHeight = 441
  ClientWidth = 822
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object scbCatalogo: TScrollBox
    Left = 0
    Top = 60
    Width = 822
    Height = 381
    Align = alClient
    TabOrder = 0
    object pnlRodape: TPanel
      Left = 0
      Top = 317
      Width = 818
      Height = 60
      Align = alBottom
      TabOrder = 0
      object lblFilmeSelecionado: TLabel
        Left = 14
        Top = 24
        Width = 142
        Height = 22
        Caption = 'Nenhum filme selecionado'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Reem Kufi'
        Font.Style = []
        ParentFont = False
      end
      object btnReviews: TButton
        Left = 418
        Top = 16
        Width = 129
        Height = 33
        Caption = #11088' Ver Reviews'
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Reem Kufi'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = btnReviewsClick
      end
      object btnBuscarOnline: TButton
        Left = 553
        Top = 16
        Width = 129
        Height = 33
        Caption = #55357#56589' Buscar na Internet'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Reem Kufi'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = btnBuscarOnlineClick
      end
      object btnGerenciarFilmes: TButton
        Left = 272
        Top = 16
        Width = 129
        Height = 33
        Caption = #55356#57260' Gerenciar Filmes'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Reem Kufi'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = btnGerenciarFilmesClick
      end
      object btnVoltar: TButton
        Left = 688
        Top = 16
        Width = 121
        Height = 33
        Caption = #8592' Voltar'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Reem Kufi'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = btnVoltarClick
      end
    end
  end
  object pnlTopo: TPanel
    Left = 0
    Top = 0
    Width = 822
    Height = 60
    Align = alTop
    TabOrder = 1
    object lblTituloPagina: TLabel
      Left = 8
      Top = 0
      Width = 139
      Height = 44
      Caption = #55356#57260' CineApp'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -24
      Font.Name = 'Reem Kufi'
      Font.Style = []
      ParentFont = False
    end
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Server=localhost'
      'Database=cineapp'
      'User_Name=postgres'
      'Password=senha'
      'DriverID=PG')
    Connected = True
    Left = 64
    Top = 176
  end
  object FDPhysPgDriverLink1: TFDPhysPgDriverLink
    VendorLib = 'C:\Program Files\PostgreSQL\17\bin\libpq.dll'
    Left = 200
    Top = 176
  end
  object FDQueryFilmes: TFDQuery
    Connection = FDConnection1
    Left = 368
    Top = 176
  end
  object FDQueryReviews: TFDQuery
    Connection = FDConnection1
    Left = 520
    Top = 184
  end
end
