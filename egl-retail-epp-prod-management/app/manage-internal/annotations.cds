using ManageInternal as service from '../../srv/manageinternal-srv';

annotate service.Submissions with @(

    UI.FieldGroup #AdditionalProductDetails      : {
        $Type: 'UI.FieldGroupType',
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
                Value: cdsDetails.stateID,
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
    UI.FieldGroup #CostDetails                   : {
        $Type: 'UI.FieldGroupType',
        Data : [{
            $Type: 'UI.DataField',
            Value: hasStateCost,
            Label: 'Do you have any state specific cost price deals or charges for your product?',
        }, ],
    },
    UI.FieldGroup #ProductInformation            : {
        $Type: 'UI.FieldGroupType',
        Data : [],
    },
    UI.FieldGroup #AdditionalProductDetailsReview: {
        $Type: 'UI.FieldGroupType',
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
                Value: cdsDetails.stateID,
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
    UI.FieldGroup #StateSpecificCosts            : {
        $Type: 'UI.FieldGroupType',
        Data : [{
            $Type: 'UI.DataField',
            Value: cdsApplicable,
            Label: 'Is your Product Container Deposit Scheme(CDS) applicable?',
        }, ],
    },
);


/* -----------------------
   Field Groups for Sections
   ----------------------- */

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


    UI.FieldGroup #SupplierDetails   : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'Endeavour Group Supplier Number',
                Value: supplier.supplierNumber
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the name of your business',
                Value: supplier.description
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact First Name',
                Value: contact.firstName
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Last Name',
                Value: contact.lastName
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Email',
                Value: contact.email
            },
            {
                $Type: 'UI.DataField',
                Label: 'Country Code',
                Value: contact.countryCode
            },
            {
                $Type: 'UI.DataField',
                Label: 'If applicable, please input your Vendor Sub Range(VSR) number',
                Value: supplier.subRange
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Number',
                Value: contact.phoneNumber
            }
        ]

    },

    UI.FieldGroup #ProductDetails    : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'What is the Name of your product?',
                Value: productDescription
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Category of your product?',
                Value: category
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Sub Category of your product?',
                Value: subCategory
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
            //     Value: productDescription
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
                Value: packSizes.size//not defined field name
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
                Value : packSizes.prices.hasPromoFunding,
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
                Value: orderUnit
            },
            {
                $Type: 'UI.DataField',
                Label: 'Are you submitting for Local Ranging, Seasonal / Job Buy, or the next available Range Review?',
                Value: submissionReason
            },
            {
                $Type : 'UI.DataField',
                Value : supplier.submission.submissionReason,
                Label : 'Are you submitting for Local Ranging or a Seasonal / Job Buy or the next available Range Review?',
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
                Value: dsdViability
            },
            {
                $Type: 'UI.DataField',
                Label: 'Do you have a potential deletion in your current portfolio of products ranged to Endeavour Group to facilitate speed to market launch of your new product?',
                Value: productDeleteStm
            },
            // {
            //     $Type: 'UI.DataField',
            //     Label: 'What is the suggested product?',
            //     Value: productDeleteStm
            // },
           

        ]
    },

);
/* -----------------------
  Review Field Groups for Sections
   ----------------------- */
