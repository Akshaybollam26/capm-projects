using { demo } from '../db/schema';


service CatalogueService{
    entity Orders as projection on demo.Orders;
}