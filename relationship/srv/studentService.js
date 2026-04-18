/*const cds = require("@sap/cds");
const { INSERT } = require("@sap/cds/lib/ql/cds-ql");

module.exports=cds.service.impl(function(){

    const{student,course}=this.entities;

    this.on('assignCourse',async(req)=>{
        const {ID,name}=req.data;

        if(!ID){
            req.error(400,"ID is required");
        }
        if(!name){
            req.error(400,"name feild is required");
        }
        const value =await INSERT.into(student).entries({
            ID,
            name
        });
        console.log(value);
       return value;


    })

})*/