namespace demo;

entity BusinessPartners{
    key BPID    : Integer;
    BPName  : String;
    BPType  : String;
    Country : String;
    City    : String;
   // BP      : composition of many SalesOrders on BP.to_BP = $self;
}


entity SalesOrders{
    key SOID     : Integer;
    key BPID    : Integer;
    SODate  : Date;
    Currency: String;
    NetAmount: Decimal;
    Status  : String;   
    to_BP      : Association to one BusinessPartners on to_BP.BPID = BPID;
}
