using ProductSubmissionService as service from '../../srv/productsubmission-service';

// ======================================================================
// 1. Simple labels
// ======================================================================
annotate service.ProductSubmissions with {
  @(
    Common.Label : 'Submission ID',
    Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'ProductSubmissions',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : SubmissionID,
                ValueListProperty : 'SubmissionID',
            },
        ],
    },
    Common.ValueListWithFixedValues : true,
)
  SubmissionID;

  @(
    Common.Label : 'Product Name',
    UI.MultiLineText : true,
)
  ProductName;

  @(
    Common.Label : 'Category',
    Common.FieldControl : #Mandatory,
)
  Category;

  @(
    Common.Label : 'Sub Category',
    Common.FieldControl : #Mandatory,
)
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
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Supplier Details',
            ID : 'SupplierDetails',
            Target : '@UI.FieldGroup#SupplierDetails1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Product Details',
            ID : 'ProductDetails',
            Target : '@UI.FieldGroup#ProductDetails1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Product Specification',
            ID : 'ProductSpecification',
            Target : '@UI.FieldGroup#ProductSpecification',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Pricing & Promotional Details',
            ID : 'PricingPromotionalDetails',
            Target : '@UI.FieldGroup#PricingPromotionalDetails',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Ranging & Logistics',
            ID : 'RangingLogistics',
            Target : '@UI.FieldGroup#RangingLogistics',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Additional Product Details',
            ID : 'AdditionalProductDetails',
            Target : '@UI.FieldGroup#AdditionalProductDetails',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Cost Details',
            ID : 'CostDetails',
            Target : '@UI.FieldGroup#CostDetails',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Container Deposit Scheme',
            ID : 'ContainerDepositScheme',
            Target : '@UI.FieldGroup#ContainerDepositScheme',
        },
    ],
    UI.FieldGroup #Overview : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : SubmissionID,
            },
            {
                $Type : 'UI.DataField',
                Value : SubmitDate,
            },
            {
                $Type : 'UI.DataField',
                Value : Workstream,
            },
        ],
    },
    UI.FieldGroup #SupplierDetails1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : supplierNumber,
                Label : 'Endeavour Group Supplier Number',
            },
            {
                $Type : 'UI.DataField',
                Value : supplierID,
                Label : 'What is the name of your business',
            },
            {
                $Type : 'UI.DataField',
                Value : firstName,
                Label : 'Contact First Name',
            },
            {
                $Type : 'UI.DataField',
                Value : lastName,
                Label : 'Contact Last Name',
            },
            {
                $Type : 'UI.DataField',
                Value : email,
                Label : 'Contact Email',
            },
            {
                $Type : 'UI.DataField',
                Value : countryCode,
                Label : 'contact Number Country Code',
            },
            {
                $Type : 'UI.DataField',
                Value : subRange,
                Label : 'If applicable,please input your Vendor Sub Range(VSR) number',
            },
            {
                $Type : 'UI.DataField',
                Value : phoneNumber,
                Label : 'Contact Number',
            },
        ],
    },
    UI.FieldGroup #ProductDetails1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : ProductName,
                Label : 'What is the Name of your product',
            },
            {
                $Type : 'UI.DataField',
                Value : Category,
                Label : 'What is the Catergory of your product'
            },
            {
                $Type : 'UI.DataField',
                Value : SubCategory,
                Label : 'What is the Sub Category of your product',
            },
             {
                $Type: 'UI.DataField',
                Label: 'What is the Brand of your product?',
                Value: productBrand
            },
            {
                $Type: 'UI.DataField',
                Label: 'In which Country is your product produced?',
                Value: countryOrigin
            },
            {
                $Type: 'UI.DataField',
                Label: 'In which State is your product produced?',
                Value: stateOrigin
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is your product’s predominant wine varietal classification?',
                Value: wineVarietal
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is your product’s wine region classification?',
                Value: wineRegion
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is your product’s wine sub-region classification?',
                Value: wineSubRegion
            },
            {
                $Type: 'UI.DataField',
                Label: 'Does your product have a vintage?',
                Value: wineVintage
            },
            {
                $Type : 'UI.DataField',
                Value : segment,
                Label : 'What is the Segment of your product?',
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is your product’s age statement?',
                Value: productAge
            },
            // {
            //     $Type: 'UI.DataField',
            //     Label: 'Please provide some details about your product.',
            //     Value: ProductName
            // },
        ],
    },
    UI.FieldGroup #ProductSpecification : {
        $Type : 'UI.FieldGroupType',
        Data : [
             {
                $Type: 'UI.DataField',
                Label: 'What is the Volume of your product’s lowest sellable unit?',
                Value: volume
            },
            {
                $Type: 'UI.DataField',
                Label: 'What Unit is your product’s volume measured in?',
                Value: volumeUoM
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Alcohol by Volume (ABV) Percentage of your product?',
                Value: alcoholvolume
            },
            {
                $Type: 'UI.DataField',
                Label: 'What type of Container does your product come in?',
                Value: containerType
            },
            // Pack selectors (EACH / MULTIPACK) — code lists
            {
                $Type: 'UI.DataField',
                Label: 'Select the applicable pack sizes that your product can be sold as. (MULTIPACK)',
                Value: size //not defined field name
            },
            {
                $Type: 'UI.DataField',
                Label: 'Multipack Size',
                Value: size
            },

            // Standard drinks (informational / computed)
            {
                $Type: 'UI.DataField',
                Label: 'Standard Drinks',
                Value: stdDrinks
            },

            // Pack selectors (EACH / CARTON-CASE) — code lists
            {
                $Type: 'UI.DataField',
                Label: 'Select the applicable pack sizes that your product can be sold as',
                Value: size
            },

            // Carton/Case Size
            {
                $Type: 'UI.DataField',
                Label: 'Carton / Case Size',
                Value: size
            },

               {
                $Type: 'UI.DataField',
                Value: packSizes.hasGtin,
                Label: 'Does your product have a GTIN (Barcode)?',
            },

   

            // GTIN inputs for each pack type
            {
                $Type: 'UI.DataField',
                Label: 'Please provide the GTIN (Barcode) ',
                Value: packSizes.gtin
            }
        ],
    },
    UI.FieldGroup #PricingPromotionalDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
             {
                $Type: 'UI.DataField',
                Label: 'How many units are in the Carton/Case we order from you?',
                Value: orderUnit
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Net Landed Unit Cost (NLUC) of your product?',
                Value: netLUC
            },
                     {
                $Type : 'UI.DataField',
                Value : hasPromoFunding,
                Label : 'Would you be willing to provide promotional funding support?',
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the currency used for Net Landed Unit Cost (NLUC)?',
                Value: currency
            },
            {
                $Type: 'UI.DataField',
                Label: 'Please provide details to the type of promotional funding support',
                Value: promoFreq
            },
            {
                $Type: 'UI.DataField',
                Label: 'Which businesses are you seeking ranging?',
                Value: rangingBanner
            },
            {
                $Type : 'UI.DataField',
                Value : promoFreq,
                Label : 'What is your proposed promotional frequency?',
            },
        ],
    },
    UI.FieldGroup #RangingLogistics : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : orderUnit,
                Label : 'What is your proposed Units Per Store Per Week?',
            },
            {
                $Type : 'UI.DataField',
                Value : submissionReason,
                Label : 'Are you submitting for Local Ranging, Seasonal / Job Buy, or the next available Range Review?',
            },
            {
                $Type : 'UI.DataField',
                Value : submissionReason,
                Label : 'Are you submitting for Local Ranging, Seasonal / Job Buy, or the next available Range Review?',
            },
            {
                $Type : 'UI.DataField',
                Value : stockAvailability,
                Label : 'When will this product be available for stock delivery within Endeavour?',
            },
            {
                $Type : 'UI.DataField',
                Value : fbe,
                Label : 'Would you like to learn more about Fulfilled By Endeavour (fbe) options?',
            },
            {
                $Type : 'UI.DataField',
                Value : productDeleteStm,
                Label : 'Do you have a potential deletion in your current portfolio of products ranged to Endeavour Group to facilitate speed to market launch of your new product?',
            },
            {
                $Type : 'UI.DataField',
                Value : ProductName,
                Label : 'What is the suggested product?',
            },
            {
                $Type : 'UI.DataField',
                Value : dsdViability,
                Label : 'Do you have capability to provide Direct to Store Delivery (DSD) or Fulfilled by Endeavour Direct (fbe) for your product?',
            },
        ],
    },
    UI.FieldGroup #AdditionalProductDetails : {
        $Type : 'UI.FieldGroupType',
       Data : [
            {
                $Type: 'UI.DataField',
                Value: supplierRefCode,
                Label: 'What is your reference code for your product with in your business?',
            },
            {
                $Type: 'UI.DataField',
                Value: maxShelfLife,
                Label: 'What is the maximum shelf life of your product in days?',
            },
            {
                $Type: 'UI.DataField',
                Value: tiPalletConfig,
                Label: 'What is the number of cartons/cases on a layer of a pallet(TI)?',
            },
            {
                $Type: 'UI.DataField',
                Value: isHazardous,
                Label: 'Is your submission considered as a hazardous or Dangerous goods?',
            },
            {
                $Type: 'UI.DataField',
                Value: goodsLocation,
                Label: 'What is the post code(s)where to your product''s furnished goods are located?',
            },
            {
                $Type: 'UI.DataField',
                Value: packMaterialType,
                Label: 'What material does your product''s lowest sellable unit come in?',
            },
            {
                $Type: 'UI.DataField',
                Value: hiPalletConfig,
                Label: 'What is the number of layers of Cartons/Cases of a pallet(HI)',
            },
        ],
    },
    UI.FieldGroup #CostDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [{
            $Type: 'UI.DataField',
            Value:  hasStateCost,
            Label: 'Do you have any state specific cost price deals or charges for your product?',
        }, ],
    },
    UI.FieldGroup #ContainerDepositScheme : {
        $Type : 'UI.FieldGroupType',
         Data : [{
            $Type: 'UI.DataField',
            Value: cdsApplicable,
            Label: 'Is your Product Container Deposit Scheme(CDS) applicable?',
        }, ],
    },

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
      CollectionPath : 'Statuses',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : Status,
          ValueListProperty : 'status'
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
      CollectionPath : 'Categories',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : Category,
          ValueListProperty : 'categoryDescription'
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
      CollectionPath : 'SubCategories',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : SubCategory,
          ValueListProperty : 'subCategoryDescription'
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
      CollectionPath : 'SubmissionReason',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : ActionRequired,
          ValueListProperty : 'submissionReason'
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
        $Type : 'UI.DataFieldForAction',
        Action : 'ProductSubmissionService.EntityContainer/submit',
        Label : 'Submit',
    },
    // {
    //   $Type  : 'UI.DataFieldForAction',
    //   Action : 'ProductSubmissionService.submit',
    //   Label  : 'Submit'
    // }
  ]
);

