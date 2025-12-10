using { Goodsdemo } from '../db/schema';

service MGM {
    
    entity GoodsMovement as projection on Goodsdemo.GoodsMovement;
    @UI.HeaderInfo:{
        TypeName: 'Material',
        TypeNamePlural: 'Materials',
        Title : {Value : 'Material Description: {MaterialDesc}'  },
        Description : { Value : 'Material ID:  {MaterialID}'}
    }

    @UI.LineItem:[
        {
            Value : MaterialID,
            Label : 'Material ID'
        },
        {
            Value : MaterialDesc,
            Label : 'Description'
        }
    ]

    @UI.Identification: [
        {
            Value : MaterialCode,
            Label : 'Material Code'
        },
        {
            Value : MaterialType,
            Label : 'Material Type'
        },
        {
            Value : Status,
            Label : 'Status'
        },
        {
            Value : UOM,
            Label : '{i18n>Units of Measure}'
        },
        {
            Value : StorageLocation,
            Label : 'Location'
        },
        {
            Value : to_Materials.Plant,
            Label : 'Plant'
        },
        {
            Value : to_Materials.RefDocType,
            Label : 'Reference Document Type'
        },
        {
            Value : to_Materials.UserID,
            Label : 'User ID'
        },
        {
            Value : to_Materials.Remarks,
            Label : 'Remarks'
        },
        {
            Value : to_Materials.MovementType,
            Label : 'Movement Type'
        }
    ]

    @UI.Facets: [
    { $Type: 'UI.ReferenceFacet', Label: 'Material', Target: '@UI.Identification' }
  ]



    entity Materials as projection on Goodsdemo.Materials;

}