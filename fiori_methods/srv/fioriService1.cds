using { customer.db as db} from '../db/fioriSchema1';

service customerApi {
    entity customer as projection on db.customer;
}