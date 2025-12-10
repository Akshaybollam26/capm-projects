const cds =require('@sap/cds');
const { SELECT } = require('@sap/cds/lib/ql/cds-ql');

module.exports = cds.service.impl(function(){
    const { Students } = this.entities;
    this.before(['CREATE', 'UPDATE'], Students, req =>{
        if (req.data.Score<60){
            req.error(400, 'Score must be greater than 60')
        }
    })
    this.on('CREATE', Students, async req =>{
        if (req.data.Name==''){
            req.data.Name = 'NA'
        }
        if (req.data.Course==''){
            req.data.Course='NA'
        }
        return INSERT.into(Students).entries(req.data)
    })
    this.on('DELETE', Students, async req =>{
        const { StudentID } = req.data;
        const StudentData = await SELECT.one.from('Students').where({StudentID})
        console.log(StudentData.Score)
        if (StudentData.Score<90){
            await DELETE.from('Students').where({ StudentID });
        }
        else{
            req.reject(400,"Score greater than 90 cannot be deleted")
        }
        console.log(StudentData.Score)
    })
})