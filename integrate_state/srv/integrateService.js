const cds=require('@sap/cds');
const { SELECT } = require('@sap/cds/lib/ql/cds-ql');

module.exports=cds.service.impl(async function (){
   
   const {stateDetails} =this.entities;
   this.on('getstateValue', async(req)=>{

   const {stateName}=req.data;

   if(!stateName){
   return req.error(404,"StateCodeValue is required");
        
  }

   //const StateNameValue=await SELECT.from(stateDetails);
   
   //const StateNameValue = await SELECT.one.from(stateDetails).where({ stateName });
       const StateNameValue = await SELECT.one.from(stateDetails)
        .where(`LOWER(REPLACE(stateName,' ','')) = '${stateName.toLowerCase().replace(/\s/g,'')}'`);
  

   console.log("StateNameValue",StateNameValue);
   

   if(!StateNameValue){
    return req.error(400,"stateName not found");
   }
    
   const con=await cds.connect.to('state');

   const result=await con.send({
    method:'GET',
    path:`/odata/v4/apiconsume/getstate(stateCode='IN')`
    

  })
  console.log(result);

// const externalState = result.find(s => s.name.toLowerCase() === stateName.toLowerCase());

 const externalState = result.find(
        s => s.name.toLowerCase().replace(/\s/g,'') === stateName.toLowerCase().replace(/\s/g,'')
    );

  console.log(externalState);
   
    

  if(!externalState){
    return req.error(400,"externalState not found");

  }
  return {
            ID:StateNameValue.ID,           
            stateCity: StateNameValue.stateCity,
            stateName: StateNameValue.stateName,
            stateCode: StateNameValue.stateCode,
            latitude:  externalState.latitude,
            longitude: externalState.longitude
        };

   });

});
