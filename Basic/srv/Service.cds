using { demo } from '../db/schema';

service Service {
    @Capabilities:{
        Insertable : True,
        Updatable  : True,
        Deletable  : True
    }
    @odata.draft.enabled
    entity Books as projection on demo.Book;
}