//Tab Detail Page



















annotate service.ProductSubmissions @(
    UI.FieldGroup #SupplierDetails   : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'Endeavour Group Supplier Number',
                Value:'99012908'            
              //  Value: supplier.supplierNumber
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the name of your business',              
                Value: supplierID
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact First Name',
                Value:'John'
                //Value: contact.firstName
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Last Name',
                Value:'Smith'
                //Value: contact.lastName
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Email',
                Value:'John Smith@Johnsmith.com'
              //  Value: contact.email
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Number Country Code',
                Value: '61'
              //  Value: contact.countryCode
            },
            {
                $Type: 'UI.DataField',
                Label: 'If applicable, please input your Vendor Sub Range(VSR) number',
                Value: '123456789'
              //  Value: supplier.subRange
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Number',
                Value: '4821234546'
                //Value: contact.phoneNumber
            }
        ]
 
    },
    UI.FieldGroup #ProductDetails    : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Id:![iddesc],
                Label: 'What is the Name of your product?',
                Value: submissionDescriptions
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Category of your product?',
                Value: product.category
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Sub Category of your product?',
                Value: product.subCategory
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Brand of your product?',
                Value: product.productBrand
            },
            {
                $Type: 'UI.DataField',
                Label: 'In which Country is your product produced?',
                Value: product.countryOrigin
            },
            {
                $Type: 'UI.DataField',
                Label: 'In which State is your product produced?',
                Value: product.stateOrigin
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is your product’s predominant wine varietal classification?',
                Value: product.wineVarietal
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is your product’s wine region classification?',
                Value: product.wineRegion
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is your product’s wine sub-region classification?',
                Value: product.wineSubRegion
            },
            {
                $Type: 'UI.DataField',
                Label: 'Does your product have a vintage?',
                Value: product.wineVintage
            },
            {
                $Type : 'UI.DataField',
                Value : product.segment,
                Label : 'What is the Segment of your product?',
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is your product’s age statement?',
                Value: product.productAge
            },
            // {
            //     $Type: 'UI.DataField',
            //     Label: 'Please provide some details about your product.',
            //     Value: ProductName
            // },
        // For file upload: use a separate facet for Attachments entity
        ]
    },
    UI.FieldGroup #ProductSpecs      : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'What is the Volume of your product’s lowest sellable unit?',
                Value: volume
            },
            {
                $Type: 'UI.DataField',
                Label: 'What Unit is your product’s volume measured in?',
                Value: volumeUoM
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Alcohol by Volume (ABV) Percentage of your product?',
                Value: alcoholvolume
            },
            {
                $Type: 'UI.DataField',
                Label: 'What type of Container does your product come in?',
                Value: containerType
            },
            // Pack selectors (EACH / MULTIPACK) — code lists
            {
                $Type: 'UI.DataField',
                Label: 'Select the applicable pack sizes that your product can be sold as. (MULTIPACK)',
                Value: packSizes.size //not defined field name
            },
            {
                $Type: 'UI.DataField',
                Label: 'Multipack Size',
                Value: packSizes.size
            },
 
            // Standard drinks (informational / computed)
            {
                $Type: 'UI.DataField',
                Label: 'Standard Drinks',
                Value: stdDrinks
            },
 
            // Pack selectors (EACH / CARTON-CASE) — code lists
            {
                $Type: 'UI.DataField',
                Label: 'Select the applicable pack sizes that your product can be sold as',
                Value: packSizes.size
            },
 
            // Carton/Case Size
            {
                $Type: 'UI.DataField',
                Label: 'Carton / Case Size',
                Value: packSizes.size
            },
   
 
            {
                $Type: 'UI.DataField',
                Value: packSizes.hasGtin,
                Label: 'Does your product have a GTIN (Barcode)?',
            },


            // GTIN inputs for each pack type
            {
                $Type: 'UI.DataField',
                Label: 'Please provide the GTIN (Barcode) ',
                Value: packSizes.gtin
            },
 
        ]
    },
    UI.FieldGroup #pricingPromoDetail: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'How many units are in the Carton/Case we order from you?',
                Value: orderUnit
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Net Landed Unit Cost (NLUC) of your product?',
                Value: netLUC
            },
                     {
                $Type : 'UI.DataField',
                Value : hasPromoFunding,
                Label : 'Would you be willing to provide promotional funding support?',
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the currency used for Net Landed Unit Cost (NLUC)?',
                Value: currency
            },
            {
                $Type: 'UI.DataField',
                Label: 'Please provide details to the type of promotional funding support',
                Value: product.promoFreq
            },
            {
                $Type: 'UI.DataField',
                Label: 'Which businesses are you seeking ranging?',
                Value: rangingBanner
            },
            {
                $Type : 'UI.DataField',
                Value : packSizes.prices.promoFreq,
                Label : 'What is your proposed promotional frequency?',
            },
 
        ]
    },
    UI.FieldGroup #rangingLogistics  : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'What is your proposed Units Per Store Per Week?',
                Value: product.orderUnit
            },
            {
                $Type: 'UI.DataField',
                Label: 'Are you submitting for Local Ranging, Seasonal / Job Buy, or the next available Range Review?',
                Value: submissionReason
            },
            {
                $Type: 'UI.DataField',
                Label: 'When will this product be available for stock delivery within Endeavour?',
                Value: stockAvailability
            },
            {
                $Type: 'UI.DataField',
                Label: 'Would you like to learn more about Fulfilled By Endeavour (fbe) options?',
                Value: fbe
            },
            {
                $Type: 'UI.DataField',
                Label: 'Do you have capability to provide Direct to Store Delivery (DSD) or Fulfilled by Endeavour Direct (fbe) for your product?',
                Value: product.dsdViability
            },
            {
                $Type: 'UI.DataField',
                Label: 'Do you have a potential deletion in your current portfolio of products ranged to Endeavour Group to facilitate speed to market launch of your new product?',
                Value: productDeleteStm
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the suggested product?',
                Value: productDeleteStm
            },
           
 
        ]
    }
);
















































































