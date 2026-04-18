using {Currency, managed, sap} from '@sap/cds/common';

namespace book.db;

// books are written by different authors so one to many
entity Books:managed{
 key ID:Integer;
 title: localized String;
 desc: localized String;
 author:Association to Authors; // backlink 
 gener :Association  to Gener;
 stock:Integer;
 price:Decimal;
 currency : Currency;

 // each one book have one authors
}

entity Authors{
    Key ID:Integer;
    name:String;
    books :Association to many Books on books.author=$self;

}

// codelist its give the default values like name and desc there its using the localization values 
entity Gener:sap.common.CodeList{
    key ID:Integer;
    parent :Association to Gener; 
    // self association 
}

entity snega{
    name: String;
    address: String;

}