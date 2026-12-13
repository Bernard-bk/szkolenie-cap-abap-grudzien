using TravelService as service from '../../srv/service';
using from '@sap/cds/common';

annotate service.Trips with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'tripNumber',
                Value : tripNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status_code',
                Value : status_code,
            },
            {
                $Type : 'UI.DataField',
                Label : 'purpose',
                Value : purpose,
            },
            {
                $Type : 'UI.DataField',
                Label : 'startDate',
                Value : startDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'endDate',
                Value : endDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'isAbroad',
                Value : isAbroad,
            },
            {
                $Type : 'UI.DataField',
                Label : 'settlementCurrency_code',
                Value : settlementCurrency_code,
            },
            {
                $Type : 'UI.DataField',
                Value : employee_ID,
                Label : 'employee_ID',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Expenses',
            ID : 'Expenses',
            Target : 'expenses/@UI.LineItem#Expenses',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Cost Assignments',
            ID : 'CostAssignments',
            Target : 'costAssignments/@UI.LineItem#CostAssignments',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Attachment}',
            ID : 'i18nAttachment',
            Target : '@UI.FieldGroup#i18nAttachment',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'tripNumber',
            Value : tripNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Status',
            Value : status_code,
            Criticality : status.criticality,
            CriticalityRepresentation : #WithIcon,
        },
        {
            $Type : 'UI.DataField',
            Label : 'purpose',
            Value : purpose,
        },
        {
            $Type : 'UI.DataField',
            Label : 'startDate',
            Value : startDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'endDate',
            Value : endDate,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'TravelService.EntityContainer/settleApproved',
            Label : '{i18n>Settleapproved}',
        },
    ],
    UI.SelectionFields : [
        isAbroad,
    ],
    UI.HeaderInfo : {
        TypeImageUrl : 'sap-icon://flight',
        TypeName : '',
        TypeNamePlural : '',
        Title : {
            $Type : 'UI.DataField',
            Value : ID,
        },
    },
    UI.Identification : [
        {
            $Type : 'UI.DataFieldForActionGroup',
            Actions : [
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.approve',
                    Label : '{i18n>Approve}',
                },
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.reject',
                    Label : '{i18n>Reject}',
                },
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.submit',
                    Label : '{i18n>Submit}',
                },
            ],
            ID : 'Actionsupdate',
            Label : 'Actions update',
        },
    ],
    UI.FieldGroup #i18nAttachment : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : receipt,
                Label : 'receipt',
            },
        ],
    },
);

annotate service.Trips with {
    employee @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Employees',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : employee_ID,
                    ValueListProperty : 'ID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'employeeNumber',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'email',
                },
            ],
        },
        Common.Text : employee.name,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Trips with {
    isAbroad @Common.Label : '{i18n>isAbroad}'
};

annotate service.Expenses with @(
    UI.LineItem #Expenses : [
        {
            $Type : 'UI.DataField',
            Value : trip_ID,
            Label : 'trip_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : amount,
            Label : 'amount',
        },
        {
            $Type : 'UI.DataField',
            Value : currency.code,
        },
        {
            $Type : 'UI.DataField',
            Value : trip.createdAt,
        },
        {
            $Type : 'UI.DataField',
            Value : trip.createdBy,
        },
        {
            $Type : 'UI.DataField',
            Value : trip.employee_ID,
            Label : 'employee_ID',
        },
    ]
);

annotate service.TripCostAssignments with @(
    UI.LineItem #CostAssignments : [
        {
            $Type : 'UI.DataField',
            Value : costCenter_ID,
            Label : 'costCenter_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : trip_ID,
            Label : 'trip_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : costCenter.name,
            Label : 'name',
        },
        {
            $Type : 'UI.DataField',
            Value : costCenter.ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : costCenter.code,
            Label : 'code',
        },
    ]
);

annotate service.Trips with {
    status @(
        Common.Text : status.name,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

