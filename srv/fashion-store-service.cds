using {fassion.store as db} from '../db/schema';

service FassionStoreService @(require: 'authenticated-user') {


    entity Sections @(restrict: [
        {
            grant: ['*'],
            to   : 'ADMIN'
        },
        {
            grant: ['READ'],
            to   : 'EMPLPOYEE'
        }

    ])                     as projection on db.Sections;

    @cds.redirection.target
    entity FassionTypes    as projection on db.Fassion_Types;

    @cds.redirection.target
    entity FassionItems    @(restrict : [
        {grant : ['*'], to : 'ADMIN'},
        {grant : ['READ','CREATE','UPDATE'], to : 'EMPLOYEE', where : `price < 1000`}
    ])as projection on db.Fassion_Items;

    //views
    entity FashionItemView as projection on db.FashionItemView;

    entity FashionTypeView as projection on db.fashionTypeVH;
}

@odata.draft.enabled
annotate FassionStoreService.FassionItems with @(UI: {
    HeaderInfo                   : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'Fashion Item List',
        TypeNamePlural: 'Fashion Item List',
        Title         : {Value: name},
        Description   : {Value: 'Online Fashion Shop'}
    },

    LineItem                     : [
        {Value: fassion_type.name},
        {Value: fassion_type.section.name},
        {Value: name},
        {Value: description}
    ],


    Facets                       : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Section Detail',
            Target: '@UI.FieldGroup#SectionDetail'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Fashion Detail',
            Target: '@UI.FieldGroup#FashionTypeDetail'
        }
    ],

    FieldGroup #SectionDetail    : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {Value: fassion_type.section.name},
            {Value: fassion_type.section.description}
        ]

    },

    FieldGroup #FashionTypeDetail: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {Value: fassion_type.name},
            {Value: fassion_type.description},
            {Value: fassion_type.ID}
        ]
    },
});

annotate FassionStoreService.FassionTypes with {

    name @Common.ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'FashionTypeView',

        Parameters    : [

            // KEY mapping (mandatory)
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: ID,
                ValueListProperty: 'ID'
            },

            // NAME mapping (user selection)
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: name,
                ValueListProperty: 'name'
            },

            // DESCRIPTION auto-fill
            {
                $Type            : 'Common.ValueListParameterOut',
                LocalDataProperty: description,
                ValueListProperty: 'description'
            }
        ]
    }

};
