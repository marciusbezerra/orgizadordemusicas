object fmMain: TfmMain
  Left = 192
  Top = 107
  Width = 696
  Height = 480
  Caption = 'MusOrg 1.0 - ORGANIZADOR MUSICAL'
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object JvPanel1: TJvPanel
    Left = 0
    Top = 0
    Width = 688
    Height = 140
    MultiLine = False
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 0
      Top = 0
      Width = 688
      Height = 140
      Align = alClient
      Caption = 'Par'#226'metros necess'#225'rios'
      TabOrder = 0
      DesignSize = (
        688
        140)
      object Label1: TLabel
        Left = 8
        Top = 16
        Width = 69
        Height = 13
        Caption = 'C'#243'digo do CD:'
      end
      object Label2: TLabel
        Left = 281
        Top = 16
        Width = 156
        Height = 13
        Anchors = [akTop, akRight]
        Caption = 'Mapeamento de estilos musicais:'
      end
      object Label3: TLabel
        Left = 8
        Top = 56
        Width = 92
        Height = 13
        Caption = 'Local dos arquivos:'
      end
      object Label4: TLabel
        Left = 8
        Top = 96
        Width = 96
        Height = 13
        Caption = 'Endere'#231'o do banco:'
      end
      object edCodCD: TJvMaskEdit
        Left = 8
        Top = 32
        Width = 73
        Height = 21
        CharCase = ecUpperCase
        EditMask = 'AAAAA-AA;0;_'
        MaxLength = 8
        TabOrder = 0
      end
      object bGerar: TBitBtn
        Left = 602
        Top = 80
        Width = 81
        Height = 53
        Anchors = [akTop, akRight]
        Caption = '&Gerar dados'
        TabOrder = 4
        OnClick = bGerarClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500055555500
          00005777FFFFFF77777750B077000003333057F77777777F555750B070888803
          B3B057F7F75FFF7F555700B07700000B3B3077F7F577777F555750B07777770B
          B3B057F7F555557F555750B07777770BBB3057F7FFFFFF7F555750B00000000B
          BBB057F77777777F555750B05F5F5F0BBBB057F7F7F7F77F555750B05F5F5F0B
          BBB057F7F7F7F77F555750B05F5F5F0BBBB057F7F7F7F77F555750B07777770B
          BBB057F77777777F555750B05F5F5F0BBBB057F7F757577F5557500055555503
          BBB057775555557F555755555555550B3BB055555555557F5557555555555503
          B3B055555555557FFFF755555555550000005555555555777777}
        Layout = blGlyphTop
        NumGlyphs = 2
      end
      object edPath: TJvDirectoryEdit
        Left = 8
        Top = 72
        Width = 265
        Height = 21
        DialogKind = dkWin32
        DialogOptions = [sdAllowCreate, sdPerformCreate]
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 1
      end
      object edBanco: TJvFilenameEdit
        Left = 8
        Top = 112
        Width = 265
        Height = 21
        AddQuotes = False
        Filter = 'Banco de dados Musicas.mdb|Musicas.mdb'
        DialogTitle = 'Localizar o banco de m'#250'sicas'
        DirectInput = False
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 2
      end
      object grMapa: TJvDBGrid
        Left = 280
        Top = 32
        Width = 316
        Height = 101
        Anchors = [akTop, akRight]
        DataSource = dsMapa
        TabOrder = 3
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        FixedCols = 1
        SelectColumnsDialogStrings.Caption = 'Select columns'
        SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
        SelectColumnsDialogStrings.OK = '&OK'
        SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
        EditControls = <>
        RowsHeight = 17
        TitleRowHeight = 17
        Columns = <
          item
            Expanded = False
            FieldName = 'NOME_TAG'
            Width = 132
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOME_ESTILO'
            Width = 146
            Visible = True
          end>
      end
    end
  end
  object JvPanel3: TJvPanel
    Left = 0
    Top = 140
    Width = 688
    Height = 263
    MultiLine = False
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object GroupBox2: TGroupBox
      Left = 0
      Top = 0
      Width = 688
      Height = 263
      Align = alClient
      Caption = 'Resultados'
      TabOrder = 0
      object grResultado: TJvDBGrid
        Left = 2
        Top = 16
        Width = 684
        Height = 245
        Align = alClient
        DataSource = dsResults
        TabOrder = 0
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        SelectColumnsDialogStrings.Caption = 'Select columns'
        SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
        SelectColumnsDialogStrings.OK = '&OK'
        SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
        EditControls = <>
        RowsHeight = 17
        TitleRowHeight = 17
        Columns = <
          item
            Expanded = False
            FieldName = 'COD_CD'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'FAIXA'
            Width = 229
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ESTILO_NO_TAG'
            Width = 163
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOME_ESTILO'
            Width = 151
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LOCAL'
            Visible = True
          end>
      end
    end
  end
  object JvPanel4: TJvPanel
    Left = 0
    Top = 403
    Width = 688
    Height = 50
    MultiLine = False
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    DesignSize = (
      688
      50)
    object lbStatus: TLabel
      Left = 8
      Top = 8
      Width = 441
      Height = 14
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
    end
    object bGravar: TBitBtn
      Left = 475
      Top = 3
      Width = 131
      Height = 44
      Anchors = [akTop, akRight]
      Caption = '&Exportar para o banco...'
      Enabled = False
      TabOrder = 0
      OnClick = bGravarClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object bSair: TBitBtn
      Left = 611
      Top = 3
      Width = 75
      Height = 44
      Anchors = [akTop, akRight]
      Caption = '&Fechar'
      TabOrder = 1
      OnClick = bSairClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        03333377777777777F333301BBBBBBBB033333773F3333337F3333011BBBBBBB
        0333337F73F333337F33330111BBBBBB0333337F373F33337F333301110BBBBB
        0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
        0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
        0333337F337F33337F333301110BBBBB0333337F337FF3337F33330111B0BBBB
        0333337F337733337F333301110BBBBB0333337F337F33337F333301110BBBBB
        0333337F3F7F33337F333301E10BBBBB0333337F7F7F33337F333301EE0BBBBB
        0333337F777FFFFF7F3333000000000003333377777777777333}
      Layout = blGlyphTop
      NumGlyphs = 2
    end
  end
  object adMusicas: TADOTable
    Connection = Conn
    TableName = 'Musicas'
    Left = 296
    Top = 176
    object adMusicasCodigo: TAutoIncField
      FieldName = 'Codigo'
      ReadOnly = True
    end
    object adMusicasFaixa: TWideStringField
      FieldName = 'Faixa'
      Size = 255
    end
    object adMusicasCodEtilo: TIntegerField
      FieldName = 'CodEtilo'
    end
    object adMusicasCodCD: TWideStringField
      FieldName = 'CodCD'
      Size = 255
    end
    object adMusicasLocal: TWideStringField
      FieldName = 'Local'
      Size = 255
    end
  end
  object Conn: TADOConnection
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=D:\Servicos\Para o ' +
      'CD RW\DBs\Musicas.mdb;Persist Security Info=False'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 240
    Top = 224
  end
  object qyListEstilos: TADOQuery
    Connection = Conn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from estilos order by Estilo')
    Left = 464
    Top = 72
    object qyListEstilosCodigo: TAutoIncField
      FieldName = 'Codigo'
      ReadOnly = True
    end
    object qyListEstilosEstilo: TWideStringField
      FieldName = 'Estilo'
      Size = 255
    end
    object qyListEstilosLocal: TWideStringField
      FieldName = 'Local'
      Size = 255
    end
  end
  object dsResults: TDataSource
    DataSet = meResults
    Left = 368
    Top = 256
  end
  object dsMapa: TDataSource
    DataSet = meMapa
    Left = 288
    Top = 88
  end
  object meMapa: TJvMemoryData
    FieldDefs = <
      item
        Name = 'NOME_TAG'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'COD_ESTILO'
        DataType = ftInteger
      end>
    AfterPost = meMapaAfterPost
    Left = 336
    Top = 88
    object meMapaNOME_TAG: TStringField
      DisplayLabel = 'Nome da tag'
      FieldName = 'NOME_TAG'
      Size = 50
    end
    object meMapaCOD_ESTILO: TIntegerField
      DisplayLabel = 'Cod. Estilo'
      FieldName = 'COD_ESTILO'
    end
    object meMapaNOME_ESTILO: TStringField
      DisplayLabel = 'Nome real'
      FieldKind = fkLookup
      FieldName = 'NOME_ESTILO'
      LookupDataSet = qyListEstilos
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Estilo'
      KeyFields = 'COD_ESTILO'
      Size = 50
      Lookup = True
    end
  end
  object meResults: TJvMemoryData
    FieldDefs = <
      item
        Name = 'COD_CD'
        DataType = ftString
        Size = 7
      end
      item
        Name = 'FAIXA'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'ESTILO_NO_TAG'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'COD_ESTILO'
        DataType = ftInteger
      end
      item
        Name = 'LOCAL'
        DataType = ftString
        Size = 255
      end>
    AfterInsert = meResultsAfterInsert
    Left = 456
    Top = 256
    object meResultsCOD_CD: TStringField
      DisplayLabel = 'Cod. CD'
      DisplayWidth = 7
      FieldName = 'COD_CD'
      Size = 7
    end
    object meResultsFAIXA: TStringField
      DisplayLabel = 'Faixa'
      FieldName = 'FAIXA'
      Size = 255
    end
    object meResultsESTILO_NO_TAG: TStringField
      DisplayLabel = 'Estilo no tag'
      FieldName = 'ESTILO_NO_TAG'
      Size = 50
    end
    object meResultsCOD_ESTILO: TIntegerField
      FieldName = 'COD_ESTILO'
    end
    object meResultsNOME_ESTILO: TStringField
      DisplayLabel = 'Estilo no banco'
      FieldKind = fkLookup
      FieldName = 'NOME_ESTILO'
      LookupDataSet = qyListEstilos
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Estilo'
      KeyFields = 'COD_ESTILO'
      Size = 50
      Lookup = True
    end
    object meResultsLOCAL: TStringField
      DisplayLabel = 'Local'
      FieldName = 'LOCAL'
      Size = 255
    end
  end
  object Loc: TJvSearchFiles
    FileParams.SearchTypes = [stFileMask]
    FileParams.FileMasks.Strings = (
      '*.mp3')
    OnBeginScanDir = LocBeginScanDir
    OnFindFile = LocFindFile
    Left = 336
    Top = 224
  end
  object idTag: TJvID3v2
    Active = False
    Left = 216
    Top = 40
  end
end