// annotate service.ProductSubmissions with @(
//   UI.FieldGroup #AdditionalProductDetails      : {
//         $Type: 'UI.FieldGroupType',
//         Data : [
//             {
//                 $Type: 'UI.DataField',
//                 Value: product.supplierRefCode,
//                 Label: 'What is your reference code for your product with in your business?',
//             },
//             {
//                 $Type: 'UI.DataField',
//                 Value: product.maxShelfLife,
//                 Label: 'What is the maximum shelf life of your product in days?',
//             },
//             {
//                 $Type: 'UI.DataField',
//                 Value: product.tiPalletConfig,
//                 Label: 'What is the number of cartons/cases on a layer of a pallet(TI)?',
//             },
//             {
//                 $Type: 'UI.DataField',
//                 Value: product.isHazardous,
//                 Label: 'Is your submission considered as a hazardous or Dangerous goods?',
//             },
//             {
//                 $Type: 'UI.DataField',
//                 Value: cdsDetails.stateID,
//                 Label: 'What is the post code(s)where to your product''s furnished goods are located?',
//             },
//             {
//                 $Type: 'UI.DataField',
//                 Value: product.packMaterialType,
//                 Label: 'What material does your product''s lowest sellable unit come in?',
//             },
//             {
//                 $Type: 'UI.DataField',
//                 Value: product.hiPalletConfig,
//                 Label: 'What is the number of layers of Cartons/Cases of a pallet(HI)',
//             },
//         ],
//     },
// );

