unit Login_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Imaging.jpeg,Register_u,Admin_u,dmDelivery_u,delivery_u,Buyer_u,
  Vcl.OleCtrls, WMPLib_TLB;

type
  TfrmLogIn = class(TForm)
    Image1: TImage;
    tblTitle: TLabel;
    edtUsername: TLabeledEdit;
    edtPassword: TLabeledEdit;
    btnlogin: TButton;
    lblForgot: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Imgpassword: TImage;
    Label3: TLabel;
    rgpUser: TRadioGroup;
    pnlvideo: TPanel;
    btnClose: TButton;
    WindowsMediaPlayer1: TWindowsMediaPlayer;
    Label4: TLabel;
    procedure Label2Click(Sender: TObject);
    procedure ImgpasswordMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ImgpasswordMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Label3Click(Sender: TObject);
    procedure btnloginClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure Label4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sUsername ,sPassword,sName,sEmail : string;
    myFile : TextFile;
    sUser : String;
  end;

var
  frmLogIn: TfrmLogIn;

implementation

{$R *.dfm}
uses
store_u;
procedure TfrmLogIn.btnCloseClick(Sender: TObject);
begin
Pnlvideo.Visible := false;
end;

procedure TfrmLogIn.btnloginClick(Sender: TObject);
VAR

bFound : Boolean;
begin
sUsername := edtUsername.Text;
sPassword := edtPassword.Text;
bFound := False;
sUser := rgpUser.items[rgpUser.itemindex];

with dmDelivery do
begin
  tblRegister.First;

  while (not tblregister.eof) and (bFound = False) do
  begin
    if (tblregister['first_name'] = sUsername) and (tblRegister['Password'] = sPassword) and (tblRegister['UserType'] = Copy(sUser,1,1)) then
    begin
      bFound := True;
      if tblRegister['UserType'] = 'D' then
      begin
        frmLogIn.Hide;
        frmDeliver.Show;
        AssignFile(myFile,sUser+' '+FormatDateTime('yyyy-mm-dd',date)+'.txt');
        reWrite(myfile);
        Writeln(myFile,'User: '+sUser);
        Writeln(myFile,'Logged on at: '+ DateToStr(Date)+' '+TimeToStr(Now) );
      end
      else
      if tblRegister['UserType'] = 'B' then
      begin
        frmLogIn.Hide;
        frmBuyer.Show;

      end
      else
      if tblRegister['UserType'] = 'S' then
      begin
        frmLogIn.Hide;
        frmStoreOwner.Show;

      end
    end
    else
    begin
      tblRegister.Next;
    end;
  end;//end of while loop
end;//end of with

if bFound = False then
begin
  Showmessage('Passwordand/or username is incorrect');
end;




frmdeliver.lblName.Caption := 'Name: '+sUsername;
frmdeliver.lblEmail.Caption := 'Email: '+dmdelivery.tblregister['email'];


frmBuyer.lblName.Caption := 'Name: '+sUsername;
frmBuyer.lblEmail.Caption := 'Email: '+dmdelivery.tblregister['email'];


end;

procedure TfrmLogIn.ImgpasswordMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
edtpassword.PasswordChar := #0;
imgpassword.Picture.LoadFromFile('Eye closed.jpg');
end;

procedure TfrmLogIn.ImgpasswordMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
edtpassword.PasswordChar := '*';
imgpassword.Picture.LoadFromFile('Eye open.jpg');
end;

procedure TfrmLogIn.Label2Click(Sender: TObject);
begin
frmLogin.hide;
frmRegister.Show;
end;

procedure TfrmLogIn.Label3Click(Sender: TObject);
Var
sPassword: String;
begin
sPassword := InputBox('Administrator Screen Access','Enter Admins password','');


if sPassword = 'CHANGE_ME' then
Begin
FrmLogIn.Hide;
frmAdmin.Show;
End;

end;

procedure TfrmLogIn.Label4Click(Sender: TObject);
begin
Pnlvideo.Visible := True;
end;

end.
