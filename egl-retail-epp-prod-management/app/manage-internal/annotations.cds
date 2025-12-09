using ManageInternal as service from '../../srv/manageinternal-srv';
annotate service.Submissions with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'assignedTo',
                Value : assignedTo,
            },
            {
                $Type : 'UI.DataField',
                Label : 'assignedWorkstream',
                Value : assignedWorkstream,
            },
            {
                $Type : 'UI.DataField',
                Label : 'supplierID',
                Value : supplierID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'dateCreated',
                Value : dateCreated,
            },
            {
                $Type : 'UI.DataField',
                Label : 'dateInfoProvided',
                Value : dateInfoProvided,
            },
            {
                $Type : 'UI.DataField',
                Label : 'dateLive',
                Value : dateLive,
            },
            {
                $Type : 'UI.DataField',
                Label : 'dateMadeSuccessful',
                Value : dateMadeSuccessful,
            },
            {
                $Type : 'UI.DataField',
                Label : 'deliveryInstruction',
                Value : deliveryInstruction,
            },
            {
                $Type : 'UI.DataField',
                Label : 'fbe',
                Value : fbe,
            },
            {
                $Type : 'UI.DataField',
                Label : 'hasConsideredStm',
                Value : hasConsideredStm,
            },
            {
                $Type : 'UI.DataField',
                Label : 'productDeleteStm',
                Value : productDeleteStm,
            },
            {
                $Type : 'UI.DataField',
                Label : 'rangingBanner',
                Value : rangingBanner,
            },
            {
                $Type : 'UI.DataField',
                Label : 'sampleStatus',
                Value : sampleStatus,
            },
            {
                $Type : 'UI.DataField',
                Label : 'stockAvailability',
                Value : stockAvailability,
            },
            {
                $Type : 'UI.DataField',
                Label : 'submissionDescriptions',
                Value : submissionDescriptions,
            },
            {
                $Type : 'UI.DataField',
                Label : 'submissionReason',
                Value : submissionReason,
            },
            {
                $Type : 'UI.DataField',
                Label : 'subrange',
                Value : subrange,
            },
            {
                $Type : 'UI.DataField',
                Label : 'unitsStoreWeekBWS',
                Value : unitsStoreWeekBWS,
            },
            {
                $Type : 'UI.DataField',
                Label : 'unitsStoreWeekDM',
                Value : unitsStoreWeekDM,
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
            Label : 'Overview',
            ID : 'Overview',
            Target : '@UI.FieldGroup#Overview',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : submissionID,
        },
        {
            $Type : 'UI.DataField',
            Value : product.productDescription,
            Label : 'Product Name',
        },
        {
            $Type : 'UI.DataField',
            Value : product.category,
        },
        {
            $Type : 'UI.DataField',
            Value : product.subCategory,
        },
        {
            $Type : 'UI.DataField',
            Value : status,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Workstream',
            Value : assignedWorkstream,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Submission Date',
            Value : dateCreated,
        },
        
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'Submissions.EntityContainer/assignedTo',
            Label : 'Assign to User',
            Inline : true,
            IconUrl: 'sap-icon://add-employee'
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'Submissions.EntityContainer/approveSubmission',
            Label : 'Approve',
            Inline : true,
            IconUrl: 'sap-icon://accept'
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'Submssions.EntityContainer/rejectSubmission',
            Label : 'Reject',
            Inline : true,
            IconUrl: 'sap-icon://decline'
        },
        
 

    ],
    UI.SelectionFields : [
        submissionID,
        product.category,
        product.subCategory,
        status,
        dateCreated,
        assignedWorkstream,
        assignedTo,
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View',
    },

    UI.FieldGroup #Overview : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : assignedTo,
            },
            {
                $Type : 'UI.DataField',
                Value : dateLive,
                Label : 'Date Live',
            },
            {
                $Type : 'UI.DataField',
                Value : dateCreated,
                Label : 'Created',
            },
            {
                $Type : 'UI.DataField',
                Value : submissionID,
            },
            {
                $Type : 'UI.DataField',
                Value : assignedWorkstream,
                Label : 'Assigned Workstream',
            },
            {
                $Type : 'UI.DataField',
                Value : submissionNotes.note,
                Label : 'CM Internal Notes',
            },
        ],

    },
);










annotate service.Submissions with {
    submissionID @(
        Common.Label : 'Submission ID',
        )
};

annotate service.Product with {
    category @(
        Common.Label : 'Category',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Product',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : category,
                    ValueListProperty : 'category',
                },
            ],
            Label : 'Category',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Product with {
    subCategory @(
        Common.Label : 'Sub Category',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Product',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : subCategory,
                    ValueListProperty : 'subCategory',
                },
            ],
            Label : 'Sub Category',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Submissions with {
    status @(
        Common.Label : 'Status',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Submissions',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : status,
                    ValueListProperty : 'status',
                },
            ],
            Label : 'Status',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Submissions with {
    dateCreated @(
        Common.Label : 'Submission Date',
        )
};

annotate service.Submissions with {
    assignedWorkstream @(
        Common.Label : 'Workstream',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Submissions',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : assignedWorkstream,
                    ValueListProperty : 'assignedWorkstream',
                },
            ],
            Label : 'Assigned Workstream',
        },
        Common.ValueListWithFixedValues : true,
        )
};

annotate service.Submissions with {
    assignedTo @(
        Common.Label : 'Assigned To',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Submissions',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : assignedTo,
                    ValueListProperty : 'assignedTo',
                },
            ],
            Label : 'Assigned To',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Product with @(
    UI.LineItem #tableView : [
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View Product',
    },
);

annotate service.SubmissionNotes with {
    note @UI.MultiLineText : true
};


