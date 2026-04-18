const cds = require("@sap/cds");
const { SELECT, UPDATE } = require("@sap/cds/lib/ql/cds-ql");
// export your service logic to cap runtime
module.exports=cds.service.impl(function(){
 //transform the data
 // validation
 // not return the respone
    const {Students}=this.entities;

    this.before('CREATE', Students, async (req) => {

    const { ID, name, email, age } = req.data;

    console.log(this);

    if (!ID) return req.error(400, "ID is required");
    if (!name) return req.error(400, "Name is required");
    if (!email.includes("@")) return req.error(400, "Invalid email");
    if (age < 18) return req.error(400, "Age must be 18+");
    req.data.name=req.data.name.toUpperCase();
    });
//read
     this.on('READ',Students,async(req)=>{
        console.log(req.data);
        const RID=req.params[0].ID;
        
        const find =await SELECT.one.from(Students).where({ID:RID});
        console.log(find);
        if(!find){
            return req.error(404,"id not found")
        }
        return find;
        
     })

     this.on('UPDATE',Students,async(req)=>{

        const id = req.params[0].ID;

        
          const result =await SELECT.one.from(Students).where({ID:id});

          if(!result){
            console.log(404,"id not found");

          }

        await UPDATE(Students).set(req.data).where({ID:id});
        

         return await SELECT.one.from(Students).where({ ID: id });
     });
 
});

  
