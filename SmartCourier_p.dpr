program SmartCourier_p;

uses
  Vcl.Forms,
  Welcome_u in 'Welcome_u.pas' {frmWelcome},
  Login_u in 'Login_u.pas' {frmLogIn},
  Register_u in 'Register_u.pas' {frmRegister},
  Admin_u in 'Admin_u.pas' {frmAdmin},
  dmDelivery_u in 'dmDelivery_u.pas' {dmDelivery: TDataModule},
  Delivery_u in 'Delivery_u.pas' {frmDeliver},
  Buyer_u in 'Buyer_u.pas' {frmBuyer},
  Store_u in 'Store_u.pas' {frmStoreOwner},
  ChatB_u in 'ChatB_u.pas' {frmChatBuyer},
  SmartCourier_u in 'SmartCourier_u.pas',
  Shop_u in 'Shop_u.pas' {frmCart},
  Cart_u in 'Cart_u.pas' {frmCentre},
  Details_u in 'Details_u.pas' {frmDetails};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmWelcome, frmWelcome);
  Application.CreateForm(TfrmLogIn, frmLogIn);
  Application.CreateForm(TfrmRegister, frmRegister);
  Application.CreateForm(TfrmAdmin, frmAdmin);
  Application.CreateForm(TdmDelivery, dmDelivery);
  Application.CreateForm(TfrmDeliver, frmDeliver);
  Application.CreateForm(TfrmBuyer, frmBuyer);
  Application.CreateForm(TfrmStoreOwner, frmStoreOwner);
  Application.CreateForm(TfrmChatBuyer, frmChatBuyer);
  Application.CreateForm(TfrmCart, frmCart);
  Application.CreateForm(TfrmCentre, frmCentre);
  Application.CreateForm(TfrmDetails, frmDetails);
  Application.Run;
end.
