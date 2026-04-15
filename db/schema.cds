namespace fassion.store;

using {cuid, managed, Currency} from '@sap/cds/common';

entity Sections : cuid, managed {
    name : String(16) @label : 'Section';
    description : String(64) @label : 'Description';

    fassion_types : Composition of many Fassion_Types on fassion_types.section = $self; 
}

entity Fassion_Types : cuid, managed {
    section : Association to Sections;
    name : String(16) @label : 'Type';
    description : String(64) @label : 'Description';

    fassion_items : Composition of many Fassion_Items on fassion_items.fassion_type = $self;
}

entity Fassion_Items : cuid, managed {
    fassion_type : Association to Fassion_Types;
    name : String(32) @label : 'Item';
    description : String(64) @label : 'Description';
    price : Decimal(16, 2) @label : 'Price';
    currency : Currency @label : 'Currency';
}


//Views
view FashionItemView as select from Fassion_Items as fItem {
    key fItem.ID,
    
    fItem.fassion_type.section.name as sectionName,
    fItem.fassion_type.name as typeName,

    fItem.name as itemName,
    fItem.description as itemDesc,
    fItem.price as itemPrice,
    fItem.currency as itemCurr
}

//View for value help.
view fashionTypeVH as select from Fassion_Types as fType{
    fType.ID,
    fType.name,
    fType.description
}