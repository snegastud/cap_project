

namespace localization.db;

entity stateName{
    key ID:UUID @Common.Label : '{i18n>stateName.ID}';
    code:String(100)  @Common.Label : '{i18n>stateName.code}';
    name:localized String(100) @Common.Label : '{i18n>stateName.name}';
}