/* -----------------------
   Field Groups for Sections
   ----------------------- */

  //  annotate service.ProductSubmissions with @(

  //   UI.FieldGroup #SupplierDetails   : {
  //       $Type: 'UI.FieldGroupType',
  //       Data : [
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Endeavour Group Supplier Number',
  //               Value: supplier.supplierNumber
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is the name of your business',
  //               Value: supplier.description
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Contact First Name',
  //               Value: contact.firstName
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Contact Last Name',
  //               Value: contact.lastName
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Contact Email',
  //               Value: contact.email
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Country Code',
  //               Value: contact.countryCode
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'If applicable, please input your Vendor Sub Range(VSR) number',
  //               Value: supplier.subRange
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Contact Number',
  //               Value: contact.phoneNumber
  //           }
  //       ]

  //   },
  //    UI.FieldGroup #ProductDetails    : {
  //       $Type: 'UI.FieldGroupType',
  //       Data : [
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is the Name of your product?',
  //               Value: submissionDescriptions
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is the Category of your product?',
  //               Value: product.category
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is the Sub Category of your product?',
  //               Value: product.subCategory
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is the Brand of your product?',
  //               Value: product.productBrand
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'In which Country is your product produced?',
  //               Value: product.countryOrigin
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'In which State is your product produced?',
  //               Value: product.stateOrigin
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is your product’s predominant wine varietal classification?',
  //               Value: product.wineVarietal
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is your product’s wine region classification?',
  //               Value: product.wineRegion
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is your product’s wine sub-region classification?',
  //               Value: product.wineSubRegion
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Does your product have a vintage?',
  //               Value: product.wineVintage
  //           },
  //           {
  //               $Type : 'UI.DataField',
  //               Value : product.segment,
  //               Label : 'What is the Segment of your product?',
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is your product’s age statement?',
  //               Value: product.productAge
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Please provide some details about your product.',
  //               Value: product.productDescription
  //           },
  //       // For file upload: use a separate facet for Attachments entity
  //       ]
  //   },

  //   UI.FieldGroup #ProductSpecs      : {
  //       $Type: 'UI.FieldGroupType',
  //       Data : [
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is the Volume of your product’s lowest sellable unit?',
  //               Value: product.volume
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What Unit is your product’s volume measured in?',
  //               Value: product.volumeUoM
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is the Alcohol by Volume (ABV) Percentage of your product?',
  //               Value: product.alcoholvolume
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What type of Container does your product come in?',
  //               Value: product.containerType
  //           },
  //           // Pack selectors (EACH / MULTIPACK) — code lists
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Select the applicable pack sizes that your product can be sold as. (MULTIPACK)',
  //               Value: packSizes.size //not defined field name
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Multipack Size',
  //               Value: packSizes.size
  //           },

  //           // Standard drinks (informational / computed)
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Standard Drinks',
  //               Value: product.stdDrinks
  //           },

  //           // Pack selectors (EACH / CARTON-CASE) — code lists
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Select the applicable pack sizes that your product can be sold as',
  //               Value: packSizes.size
  //           },

  //           // Carton/Case Size
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Carton / Case Size',
  //               Value: packSizes.size
  //           },
   

  //           // GTIN inputs for each pack type
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Please provide the GTIN (Barcode) ',
  //               Value: packSizes.gtin
  //           },

  //       ]
  //   },

  //   UI.FieldGroup #rangingLogistics  : {
  //       $Type: 'UI.FieldGroupType',
  //       Data : [
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is your proposed Units Per Store Per Week?',
  //               Value: product.orderUnit
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Are you submitting for Local Ranging, Seasonal / Job Buy, or the next available Range Review?',
  //               Value: submissionReason
  //           },
  //           {
  //               $Type : 'UI.DataField',
  //               Value : supplier.submission.submissionReason,
  //               Label : 'Are you submitting for Local Ranging or a Seasonal / Job Buy or the next available Range Review?',
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'When will this product be available for stock delivery within Endeavour?',
  //               Value: stockAvailability
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Would you like to learn more about Fulfilled By Endeavour (fbe) options?',
  //               Value: fbe
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Do you have capability to provide Direct to Store Delivery (DSD) or Fulfilled by Endeavour Direct (fbe) for your product?',
  //               Value: product.dsdViability
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'Do you have a potential deletion in your current portfolio of products ranged to Endeavour Group to facilitate speed to market launch of your new product?',
  //               Value: productDeleteStm
  //           },
  //           {
  //               $Type: 'UI.DataField',
  //               Label: 'What is the suggested product?',
  //               Value: productDeleteStm
  //           },
           

  //       ]
  //   },
    

    

  //  );

   /* -----------------------
   Sections Layout
   ----------------------- */
