unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, DBGrids, JvExDBGrids, JvDBGrid, Mask,
  JvExMask, JvToolEdit, JvMaskEdit, ExtCtrls, JvExExtCtrls, JvComponent,
  JvPanel, JvMemoryDataset, DB, ADODB, JvSearchFiles, JvID3v2Base, JvID3v2;

type
  TfmMain = class(TForm)
    adMusicas: TADOTable;
    Conn: TADOConnection;
    qyListEstilos: TADOQuery;
    dsResults: TDataSource;
    dsMapa: TDataSource;
    meMapa: TJvMemoryData;
    meResults: TJvMemoryData;
    JvPanel1: TJvPanel;
    JvPanel3: TJvPanel;
    JvPanel4: TJvPanel;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edCodCD: TJvMaskEdit;
    GroupBox2: TGroupBox;
    grResultado: TJvDBGrid;
    bGerar: TBitBtn;
    bGravar: TBitBtn;
    bSair: TBitBtn;
    Label3: TLabel;
    Label4: TLabel;
    edPath: TJvDirectoryEdit;
    edBanco: TJvFilenameEdit;
    meMapaNOME_TAG: TStringField;
    meMapaCOD_ESTILO: TIntegerField;
    qyListEstilosCodigo: TAutoIncField;
    qyListEstilosEstilo: TWideStringField;
    qyListEstilosLocal: TWideStringField;
    meMapaNOME_ESTILO: TStringField;
    grMapa: TJvDBGrid;
    meResultsFAIXA: TStringField;
    meResultsCOD_CD: TStringField;
    meResultsESTILO_NO_TAG: TStringField;
    meResultsCOD_ESTILO: TIntegerField;
    meResultsNOME_ESTILO: TStringField;
    meResultsLOCAL: TStringField;
    lbStatus: TLabel;
    Loc: TJvSearchFiles;
    idTag: TJvID3v2;
    adMusicasCodigo: TAutoIncField;
    adMusicasFaixa: TWideStringField;
    adMusicasCodEtilo: TIntegerField;
    adMusicasCodCD: TWideStringField;
    adMusicasLocal: TWideStringField;
    procedure meResultsAfterInsert(DataSet: TDataSet);
    procedure bGerarClick(Sender: TObject);
    procedure LocBeginScanDir(Sender: TObject; const AName: String);
    procedure LocFindFile(Sender: TObject; const AName: String);
    procedure FormDestroy(Sender: TObject);
    procedure bGravarClick(Sender: TObject);
    procedure meMapaAfterPost(DataSet: TDataSet);
    procedure bSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmMain: TfmMain;

implementation

{$R *.dfm}

procedure TfmMain.meResultsAfterInsert(DataSet: TDataSet);
begin
  exit;
  meResults.Cancel;
end;

procedure TfmMain.bGerarClick(Sender: TObject);
begin
  if Trim(edCodCD.Text) = '' then begin
    edCodCD.SetFocus;
    raise exception.Create('O código do CD de ser informado.');
  end;
  if not DirectoryExists(edPath.Text) then begin
    edPath.SetFocus;
    raise exception.Create('Insira um diretório válido para os arquivos mp3.');
  end;
  if not FileExists(edBanco.FileName) then begin
    edBanco.SetFocus;
    raise exception.Create('Insira um caminho válido para o banco de dados de músicas.');
  end;
  bGravar.Enabled := False;
  Screen.Cursor := crHourGlass;
  bGerar.Enabled := False;
  meMapa.AfterPost := nil;
  try
    Loc.RootDirectory := edPath.Text;
    Conn.Close;
    Conn.ConnectionString :=
      'Provider=Microsoft.Jet.OLEDB.4.0;' +
      'User ID=Admin;' +
      'Data Source=' + edBanco.Text + ';' +
      'Mode=Share Deny None;Extended Properties="";' +
      'Jet OLEDB:System database="";' +
      'Jet OLEDB:Registry Path="";' +
      'Jet OLEDB:Database Password="";' +
      'Jet OLEDB:Engine Type=5;' +
      'Jet OLEDB:Database Locking Mode=1;' +
      'Jet OLEDB:Global Partial Bulk Ops=2;' +
      'Jet OLEDB:Global Bulk Transactions=1;' +
      'Jet OLEDB:New Database Password="";' +
      'Jet OLEDB:Create System Database=False;' +
      'Jet OLEDB:Encrypt Database=False;' +
      'Jet OLEDB:Don''t Copy Locale on Compact=False;' +
      'Jet OLEDB:Compact Without Replica Repair=False;' +
      'Jet OLEDB:SFP=False';
    Conn.Open;
    qyListEstilos.Open;
    //adMusicas.Open;
    meMapa.Open;
    meResults.Open;
    meResults.EmptyTable;
    if not Loc.Search then begin
      edPath.SetFocus;
      raise exception.Create('Nenhum arquivo localizado no diretório informado.');
    end;
    lbStatus.Caption := 'Concluído';
    bGravar.Enabled := True;
  finally
    if not meMapa.IsEmpty then meMapa.First;
    if not meResults.IsEmpty then meResults.First;
    Screen.Cursor := crDefault;
    bGerar.Enabled := True;
    meMapa.AfterPost := meMapaAfterPost;
  end;
