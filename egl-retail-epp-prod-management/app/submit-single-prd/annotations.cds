using from '../../srv/submitsingle-srv';

annotate SubmitSinglesrv.Submissions with @UI.CreateHidden: true;

annotate SubmitSinglesrv.Submissions with @(

    /* -----------------------
           Header Info
                  ----------------------- */
    UI.HeaderInfo                                : {
        TypeName      : 'Product',
        TypeNamePlural: 'Products',
        Title         : {Value: 'Submit New Product'} // Dynamic title
    // Description     : { Value : 'Submit New Product' } // Static subtitle
    },

    /* -----------------------
       Header KPIs
       ----------------------- */
    UI.HeaderFacets                              : [{
        $Type : 'UI.ReferenceFacet',
        ID    : 'ProductProgress',
        Target: '@UI.DataPoint#ProductProgress'
    }],
    UI.DataPoint #ProductProgress                : {
        $Type        : 'UI.DataPointType',
        Value        : product.productNumber,
        Title        : 'Step 1: Supplier Details',
        TargetValue  : 100,
        Visualization: #Progress
    },
    UI.FieldGroup #AdditionalProductDetails      : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: product.supplierRefCode,
                Label: 'What is your reference code for your product with in your business?',
            },
            {
                $Type: 'UI.DataField',
                Value: product.maxShelfLife,
                Label: 'What is the maximum shelf life of your product in days?',
            },
            {
                $Type: 'UI.DataField',
                Value: product.tiPalletConfig,
                Label: 'What is the number of cartons/cases on a layer of a pallet(TI)?',
            },
            {
                $Type: 'UI.DataField',
                Value: product.isHazardous,
                Label: 'Is your submission considered as a hazardous or Dangerous goods?',
            },
            {
                $Type: 'UI.DataField',
                Value: cdsDetails.stateID,
                Label: 'What is the post code(s)where to your product''s furnished goods are located?',
            },
            {
                $Type: 'UI.DataField',
                Value: product.packMaterialType,
                Label: 'What material does your product''s lowest sellable unit come in?',
            },
            {
                $Type: 'UI.DataField',
                Value: product.hiPalletConfig,
                Label: 'What is the number of layers of Cartons/Cases of a pallet(HI)',
            },
        ],
    },
    UI.FieldGroup #CostDetails                   : {
        $Type: 'UI.FieldGroupType',
        Data : [{
            $Type: 'UI.DataField',
            Value: product.hasStateCost,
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
                Value: product.supplierRefCode,
                Label: 'What is your reference code for your product with in your business?',
            },
            {
                $Type: 'UI.DataField',
                Value: product.maxShelfLife,
                Label: 'What is the maximum shelf life of your product in days?',
            },
            {
                $Type: 'UI.DataField',
                Value: product.tiPalletConfig,
                Label: 'What is the number of cartons/cases on a layer of a pallet(TI)?',
            },
            {
                $Type: 'UI.DataField',
                Value: product.isHazardous,
                Label: 'Is your submission considered as a hazardous or Dangerous goods?',
            },
            {
                $Type: 'UI.DataField',
                Value: cdsDetails.stateID,
                Label: 'What is the post code(s)where to your product''s furnished goods are located?',
            },
            {
                $Type: 'UI.DataField',
                Value: product.packMaterialType,
                Label: 'What material does your product''s lowest sellable unit come in?',
            },
            {
                $Type: 'UI.DataField',
                Value: product.hiPalletConfig,
                Label: 'What is the number of layers of Cartons/Cases of a pallet(HI)',
            },
        ],
    },
    UI.FieldGroup #StateSpecificCosts            : {
        $Type: 'UI.FieldGroupType',
        Data : [{
            $Type: 'UI.DataField',
            Value: product.cdsApplicable,
            Label: 'Is your Product Container Deposit Scheme(CDS) applicable?',
        }, ],
    },
);
/* -----------------------
   Field Groups for Sections
   ----------------------- */
