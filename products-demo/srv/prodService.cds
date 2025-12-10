using { demo } from '/home/user/projects/products-demo/db/schema.cds';
service prodService {
	entity Products as projection on demo.Products ;
    
    entity Orders as projection on demo.Orders{
        orderId,
        orderDate,
        productId,
        Quantity,
        amount
    };
}