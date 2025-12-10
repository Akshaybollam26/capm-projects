using { demo as db } from '../db/schema';
service CatalogService {
  @UI.HeaderInfo: {
    TypeName: 'Sales Order',
    TypeNamePlural: 'Sales Orders',
    Title:       { Value: SOID },
    Description: { Value: to_BP.BPName }
  }

  @UI.LineItem: [
    { Value: SOID, Label: 'SO ID' },
    { Value: to_BP.BPName, Label: 'Business Partner' }
  ]

  @UI.Identification: [
    { Value: SOID,      Label: 'SO ID' },
    { Value: SODate,    Label: 'Order Date' },
    { Value: NetAmount, Label: 'Net Amount' },
    { Value: Currency,  Label: 'Currency' },
    { Value: Status,    Label: 'Status' },
    { Value: BPID,            Label: '{i18n>BPID}' },
    { Value: to_BP.BPName,    Label: '{i18n>BPName}' },
    { Value: to_BP.Country,   Label: '{i18n>Country}' },
    { Value: to_BP.City,      Label: 'BP City' }
  ]

  @UI.Facets: [
    { $Type: 'UI.ReferenceFacet', Label: 'Material', Target: '@UI.Identification' }
  ]
  @UI.SelectionFields: [ SOID, BPID, SODate, Status ]

  entity SalesOrders as projection on db.SalesOrders;
  @UI.HeaderInfo: {
    TypeName: 'Business Partner',
    TypeNamePlural: 'Business Partners'
  }

  @UI.LineItem: [
    {
      Value: BPID,
      Label: 'Business Partner ID'
    },
    {
      Value: BPName,
      Label: 'Business Partner Name'
    },
    {
      Value: City
    },
    {
      Value: Country
    }
  ]
  entity BusinessPartners as projection on db.BusinessPartners;
  
}

 