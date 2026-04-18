using { localization.db as db} from '../db/localizationSchema';

service stateLocalization {
    
    @odata.draft.enabled
    entity stateName as projection on db.stateName;

    entity stateNameTexts as projection on db.stateName.texts;

    
    function getStateByUser(ID:UUID) returns Value;

  }

type Value{
    ID:UUID; 
    code:String(100);
    name:localized String(100);
}