annotate SubmitSinglesrv.Submissions @(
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
            {
                $Type: 'UI.DataField',
                Label: 'Please provide some details about your product.',
                Value: product.productDescription
            },
        // For file upload: use a separate facet for Attachments entity
        ]
    },
    UI.FieldGroup #ProductSpecs      : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'What is the Volume of your product’s lowest sellable unit?',
                Value: product.volume
            },
            {
                $Type: 'UI.DataField',
                Label: 'What Unit is your product’s volume measured in?',
                Value: product.volumeUoM
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Alcohol by Volume (ABV) Percentage of your product?',
                Value: product.alcoholvolume
            },
            {
                $Type: 'UI.DataField',
                Label: 'What type of Container does your product come in?',
                Value: product.containerType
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
                Value: product.stdDrinks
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
                Value: product.orderUnit
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Net Landed Unit Cost (NLUC) of your product?',
                Value: product.netLUC
            },
                     {
                $Type : 'UI.DataField',
                Value : packSizes.prices.hasPromoFunding,
                Label : 'Would you be willing to provide promotional funding support?',
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the currency used for Net Landed Unit Cost (NLUC)?',
                Value: product.currency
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

/* -----------------------
  Review Field Groups for Sections
   ----------------------- */
annotate SubmitSinglesrv.Submissions @(
    UI.FieldGroup #SupplierDetailsReview   : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'Endeavour Group Supplier Number',
                Value: product.supplierNumber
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
                Value: product.productDescription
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
                $Type: 'UI.DataField',
                Label: 'What is your product’s age statement?',
                Value: product.productAge
            },
            {
                $Type: 'UI.DataField',
                Label: 'Please provide some details about your product.',
                Value: product.promoDetails
            }
        // For file upload: use a separate facet for Attachments entity
        ]
    },
    UI.FieldGroup #ProductSpecsReview      : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'What is the Volume of your product’s lowest sellable unit?',
                Value: product.volume
            },
            {
                $Type: 'UI.DataField',
                Label: 'What Unit is your product’s volume measured in?',
                Value: product.volumeUoM
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Alcohol by Volume (ABV) Percentage of your product?',
                Value: product.alcoholvolume
            },
            {
                $Type: 'UI.DataField',
                Label: 'What type of Container does your product come in?',
                Value: product.containerType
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
                Value: product.stdDrinks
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
                Value: product.orderUnit
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the Net Landed Unit Cost (NLUC) of your product?',
                Value: product.netLUC
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the currency used for Net Landed Unit Cost (NLUC)?',
                Value: product.currency
            },
            {
                $Type: 'UI.DataField',
                Label: 'Please provide details to the type of promotional funding support',
                Value: product.promoFreq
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
                Value: product.orderUnit
            },
            {
                $Type: 'UI.DataField',
                Label: 'Are you submitting for Local Ranging, Seasonal / Job Buy, or the next available Range Review?',
                Value: rangingBanner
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
annotate SubmitSinglesrv.Submissions @(UI.Facets: [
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
                Label : 'State Specific Costs}',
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
    //Review Facet
    {
        $Type : 'UI.CollectionFacet',
        Label : 'Review Product Submission}',
        ID    : 'i18nReviewProductSubmission',
        Facets: [
            //    {
            //         $Type : 'UI.ReferenceFacet',
            //         Label : 'Supplier Details',
            //         ID : 'SupplierDetails',
            //         Target : '@UI.FieldGroup#SupplierDetailsReview',
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Target: '@UI.FieldGroup#ProductDetailsReview',
            //         Label : 'Product Information',
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Target: '@UI.FieldGroup#ProductSpecsReview',
            //         Label : 'Product Specification',
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Target: '@UI.FieldGroup#pricingPromoDetailReview',
            //         Label : 'Pricing & Promotional Details'
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Label : '{i18n>DanMurphysPricingTable}',
            //         ID    : 'DanMurphysPricingTabler',
            //         Target: 'packSizes/@UI.LineItem#DanMurphysPricingTableReview',
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Label : '{i18n>BwsPricingTable}',
            //         ID    : 'BWSPricingTabler',
            //         Target: 'packSizes/@UI.LineItem#BWSPricingTableReview',
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Label : 'Ranging Information',
            //         Target: '@UI.FieldGroup#rangingLogisticsReview'
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Label : 'Additional Product Details',
            //         ID    : 'AdditionalProductDetails1r',
            //         Target: '@UI.FieldGroup#AdditionalProductDetailsReview',
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Label : 'Product Measurements Table',
            //         ID    : 'ProductMeasurementsTabler',
            //         Target: 'packSizes/@UI.LineItem#ProductMeasurementsTableReview',
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Label : 'State Specific Costs',
            //         ID    : 'CostDetailsr',
            //         Target: '@UI.FieldGroup#CostDetailsReview',
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Label : '{i18n>Costtableheader}',
            //         ID    : 'CostDetailsTblr',
            //         Target: 'costDetails/@UI.LineItem#CostDetailsTblReview',
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Label : '{i18n>StateSpecificCosts}',
            //         ID    : 'StateSpecificCostsr',
            //         Target: '@UI.FieldGroup#StateSpecificCostsReview',
            //     },
            //     {
            //         $Type : 'UI.ReferenceFacet',
            //         Label : '{i18n>Cdstble}',
            //         ID    : 'cdstbler',
            //         Target: 'cdsDetails/@UI.LineItem#cdstbleReview',
            //     }


            // 1) Supplier Details
            {
                $Type : 'UI.CollectionFacet',
                Label : 'Review Products Submission}',
                ID    : 'i18nReviewProductSubmission_Supplier',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Supplier Details',
                    ID    : 'SupplierDetails',
                    Target: '@UI.FieldGroup#SupplierDetailsReview'
                }]
            },

            // 2) Product Information
            {
                $Type : 'UI.CollectionFacet',
                Label : 'Product Information',
                ID    : 'i18nReviewProductSubmission_ProductInfo',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Product Information',
                    Target: '@UI.FieldGroup#ProductDetailsReview'
                }]
            },

            // 3) Product Specification
            {
                $Type : 'UI.CollectionFacet',
                Label : 'Product Specification',
                ID    : 'i18nReviewProductSubmission_ProductSpecs',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Product Specification',
                    Target: '@UI.FieldGroup#ProductSpecsReview'
                }]
            },

            // 4) Pricing & Promotional Details
            {
                $Type : 'UI.CollectionFacet',
                Label : 'Pricing & Promotional Details',
                ID    : 'i18nReviewProductSubmission_Pricing',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Pricing & Promotional Details',
                    Target: '@UI.FieldGroup#pricingPromoDetailReview'
                }]
            },

            // 5) Dan Murphy’s Pricing Table
            {
                $Type : 'UI.CollectionFacet',
                Label : '{i18n>DanMurphysPricingTable}',
                ID    : 'DanMurphysPricingTabler',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : '{i18n>DanMurphysPricingTable}',
                    Target: 'packSizes/@UI.LineItem#DanMurphysPricingTableReview'
                }]
            },

            // 6) BWS Pricing Table
            {
                $Type : 'UI.CollectionFacet',
                Label : '{i18n>BwsPricingTable}',
                ID    : 'BWSPricingTabler',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : '{i18n>BwsPricingTable}',
                    Target: 'packSizes/@UI.LineItem#BWSPricingTableReview'
                }]
            },

            // 7) Ranging Information
            {
                $Type : 'UI.CollectionFacet',
                Label : 'Ranging Information',
                ID    : 'i18nReviewProductSubmission_Ranging',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Ranging Information',
                    Target: '@UI.FieldGroup#rangingLogisticsReview'
                }]
            },

            // 8) Additional Product Details
            {
                $Type : 'UI.CollectionFacet',
                Label : 'Additional Product Details',
                ID    : 'AdditionalProductDetails1r',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Additional Product Details',
                    Target: '@UI.FieldGroup#AdditionalProductDetailsReview'
                }]
            },

            // 9) Product Measurements Table
            {
                $Type : 'UI.CollectionFacet',
                Label : 'Product Measurements Table',
                ID    : 'ProductMeasurementsTabler',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Product Measurements Table',
                    Target: 'packSizes/@UI.LineItem#ProductMeasurementsTableReview'
                }]
            },

            // 10) State Specific Costs (FieldGroup)
            {
                $Type : 'UI.CollectionFacet',
                Label : 'State Specific Costs',
                ID    : 'CostDetailsr',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : 'State Specific Costs',
                    Target: '@UI.FieldGroup#CostDetailsReview'
                }]
            },

            // 11) State Cost Details Table
            {
                $Type : 'UI.CollectionFacet',
                Label : '{i18n>Costtableheader}',
                ID    : 'CostDetailsTblr',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : '{i18n>Costtableheader}',
                    Target: 'costDetails/@UI.LineItem#CostDetailsTblReview'
                }]
            },

            // 12) Container Deposit Scheme – State Specific Costs (FieldGroup)
            {
                $Type : 'UI.CollectionFacet',
                Label : '{i18n>StateSpecificCosts}',
                ID    : 'StateSpecificCostsr',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : '{i18n>StateSpecificCosts}',
                    Target: '@UI.FieldGroup#StateSpecificCostsReview'
                }]
            },

            // 13) CDS table
            {
                $Type : 'UI.CollectionFacet',
                Label : '{i18n>Cdstble}',
                ID    : 'cdstbler',
                Facets: [{
                    $Type : 'UI.ReferenceFacet',
                    Label : '{i18n>Cdstble}',
                    Target: 'cdsDetails/@UI.LineItem#cdstbleReview'
                }]
            }

        ],
    }
]);


