using { api.db as db } from '../db/apiconsumeSchema';

service apiconsume{
 
  entity State as projection on db.State;
  function getstate(stateCode:String) returns many Location;
}
  type Location{
    name:String;
    latitude  : Double;
    longitude : Double;
  }