// annotate service.ProductSubmissions @(UI.Facets: [
//     {
//         $Type : 'UI.CollectionFacet',
//         ID    : 'SupplierSection',
//         Label : 'Supplier Details',

//         Facets: [{
//             $Type : 'UI.ReferenceFacet',
//             Target: '@UI.FieldGroup#SupplierDetails',
//             Label : 'Supplier Details',
//         }]
//     },
//     {
//         $Type : 'UI.CollectionFacet',
//         ID    : 'productDetails',
//         Label : 'Product Details',
//         Facets: [{
//             $Type : 'UI.ReferenceFacet',
//             Target: '@UI.FieldGroup#ProductDetails',
//             Label : 'Product Information',
//         }]
//     },
//     {
//         $Type : 'UI.CollectionFacet',
//         ID    : 'prodSpecsSection',
//         Label : 'Product Specification',
//         Facets: [{
//             $Type : 'UI.ReferenceFacet',
//             Target: '@UI.FieldGroup#ProductSpecs',
//             Label : 'Product Specification',
//         }]
//     },

//     {
//         $Type : 'UI.CollectionFacet',
//         ID    : 'rangingLogistics',
//         Label : 'Ranging & Logistics',
//         Facets: [{
//             $Type : 'UI.ReferenceFacet',
//             Label : 'Ranging Information',
//             Target: '@UI.FieldGroup#rangingLogistics'
//         }]
//     },
    

    
// ]
// );

