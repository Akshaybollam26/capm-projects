namespace Goodsdemo;

entity Materials{
    key MaterialID : Integer;
    MaterialCode: String; 
    MaterialDesc: String;
    UOM: String;
    MaterialType: String;
    StorageLocation: String;
    Status: String;
    to_Materials : Association to GoodsMovement on to_Materials.MaterialID = MaterialID;
}

entity GoodsMovement {
    key MovementID: Integer;
    MaterialID: Integer;
    MovementType: String;	
    Plant: String;
    RefDocType: String;
    UserID: String;
    Remarks: String;
}