annotate service.Submissions @(
    UI.FieldGroup #SupplierDetailsReview   : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'Endeavour Group Supplier Number',
                Value: supplierNumber
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the name of your business',
                Value: supplier.description
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact First Name',
                Value: contact.firstName
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Last Name',
                Value: contact.lastName
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Email',
                Value: contact.email
            },
            {
                $Type: 'UI.DataField',
                Label: 'Country Code',
                Value: contact.countryCode
            },
            {
                $Type: 'UI.DataField',
                Label: 'If applicable, please input your Vendor Sub Range(VSR) number',
                Value: subRange
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Number',
                Value: contact.phoneNumber
            }
        ]

    },
    UI.FieldGroup #ProductDetailsReview    : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'What is the Name of your product?',
                Value: productDescription
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Category of your product?',
                Value: category
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Sub Category of your product?',
                Value: subCategory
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
                $Type: 'UI.DataField',
                Label: 'What is your product’s age statement?',
                Value: productAge
            },
            // {
            //     $Type: 'UI.DataField',
            //     Label: 'Please provide some details about your product.',
            //     Value: promoDetails
            // }
        // For file upload: use a separate facet for Attachments entity
        ]
    },
    UI.FieldGroup #ProductSpecsReview      : {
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
                Label: 'Select the applicable pack sizes that your product can be sold as',
                Value: packSizes.size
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
                Value: packSellUnitEach
            },

            // Carton/Case Size
            {
                $Type: 'UI.DataField',
                Label: 'Carton / Case Size',
                Value: cartonCaseSize
            },

            // GTIN inputs for each pack type
            {
                $Type: 'UI.DataField',
                Label: 'Please provide the GTIN (Barcode) of the lowest sellable unit',
                Value: gtinEach
            },
            {
                $Type: 'UI.DataField',
                Label: 'Please provide the GTIN (Barcode) of the Multipack',
                Value: gtinMultipack
            },
            {
                $Type: 'UI.DataField',
                Label: 'Please provide the GTIN (Barcode) of the Carton/Case',
                Value: gtinCarton
            }

        ]
    },
    UI.FieldGroup #pricingPromoDetailReview: {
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
                Label: 'What is your proposed promotional frequency?',
                Value: prices.proposedPromo
            },
            {
                $Type: 'UI.DataField',
                Label: 'Which businesses are you seeking ranging?',
                Value: prices.rangingBannerID
            }

        ]
    },
    UI.FieldGroup #rangingLogisticsReview  : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'What is your proposed Units Per Store Per Week?',
                Value: orderUnit
            },
            {
                $Type: 'UI.DataField',
                Label: 'Are you submitting for Local Ranging, Seasonal / Job Buy, or the next available Range Review?',
                Value: rangingBanner
            },
            // {
            //     $Type: 'UI.DataField',
            //     Label: 'When will this product be available for stock delivery within Endeavour?',
            //     Value: stockAvailability
            // },
            {
                $Type: 'UI.DataField',
                Label: 'Would you like to learn more about Fulfilled By Endeavour (fbe) options?',
                Value: fbe
            },
            {
                $Type: 'UI.DataField',
                Label: 'Do you have capability to provide Direct to Store Delivery (DSD) or Fulfilled by Endeavour Direct (fbe) for your product?',
                Value: fbe
            },
            {
                $Type: 'UI.DataField',
                Label: 'Do you have a potential deletion in your current portfolio of products ranged to Endeavour Group to facilitate speed to market launch of your new product?',
                Value: productDeleteStm
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the suggested product?',
                Value: submissionReason
            }

        ]
    }
);


