using {BPPO.db as db} from '../db/schema';

define service Service @(restrict: [
    {
        grant: [
            'READ',
            'WRITE'
        ],
        to   : 'Admin'
    },
    {
        grant: ['READ'],
        to   : 'Customer'
    }
]){
    entity BP as projection on db.BP;

    @UI.HeaderInfo    : {
        TypeName      : 'Purchase Order',
        TypeNamePlural: 'Purchase Orders',
        Title         : {Value: 'Purchase Order for {POID}'},
        Description   : {Value: 'Order Type {POType}'}
    }
    @UI.LineItem      : [
        {
            Value: POID,
            Label: 'Purchase Order ID'
        },
        {
            Value: VendorID,
            Label: 'Vendor ID'
        }
    ]
        @UI.Identification: [
            {
                Value : Vendor.BPName,
                Label : '{i18n>Business Partner Name}'
            },
            {
                Value : Vendor.BPType,
                Label : '{i18n>Business Partner Type}'
            },
            {
                Value : Vendor.BPType,
                Label: '{i18n>Business Partner Type}'
            },
            {
                Value : Vendor.COuntry,
                Label : '{i18n>Country}'
            },
            {
                Value : Vendor.City,
                Label : '{i18n>City}'
            },
            {
                Value : Vendor.Phone,
                Label : '{i18n>Phone}'
            },
            {
                Value : Vendor.Email,
                Label : '{i18n>Email Address}'
            },
            {
                Value : Plant,
                Label : 'Plant'
            },
            {
                Value : POType,
                Label : 'Purchase Order Type'
            },
            {
                Value : POStatus,
                Label : 'Status'
            },
            {
                Value : CreatedBy,
                Label : 'Created By'
            },
            {
                Value : Remarks,
                Label : 'Remarks'
            }
        ] 
    @UI.Facets        : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Business Partner Details',
            Target: '@UI.Identification'
        }
    ]

/*     @UI.Facets        : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Business Partner Details',
            Target: '@UI.FieldGroup#PO'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Purchase Order Details',
            Target: '@UI.FieldGroup#BP'
        }
    ]
    @UI.FieldGroup #BP: {
        Label    : 'Business Partner Details',
        // qualifier: 'BP',
        Data     : [
            {
                $Type : 'UI.DataField',
                Value: Vendor.BPName,
                Label: '{i18n>Business Partner Name}'
            },
            {
                $Type : 'UI.DataField',
                Value: Vendor.BPType,
                Label: '{i18n>Business Partner Type}'
            },
            {
                $Type : 'UI.DataField',
                Value: Vendor.BPType,
                Label: '{i18n>Business Partner Type}'
            },
            {
                $Type : 'UI.DataField',
                Value: Vendor.COuntry,
                Label: '{i18n>Country}'
            },
            {
                $Type : 'UI.DataField',
                Value: Vendor.City,
                Label: '{i18n>City}'
            },
            {
                $Type : 'UI.DataField',
                Value: Vendor.Phone,
                Label: '{i18n>Phone}'
            }
        ],
    }
    @UI.FieldGroup #PO: {
    //     Label    : 'Purchase Order Details',
    //     // qualifier: 'PO',
        Data     : [
            {
                $Type : 'UI.DataField',
                Value: Plant,
                Label: 'Plant'
            },
            {
                $Type : 'UI.DataField',
                Value: POType,
                Label: 'Purchase Order Type'
            },
            {
                $Type : 'UI.DataField',
                Value: POStatus,
                Label: 'Status'
            },
            {
                $Type : 'UI.DataField',
                Value: CreatedBy,
                Label: 'Created By'
            },
            {
                $Type : 'UI.DataField',
                Value: Remarks,
                Label: 'Remarks'
            }
        ],
    } */


    entity PO as projection on db.PO;
}