annotate service.ProductSubmissions with {
    description @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    productBrand @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    countryOrigin @(
        Common.FieldControl : #Mandatory,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Country',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : countryOrigin,
                    ValueListProperty : 'countryCode',
                },
            ],
            Label : 'Country',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.ProductSubmissions with {
    stateOrigin @(
        Common.FieldControl : #Mandatory,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'State',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : stateOrigin,
                    ValueListProperty : 'stateDescription',
                },
                {
                    $Type : 'Common.ValueListParameterIn',
                    ValueListProperty : 'countryCode',
                    LocalDataProperty : countryOrigin,
                },
            ],
            Label : 'State',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.ProductSubmissions with {
    wineVarietal @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    segment @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    wineVintage @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    volume @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    volumeUoM @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    containerType @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    orderUnit @(
        Common.FieldControl : #Mandatory,
        )
};

annotate service.ProductSubmissions with {
    netLUC @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    currency @(
        Common.FieldControl : #Mandatory,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Currency',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : currency,
                    ValueListProperty : 'currencyCode',
                },
            ],
            Label : 'Currency',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.ProductSubmissions with {
    promoFreq @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    maxShelfLife @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    tiPalletConfig @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    packMaterialType @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    hiPalletConfig @Common.FieldControl : #Mandatory
};

annotate service.ProductSubmissions with {
    fbe @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ProductSubmissions',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : fbe,
                    ValueListProperty : 'fbe',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
)};


// annotate service.ProductSubmissions with {
//     dsdViability @(
//         Common.ValueList : {
//             $Type : 'Common.ValueListType',
//             CollectionPath : 'Product',
//             Parameters : [
//                 {
//                     $Type : 'Common.ValueListParameterInOut',
//                     LocalDataProperty : dsdViability,
//                     ValueListProperty : 'dsdViability',
//                 },
//             ],
//         },
//         Common.ValueListWithFixedValues : true,
// )};

annotate service.ProductSubmissions with {
    submissionReason @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'SubmissionReason',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : submissionReason,
                    ValueListProperty : 'submissionReason',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
)};

annotate service.ProductSubmissions with {
    supplierID @Common.FieldControl : #Mandatory
};

annotate service.Country with {
    countryCode @(
        Common.Text : countryDescription,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate service.Currency with {
    currencyCode @Common.Text : currencyDesc
};