/* -----------------------
   Sections Layout
   ----------------------- */



   annotate service.Submissions @(UI.Facets : [
        /*  Deafault
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        --------*/
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Overview',
            ID : 'Overview',
            Target : '@UI.FieldGroup#Overview',
        },
        {
        $Type : 'UI.CollectionFacet',
        ID    : 'SupplierSection',
        Label : 'Supplier Details',

        Facets: [{
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#SupplierDetails',
            Label : 'Supplier Details',
        }]
    },
        {
        $Type : 'UI.CollectionFacet',
        ID    : 'productDetails',
        Label : 'Product Details',
        Facets: [{
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#ProductDetails',
            Label : 'Product Information',
        }]
    },

    {
        $Type : 'UI.CollectionFacet',
        ID    : 'prodSpecsSection',
        Label : 'Product Specification',
        Facets: [{
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#ProductSpecs',
            Label : 'Product Specification',
        }]
    },
    {
        $Type : 'UI.CollectionFacet',
        ID    : 'pricingPromoDetail',
        Label : 'Pricing & Promotional Details',
        Facets: [
            {
                $Type : 'UI.ReferenceFacet',
                Target: '@UI.FieldGroup#pricingPromoDetail',
                Label : 'Pricing & Promotional Details'
            },
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'Dan Murphy''s Pricing Table',
                ID    : 'DanMurphysPricingTable',
                Target: 'packSizes/@UI.LineItem#DanMurphysPricingTable',
            },
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'BWS Pricing Table',
                ID    : 'BWSPricingTable',
                Target: 'packSizes/@UI.LineItem#BWSPricingTable',
            },
        ]
    },

    {
        $Type : 'UI.CollectionFacet',
        ID    : 'rangingLogistics',
        Label : 'Ranging & Logistics',
        Facets: [{
            $Type : 'UI.ReferenceFacet',
            Label : 'Ranging Information',
            Target: '@UI.FieldGroup#rangingLogistics'
        }]
    },
    {
        $Type : 'UI.CollectionFacet',
        Label : 'Additional Product Details',
        ID    : 'AdditionalProductDetail',
        Facets: [
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'Additional Product Details',
                ID    : 'AdditionalProductDetails',
                Target: '@UI.FieldGroup#AdditionalProductDetails',
            },
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'Product Measurements Table',
                ID    : 'ProductMeasurementsTable',
                Target: 'packSizes/@UI.LineItem#ProductMeasurementsTable',
            },
        ],
    },
    {
        $Type : 'UI.CollectionFacet',
        Label : 'Cost Details',
        ID    : 'CostDetails',
        Facets: [
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'State Specific Costs',
                ID    : 'CostDetails',
                Target: '@UI.FieldGroup#CostDetails',
            },
            {
                $Type : 'UI.ReferenceFacet',
                Label : '{i18n>PleaseFillOutThe}',
                ID    : 'CostDetailsTbl',
                Target: 'costDetails/@UI.LineItem#CostDetailsTbl',
            },
        ],
    },

    {
        $Type : 'UI.CollectionFacet',
        Label : 'Container Deposit Scheme',
        ID    : 'ContainerDepositScheme',
        Facets: [
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'State Specific Costs',
                ID    : 'StateSpecificCosts',
                Target: '@UI.FieldGroup#StateSpecificCosts',
            },
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'Please fill out the table below with your product cost details, ensuring all the amount are entered in Australian Dollers(AUD) for the Doller values.',
                ID    : 'cdstble',
                Target: 'cdsDetails/@UI.LineItem#cdstble',
            },

        ],
    },

    ],




/* -----------------------
  List Report Columns
   ----------------------- */

    
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : submissionID,
        },
        {
            $Type : 'UI.DataField',
            Value : productDescription,
            Label : 'Product Name',
        },
        {
            $Type : 'UI.DataField',
            Value : category,
            Label : 'Category'
        },
        {
            $Type : 'UI.DataField',
            Value : subCategory,
            Label : 'Sub Category'

        },
        {
            $Type : 'UI.DataField',
            Value : status,
            Label : 'Status'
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
        
        
// Action Buttons

/*.......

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
        
        ...*/
//  end Action buttons


    ],


