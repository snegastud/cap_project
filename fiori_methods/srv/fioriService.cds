using {fiori.db as db} from '../db/fioriSchema';

@path :'/api'
@impl:'srv/customerService.js'
service fioriApi   {

    
   
    entity customer as projection on db.customer{
        ID,
        firstName,
        lastName,
        fullName,
        address.street,
        address.city,
        phoneNo
    }

    entity product as projection on db.product;
    
    @cds.query.limit: 1
    entity Orders as projection on db.Orders;
        
        // @cds.api.ignore
         // its used to hidden the sensitive informations
    
    
    entity orderItems as projection on db.orderItems;

    
}

    

