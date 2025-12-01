annotate SubmitSinglesrv.Product with @(
    /* -----------------------
       Header Info
       ----------------------- */
    UI.HeaderInfo : {
        TypeName        : 'Product',
        TypeNamePlural  : 'Products',
        Title           : { Value : 'Submit New Product' }  // Dynamic title
       // Description     : { Value : 'Submit New Product' } // Static subtitle
    },

    /* -----------------------
       Header KPIs
       ----------------------- */
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'ProductProgress',
            Target: '@UI.DataPoint#ProductProgress'
        }
    ],
    UI.DataPoint #ProductProgress : {
        $Type        : 'UI.DataPointType',
        Value        : productNumber,
        Title        : 'Step 1: Supplier Details',
        TargetValue  : 100,
        Visualization: #Progress
    }
);

/* -----------------------
   Field Groups for Sections
   ----------------------- */
annotate SubmitSinglesrv.Product @(
    UI.FieldGroup #SupplierDetails : {
        $Type : 'UI.FieldGroupType',
        Data  : [
            { $Type:'UI.DataField', Label:'Endeavour Group Supplier Number', Value:supplierRefCode },
            { $Type:'UI.DataField', Label:'What is the name of your business',Value:description },
            { $Type:'UI.DataField', Label:'Contact First Name', Value:contact.firstName },
            { $Type:'UI.DataField', Label:'Contact Last Name',  Value:contact.lastName},
            { $Type:'UI.DataField', Label:'Contact Email',      Value:contact.email },
             { $Type:'UI.DataField', Label:'Country Code',Value:contact.countryCode },
            { $Type:'UI.DataField', Label:'If applicable, please input your Vendor Sub Range(VSR) number', Value:subRange },
            { $Type:'UI.DataField', Label:'Contact Number', Value:contact.phoneNumber }
        ]
        
    },
    

   

  UI.FieldGroup #ProductSpecs : {
    $Type : 'UI.FieldGroupType',
    Data  : [
      { $Type:'UI.DataField', Label:'What is the Name of your product?', Value:productDescription },
      { $Type:'UI.DataField', Label:'What is the Category of your product?', Value:category },
      { $Type:'UI.DataField', Label:'What is the Sub Category of your product?', Value:subCategory },
      { $Type:'UI.DataField', Label:'What is the Brand of your product?', Value:productBrand },
      { $Type:'UI.DataField', Label:'In which Country is your product produced?', Value:countryOrigin },
      { $Type:'UI.DataField', Label:'In which State is your product produced?', Value:stateOrigin },
      { $Type:'UI.DataField', Label:'What is your product’s predominant wine varietal classification?', Value:wineVarietal },
      { $Type:'UI.DataField', Label:'What is your product’s wine region classification?', Value:wineRegion },
      { $Type:'UI.DataField', Label:'What is your product’s wine sub-region classification?', Value:wineSubRegion },
      { $Type:'UI.DataField', Label:'Does your product have a vintage?', Value:wineVintage },
      { $Type:'UI.DataField', Label:'What is your product’s age statement?', Value:productAge },
      { $Type:'UI.DataField', Label:'Please provide some details about your product.', Value:promoDetails }
      // For file upload: use a separate facet for Attachments entity
    ]
  }

);

annotate SubmitSinglesrv.Product with {
  productDescription @Common.FieldControl: #Mandatory;
  category           @Common.FieldControl: #Mandatory;
  subCategory        @Common.FieldControl: #Mandatory;
  productBrand       @Common.FieldControl: #Mandatory;
  countryOrigin      @Common.FieldControl: #Mandatory;
  stateOrigin        @Common.FieldControl: #Mandatory;
  wineVarietal       @Common.FieldControl: #Mandatory;
  wineRegion         @Common.FieldControl: #Mandatory;
};


/* -----------------------
   Sections Layout
   ----------------------- */
annotate SubmitSinglesrv.Product @(
    UI.Facets : [
        {
            $Type  : 'UI.CollectionFacet',
            ID     : 'SupplierSection',
            Label  : 'Supplier Details',
            
            Facets : [
                {
                    $Type  : 'UI.ReferenceFacet',
                    Target : '@UI.FieldGroup#SupplierDetails'
                }
            ]
        },
        {
            $Type  : 'UI.CollectionFacet',
            ID     : 'SpecsSection',
            Label  : 'Product Details',
            Facets : [
                {
                    $Type  : 'UI.ReferenceFacet',
                    Target : '@UI.FieldGroup#ProductSpecs'
                }
            ]
        }
    ]
);