annotate SubmitSinglesrv.PackSizes with @(
    UI.LineItem #DanMurphysPricingTable        : [
        {
            $Type: 'UI.DataField',
            Value: submission.product.productDescription,
            Label: 'Product Type',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.retailPrice,
            Label: 'Retail Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.proposedMargin,
            Label: 'Proposed Margin At average Shelf Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.proposedPromo,
            Label: 'Proposed Promotional Price',
        },
    ],
    UI.LineItem #BWSPricingTable               : [
        {
            $Type: 'UI.DataField',
            Value: submission.product.productDescription,
            Label: 'Product',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.retailPrice,
            Label: 'Retail Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.proposedMargin,
            Label: 'Proposed Margin At Average Shelf Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.proposedPromo,
            Label: 'Proposed Promotional Price',
        },
    ],
    UI.LineItem #ProductMeasurementsTable      : [
        {
            $Type: 'UI.DataField',
            Value: submission.product.productDescription,
            Label: 'Product Type',
        },
        {
            $Type: 'UI.DataField',
            Value: height,
            Label: 'Height(in millimeters)',
        },
        {
            $Type: 'UI.DataField',
            Value: width,
            Label: 'Width (in millimeters)',
        },
        {
            $Type: 'UI.DataField',
            Value: length,
            Label: 'Length (in millimeters)',
        },
        {
            $Type: 'UI.DataField',
            Value: weight,
            Label: 'Weight (in millimeters)',
        },
    ],
    UI.LineItem #DanMurphysPricingTableReview  : [
        {
            $Type: 'UI.DataField',
            Value: submission.product.productDescription,
            Label: 'Product Type',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.retailPrice,
            Label: 'Retail Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.proposedMargin,
            Label: 'Proposed Margin At average Shelf Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.proposedPromo,
            Label: 'Proposed Promotional Price',
        },
    ],
    UI.LineItem #BWSPricingTableReview         : [
        {
            $Type: 'UI.DataField',
            Value: submission.product.productDescription,
            Label: 'Product',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.retailPrice,
            Label: 'Retail Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.proposedMargin,
            Label: 'Proposed Margin At Average Shelf Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.proposedPromo,
            Label: 'Proposed Promotional Price',
        },
    ],
    UI.LineItem #ProductMeasurementsTableReview: [
        {
            $Type: 'UI.DataField',
            Value: submission.product.productDescription,
            Label: 'productDescription',
        },
        {
            $Type: 'UI.DataField',
            Value: height,
            Label: 'height',
        },
        {
            $Type: 'UI.DataField',
            Value: width,
            Label: 'width',
        },
        {
            $Type: 'UI.DataField',
            Value: length,
            Label: 'length',
        },
        {
            $Type: 'UI.DataField',
            Value: weight,
            Label: 'weight',
        },
    ],

);

