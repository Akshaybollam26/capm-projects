namespace BPPO.db;

entity PO {
    key POID : Integer;
    VendorID : Integer;
    POType : String;
    Plant : String;
    POStatus : String;
    CreatedBy : String;
    Remarks : String;
    Vendor : Association to BP on Vendor.BPID = VendorID;
}

entity BP{
    key BPID : Integer;
    BPName : String;
    BPType : String;
    COuntry : String;
    City : String;
    Phone : String;
    Email : String;
}