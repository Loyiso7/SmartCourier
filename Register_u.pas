unit Register_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.DBCtrls,
  Vcl.Imaging.jpeg,dmDelivery_u,Delivery_u,Buyer_u;

type
  TfrmRegister = class(TForm)
    imgWallpaper: TImage;
    tblTitle: TLabel;
    edtFirstName: TLabeledEdit;
    edtLastName: TLabeledEdit;
    edtEmail: TLabeledEdit;
    edtPassword: TLabeledEdit;
    btnRegister: TButton;
    rgpGender: TRadioGroup;
    rgpUser: TRadioGroup;
    btnBack: TButton;
    procedure btnRegisterClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRegister: TfrmRegister;

implementation

{$R *.dfm}
Uses
login_u,store_u;
procedure TfrmRegister.btnBackClick(Sender: TObject);
begin
frmRegister.Hide;
frmlogin.show;
end;

procedure TfrmRegister.btnRegisterClick(Sender: TObject);
Var
sFirstName,sLastname,sPassword,sEmail,sGender,sUser : String;
bFound : Boolean;
iLength : Integer;
begin
//Extraction of Data
sFirstName := edtFirstName.text;
sLastname := edtLastName.text;
sPassword := edtPassword.text;
sEmail := edtEmail.Text;
sGender := rgpGender.items[rgpGender.itemindex];
sUser := Copy(rgpUser.items[rgpUser.itemindex],1,1);

//Display Details if Buyer



//Testing for special characters
bFound := false;
for iLength  := 1 to Length(sPassword) do
  Begin
    if NOT (upcase(sPassword[iLength]) IN ['A'..'Z','0'..'9'])  then
   BEGIN
    bfound := true;
   END;
  End;
  if bfound = false then
  begin
    showmessage('Please add a special character to your password');
    BEEP;
  end
  else
  if bfound = true then //has the special character
  begin
  // Gender and user type selection
  if rgpGender.ItemIndex = -1 then
  begin
    ShowMessage('Please select a gender.');
    Exit;
  end;
  if rgpUser.ItemIndex = -1 then
  begin
    ShowMessage('Please select a user type.');
    Exit;
  end;

   if sFirstName = '' then
  begin
    ShowMessage('First name cannot be empty.');
    Exit;
  end;

  if sLastName = '' then
  begin
    ShowMessage('Last name cannot be empty.');
    Exit;
  end;

  if sEmail = '' then
  begin
    ShowMessage('Email address is required.');
    Exit;
  end;

  if (Pos('@', sEmail) = 0) or (Pos('.', sEmail) = 0) then
  begin
    ShowMessage('Invalid email address.');
    Exit;
  end;

  if sPassword = '' then
  begin
    ShowMessage('Password cannot be empty.');
    Exit;
  end;

  if Length(sPassword) < 6 then
  begin
    ShowMessage('Password must be at least 6 characters long.');
    Exit;
  end;

With dmDelivery do
begin
tblRegister.Insert;
tblRegister['first_name'] := sFirstName;
tblRegister['last_name'] := sLastname;
tblRegister['email'] := sPassword;
tblRegister['gender'] := sEmail ;
tblRegister['Password'] := sGender;
tblRegister['UserType'] := sUser ;
tblRegister.Post;
end;//End of with

//tblCourier
Showmessage('Account Created Successfully');

if rgpUser.ItemIndex = 0 then
begin
 frmDeliver.lblName.Caption := 'Name: '+sFirstName;
frmDeliver.lblEmail.Caption := 'Email: '+ sEmail;
 frmRegister.Hide;
 frmDeliver.Show;
end;

if rgpUser.itemindex = 2 then
begin
frmBuyer.lblName.Caption := 'Name: '+sFirstName;
frmBuyer.lblEmail.Caption := 'Email: '+ sEmail;
 frmRegister.Hide;
 frmBuyer.Show;
end;

if rgpUser.itemindex = 1 then
begin
 frmRegister.Hide;
 frmStoreOwner.Show;
end;

  end;

end;



end.