annotate SubmitSinglesrv.costDetails with @(
    UI.LineItem #CostDetailsTbl      : [
        {
            $Type: 'UI.DataField',
            Value: stateID,
            Label: 'State',
        },
        {
            $Type: 'UI.DataField',
            Value: submission.product.hasStateCost,
            Label: 'Are State Specific Cost Applicable',
        },
        {
            $Type: 'UI.DataField',
            Value: firstCostPrice,
            Label: 'First Cost Price',
        },
        {
            $Type: 'UI.DataField',
            Value: offInvoiceDealVal,
            Label: 'Off Invoice $ Deal Value',
        },
        {
            $Type: 'UI.DataField',
            Value: offInvoiceDealValPer,
            Label: 'Off Invoice % Deal Value',
        },
        {
            $Type: 'UI.DataField',
            Value: miscDealVal,
            Label: 'Misc $ Deal Value',
        },
        {
            $Type: 'UI.DataField',
            Value: miscDealValPer,
            Label: 'Misc Deal % Value',
        },
        {
            $Type: 'UI.DataField',
            Value: freightValue,
            Label: 'Freight $ Value',
        },
        {
            $Type: 'UI.DataField',
            Value: freightValuePer,
            Label: 'Freight % Value',
        },
        {
            $Type: 'UI.DataField',
            Value: miscChangeValue,
            Label: 'Misc $ Change Value',
        },
        {
            $Type: 'UI.DataField',
            Value: miscChargeValuePer,
            Label: 'Misc % Change Value',
        },
        {
            $Type: 'UI.DataField',
            Value: deferredDeal,
            Label: 'Deferred $ Deal}',
        },
        {
            $Type: 'UI.DataField',
            Value: deferredDealPer,
            Label: 'Deferred % Deal}',
        },
    ],
    UI.LineItem #CostDetailsTblReview: [
        {
            $Type: 'UI.DataField',
            Value: stateID,
            Label: '{i18n>Stateid}',
        },
        {
            $Type: 'UI.DataField',
            Value: submission.product.hasStateCost,
            Label: '{i18n>Hasstatecost}',
        },
        {
            $Type: 'UI.DataField',
            Value: firstCostPrice,
            Label: '{i18n>Firstcostprice}',
        },
        {
            $Type: 'UI.DataField',
            Value: offInvoiceDealVal,
            Label: '{i18n>Offinvoicedealval}',
        },
        {
            $Type: 'UI.DataField',
            Value: offInvoiceDealValPer,
            Label: '{i18n>Offinvoicedealvalper}',
        },
        {
            $Type: 'UI.DataField',
            Value: miscDealVal,
            Label: '{i18n>Miscdealval}',
        },
        {
            $Type: 'UI.DataField',
            Value: miscDealValPer,
            Label: '{i18n>Miscdealvalper}',
        },
        {
            $Type: 'UI.DataField',
            Value: freightValue,
            Label: '{i18n>Freightvalue}',
        },
        {
            $Type: 'UI.DataField',
            Value: freightValuePer,
            Label: '{i18n>Freightvalueper}',
        },
        {
            $Type: 'UI.DataField',
            Value: miscChangeValue,
            Label: '{i18n>Miscchangevalue}',
        },
        {
            $Type: 'UI.DataField',
            Value: miscChargeValuePer,
            Label: '{i18n>Miscchargevalueper}',
        },
        {
            $Type: 'UI.DataField',
            Value: deferredDeal,
            Label: '{i18n>Deferreddeal}',
        },
        {
            $Type: 'UI.DataField',
            Value: deferredDealPer,
            Label: '{i18n>Deferreddealper}',
        },
    ],
);

