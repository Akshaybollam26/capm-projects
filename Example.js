const cds = require('@sap/cds')
let Name = cds.String;
xyz = ({definitions:{
  'Name':     Name,
  'Currency': {type:"cds.String", length:3},
  'USD':      {type:"Currency"},
  'Amount':   {elements:{
    'value':    {type:"cds.Decimal", precision:11, scale:3},
    'currency': {type:"Currency"},
  }},
  'SortOrder':{enum:{ 'asc':{}, 'desc':{} }}
}})

console.log(cds.compile(xyz))