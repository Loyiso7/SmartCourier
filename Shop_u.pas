unit Shop_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.Imaging.pngimage, Vcl.Imaging.jpeg,dmdelivery_u,login_u;

type
  TfrmCart = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel6: TPanel;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Image5: TImage;
    lblItem: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Button1: TButton;
    Label9: TLabel;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCart: TfrmCart;

implementation

{$R *.dfm}
uses
buyer_u, Cart_u;

procedure TfrmCart.Button1Click(Sender: TObject);
begin
With dmdelivery do
Begin
  while not tbldelivery.Eof do
  begin
   if tbldelivery['FirstName'] = frmLogin.sUsername then
   Begin
     tbldelivery.Edit;
     tblDelivery['Placed'] := True;
      tbldelivery.Post;
   End;

  tblDelivery.Next;
  end;
  Showmessage('Your Order Has been Placed');
End;
frmbuyer.Image6.Picture.LoadFromFile('check.png');
frmCart.Hide;
frmBuyer.Show;

end;

procedure TfrmCart.Button2Click(Sender: TObject);
begin
frmCart.Hide;
frmCentre.Show;
end;

end.
