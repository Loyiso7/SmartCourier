unit Delivery_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,dmDelivery_u, Data.DB, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ComCtrls, Vcl.DBCtrls,
  Vcl.Imaging.pngimage, Vcl.Imaging.jpeg,chatB_u,SmartCourier_u;

type
  TfrmDeliver = class(TForm)
    Label1: TLabel;
    lblName: TLabel;
    lblEmail: TLabel;
    imgDeliveryGuy: TImage;
    imgProof: TLabel;
    imgDeliveryProof: TImage;
    btnFirst: TButton;
    btnNext: TButton;
    btnLast: TButton;
    btnPrior: TButton;
    edtDone: TLabeledEdit;
    richDelivered: TRichEdit;
    odgFile: TOpenDialog;
    btnProof: TButton;
    btnDelivered: TButton;
    btnLogOff: TButton;
    Button1: TButton;
    dbgDeliveries: TDBGrid;
    Image1: TImage;
    procedure btnLastClick(Sender: TObject);
    procedure btnFirstClick(Sender: TObject);
    procedure btnNextClick(Sender: TObject);
    procedure btnPriorClick(Sender: TObject);
    procedure btnProofClick(Sender: TObject);
    procedure btnDeliveredClick(Sender: TObject);
    procedure btnLogOffClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDeliver: TfrmDeliver;
   objSmart : Tsmart;
implementation

{$R *.dfm}
uses
login_u,buyer_u;
procedure TfrmDeliver.btnDeliveredClick(Sender: TObject);
VAR
sFirstName,slastName,sPackage,sAddress :String;
begin
  sFirstName :=dmDelivery.tblDelivery['FirstName'];
  slastName :=dmDelivery.tblDelivery['LastName'];
  sPackage  :=dmDelivery.tblDelivery['Package Number'];
  sAddress  :=dmDelivery.tblDelivery['Home Address'];
  objSmart := Tsmart.Create(sFirstName,sLastName,sPackage,sAddress); //Instantiation
Writeln(frmLogin.myFile,'Package Delivered at '+TimeToStr(Now));
richDelivered.Lines.Add(objsmart.tostring);//Function
edtDone.Text := dmDelivery.tblDelivery['FirstName'];
objsmart.UpdateStatus(edtDone.text);//Procedure

if dmdelivery.tblDelivery['Delivered'] = True then
Begin
 frmBuyer.Image10.Picture.LoadFromFile('check.png');
End;
end;

procedure TfrmDeliver.btnFirstClick(Sender: TObject);
begin
with dmDelivery do
begin
  tblDelivery.First;

end;
end;

procedure TfrmDeliver.btnLastClick(Sender: TObject);
begin
with dmDelivery do
begin
  tblDelivery.Last;

end;
end;

procedure TfrmDeliver.btnLogOffClick(Sender: TObject);
begin

Writeln(frmLogin.myFile,'Logged off at '+TimetoStr(now));
CloseFile(frmLogin.myFile);
frmdeliver.close;
end;

procedure TfrmDeliver.btnNextClick(Sender: TObject);
begin
with dmDelivery do
begin
  tblDelivery.Next;

end;
end;

procedure TfrmDeliver.btnPriorClick(Sender: TObject);
begin
with dmDelivery do
begin
  tblDelivery.Prior;

end;
end;

procedure TfrmDeliver.btnProofClick(Sender: TObject);
begin
odgFile.Execute();
 imgDeliveryProof.picture.LoadFromFile(odgFile.FileName);
 Writeln(frmLogin.myFile,'Uploaded file '+TimeToSTR(now));
end;

procedure TfrmDeliver.Button1Click(Sender: TObject);
begin
Writeln(frmLogin.myFile,'Opened chat with buyer at '+TimetoStr(now));
frmDeliver.Hide;
frmChatBuyer.Show;
end;

procedure TfrmDeliver.FormShow(Sender: TObject);
begin
DBGdeliveries.DataSource := dmdelivery.dscDelivery;
end;

end.
