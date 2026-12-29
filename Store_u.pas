unit Store_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,dmdelivery_u, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Imaging.pngimage,
  VclTee.TeeGDIPlus, VCLTee.TeEngine, VCLTee.TeeProcs, VCLTee.Chart,
  Data.Win.ADODB,login_u, VCLTee.Series, Vcl.Imaging.jpeg, Vcl.Mask, Vcl.DBCtrls,smartcourier_u,
  Vcl.OleCtrls, WMPLib_TLB, Vcl.Buttons;

type
  TfrmStoreOwner = class(TForm)
    ImgIcon: TImage;
    lblWarehouse: TLabel;
    btnSort: TButton;
    btnData: TButton;
    btnPackages: TButton;
    btnBoth: TButton;
    RatingsChart: TChart;
    DBGWarehouse: TDBGrid;
    btnRatings: TButton;
    Series1: TPieSeries;
    btnSearchComplex: TButton;
    btnMaxRating: TButton;
    btnavgrating: TButton;
    btnVariable: TButton;
    Button1: TButton;
    Label1: TLabel;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Label2: TLabel;
    Panel1: TPanel;
    imgWallpaper: TImage;
    Button5: TButton;
    Panel2: TPanel;
    WindowsMediaPlayer1: TWindowsMediaPlayer;
    Button6: TButton;
    Label3: TLabel;
    Button7: TButton;
    procedure btnSortClick(Sender: TObject);
    procedure btnDataClick(Sender: TObject);
    procedure btnPackagesClick(Sender: TObject);
    procedure btnBothClick(Sender: TObject);
    procedure btnLoadClick(Sender: TObject);
    procedure btnRatingsClick(Sender: TObject);
    procedure connectdatabase(Sender: TObject);
    procedure btnSearchComplexClick(Sender: TObject);
    procedure btnMaxRatingClick(Sender: TObject);
    procedure btnavgratingClick(Sender: TObject);
    procedure btnVariableClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Label3Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmStoreOwner: TfrmStoreOwner;
  objsmart: Tsmart;
implementation

{$R *.dfm}
uses
buyer_u,Details_u;
procedure TfrmStoreOwner.btnLoadClick(Sender: TObject);
VAR
sFirst,sLast,sEmail,sHome,sPackage :String;
begin
//Data Extraction


with dmdelivery do
Begin
tblDelivery.Insert;
tblDelivery['FirstName'] := sFirst;
tblDelivery['LastName'] := sLast ;
tblDelivery['Email'] := sEmail;
tblDelivery['Home Address'] := sHome;
tblDelivery['Package Number'] := sPackage;
tblDelivery['Delivered'] := False;
tblDelivery.Post;
End;//End of With

end;

procedure TfrmStoreOwner.btnMaxRatingClick(Sender: TObject);
begin
  with dmDelivery do
  begin
    qryQuery.Close;
    qryQuery.SQL.Clear;
    qryQuery.SQL.Add('SELECT MAX(Ratings) AS HighestRating FROM tblCourier');
    qryQuery.Open;
    ShowMessage('Highest rating: ' + qryQuery.FieldByName('HighestRating').AsString);
  end;
end;



procedure TfrmStoreOwner.btnSearchComplexClick(Sender: TObject);
Var
sLetter : String;
begin
sLetter := InputBox('Letter Search','Enter The First Letter To Search','');
  with dmDelivery do
  begin
  tblDelivery.First;
  while not tblDelivery.Eof do
    Begin
    qryQuery.Close;
    qryQuery.SQL.Clear;
    qryQuery.SQL.Add('SELECT * FROM tblDelivery');
    qryQuery.SQL.Add('WHERE FirstName LIKE "'+sLetter+'%" AND [Home Address] LIKE ''%Park%''');
    qryQuery.Open;
    tblDelivery.Next;
    End;
  end;
end;


procedure TfrmStoreOwner.btnSortClick(Sender: TObject);

begin


 with dmdelivery do
 begin
 qryquery.SQL.Clear;
   qryQuery.Close;
   qryQuery.SQL.Add('SELECT * from TblDelivery order by FirstName ASC');
   qryQuery.open;
 end;
end;



procedure TfrmStoreOwner.btnVariableClick(Sender: TObject);
var
  sName: string;
begin
  sName := Inputbox('FirstName','Enter the buyer First Name:','') ;

  with dmDelivery do
  begin
    qryQuery.Close;
    qryQuery.SQL.Clear;
    qryQuery.SQL.Add('SELECT * FROM tblDelivery WHERE FirstName = "'+sName+'"');
    qryQuery.Open;
  end;
end;

procedure TfrmStoreOwner.Button1Click(Sender: TObject);
begin
frmStoreOwner.Hide;
frmLogIn.Show;
end;

procedure TfrmStoreOwner.Button2Click(Sender: TObject);
var
  currentID: Integer;
begin
  currentID := dmDelivery.qryQuery.FieldByName('ID').AsInteger; // <-- qryQuery instead of tblDelivery

  ShowMessage('Updating ID = ' + IntToStr(currentID));
with dmdelivery do
 begin
  qryquery.SQL.Clear;
   qryQuery.Close;
   qryQuery.SQL.Add('UPDATE tblDelivery SET [In Transit] = True WHERE ID = ' +IntToStr(CurrentID));
   qryQuery.ExecSQL;
 end;

Showmessage('Package status Updated');
end;




procedure TfrmStoreOwner.Button3Click(Sender: TObject);
var
  currentID: Integer;
