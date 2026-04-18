namespace fiori.db;

using { cuid,managed } from '@sap/cds/common';

// one to many one customer can have mulitple orders
// type is used to define the entities and its reusable. its avoid the repitation

type phoneNumber:String(20);

// strucutred type
// group of fields structured into the single type.
type addressDetails{
    street : String;
    city   : String;
}

// enum  is used for constant values are stroed inside .

type OrderStatus:String enum{

 NEW;SHIPPED;CANCELED;

}
define  entity customer:cuid,managed{
      // one to many customer=Orders
    firstName:String;
    lastName:String;
    fullName = firstName ||' '|| lastName; // on read only 
    address:addressDetails;   
    @assert.format : '^[0-9]{10}$'    
    phoneNo:phoneNumber; 
    orders:Association to many Orders  on orders.customerDetails=$self;
    // parent table ,its just use for navigation,data access its not create a tables here. odata $expand used to u can see that navigations.
}
// one product can have multiple orderItems

entity product:cuid,managed {
   
    categories:String not null;// one to many 
    @assert.range:[1,100]
    stock:Integer;
    price:Decimal;
    productOrderItems:Association to  many orderItems on productOrderItems.product=$self;
     
}
// many orders belongs to one customer

//one orders can have multiple order items 
 
 
entity Orders:cuid,managed{     //one to many   , orders=ordersItems  one orders can have mulitple orders items
     
    orderDate:Date;
    totalAmount:Decimal;
    @assert.range:true
    status:OrderStatus default #NEW;
    ordersDetails:Composition of  many orderItems on ordersDetails.orderItem=$self; // primary key
    @assert.target
    customerDetails:Association to customer;  // child table  its automatically created a foreign key
}

 
entity orderItems:cuid,managed{ // many to one ,orderItems=Orders // one orderItems  belongs to one orders
 
    price:Decimal;
    @assert.range:[1,100]
    qunatity:Integer;
    @assert.target // its prevent the invalid foreign key entires {its the target foreign key exist or not}
    orderItem:Association to Orders;
    @assert.target // its prevent the invalid foreign key entires
    product:Association to product;
}