const cds = require('@sap/cds');

module.exports = cds.service.impl(function(){
    const { Orders } = this.entities;
    this.before(['CREATE', 'UPDATE'], Orders, req =>{
        if (req.data.qty<=0){
            req.error(400, 'Quantity must be greater than zero')
        }
    })
    this.on('CREATE', Orders, async req =>{
        console.log("On Handler: Creating Order", req.data);
        return INSERT.into(Orders).entries(req.data);
    })
    this.after('READ', Orders, each =>{
        if (!each) return
        each.info = each.qty > 5 ? "Bulk Order" : "Normal Order"
    })
})