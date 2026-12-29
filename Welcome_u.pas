unit Welcome_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.jpeg,
  Vcl.ExtCtrls,login_u, Vcl.ComCtrls, Vcl.XPMan;

type
  TfrmWelcome = class(TForm)
    Image1: TImage;
    lblWelcome: TLabel;
    lblSlogan: TLabel;
    pgbProgress: TProgressBar;
    Timer: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWelcome: TfrmWelcome;

implementation

{$R *.dfm}

procedure TfrmWelcome.FormCreate(Sender: TObject);
begin
Timer.Enabled := true;

end;

procedure TfrmWelcome.TimerTimer(Sender: TObject);
begin
pgbProgress.Position := pgbProgress.Position +1;
if pgbProgress.Position = 100 then
begin
Timer.Enabled := false;
 frmwelcome.Hide;
frmLogin.Show;
end;
end;

end.