begin
  currentID := dmDelivery.qryQuery.FieldByName('ID').AsInteger; // <-- qryQuery instead of tblDelivery

with dmdelivery do
 begin
  qryquery.SQL.Clear;
   qryQuery.Close;
   qryQuery.SQL.Add('UPDATE tblDelivery SET Packing = True WHERE ID = ' + IntToStr(currentid));
   qryQuery.ExecSQL;
 end;

Showmessage('Package status Updated');

end;

procedure TfrmStoreOwner.Button4Click(Sender: TObject);
var
  currentID: Integer;
begin
  currentID := dmDelivery.qryQuery.FieldByName('ID').AsInteger; // <-- qryQuery instead of tblDelivery

with dmdelivery do
 begin
  qryquery.SQL.Clear;
   qryQuery.Close;
   qryQuery.SQL.Add('UPDATE tblDelivery SET OrderOut = True WHERE ID = ' + IntToStr(Currentid));
   qryQuery.ExecSQL;
 end;

Showmessage('Package status Updated');
end;

procedure TfrmStoreOwner.Button5Click(Sender: TObject);
begin
objsmart.Autodeleteifdelivered;
end;

procedure TfrmStoreOwner.Button6Click(Sender: TObject);
begin
Panel2.Visible := False;
end;

procedure TfrmStoreOwner.Button7Click(Sender: TObject);
Var
sName : String;
iID : Integer;
begin
sName := InputBox('First Name','Enter the customers first name','');
if sName = '' then
Begin
  Showmessage('no input made');
End
else
begin
With dmDelivery do
Begin
 tblRegister.First;
while not tblRegister.eof do
Begin
if tblRegister['first_name'] = sName then
Begin
frmDetails.memDetails.Lines.Add('Name: '+tblRegister['first_name']);
frmDetails.memDetails.Lines.Add('Last Name: '+tblRegister['last_name']);
frmDetails.memDetails.Lines.Add('Email: '+tblRegister['email']);
frmDetails.memDetails.Lines.Add('Gender: '+tblRegister['gender']);
iID := dmDelivery.qryQuery.FieldByName('ID').AsInteger;//get current ID
End;


tblRegister.Next;
End;
tblDelivery.First;
while not tbldelivery.eof do
Begin
if tblDelivery['ID'] = iID then
Begin
  frmDetails.memDetails.Lines.Add('Home Address: '+tblDelivery['Home Address']);
End;

tblDelivery.Next
End;

End;
 frmStoreOwner.Hide;
frmDetails.Show;
end;


end;

procedure TfrmStoreOwner.Button8Click(Sender: TObject);
begin
dmdelivery.tblDelivery.Next;
end;

procedure TfrmStoreOwner.connectdatabase(Sender: TObject);
begin
DBGWarehouse.DataSource := dmdelivery.dscDelivery;

dbgwarehouse.DataSource := dmdelivery.dscQuery;



//Column Size

end;

procedure TfrmStoreOwner.Label3Click(Sender: TObject);
begin
Panel2.Visible := True;
end;

procedure TfrmStoreOwner.btnRatingsClick(Sender: TObject);
Var
arrValues : array[1..10] of Integer;
arrColours : array[1..10] of Tcolor;
arrDrivers : array[1..10]  of string;
i,k : Integer;
begin
ratingschart.Title.Text.Clear;
  ratingschart.Title.Text.Add('Delivery Drivers');
  ratingschart.Series[0].Clear;

  dmDelivery.tblCourier.First;
  i := 0;

  while not dmDelivery.tblCourier.Eof do
  begin
    Inc(i); // increment array index

    if i > 10 then
    Break;  // protect against going out of bounds

    arrDrivers[i] := dmDelivery.tblCourier['first_name'];
    arrValues[i] := dmDelivery.tblCourier['Ratings'];

    with ratingschart.Series[0] do
      Add(arrValues[i], arrDrivers[i], arrColours[i]);

    dmDelivery.tblCourier.Next;
  end;
end;


procedure TfrmStoreOwner.btnDataClick(Sender: TObject);
begin


with dmdelivery do
 begin
  qryquery.SQL.Clear;
   qryQuery.Close;
   qryQuery.SQL.Add('Select * from tblDelivery');
   qryQuery.open;
 end;

end;

procedure TfrmStoreOwner.btnPackagesClick(Sender: TObject);
begin


with dmdelivery do
 begin
 qryquery.SQL.Clear;
   qryQuery.Close;
   qryQuery.SQL.Add('SELECT * from TblDelivery where Delivered = true');
   qryQuery.open;
 end;
end;

procedure TfrmStoreOwner.BitBtn1Click(Sender: TObject);
begin
//dmdelivery.RestoreDB;
//connectdatabase(frmstoreowner);
end;

procedure TfrmStoreOwner.btnAvgRatingClick(Sender: TObject);
begin
  with dmDelivery do
  begin
    qryQuery.Close;
    qryQuery.SQL.Clear;
    qryQuery.SQL.Add('SELECT AVG(Ratings) AS AverageRating FROM tblCourier');
    qryQuery.Open;
    ShowMessage('Average rating: ' + FormatFloat('0.00', qryQuery.FieldByName('AverageRating').AsFloat));
  end;
end;


procedure TfrmStoreOwner.btnBothClick(Sender: TObject);
begin

 with dmdelivery do
 begin
 qryquery.SQL.Clear;
   qryQuery.Close;
   qryQuery.SQL.Add('SELECT FirstName ,[Package Number] from tblDelivery');
   qryQuery.open;
 end;

end;

end.
