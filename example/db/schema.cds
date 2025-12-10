using { managed, Country, Currency, Language, temporal, sap.common.Timezones, cuid } from '@sap/cds/common';
namespace db;

entity customers : managed, cuid, temporal{
    key ID: Integer;
    name : localized String;
    email : String;
    phone : Integer;
    country : Country;
    currency : Currency;
    language : Language;
    Timezone : Association to Timezones;
    validFrom : Timestamp;
    validTo   : Timestamp;
}


