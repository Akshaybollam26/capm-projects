using { eventsdemo } from '../db/schema';

service Events{
    entity Students as projection on eventsdemo.Students;
}