/* -----------------------
  List Report Header Filter Bar
   ----------------------- */

      UI.SelectionFields : [
        submissionID,
        category,
        subCategory,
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

  // Status dropdown
  status @Common: {
    ValueListWithFixedValues : true,
    ValueList : {
      $Type          : 'Common.ValueListType',
      Label          : 'Status',
      CollectionPath : 'Statuses',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : status,
          ValueListProperty : 'status'
        }
      ]
    }
  };

  // Category dropdown
  category @Common: {
    ValueListWithFixedValues : true,
    ValueList : {
      $Type          : 'Common.ValueListType',
      Label          : 'Category',
      CollectionPath : 'Categories',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : category,
          ValueListProperty : 'categoryDescription'
        }
      ]
    }
  };

  // Sub Category dropdown
  subCategory @Common: {
    ValueListWithFixedValues : true,
    ValueList : {
      $Type          : 'Common.ValueListType',
      Label          : 'Sub Category',
      CollectionPath : 'SubCategories',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : subCategory,
          ValueListProperty : 'subCategoryDescription'
        }
      ]
    }
  };

  // Action Required dropdown
   actionRequired@Common: {
    ValueListWithFixedValues : true,
    ValueList : {
      $Type          : 'Common.ValueListType',
      Label          : 'Action Required',
      CollectionPath : 'SubmissionReason',
      Parameters     : [
        {
          $Type             : 'Common.ValueListParameterInOut',
          LocalDataProperty : actionRequired,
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


annotate service.Submissions with {
    submissionID @(
        Common.Label : 'Submission ID',
        );
        category @(
        Common.Label : 'Category',
        );
         subCategory@(
        Common.Label : 'Sub Category',
        );
         status @(
        Common.Label : 'Status',
        )
};


/* .....Duplicate values.....

annotate service.Submissions with {
    category @(
        Common.FilterDefaultValue : 'ALL',     
        Common.Label : 'Category',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Submissions',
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

annotate service.Submissions with {
    subCategory @(
           Common.FilterDefaultValue : 'ALL', 
        Common.Label : 'Sub Category',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Submissions',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : subCategory,
                    DefaultValue : 'All',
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
           Common.FilterDefaultValue : 'ALL', 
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

......*/

annotate service.Submissions with {
    dateCreated @(
        Common.Label : 'Submission Date',
       Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Submissions',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : dateCreated,
                    ValueListProperty : 'dateCreated',
                },
            ],
            Label : 'Submission Date',
        },
        Common.ValueListWithFixedValues : true,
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




// ======================================================================
// Header toolbar buttons (Object Page) 
// ======================================================================
annotate service.Submissions with @(
    
//        UI.HeaderFacets : [
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HdrSubmitInfo',
//       Target : '@UI.FieldGroup#HdrSubmitInfo'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HdrStatus',
//       Target : '@UI.DataPoint#HdrStatus'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HdrActionRequired',
//       Target : '@UI.DataPoint#HdrActionRequired'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HdrRetailPrice',
//       Target : '@UI.DataPoint#HdrRetailPrice'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HdrLastUpdated',
//       Target : '@UI.DataPoint#HdrLastUpdated'
//     }
//   ],

  UI.Identification : [
    {
      $Type  : 'UI.DataFieldForAction',
      Action : 'ManageInternal.RequestSample',
      Label  : 'Request Sample'
    },
    {
      $Type  : 'UI.DataFieldForAction',
      Action : 'ManageInternal.assignedTo',
      Label  : 'Assign To User'
    },
    {
      $Type  : 'UI.DataFieldForAction',
      Action : 'ManageInternal.withdrawSubmission',
      Label  : 'Withdraw'
    },
    {
      $Type  : 'UI.DataFieldForAction',
      Action : 'ManageInternal.restartSubmission',
      Label  : 'Restart'
    },
     {
      $Type  : 'UI.DataFieldForAction',
      Action : 'ManageInternal.rejectSubmission',
      Label  : 'Reject'
    },
    
    {
      $Type  : 'UI.DataFieldForAction',
      Action : 'ManageInternal.approveSubmission',
      Label  : 'Accept'
    },
    {
      $Type  : 'UI.DataFieldForAction',
      Action : 'ManageInternal.finaliseSubmission',
      Label  : 'Finalise'
    },
      
  ]
);

 // ---------- HEADER FACETS (5 tiles in one row) ----------
  // Left tile = small block (Submitted / Location / Submission ID)
  // Next 4 tiles = DataPoints (Status, Actions Required, Retail Price, Last Updated)
  annotate service.Submissions with @(
    
//  UI.HeaderInfo : {
//     TypeName       : 'Product Submission',
//     TypeNamePlural : 'Product Submissions',
//     Title : {
//       $Type : 'UI.DataField',
//       Value : productDescription
//     },
//     Description : {
//       $Type : 'UI.DataField'
//       // We are not showing SubmissionID here anymore
//       // Value : SubmissionID
//     }
//   },
// ---------- HEADER FIELD GROUP (left tile) ----------
  UI.FieldGroup #HdrSubmitInfo : {
    $Type : 'UI.FieldGroupType',
    Data  : [
      {
        $Type : 'UI.DataField',
        // placeholder: later bind to SubmittedBy
        Value : assignedWorkstream,
        Label : 'Submitted By'
      },
      {
        $Type : 'UI.DataField',
        // placeholder: later bind to Location
        Value : countryOrigin,
        Label : 'Location'
      },
      {
        $Type : 'UI.DataField',
        Value : submissionID,
        Label : 'Submission ID'
      }
    ]
  },

);
annotate service.Submissions with @(

    // ---------- OBJECT PAGE HEADER (title + subtitle) ----------
//   UI.HeaderInfo : {
//     TypeName       : 'Product Submission',
//     TypeNamePlural : 'Product Submissions',
  
    // Title : {
    //   $Type : 'UI.DataField',
    //   Value : ProductName
    // },
    // Description : {
    //   $Type : 'UI.DataField',
    //    Value : SubmissionID
    // }
//   },


// UI.HeaderFacets : [
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HeaderSubmitInfo',
//       Target : '@UI.FieldGroup#HdrSubmitInfo'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HeaderStatus',
//       Target : '@UI.DataPoint#HdrStatus'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HeaderActionRequired',
//       Target : '@UI.DataPoint#HeaderActionRequired'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HeaderRetailPrice',
//       Target : '@UI.DataPoint#HeaderRetailPrice'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HeaderLastUpdated',
//       Target : '@UI.DataPoint#HeaderLastUpdated'
//     },
    
// ],

/** 
// ---------- DATA POINTS for Header tiles ----------

  UI.DataPoint #HeaderStatus : {
    Title : 'Status',
    Value : status
  },

  UI.DataPoint #HeaderActionRequired : {
    Title : 'Actions Required',
    Value : ActionRequired
  },

  UI.DataPoint #HeaderRetailPrice : {
    Title : 'Retail Price',
    // placeholder 
    Value : Workstream
  },

  UI.DataPoint #HeaderLastUpdated : {
    Title : 'Last Updated',
    Value : dateCreated
  },

  ...*/


 // ---------- HEADER FIELD GROUP (left tile) ----------
//   UI.FieldGroup #HeaderSubmitInfo : {
//     $Type : 'UI.FieldGroupType',
//     Data  : [
//       {
//         $Type : 'UI.DataField',
//         // placeholder: 
//         Value : UserID,
//         Label : 'Submitted By'
//       },
//       {
//         $Type : 'UI.DataField',
//         // placeholder: 
//         Value : location,
//         Label : 'Location'
//       },
//       {
//         $Type : 'UI.DataField',
//         Value : SubmissionID,
//         Label : 'Submission ID'
//       }
//     ]
//   },
  

);
// annotate service.ProductSubmissions with @(

//   // ---------- OBJECT PAGE HEADER (title + subtitle) ----------
//   UI.HeaderInfo : {
//     TypeName       : 'Product Submission',
//     TypeNamePlural : 'Product Submissions',
//     Title : {
//       $Type : 'UI.DataField',
//       Value : ProductName
//     },
//     Description : {
//       $Type : 'UI.DataField'
//       // We are not showing SubmissionID here anymore
//       // Value : SubmissionID
//     }
//   },

//   // ---------- HEADER FACETS (5 tiles in one row) ----------
//   // Left tile = small block (Submitted / Location / Submission ID)
//   // Next 4 tiles = DataPoints (Status, Actions Required, Retail Price, Last Updated)
//   UI.HeaderFacets : [
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HdrSubmitInfo',
//       Target : '@UI.FieldGroup#HdrSubmitInfo'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HdrStatus',
//       Target : '@UI.DataPoint#HdrStatus'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HdrActionRequired',
//       Target : '@UI.DataPoint#HdrActionRequired'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HdrRetailPrice',
//       Target : '@UI.DataPoint#HdrRetailPrice'
//     },
//     {
//       $Type  : 'UI.ReferenceFacet',
//       ID     : 'HdrLastUpdated',
//       Target : '@UI.DataPoint#HdrLastUpdated'
//     }
//   ],


//   // ---------- DATA POINTS for the 4 right header tiles ----------
//   UI.DataPoint #HdrStatus : {
//     Title : 'Status',
//     Value : Status
//   },

//   UI.DataPoint #HdrActionRequired : {
//     Title : 'Actions Required',
//     Value : ActionRequired
//   },

//   UI.DataPoint #HdrRetailPrice : {
//     Title : 'Retail Price',
//     // placeholder value for now (no RetailPrice field yet)
//     Value : Workstream
//   },

//   UI.DataPoint #HdrLastUpdated : {
//     Title : 'Last Updated',
//     Value : SubmitDate
//   },

//   // ---------- FILTER BAR ----------
//   UI.SelectionFields : [
//     SubmissionID,
//     Category,
//     SubCategory,
//     Status,
//     ActionRequired,
//     SubmitDate,
//     Workstream
//   ],

//   // ---------- LIST REPORT COLUMNS ----------
//   UI.LineItem : [
//     {
//       $Type : 'UI.DataField',
//       Value : ProductName,
//       Label : 'Product Name'
//     },
//     {
//       $Type : 'UI.DataField',
//       Value : Category,
//       Label : 'Category'
//     },
//     {
//       $Type : 'UI.DataField',
//       Value : SubCategory,
//       Label : 'Sub Category'
//     },
//     {
//       $Type : 'UI.DataField',
//       Value : Status,
//       Label : 'Status'
//     },
//     {
//       $Type : 'UI.DataField',
//       Value : ActionRequired,
//       Label : 'Action Required'
//     },
//     {
//       $Type : 'UI.DataField',
//       Value : SubmitDate,
//       Label : 'Submit Date'
//     }
//   ],

//   // ---------- HEADER FIELD GROUP (left tile) ----------
//   UI.FieldGroup #HdrSubmitInfo : {
//     $Type : 'UI.FieldGroupType',
//     Data  : [
//       {
//         $Type : 'UI.DataField',
//         // placeholder: later bind to SubmittedBy
//         Value : Workstream,
//         Label : 'Submitted By'
//       },
//       {
//         $Type : 'UI.DataField',
//         // placeholder: later bind to Location
//         Value : Category,
//         Label : 'Location'
//       },
//       {
//         $Type : 'UI.DataField',
//         Value : SubmissionID,
//         Label : 'Submission ID'
//       }
//     ]
//   },

// );


//Header Info


annotate service.Submissions with @(
   UI.HeaderInfo                                : {
        TypeName      : 'Product',
        TypeNamePlural: 'Products',
        Title         : {Value: 'Manage Internal'} ,
        CreateActionLabel: 'Add New Submission'// Dynamic title
 
    },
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
    },
   
  ],
  UI.DataPoint #HdrStatus : {
    Title : 'Status',
    Value :status
  },

  UI.DataPoint #HdrActionRequired : {
    Title : 'Actions Required',
    Value : submissionReason
  },

  UI.DataPoint #HdrRetailPrice : {
    Title : 'Retail Price',
    // placeholder value for now (no RetailPrice field yet)
    Value : assignedWorkstream
  },

  UI.DataPoint #HdrLastUpdated : {
    Title : 'Last Updated',
    Value : dateCreated
  },
);


