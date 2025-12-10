using { db } from '../db/schema';
using {  } from '@sap/cds/common';

service ser {
    entity customers as projection on db.customers;    

}