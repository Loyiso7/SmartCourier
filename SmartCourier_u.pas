unit SmartCourier_u;

interface
Uses
sysutils,dmdelivery_u,dialogs;
type
  TSmart = class(Tobject)
  Private
    { Private declarations }
    Ffirstname : String;
    fLastName : String;
    fPackageNum  : String;
    fHomeAddress : String;
  public
    { Public declarations }
    Constructor Create(sFirst,sLast,sPackage,sAddress :String);
    Procedure Autodeleteifdelivered ;
    Procedure UpdateStatus(sPackage : String);
    Function tostring :String; override;
  end;



implementation



procedure Tsmart.Autodeleteifdelivered;
begin
 with dmDelivery.tblDelivery do
  begin
    First;
    while not Eof do
    begin
      if FieldByName('Delivered').AsBoolean = True then
      begin
        Delete;

      end
      else
        Next;
    end;
  end;

  ShowMessage('All delivered packages have been removed from the live tracking table.');
end;

constructor TSmart.Create(sFirst, sLast, sPackage, sAddress: String);
begin
fFirstname := sFirst;
fLastname := sLast;
fPackageNum := sPackage;
fHomeAddress := sAddress;
end;

function TSmart.tostring: String;
begin

result := fFirstName +' '+fLastname +#13+'Package Number: '+fPackagenum + #13+'Package delivered at '+fHomeAddress+#13+'__________________________________________';

end;

procedure Tsmart.UpdateStatus(sPackage: String);
begin


  if sPackage = '' then
  begin
    ShowMessage('Please enter the package name.');
    Exit;
  end;

  // Locate the package by name
  if dmDelivery.tblDelivery.Locate('FirstName', sPackage, []) then
  begin
    dmDelivery.tblDelivery.Edit;
    dmDelivery.tblDelivery['Delivered'] := True;
    dmDelivery.tblDelivery.Post;

    ShowMessage('Package ' + sPackage + ' has been delivered');
  end
  else
    ShowMessage('Package "' + sPackage + '" not found.');
end;

end.
