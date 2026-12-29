unit Details_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,login_u;

type
  TfrmDetails = class(TForm)
    memDetails: TMemo;
    Button1: TButton;
    btnBack: TButton;
    procedure Button1Click(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDetails: TfrmDetails;

implementation

{$R *.dfm}

procedure TfrmDetails.Button1Click(Sender: TObject);
begin
Close;
end;

procedure TfrmDetails.btnBackClick(Sender: TObject);
begin
frmdetails.Hide;
frmlogin.show;
end;

end.
