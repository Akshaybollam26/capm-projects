namespace demo;

entity Equipment{
    key EquipID     : String;
    Description : String;
    Plant       : String;
    Status      : String;
}

entity MaintenanceOrders{
    key MOID    : Integer;
    EquipID : String;
    Priority: String;
    StartDate: Date;
    EndDate: Date;
    Status  : String;
    Cost    : Decimal;
    to_EQ   : Association to Equipment on to_EQ.EquipID = EquipID;
}