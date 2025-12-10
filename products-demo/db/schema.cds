/* 
namespace demo;
entity Products
{
    key ID : Integer;
    name : String;
    price : Decimal(9,2);
    qty : Integer;
}
 
entity Orders{
    key orderId : Integer;
    orderDate : Date;
    productId : Integer;
    Product : Association to Products on Product.ID = productId;
    Quantity : Integer;
    amount : Decimal;
} */

 
namespace demo;
entity Products
{
    key ID : Integer;
    Name : name;
    price : Decimal(9,2);
    qty : Integer;
    order : Association to many Orders on order.productId = ID;
}
type name: String;

entity Orders{
    key orderId : Integer;
    orderDate : Date;
    productId : Integer;
    Quantity : Integer;
    amount : Decimal;
}
