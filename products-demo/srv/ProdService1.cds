using { demo1 } from '/home/user/projects/products-demo/db/schema1.cds';
service ProductsService1 {
	entity Products1 as projection on demo1.Products1 ;
}