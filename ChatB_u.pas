unit ChatB_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Touch.Keyboard,
  Vcl.ComCtrls, Vcl.Imaging.pngimage, Vcl.Imaging.jpeg, Vcl.ExtCtrls;

type
  TfrmChatBuyer = class(TForm)
    Image1: TImage;
    imgIcon: TImage;
    lblHeading: TLabel;
    redChat: TRichEdit;
    TouchKeyboard1: TTouchKeyboard;
    btnSend: TButton;
    edtText: TEdit;
    lblTime: TLabel;
    cmbRole: TComboBox;
    btnBack: TButton;
    procedure btnSendClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmChatBuyer: TfrmChatBuyer;

implementation

{$R *.dfm}
uses
Login_u;
procedure TfrmChatBuyer.btnBackClick(Sender: TObject);
begin
frmChatBuyer.Hide;
frmLogin.Show;
end;

procedure TfrmChatBuyer.btnSendClick(Sender: TObject);
var
  myFile: TextFile;
  sText, role: string;
begin
if Copy(frmLogIn.sUser,1,1) = 'B' then
  Begin
  role := 'Buyer';
  cmbRole.Text := 'Buyer';

  End
  else
  if Copy(frmLogIn.sUser,1,1) = 'D' then
  Begin
    Role := 'Courier';
    cmbRole.Text := 'Courier';
  End;



  // Format message
  sText := DateToStr(Date) + ', ' + TimeToStr(Time) + ' - ' + role + ': ' + edtText.Text;

  // Save to file
  AssignFile(myFile, 'Chat.txt');
  if FileExists('Chat.txt') then
    Append(myFile)
  else
    Rewrite(myFile);
  Writeln(myFile, sText);
  CloseFile(myFile);

  // Color + Font Settings
  if role = 'Buyer' then
    redChat.SelAttributes.Color := clGreen
  else if role = 'Courier' then
    redChat.SelAttributes.Color := clBlue;

  redChat.SelAttributes.Style := [fsBold];
  redChat.SelAttributes.Size := 10;

  // bubble-style formatting
  redChat.Lines.Add('➤ ' + sText);
  redChat.Lines.Add(''); // adds extra spacing

  edtText.Clear;
end;

procedure TfrmChatBuyer.FormCreate(Sender: TObject);
begin
lbltime.Caption := TimeToStr(Time);
end;

procedure TfrmChatBuyer.FormShow(Sender: TObject);
var
  myFile: TextFile;
  sLine: string;
begin
  redChat.Clear;

  if FileExists('Chats.txt') then
  begin
    AssignFile(myFile, 'Chats.txt');
    Reset(myFile);

    while not Eof(myFile) do
    begin
      Readln(myFile, sLine);

      // Color logic
      if Pos('Buyer:', sLine) > 0 then
        redChat.SelAttributes.Color := clGreen
      else if Pos('Courier:', sLine) > 0 then
        redChat.SelAttributes.Color := clBlue;

      redChat.SelAttributes.Style := [fsBold];
      redChat.SelAttributes.Size := 10;

      redChat.Lines.Add('➤ ' + sLine);
      redChat.Lines.Add('');
    end;

    CloseFile(myFile);
  end
  else
    redChat.Lines.Add('No chat history yet.');
end;



end.
