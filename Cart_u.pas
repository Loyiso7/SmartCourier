unit Cart_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.Imaging.jpeg,shop_u;

type
  TfrmCentre = class(TForm)
    Image1: TImage;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Image5: TImage;
    Image6: TImage;
    Image7: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Panel8: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Button1: TButton;
    Image8: TImage;
    Image9: TImage;
    Image10: TImage;
    Image11: TImage;
    Image12: TImage;
    Image13: TImage;
    Button2: TButton;
    Label15: TLabel;
    procedure Image8Click(Sender: TObject);
    procedure Image9Click(Sender: TObject);
    procedure Image10Click(Sender: TObject);
    procedure Image11Click(Sender: TObject);
    procedure Image12Click(Sender: TObject);
    procedure Image13Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Label15Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    iItem1,iItem2,iItem3,iItem4,iItem5,iItem6 : Integer;
rPrice1,rPrice2,rPrice3,rPrice4,rPrice5,rPrice6 : Real;
  end;

var
  frmCentre: TfrmCentre;

implementation

{$R *.dfm}

procedure TfrmCentre.Button1Click(Sender: TObject);
Var
itemSelect : Integer;
begin
itemselect := iItem1+iItem2+iItem3+iItem4+iItem5+iItem6;
if itemselect >4  then
Begin
  Showmessage('Too many items selected, 4 items is the maximum');
End
else
Begin
frmCentre.Hide;
frmCart.Show;
End;
end;

procedure TfrmCentre.Button2Click(Sender: TObject);
Var
rTotal : Real;
begin
rTotal := rPrice1+rPrice2+rPrice3+rPrice4+rPrice5+rPrice6;
label14.Caption := FloatToStrF(rTotal,ffCurrency,8,2);
frmcart.label9.Caption := 'Cart Total: '+FloatToStrF(rTotal,ffCurrency,8,2);
end;

procedure TfrmCentre.Image10Click(Sender: TObject);
begin
 iItem3 := 1;
 rPrice3 := 599.99;
 frmCart.image4.picture.LoadfromFile('Boxing.png');
 frmCart.label3.caption := label3.caption;
 frmCart.label7.caption := label9.caption;
 Showmessage('Item added to cart');
end;

procedure TfrmCentre.Image11Click(Sender: TObject);
begin
 iItem4 := 1;
 rPrice4 := 109.99;
 frmCart.image2.picture.LoadfromFile('watch.png');
 frmCart.label4.caption := label4.caption;
 frmCart.label8.caption := label10.caption;
 Showmessage('Item added to cart');
end;

procedure TfrmCentre.Image12Click(Sender: TObject);
begin
 iItem5 := 1;
 rPrice5 := 350;
 frmCart.image5.picture.LoadfromFile('Bag.png');
 frmCart.label4.caption := label5.caption;
 frmCart.label8.caption := label11.caption;
 Showmessage('Item added to cart');
end;

procedure TfrmCentre.Image13Click(Sender: TObject);
begin
 iItem6 := 1;
 rPrice6 := 99;
 frmCart.image5.picture.LoadfromFile('Secret.png');
 frmCart.label4.caption := label6.caption;
 frmCart.label8.caption := label12.caption;
 Showmessage('Item added to cart');
end;

procedure TfrmCentre.Image8Click(Sender: TObject);
begin
 iItem1 := 1;
 rPrice1 := 120;
 frmCart.image2.picture.LoadfromFile('watch.png');
 frmCart.lblitem.caption := label1.caption;
 frmCart.label5.caption := label7.caption;
 Showmessage('Item added to cart');
end;

procedure TfrmCentre.Image9Click(Sender: TObject);
begin
 iItem2 := 1;
 rPrice2 := 80;
 frmCart.image3.picture.LoadfromFile('Bottle.png');
 frmCart.label2.caption := label2.caption;
 frmCart.label6.caption := label8.caption;
 Showmessage('Item added to cart');
end;

procedure TfrmCentre.Label15Click(Sender: TObject);
begin
Showmessage('You can only select 4 items to add to your cart not more than that ');
end;

end.