annotate SubmitSinglesrv.cdsDetails with @(
    UI.LineItem #cdstble      : [
        {
            $Type: 'UI.DataField',
            Value: cdsState,
            Label: 'Value Type',
        },
        {
            $Type: 'UI.DataField',
            Value: submission.product.cdsApplicable,
            Label: 'Cds Applicable',
        },
        {
            $Type: 'UI.DataField',
            Value: cdsServiceCost,
            Label: 'CDSService Cost per carton',
        },
        {
            $Type: 'UI.DataField',
            Value: cdsRegNumber,
            Label: 'Beverages Regnumber',
        },
    ],
    UI.LineItem #cdstbleReview: [
        {
            $Type: 'UI.DataField',
            Value: cdsState,
            Label: '{i18n>Cdsstate}',
        },
        {
            $Type: 'UI.DataField',
            Value: submission.product.cdsApplicable,
            Label: '{i18n>Cdsapplicable1}',
        },
        {
            $Type: 'UI.DataField',
            Value: cdsServiceCost,
            Label: '{i18n>Cdsservicecost}',
        },
        {
            $Type: 'UI.DataField',
            Value: cdsRegNumber,
            Label: '{i18n>Cdsregnumber}',
        },
    ]
);
annotate SubmitSinglesrv.Product with {
    subCategory @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'SubCategories',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : subCategory,
                    ValueListProperty : 'subCategoryDescription',
                },
               
            ],
            Label : 'Sub Category',
            PresentationVariantQualifier : 'vh_Product_subCategory',
        },
        Common.ValueListWithFixedValues : true,
        Common.FieldControl : #Mandatory,
)};

annotate SubmitSinglesrv.SubCategories with @(
    UI.PresentationVariant #vh_Product_subCategory : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : subCategoryCode,
                Descending : false,
            },
        ],
    }
);

annotate SubmitSinglesrv.SubCategories with {
    subCategoryCode @(
        Common.Text : subCategoryDescription,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate SubmitSinglesrv.Product with {
    category @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Categories',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : category,
                    ValueListProperty : 'categoryDescription',
                },
            ],
            Label : 'Category',
        },
        Common.ValueListWithFixedValues : true,
        Common.FieldControl : #Mandatory,
)};

