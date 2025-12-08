using ProductSubmissionService as service from '../../srv/productsubmission-service';

// ======================================================================
// 1. Simple labels
// ======================================================================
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

// ======================================================================
// 2. Main UI annotations (header, filters, list, tabs, datapoints)
// ======================================================================
annotate service.ProductSubmissions with @(

  // ---------- OBJECT PAGE HEADER (title + subtitle) ----------
  UI.HeaderInfo : {
    TypeName       : 'Product Submission',
    TypeNamePlural : 'Product Submissions',
    Title : {
      $Type : 'UI.DataField',
      Value : ProductName
    },
    Description : {
      $Type : 'UI.DataField'
      // We are not showing SubmissionID here anymore
      // Value : SubmissionID
    }
  },

  // ---------- HEADER FACETS (5 tiles in one row) ----------
  // Left tile = small block (Submitted / Location / Submission ID)
  // Next 4 tiles = DataPoints (Status, Actions Required, Retail Price, Last Updated)
  UI.HeaderFacets : [
    {
      $Type  : 'UI.ReferenceFacet',
      ID     : 'HdrSubmitInfo',
      Target : '@UI.FieldGroup#HdrSubmitInfo'
    },
    {
      $Type  : 'UI.ReferenceFacet',
      ID     : 'HdrStatus',
      Target : '@UI.DataPoint#HdrStatus'
    },
    {
      $Type  : 'UI.ReferenceFacet',
      ID     : 'HdrActionRequired',
      Target : '@UI.DataPoint#HdrActionRequired'
    },
    {
      $Type  : 'UI.ReferenceFacet',
      ID     : 'HdrRetailPrice',
      Target : '@UI.DataPoint#HdrRetailPrice'
    },
    {
      $Type  : 'UI.ReferenceFacet',
      ID     : 'HdrLastUpdated',
      Target : '@UI.DataPoint#HdrLastUpdated'
    }
  ],

  // ---------- DATA POINTS for the 4 right header tiles ----------
  UI.DataPoint #HdrStatus : {
    Title : 'Status',
    Value : Status
  },

  UI.DataPoint #HdrActionRequired : {
    Title : 'Actions Required',
    Value : ActionRequired
  },

  UI.DataPoint #HdrRetailPrice : {
    Title : 'Retail Price',
    // placeholder value for now (no RetailPrice field yet)
    Value : Workstream
  },

  UI.DataPoint #HdrLastUpdated : {
    Title : 'Last Updated',
    Value : SubmitDate
  },

  // ---------- FILTER BAR ----------
  UI.SelectionFields : [
    SubmissionID,
    Category,
    SubCategory,
    Status,
    ActionRequired,
    SubmitDate,
    Workstream
  ],

  // ---------- LIST REPORT COLUMNS ----------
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

  // ---------- HEADER FIELD GROUP (left tile) ----------
  UI.FieldGroup #HdrSubmitInfo : {
    $Type : 'UI.FieldGroupType',
    Data  : [
      {
        $Type : 'UI.DataField',
        // placeholder: later bind to SubmittedBy
        Value : Workstream,
        Label : 'Submitted By'
      },
      {
        $Type : 'UI.DataField',
        // placeholder: later bind to Location
        Value : Category,
        Label : 'Location'
      },
      {
        $Type : 'UI.DataField',
        Value : SubmissionID,
        Label : 'Submission ID'
      }
    ]
  },

  // ---------- OBJECT PAGE BODY – FIELD GROUPS (tabs content) ----------

  // Tab 1: Supplier Details
  UI.FieldGroup #SupplierDetails : {
    $Type : 'UI.FieldGroupType',
    Data : [
      { $Type : 'UI.DataField', Value : ProductName,  Label : 'Product Name' },
      { $Type : 'UI.DataField', Value : SubmissionID, Label : 'Submission ID' },
      { $Type : 'UI.DataField', Value : Workstream,   Label : 'Workstream' }
    ]
  },

  // Tab 2: Product Details
  UI.FieldGroup #ProductDetails : {
    $Type : 'UI.FieldGroupType',
    Data : [
      { $Type : 'UI.DataField', Value : Category,    Label : 'Category' },
      { $Type : 'UI.DataField', Value : SubCategory, Label : 'Sub Category' }
    ]
  },

  // Tab 3: Submission Status
  UI.FieldGroup #SubmissionStatus : {
    $Type : 'UI.FieldGroupType',
    Data : [
      { $Type : 'UI.DataField', Value : Status,         Label : 'Status' },
      { $Type : 'UI.DataField', Value : ActionRequired, Label : 'Action Required' },
      { $Type : 'UI.DataField', Value : SubmitDate,     Label : 'Submission Date' }
    ]
  },

  // ---------- FACETS (tabs themselves) ----------
  UI.Facets : [
    {
      $Type  : 'UI.ReferenceFacet',
      ID     : 'SupplierDetails',
      Label  : 'Supplier Details',
      Target : '@UI.FieldGroup#SupplierDetails'
    },
    {
      $Type  : 'UI.ReferenceFacet',
      ID     : 'ProductDetails',
      Label  : 'Product Details',
      Target : '@UI.FieldGroup#ProductDetails'
    },
    {
      $Type  : 'UI.ReferenceFacet',
      ID     : 'SubmissionStatus',
      Label  : 'Submission Status',
      Target : '@UI.FieldGroup#SubmissionStatus'
    }
  ]
);

// ======================================================================
// 3. Value-help dropdowns for filters
// ======================================================================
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

// ======================================================================
// 4. Header toolbar buttons (Object Page) – 3 buttons only
// ======================================================================
annotate service.ProductSubmissions with @(

  UI.Identification : [
    {
      $Type  : 'UI.DataFieldForAction',
      Action : 'ProductSubmissionService.createRequest',
      Label  : 'Create a Request'
    },
    {
      $Type  : 'UI.DataFieldForAction',
      Action : 'ProductSubmissionService.withdraw',
      Label  : 'Withdraw'
    },
    {
      $Type  : 'UI.DataFieldForAction',
      Action : 'ProductSubmissionService.submit',
      Label  : 'Submit'
    }
  ]
);
