using { integrate.db as db } from '../db/integrateSchema';

service intergrateApi {

    entity  stateDetails as projection on db.stateDetails;

    function getstateValue( stateName:String) returns StateResponse;

    

}

type StateResponse {
    ID: UUID;
    stateCity: String;
    stateName: String;
    stateCode: String;
    latitude: String;
    longitude: String;
}