end;

procedure TfmMain.LocBeginScanDir(Sender: TObject; const AName: String);
begin
  lbStatus.Caption := AName;
  lbStatus.Refresh;
end;

procedure TfmMain.LocFindFile(Sender: TObject; const AName: String);
var
  Genero: String;
begin
  meResults.AfterInsert := nil;
  meResults.Append;
  meResultsCOD_CD.AsString := edCodCD.Text;
  meResultsFAIXA.AsString := ChangeFileExt(ExtractFileName(AName),'');
  idTag.Close;
  idTag.FileName := AName;
  idtag.Open;
  if idTag.Texts.ContentType.Count > 0 then
    Genero := idTag.Texts.ContentType.Strings[0]
  else
    Genero := '';
  idTag.Close;
  meResultsESTILO_NO_TAG.AsString := Genero;
  if meMapa.Locate('NOME_TAG', Genero, []) then
    meResultsCOD_ESTILO.AsInteger := meMapaCOD_ESTILO.AsInteger
  else begin
    meMapa.Append;
    meMapaNOME_TAG.AsString := Genero;
    meMapa.Post;
  end;
  //pega o estilo no grid de estilo, ou o grava
  meResultsLOCAL.AsString := AName;
  meResults.Post;
  meResults.AfterInsert := meResultsAfterInsert;
end;

procedure TfmMain.FormDestroy(Sender: TObject);
begin
  meMapa.Close;
  meResults.Close;
  qyListEstilos.Close;
  adMusicas.Close;
  Conn.Close;
end;

procedure TfmMain.bGravarClick(Sender: TObject);
begin
  if not meResults.IsEmpty then begin
    meResults.DisableControls;
    Screen.Cursor := crHourGlass;
    bGravar.Enabled := False;
    Conn.BeginTrans;
    try
      if not adMusicas.Active then adMusicas.Open;
      try
        meResults.First;
        while not meResults.Eof do begin
          adMusicas.Append;
          adMusicasFaixa.Value := meResultsFAIXA.AsString;
          adMusicasCodEtilo.Value := meResultsCOD_ESTILO.AsInteger;
          adMusicasCodCD.Value := meResultsCOD_CD.AsString;
          adMusicasLocal.Value := meResultsLOCAL.AsString;
          adMusicas.Post;
          meResults.Next;
        end;
      finally
        Screen.Cursor := crDefault;
        meResults.EnableControls;
        meMapa.EmptyTable;
        meResults.EmptyTable;
        adMusicas.Close;
      end;
      Conn.CommitTrans;
      ShowMessage('Dados atualizados com sucesso para o CD ' + edCodCD.Text + '.');
    except
      Conn.RollbackTrans;
      raise;
    end;
  end;
end;

procedure TfmMain.meMapaAfterPost(DataSet: TDataSet);
begin
  if not meResults.IsEmpty then begin
    meResults.DisableControls;
    Screen.Cursor := crHourGlass;
    meResults.First;
    try
      while not meResults.Eof do begin
        if AnsiUpperCase(meResultsESTILO_NO_TAG.AsString)
          = AnsiUpperCase(meMapaNOME_TAG.AsString) then begin
          meResults.Edit;
          meResultsCOD_ESTILO.Value := meMapaCOD_ESTILO.AsInteger;
          meResults.Post;
        end;
        meResults.Next;
      end;
    finally
      Screen.Cursor := crDefault;
      meResults.EnableControls;
    end;
  end;
end;

procedure TfmMain.bSairClick(Sender: TObject);
begin
  Close;
end;

end.
