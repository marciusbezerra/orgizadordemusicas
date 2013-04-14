program MusOrg;

uses
  Forms,
  Main in 'Main.pas' {fmMain};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'MusOrg 1.0 - ORGANIZADOR MUSICAL';
  Application.CreateForm(TfmMain, fmMain);
  Application.Run;
end.
