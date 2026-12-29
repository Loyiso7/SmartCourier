unit dmDelivery_u;

interface

uses
  System.SysUtils, System.Classes, ADODB,DB,windows,Grids,DBGRIDS;

type
  TdmDelivery = class(TDataModule)
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    condeliver : TADOConnection;
    tblRegister: TADOTable;
    tblDelivery: TADOTable;
    dscDelivery: TDataSource;
    dscRegister: TDataSource;
    tblCourier: TADOTable;
    dscCourier: TDataSource;

    qryQuery : TADOQuery;
    dscQuery : TDATASOURCE;


  end;

var
  dmDelivery: TdmDelivery;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}





procedure TdmDelivery.DataModuleCreate(Sender: TObject);
begin

condeliver := tadoconnection.Create(dmdelivery);
tblDelivery:= TADOTable.Create(dmdelivery);
dscDelivery:= TDataSource.Create(dmdelivery);
tblRegister:= TADOTable.Create(dmdelivery);
dscRegister:= TDataSource.Create(dmdelivery);
tblcourier:= TADOTable.Create(dmdelivery);
dsccourier:= TDataSource.Create(dmdelivery);

//Query Connection
qryQuery := tADOQuery.Create(dmdelivery);
dscQuery := TDatasource.Create(dmdelivery);

condeliver.ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source ='
 +ExtractFilePath(ParamStr(0))+ 'Registration.db.mdb;mode=ReadWrite;'+
 'Persist Security Info = False';
condeliver.LoginPrompt := False;
condeliver.Open;


 tblDelivery.Connection:= condeliver;
 tblDelivery.TableName:= 'tblDelivery';
 tblDelivery.Active:= True;
 dscDelivery.DataSet:= tblDelivery;

qryQuery.Connection := condeliver;

 tblRegister.Connection:= condeliver;
 tblRegister.TableName:= 'TblRegister';
 tblRegister.Active:= True;
dscRegister.DataSet:= tblRegister;

 tblcourier.Connection:= condeliver;
 tblcourier.TableName:= 'tblCourier';
 tblcourier.Active:= True;
dsccourier.DataSet:= tblcourier;
dscquery.DataSet := qryQuery;
end;



end.
