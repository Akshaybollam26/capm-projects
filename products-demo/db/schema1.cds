using { managed, cuid } from '@sap/cds/common';
namespace demo1;


entity Products1 : managed, cuid
{
    cuid : UUID;
    key ID : Integer;
    Name : localized String;
    price : Decimal(9,2);
    qty : Integer;
}