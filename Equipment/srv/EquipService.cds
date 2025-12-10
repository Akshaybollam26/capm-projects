using { demo } from '../db/schema';
service CatalogService {

  entity Equipment as projection on demo.Equipment;

  @UI.HeaderInfo: {
    TypeName: 'MAintenance Order',
    TypeNamePlural: 'Maintenance Orders',
    Title:       { Value: EquipID },
    Description: { Value: to_EQ.EquipID }
  }
 
  @UI.LineItem: [
    { Value: EquipID, Label: 'Equipment ID' },
  ]

  @UI.Identification: [
    { Value: MOID,      Label: 'MO ID' },
    { Value: StartDate,    Label: 'Start Date' },
    { Value: Priority, Label: 'Priority' },
    { Value: Cost,  Label: 'Price' },
    { Value: Status,    Label: 'Status' },

    { Value: EquipID, Label: 'Equipment ID'},
    { Value: to_EQ.Description,    Label: 'EQ Description' },
    { Value: to_EQ.Plant,   Label: 'EQ Plant' },
    { Value: to_EQ.Status,      Label: 'EQ Status' }
   
  ]
  @UI.Facets: [
    { $Type: 'UI.ReferenceFacet', Label: 'General', Target: '@UI.Identification' }
  ]
  @UI.SelectionFields: [ EquipID ]


  entity MaintenanceOrders as projection on demo.MaintenanceOrders;
}
