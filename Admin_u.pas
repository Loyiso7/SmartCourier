unit Admin_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, Vcl.Imaging.jpeg, Vcl.ExtCtrls,dmDelivery_u, Vcl.ComCtrls,
  Vcl.Buttons;

type
  TfrmAdmin = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    btnBack: TButton;
    btnDelete: TButton;
    btnFirst: TButton;
    btnLast: TButton;
    btnNext: TButton;
    btnPrior: TButton;
    dbgRegistered: TDBGrid;
    Image1: TImage;
    Label1: TLabel;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    btnbackk: TButton;
    Button2: TButton;
    btnFirst1: TButton;
    btnEnd: TButton;
    btnNextt: TButton;
    btnPrev: TButton;
    Image2: TImage;
    Label2: TLabel;
    Button8: TButton;
    Button9: TButton;
    Button10: TButton;
    Button12: TButton;
    Button13: TButton;
    Button14: TButton;
    Image3: TImage;
    lblTitle: TLabel;
    btnEdit: TButton;
    btnEdits: TButton;
    dbgCourier: TDBGrid;
    dbgDeliveries: TDBGrid;
    procedure btnBackClick(Sender: TObject);
    procedure btnNextClick(Sender: TObject);
    procedure btnFirstClick(Sender: TObject);
    procedure btnLastClick(Sender: TObject);
    procedure btnPriorClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btnEditsClick(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure ConnectDatabase(Sender: TObject);
    procedure btnPrevClick(Sender: TObject);
    procedure btnFirst1Click(Sender: TObject);
    procedure btnNexttClick(Sender: TObject);
    procedure btnEndClick(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure Button13Click(Sender: TObject);
    procedure Button14Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAdmin: TfrmAdmin;

implementation

{$R *.dfm}

uses Login_u;

procedure TfrmAdmin.BitBtn1Click(Sender: TObject);
begin
//dmdelivery.RestoreDB;
//connectdatabase(frmAdmin);
end;

procedure TfrmAdmin.btnBackClick(Sender: TObject);
begin
frmAdmin.hide;
frmLogin.show;
end;

procedure TfrmAdmin.btnDeleteClick(Sender: TObject);
var
sID : integer;
begin
sID := StrToInt(Inputbox('User ID','Enter ID that must be deleted',''));

with dmdelivery do
begin
  if tblregister.Locate('ID',sID,[]) = true then
  Begin//Record has been found
   tblregister.Delete;
   Showmessage('Record deleted!');
  End
  else
  begin//Record not found
   Showmessage('Record not found');
  end;
end;
end;

procedure TfrmAdmin.btnEditClick(Sender: TObject);
var
sUser : String;
iID : Integer;
begin
iID := StrToInt(Inputbox('User ID','Enter ID that must be editted',''));
sUser := Inputbox('User Type','Enter the first letter of the type of user','');

 with dmdelivery do
 begin
  if tblDelivery.Locate('UserType',iID,[]) = True then
  Begin
  tblDelivery.Edit;
  tblDelivery['UserType'] := sUser;
  tblDelivery.Post;
  Showmessage('Record Editted!');
  End
  else
   Showmessage('Record not found');
 end;
end;


procedure TfrmAdmin.btnEditsClick(Sender: TObject);
var
sUser : String;
iID : Integer;
begin
iID := StrToInt(Inputbox('User ID','Enter ID that must be editted',''));
sUser := Inputbox('User Type','Enter the first letter of the type of user','');

 with dmdelivery do
 begin
  if tblRegister['ID'] = IID then
  Begin
  tblRegister.Edit;
  tblRegister['UserType'] := sUser;
  tblRegister.Post;
  Showmessage('Record Editted!');
  End
  else
   Showmessage('Record not found');
 end;
end;

procedure TfrmAdmin.btnEndClick(Sender: TObject);
begin
dmDelivery.tblDelivery.last;
end;

procedure TfrmAdmin.btnFirst1Click(Sender: TObject);
begin
 dmDelivery.tblDelivery.first;
end;

procedure TfrmAdmin.btnFirstClick(Sender: TObject);
begin
dmDelivery.tblRegister.first;
end;

procedure TfrmAdmin.btnLastClick(Sender: TObject);
begin
dmDelivery.tblRegister.last;
end;

procedure TfrmAdmin.btnNextClick(Sender: TObject);
begin
dmDelivery.tblRegister.Next;
end;

procedure TfrmAdmin.btnNexttClick(Sender: TObject);
begin
dmDelivery.tblDelivery.next;
end;

procedure TfrmAdmin.btnPrevClick(Sender: TObject);
begin
dmDelivery.tblDelivery.prior;
end;

procedure TfrmAdmin.btnPriorClick(Sender: TObject);
begin
dmDelivery.tblRegister.Prior;
end;

procedure TfrmAdmin.Button10Click(Sender: TObject);
begin
dmDelivery.tblCourier.first;
end;

procedure TfrmAdmin.Button12Click(Sender: TObject);
begin
dmDelivery.tblCourier.Last;
end;

procedure TfrmAdmin.Button13Click(Sender: TObject);
begin
dmDelivery.tblCourier.Next;
end;

procedure TfrmAdmin.Button14Click(Sender: TObject);
begin
dmDelivery.tblCourier.prior;
end;

procedure TfrmAdmin.Button2Click(Sender: TObject);
var
sID : string;
begin
sID := Inputbox('User ID','Enter ID that must be deleted','');

with dmdelivery do
begin
  if tblDelivery.Locate('ID',sID,[]) = true then
  Begin//Record has been found
   tblDelivery.Delete;
   Showmessage('Record deleted!');
  End
  else
  begin//Record not found
   Showmessage('Record not found');
  end;
end;

end;
procedure TfrmAdmin.Button9Click(Sender: TObject);
var
sID : string;
begin
sID := Inputbox('User ID','Enter ID that must be deleted','');

with dmdelivery do
begin
  if tblcourier.Locate('ID',sID,[]) = true then
  Begin//Record has been found
   tblcourier.Delete;
   Showmessage('Record deleted!');
  End
  else
  begin//Record not found
   Showmessage('Record not found');
  end;
end;
end;

procedure TfrmAdmin.ConnectDatabase(Sender: TObject);
begin
dbgRegistered.DataSource := dmdelivery.dscRegister;
dbgDeliveries.DataSource := dmdelivery.dscDelivery;
dbgCourier.DataSource := dmdelivery.dscCourier;
end;

end.
