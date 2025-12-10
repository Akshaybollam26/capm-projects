using { demo } from '/home/user/projects/products-demo/db/schema.cds'; 

service ordService {
    entity Orders as projection on demo.Orders{
        orderId,
        orderDate,
        productId,
        Quantity,
        amount
    };
}
