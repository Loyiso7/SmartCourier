unit Buyer_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls,dmdelivery_u,ChatB_u, Vcl.Imaging.jpeg;

type
  TfrmBuyer = class(TForm)
    imgIcon: TImage;
    lblName: TLabel;
    lblEmail: TLabel;
    Label3: TLabel;
    imgWallpaper: TImage;
    lblTrack: TLabel;
    btnTrack: TButton;
    lblLive: TLabel;
    Image1: TImage;
    Label1: TLabel;
    Image2: TImage;
    Label2: TLabel;
    Label4: TLabel;
    Image3: TImage;
    Image4: TImage;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Button1: TButton;
    Image5: TImage;
    Label9: TLabel;
    Label10: TLabel;
    Button2: TButton;
    Image6: TImage;
    Image7: TImage;
    Image8: TImage;
    Image9: TImage;
    Image10: TImage;
    lblStar1: TLabel;
    LblStar2: TLabel;
    LblStar3: TLabel;
    LblStar4: TLabel;
    LblStar5: TLabel;
    btnSubmitRating: TButton;
    Label11: TLabel;
    Button3: TButton;
    redTrackingDetails: TMemo;
    procedure btnFirstNameClick(Sender: TObject);
    procedure btnLastNameClick(Sender: TObject);
    procedure btnPackageNumClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btnTrackClick(Sender: TObject);
    procedure lblStar1Click(Sender: TObject);
    procedure LblStar2Click(Sender: TObject);
    procedure LblStar3Click(Sender: TObject);
    procedure LblStar4Click(Sender: TObject);
    procedure LblStar5Click(Sender: TObject);
    procedure btnSubmitRatingClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sPackageNum : String;
    sName : String;
    sLastName : String;
    Procedure SelectStars(Rating : integer);
    var
  SelectedRating: Integer;
  end;

var
  frmBuyer: TfrmBuyer;

implementation

{$R *.dfm}
 uses
 Login_u,shop_u,Cart_u;
procedure TfrmBuyer.btnFirstNameClick(Sender: TObject);

begin
sName := InputBox('FirstName','Enter your first name:','');
end;

procedure TfrmBuyer.btnLastNameClick(Sender: TObject);
begin
sLastName := InputBox('LastName','Enter your Last name:','');
end;

procedure TfrmBuyer.btnPackageNumClick(Sender: TObject);
begin
 sPackageNum := InputBox('Package Number','Enter your Package Number:','');
end;

procedure TfrmBuyer.btnSubmitRatingClick(Sender: TObject);
var
sDeliveryDriver : string;
begin
  if SelectedRating = 0 then
  begin
    ShowMessage('Please select a star rating.');
    Exit;
  end;
  sDeliveryDriver := Inputbox('Delivery driver detail','Enter delivery driver name to rate','');

  try


    with dmDelivery.tblCourier do
    begin
    while not eof do
    Begin
    if sDeliveryDriver = FieldByName('first_name').AsString then
       Begin
        Edit;
        FieldByName('Ratings').AsInteger := FieldByName('Ratings').AsInteger+ SelectedRating;
        Post;
       End;


      next;

    End;
    end;

    ShowMessage('You rated the courier ' + IntToStr(SelectedRating) + ' stars!');
  except
    on E: Exception do
      ShowMessage('Error saving rating: ' + E.Message);
  end;
end;

procedure TfrmBuyer.btnTrackClick(Sender: TObject);
Var
bFound,bDelivered : Boolean;
begin
redTrackingDetails.Clear;
bDelivered := False;
{redTrackingDetails.Paragraph.TabCount:= 1;
redTrackingDetails.Paragraph.tab[0] := 80;}

