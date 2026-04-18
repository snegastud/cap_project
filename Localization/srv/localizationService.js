const cds=require('@sap/cds');
const { SELECT } = require('@sap/cds/lib/ql/cds-ql');

module.exports=cds.service.impl(async function() {

        const message=cds.i18n.bundle4('messages');

        const labels = cds.i18n.labels;

        const {stateName,stateNameTexts} =this.entities;
        
       
        
   this.before(['CREATE','UPDATE'], stateName, async (req) => {

    const locale = req.headers['accept-language'] || 'en';

    let { ID, code, name } = req.data;

    console.log("Incoming Data:", req.data);

    if (req.event === 'UPDATE') {

        const existing = await SELECT.one.from(stateName).where({ ID });

        if (existing) {
            ID   = ID   || existing.ID;
            code = code || existing.code;
            name = name || existing.name;
        }
    }

  
    if (!ID) {
        return req.reject(400, message.at('ID_REQUIRED', locale));
    }

    if (!code) {
        return req.reject(400, message.at('CODE_REQUIRED', locale));
    }

    if (!name) {
        return req.reject(400, message.at('NAME_REQUIRED', locale));
    }

});
        this.on('getStateByUser',async(req)=>{

        const {ID}=req.data;

        console.log(req.data);
         
        const locale=req.headers['accept-language'] || 'en';

        console.log(req.data)

        const idLabel   = labels.at('stateName.ID', locale);

        const codeLabel = labels.at('stateName.code', locale);

        const nameLabel = labels.at('stateName.name', locale);

        if(!ID){
            return req.error(409,message.at('ID_REQUIRED',locale));
        }
      
        const stateID=await SELECT.one.from(stateName).where({ID:ID});

        console.log(stateID);

        if(!stateID){
            return req.error(404,message.at('STATE_NOT_FOUND',locale));

        }

      
        
       const localID=await SELECT.one.from(stateNameTexts).where({ID,locale});

       console.log(localID);

       

   /* return {
    ID: stateID.ID,
    code: stateID.code,
    name: localID ? localID.name :stateID.name
  };*/
  return {
  [idLabel]: stateID.ID,
  [codeLabel]: stateID.code,
  [nameLabel]: localID ? localID.name : stateID.name
};

});

});