annotate SubmitSinglesrv.Categories with {
    categoryCode @(
        Common.Text : categoryDescription,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate SubmitSinglesrv.Product with {
    countryOrigin @(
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
        Common.FieldControl : #Mandatory,
)};

annotate SubmitSinglesrv.Country with {
    countryCode @(
        Common.Text : countryDescription,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate SubmitSinglesrv.Product with {
    stateOrigin @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'State',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : stateOrigin,
                    ValueListProperty : 'stateCode',
                },
            ],
            Label : 'State',
        },
        Common.ValueListWithFixedValues : true,
        Common.FieldControl : #Mandatory,
)};

annotate SubmitSinglesrv.State with {
    stateCode @Common.Text : stateDescription
};

annotate SubmitSinglesrv.Product with {
    segment @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Segment',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : segment,
                    ValueListProperty : 'segmentCode',
                },
            ],
            Label : 'Segment',
        },
        Common.ValueListWithFixedValues : true,
        Common.FieldControl : #Mandatory,
)};

annotate SubmitSinglesrv.Segment with {
    segmentCode @Common.Text : segmentDescription
};

annotate SubmitSinglesrv.Product with {
    wineVintage @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Vintage',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : wineVintage,
                    ValueListProperty : 'vintageCode',
                },
            ],
            Label : 'Vintage',
        },
        Common.ValueListWithFixedValues : true,
        Common.FieldControl : #Mandatory,
)};

annotate SubmitSinglesrv.Vintage with {
    vintageCode @Common.Text : vintageDescription
};

annotate SubmitSinglesrv.Product with {
    promoDetails @(
        UI.MultiLineText : true,
        Common.FieldControl : #Mandatory,
        )
};

annotate SubmitSinglesrv.Submissions with {
    submissionDescriptions @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    productBrand @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    wineVarietal @(
        Common.FieldControl : #Mandatory,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'WineVarietal',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : wineVarietal,
                    ValueListProperty : 'wineVarietalCode',
                },
            ],
            Label : 'Wine Varietal',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate SubmitSinglesrv.Product with {
    wineRegion @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Suppliers with {
    description @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Contacts with {
    firstName @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Contacts with {
    lastName @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Contacts with {
    email @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Contacts with {
    countryCode @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Contacts with {
    phoneNumber @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.WineVarietal with {
    wineVarietalCode @Common.Text : wineVarietalDescription
};

annotate SubmitSinglesrv.Product with {
    volume @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    volumeUoM @(
        Common.FieldControl : #Mandatory,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'VolumeUOM',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : volumeUoM,
                    ValueListProperty : 'volumeUOMDescription',
                },
            ],
            Label : 'Volume UOM',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate SubmitSinglesrv.VolumeUOM with {
    volumeUOMDescription @(
        Common.Text : volumeUOMCode,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate SubmitSinglesrv.Product with {
    containerType @(
        Common.FieldControl : #Mandatory,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ContainerPack',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : containerType,
                    ValueListProperty : 'containerPackCode',
                },
            ],
            Label : 'Container Pack',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate SubmitSinglesrv.ContainerPack with {
    containerPackDescription @(
        Common.Text : containerPackCode,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate SubmitSinglesrv.PackSizes with {
    size @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.PackSizes with {
    hasGtin @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.PackSizes with {
    gtin @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.ContainerPack with {
    containerPackCode @Common.Text : containerPackDescription
};

annotate SubmitSinglesrv.Product with {
    orderUnit @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    netLUC @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Prices with {
    hasPromoFunding @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    promoFreq @(
        UI.MultiLineText : true,
        )
};

annotate SubmitSinglesrv.Product with {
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

annotate SubmitSinglesrv.Currency with {
    currencyCode @Common.Text : currencyDesc
};

annotate SubmitSinglesrv.Submissions with {
    rangingBanner @(
        Common.FieldControl : #Mandatory,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Business',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : rangingBanner,
                    ValueListProperty : 'businessCode',
                },
            ],
            Label : 'Business',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate SubmitSinglesrv.Business with {
    businessCode @Common.Text : businessDesc
};

annotate SubmitSinglesrv.Product with {
    dsdViability @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    maxShelfLife @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    tiPalletConfig @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    isHazardous @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    packMaterialType @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    hiPalletConfig @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    hasStateCost @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Product with {
    cdsApplicable @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.cdsDetails with {
    cdsRegNumber @Common.FieldControl : #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    productDeleteStm @Common.FieldControl : #Mandatory
};

