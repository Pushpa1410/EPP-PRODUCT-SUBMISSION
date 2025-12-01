using ProductSubmissionService as service from '../../srv/productsubmission-service';

// ----- Give nice labels to the projected fields -----
annotate service.ProductSubmissions with {
  @Common.Label : 'Submission ID'
  SubmissionID;

  @Common.Label : 'Product Name'
  ProductName;

  @Common.Label : 'Category'
  Category;

  @Common.Label : 'Sub Category'
  SubCategory;

  @Common.Label : 'Status'
  Status;

  @Common.Label : 'Action Required'
  ActionRequired;

  @Common.Label : 'Workstream'
  Workstream;

  @Common.Label : 'Submission Date'
  SubmitDate;
};

// ----- List Report configuration (filters + table) -----
annotate service.ProductSubmissions with @(

  // FILTER BAR – order & which fields appear
  // (Search comes automatically on the left)
  UI.SelectionFields : [
    SubmissionID,
    Category,
    SubCategory,
    Status,
    ActionRequired,
    SubmitDate,
    Workstream
  ],

  // TABLE COLUMNS
  UI.LineItem : [
    {
      $Type : 'UI.DataField',
      Value : ProductName,
      Label : 'Product Name'
    },
    {
      $Type : 'UI.DataField',
      Value : Category,
      Label : 'Category'
    },
    {
      $Type : 'UI.DataField',
      Value : SubCategory,
      Label : 'Sub Category'
    },
    {
      $Type : 'UI.DataField',
      Value : Status,
      Label : 'Status'
    },
    {
      $Type : 'UI.DataField',
      Value : ActionRequired,
      Label : 'Action Required'
    },
    {
      $Type : 'UI.DataField',
      Value : SubmitDate,
      Label : 'Submit Date'
    }
  ],

  // OBJECT PAGE – simple General section (optional but nice)
  UI.FieldGroup #General : {
    $Type : 'UI.FieldGroupType',
    Data : [
      { $Type : 'UI.DataField', Value : ProductName,    Label : 'Product Name' },
      { $Type : 'UI.DataField', Value : SubmissionID,   Label : 'Submission ID' },
      { $Type : 'UI.DataField', Value : Category,       Label : 'Category' },
      { $Type : 'UI.DataField', Value : SubCategory,    Label : 'Sub Category' },
      { $Type : 'UI.DataField', Value : Status,         Label : 'Status' },
      { $Type : 'UI.DataField', Value : ActionRequired, Label : 'Action Required' },
      { $Type : 'UI.DataField', Value : Workstream,     Label : 'Workstream' },
      { $Type : 'UI.DataField', Value : SubmitDate,     Label : 'Submission Date' }
    ]
  },

  UI.Facets : [
    {
      $Type  : 'UI.ReferenceFacet',
      ID     : 'General',
      Label  : 'General Information',
      Target : '@UI.FieldGroup#General'
    }
  ]
);

// ----- EXTRA: make filters dropdowns via ValueListWithFixedValues -----
annotate service.ProductSubmissions with {

  // Status dropdown
  Status @Common: {
    ValueListWithFixedValues : true,
    ValueList : {
      $Type          : 'Common.ValueListType',
      Label          : 'Status',
      CollectionPath : 'ProductSubmissions',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : Status,
          ValueListProperty : 'Status'
        }
      ]
    }
  };

  // Category dropdown
  Category @Common: {
    ValueListWithFixedValues : true,
    ValueList : {
      $Type          : 'Common.ValueListType',
      Label          : 'Category',
      CollectionPath : 'ProductSubmissions',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : Category,
          ValueListProperty : 'Category'
        }
      ]
    }
  };

  // Sub Category dropdown
  SubCategory @Common: {
    ValueListWithFixedValues : true,
    ValueList : {
      $Type          : 'Common.ValueListType',
      Label          : 'Sub Category',
      CollectionPath : 'ProductSubmissions',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : SubCategory,
          ValueListProperty : 'SubCategory'
        }
      ]
    }
  };

  // Action Required dropdown
  ActionRequired @Common: {
    ValueListWithFixedValues : true,
    ValueList : {
      $Type          : 'Common.ValueListType',
      Label          : 'Action Required',
      CollectionPath : 'ProductSubmissions',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : ActionRequired,
          ValueListProperty : 'ActionRequired'
        }
      ]
    }
  };

  // Workstream dropdown
  Workstream @Common: {
    ValueListWithFixedValues : true,
    ValueList : {
      $Type          : 'Common.ValueListType',
      Label          : 'Workstream',
      CollectionPath : 'ProductSubmissions',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : Workstream,
          ValueListProperty : 'Workstream'
        }
      ]
    }
  };
};