With dmDelivery do
 Begin
 bFound := False;
 tblDelivery.Open;
 tblDelivery.First;

    while NOT tblDelivery.eof do
    Begin
    if (tblDelivery['FirstName'] = frmLogin.sUsername )  then
     Begin
     bFound := True;
     redTrackingDetails.Lines.Add('Name: '+tblDelivery['FirstName']+' '+tblDelivery['LastName']+#9 );
     redTrackingDetails.Lines.Add('Eamil Address: ' + tblDelivery['Email']+#9);
      redTrackingDetails.Lines.Add('Package Number: '+ tblDelivery['Package Number']+#9);
       redTrackingDetails.Lines.Add('Delivery Address: '+ tblDelivery['Home Address']+#13);
       bDelivered := tblDelivery['Delivered'];
       break;
     End;
    tblDelivery.Next;
    End;
  if bFound = False then
 Begin
   Showmessage('Account not found');
 End;

 End;


 if bDelivered = False then
 begin
   btnSubmitRating.Enabled := False;
 end
 else
 if bDelivered = True then
 begin
   btnSubmitRating.Enabled := True;
 
 end;

dmdelivery.tblDelivery.first;
 while not dmdelivery.tblDelivery.Eof do
Begin
if dmdelivery.tblDelivery['FirstName'] = dmdelivery.tblDelivery['FirstName'] then
Begin
  if dmdelivery.tblDelivery['Delivered'] = True then
  Begin
   image10.Picture.LoadFromFile('check.png');
  End;

  if dmdelivery.tblDelivery['In Transit'] = True then
  Begin
  image8.Picture.LoadFromFile('check.png');
  End;

  if dmdelivery.tblDelivery['Packing'] = True then
  Begin
  image7.Picture.LoadFromFile('check.png');
  End;

  if dmdelivery.tblDelivery['OrderOut'] = True then
  Begin
  image9.Picture.LoadFromFile('check.png');
  End;
End;

dmdelivery.tblDelivery.next;
End;

//Display Cart Details
redTrackingdetails.Lines.Add(#13+'Cart Details Below');
redTrackingDetails.Lines.Add('Items' +#9+'Prices');
redTrackingDetails.Lines.Add(frmCart.lblItem.Caption +#9+frmcart.Label5.Caption);
redTrackingDetails.Lines.Add(frmCart.label2.Caption +#9+frmcart.Label6.Caption);
redTrackingDetails.Lines.Add(frmCart.label3.Caption +#9+frmcart.Label7.Caption);
redTrackingDetails.Lines.Add(frmCart.label4.Caption +#9+frmcart.Label8.Caption+#13);
redTrackingDetails.Lines.Add(frmCart.label9.Caption );
end;

procedure TfrmBuyer.Button1Click(Sender: TObject);
begin
frmBuyer.Hide;
frmLogin.Show;
end;

procedure TfrmBuyer.Button2Click(Sender: TObject);
begin
frmBuyer.Hide;
frmChatBuyer.Show;
end;

procedure TfrmBuyer.Button3Click(Sender: TObject);
begin
frmbuyer.hide;
frmcentre.show;
end;

procedure TfrmBuyer.lblStar1Click(Sender: TObject);
begin
SelectStars(1);
end;

procedure TfrmBuyer.LblStar2Click(Sender: TObject);
begin
SelectStars(2);
end;

procedure TfrmBuyer.LblStar3Click(Sender: TObject);
begin
SelectStars(3);
end;

procedure TfrmBuyer.LblStar4Click(Sender: TObject);
begin
SelectStars(4);
end;

procedure TfrmBuyer.LblStar5Click(Sender: TObject);
begin
SelectStars(5);
end;

procedure TfrmBuyer.SelectStars(Rating: Integer);
var
  i: Integer;
begin
  for i := 1 to 5 do
  begin
    if i <= Rating then
      TLabel(FindComponent('lblStar' + IntToStr(i))).Caption := '★'
    else
      TLabel(FindComponent('lblStar' + IntToStr(i))).Caption := '☆';
  end;

  SelectedRating := Rating; // store rating for later
end;
end.
