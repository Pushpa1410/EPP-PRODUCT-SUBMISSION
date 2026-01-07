using from '../../srv/submitsingle-srv';


annotate SubmitSinglesrv.Submissions with @UI.CreateHidden: true;

annotate SubmitSinglesrv.Submissions with @(

    /* -----------------------
           Header Info
                  ----------------------- */
    UI.HeaderInfo                                : {
        TypeName         : 'Product',
        TypeNamePlural   : 'Products',
        Title            : {Value: 'Submit New Product'},
        CreateActionLabel: 'Add New Submission' // Dynamic title

    },


    /* -----------------------
       Header KPIs
       ----------------------- */
    // UI.HeaderFacets                              : [{
    //     $Type : 'UI.ReferenceFacet',
    //     ID    : 'ProductProgress',
    //     Target: '@UI.DataPoint#ProductProgress'
    // }],
    // UI.DataPoint #ProductProgress                : {
    //     $Type        : 'UI.DataPointType',
    //     Value        : productNumber,
    //     Title        : 'Step 1: Supplier Details',
    //     TargetValue  : 100,
    //     Visualization: #Progress
    // },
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
    UI.FieldGroup #CostDetails                   : {
        $Type: 'UI.FieldGroupType',
        Data : [{
            $Type: 'UI.DataField',
            Value: hasStateCost,
            Label: 'Do you have any state specific cost price deals or charges for your product?',
        }, ],
    },
    UI.FieldGroup #CostDetailsReview             : {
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
    UI.FieldGroup #StateSpecificCostsReview      : {
        $Type: 'UI.FieldGroupType',
        Data : [{
            $Type: 'UI.DataField',
            Value: cdsApplicable,
            Label: 'Is your Product Container Deposit Scheme(CDS) applicable?',
        }, ],
    },
);


// annotate SubmitSinglesrv.Suppliers with {
//   supplierNumber @Common.FieldControl : #ReadOnly;   // ← UI uses this
// };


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
                Value: ' '
            //  Value: supplier.supplierNumber
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is the name of your business?',
                Value: supplierID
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
                Label: 'Contact Number Country Code',            
                Value: contact.countryCode
            },
            {
                $Type: 'UI.DataField',
                Label: 'If applicable, please input your Vendor Sub Range(VSR) number',
                Value: ''
            //  Value: supplier.subRange
            },
            {
                $Type: 'UI.DataField',
                Label: 'Contact Number',
                Value: '-'
            //Value: contact.phoneNumber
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
                $Type: 'UI.DataField',
                Value: segment,
                Label: 'What is the Segment of your product?',
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is your product’s age statement?',
                Value: productAge
            }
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
            // {
            //     $Type: 'UI.DataField',
            //     Label: 'Multipack Size',
            //     Value: packSizes.size
            // },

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
                Value: packSizes.productType //multi each and carton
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
                $Type: 'UI.DataField',
                Value: promoDetails,
                Label: 'Would you be willing to provide promotional funding support?',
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
                $Type: 'UI.DataField',
                Value: promoFreq,
                Label: 'What is your proposed promotional frequency?'
            }

        ]
    },
    UI.FieldGroup #rangingLogistics  : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'What is your proposed Units Per Store Per Week?',
                Value: unitsStoreWeekBWS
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
                Value: dsdViability
            },
            {
                $Type: 'UI.DataField',
                Label: 'Do you have a potential deletion in your current portfolio of products ranged to Endeavour Group to facilitate speed to market launch of your new product?',
                Value: hasConsideredStm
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
                Value: '99012908'
            //  Value: supplier.supplierNumber
            },
            {
                $Type       : 'UI.DataField',
                @UI.ReadOnly: true,

                Label       : 'What is the name of your business?',
                Value       : supplierID
            },
            {
                $Type         : 'UI.DataField',
                Label         : 'Contact First Name',
                @UI.EditHidden: true,
                Value         : contact.firstName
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
                Value: segment,
                Label: 'What is the Segment of your product?',
            },
            {
                $Type: 'UI.DataField',
                Label: 'What is your product’s age statement?',
                Value: productAge
            }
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
                Value: promoDetails,
                //Value : packSizes.prices.hasPromoFunding,
                Label: 'Would you be willing to provide promotional funding support?',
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
                $Type: 'UI.DataField',
                Value: packSizes.prices.promoFreq,
                Label: 'What is your proposed promotional frequency?',
            },

        ]
    },
    UI.FieldGroup #rangingLogisticsReview  : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'What is your proposed Units Per Store Per Week?',
                Value: unitsStoreWeekBWS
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
                Value: dsdViability
            },
            {
                $Type: 'UI.DataField',
                Label: 'Do you have a potential deletion in your current portfolio of products ranged to Endeavour Group to facilitate speed to market launch of your new product?',
                Value: hasConsideredStm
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
   Sections Layout
   ----------------------- */
//    annotate SubmitSinglesrv.Submissions with @UI.FieldGroup#ProductDetailsReview : {
//   @UI.Editable : false
// };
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
                Label : 'Please fill out the table below with your product cost details, ensuring all amounts are entered in Australian Dollars(AUD) for the Doller Values. National First Cost Prices is Mandatory.',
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
                Label : 'Container Deposit Scheme',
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
    // {
    //     $Type : 'UI.CollectionFacet',
    //     Label : 'Review Product Submission',
    //     ID    : 'i18nReviewProductSubmission',
    //     Facets: [
    //         // 1) Supplier Details
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : 'Review Products Submission',
    //             ID    : 'ReviewProductSubmission_Supplier',
    //             Facets: [{
    //                 $Type : 'UI.ReferenceFacet',
    //                 Label : 'Supplier Details',
    //                 ID    : 'SupplierDetails',
    //                 Target: '@UI.FieldGroup#SupplierDetailsReview'
    //             }]
    //         },

    //         // 2) Product Information
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : 'Product Information',
    //             ID    : 'i18nReviewProductSubmission_ProductInfo',
    //             Facets: [{
    //                 $Type : 'UI.ReferenceFacet',
    //                 Label : 'Product Information',
    //                 Target: '@UI.FieldGroup#ProductDetailsReview'
    //             }]
    //         },

    //         // 3) Product Specification
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : 'Product Specification',
    //             ID    : 'i18nReviewProductSubmission_ProductSpecs',
    //             Facets: [{
    //                 $Type : 'UI.ReferenceFacet',
    //                 Label : 'Product Specification',
    //                 Target: '@UI.FieldGroup#ProductSpecsReview'
    //             }]
    //         },

    //         // 4) Pricing & Promotional Details
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : 'Pricing & Promotional Details',
    //             ID    : 'i18nReviewProductSubmission_Pricing',
    //             Facets: [{
    //                 $Type : 'UI.ReferenceFacet',
    //                 Label : 'Pricing & Promotional Details',
    //                 Target: '@UI.FieldGroup#pricingPromoDetailReview'
    //             }]
    //         },

    //         // 5) Dan Murphy’s Pricing Table
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : '{i18n>DanMurphysPricingTable}',
    //             ID    : 'DanMurphysPricingTabler',
    //             Facets: [{
    //                 $Type : 'UI.ReferenceFacet',
    //                 Label : '{i18n>DanMurphysPricingTable}',
    //                 Target: 'packSizes/@UI.LineItem#DanMurphysPricingTableReview'
    //             }]
    //         },

    //         // 6) BWS Pricing Table
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : '{i18n>BwsPricingTable}',
    //             ID    : 'BWSPricingTabler',
    //             Facets: [{
    //                 $Type : 'UI.ReferenceFacet',
    //                 Label : '{i18n>BwsPricingTable}',
    //                 Target: 'packSizes/@UI.LineItem#BWSPricingTableReview'
    //             }]
    //         },

    //         // 7) Ranging Information
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : 'Ranging Information',
    //             ID    : 'i18nReviewProductSubmission_Ranging',
    //             Facets: [{
    //                 $Type : 'UI.ReferenceFacet',
    //                 Label : 'Ranging Information',
    //                 Target: '@UI.FieldGroup#rangingLogisticsReview'
    //             }]
    //         },

    //         // 8) Additional Product Details
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : 'Additional Product Details',
    //             ID    : 'AdditionalProductDetails1r',
    //             Facets: [{
    //                 $Type : 'UI.ReferenceFacet',
    //                 Label : 'Additional Product Details',
    //                 Target: '@UI.FieldGroup#AdditionalProductDetailsReview'
    //             }]
    //         },

    //         // 9) Product Measurements Table
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : 'Product Measurements Table',
    //             ID    : 'ProductMeasurementsTabler',
    //             Facets: [{
    //                 $Type : 'UI.ReferenceFacet',
    //                 Label : 'Product Measurements Table',
    //                 Target: 'packSizes/@UI.LineItem#ProductMeasurementsTableReview'
    //             }]
    //         },

    //         // 10) State Specific Costs (FieldGroup)
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : 'State Specific Costs',
    //             ID    : 'CostDetailsr',
    //             Facets: [
    //                 {
    //                     $Type : 'UI.ReferenceFacet',
    //                     Label : 'State Specific Costs',
    //                     Target: '@UI.FieldGroup#CostDetailsReview'
    //                 },
    //                 {
    //                     $Type : 'UI.ReferenceFacet',
    //                     Label : 'Please fill out the table below with your product cost details, ensuring all amounts are entered in Australian Dollars(AUD) for the Doller Values. National First Cost Prices is Mandatory.',
    //                     ID    : 'CostDetailsTblre',
    //                     Target: 'costDetails/@UI.LineItem#CostDetailsTblReview',
    //                 }
    //             ]

    //         },
    //         {
    //             $Type : 'UI.CollectionFacet',
    //             Label : 'Container Deposit Scheme',
    //             ID    : 'ContainerDepositSchemeReview',
    //             Facets: [
    //                 {
    //                     $Type : 'UI.ReferenceFacet',
    //                     Label : 'Container Deposit Scheme',
    //                     ID    : 'StateSpecificCostsr',
    //                     Target: '@UI.FieldGroup#StateSpecificCostsReview',
    //                 },
    //                 {
    //                     $Type : 'UI.ReferenceFacet',
    //                     Label : 'Please fill out the table below with your product cost details, ensuring all the amount are entered in Australian Dollers(AUD) for the Doller values.',
    //                     ID    : 'cdstbler',
    //                     Target: 'cdsDetails/@UI.LineItem#cdstbleReview',
    //                 },

    //             ],
    //         }
    //     ]


    // }
]);


annotate SubmitSinglesrv.PackSizes with @(
    UI.LineItem #DanMurphysPricingTable        : [
        {
            $Type: 'UI.DataField',
            Value: submission.productType,
            Label: 'product Type',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.retailPrice,
            Label: 'Retail Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.proposedMargin,
            Label: 'Proposed Margin At average Shelf Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.proposedPromo,
            Label: 'Proposed Promotional Price',
        },
    ],
    UI.LineItem #BWSPricingTable               : [
        {
            $Type: 'UI.DataField',
            Value: submission.productType,
            Label: 'Product Type',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.retailPrice,
            Label: 'Retail Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.proposedMargin,
            Label: 'Proposed Margin At Average Shelf Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.proposedPromo,
            Label: 'Proposed Promotional Price',
        },
    ],
    UI.LineItem #ProductMeasurementsTable      : [

        {
            $Type: 'UI.DataField',
            Value:  productType,
            Label: 'Product Type'
        },
        {
            $Type: 'UI.DataField',
            Value: height,
            Label: 'Height(in millimeters)'
        },
        {
            $Type: 'UI.DataField',
            Value: width,
            Label: 'Width (in millimeters)'
        },
        {
            $Type: 'UI.DataField',
            Value: length,
            Label: 'Length (in millimeters)'
        },
        {
            $Type: 'UI.DataField',
            Value: weight,
            Label: 'Weight (in kilograms)'
        }

    ],
    UI.LineItem #DanMurphysPricingTableReview  : [
        {
            $Type: 'UI.DataField',
            Value: submission.productType,
            Label: 'Product Type',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.retailPrice,
            Label: 'Retail Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.proposedMargin,
            Label: 'Proposed Margin At average Shelf Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.proposedPromo,
            Label: 'Proposed Promotional Price',
        },
    ],
    UI.LineItem #BWSPricingTableReview         : [
        {
            $Type: 'UI.DataField',
            Value: productType,
            Label: 'Product',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.retailPrice,
            Label: 'Retail Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.proposedMargin,
            Label: 'Proposed Margin At Average Shelf Price',
        },
        {
            $Type: 'UI.DataField',
            Value: prices.packSize.prices.proposedPromo,
            Label: 'Proposed Promotional Price',
        },
    ],
    UI.LineItem #ProductMeasurementsTableReview: [
        {
            $Type: 'UI.DataField',
            Value: productType,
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
            Label: 'Weight (in kilograms)'
        }
    ],

);

annotate SubmitSinglesrv.costDetails with @(
    UI.LineItem #CostDetailsTbl      : [
        {
            $Type: 'UI.DataField',
            Value: costState,
            Label: 'State',
        },
        {
            $Type: 'UI.DataField',
            Value: submission.hasStateCost,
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
            Label: 'State',
        },
        {
            $Type: 'UI.DataField',
            Value: submission.hasStateCost,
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
    ]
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
            Value: submission.cdsApplicable,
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
            Label: 'Beverages Registeration Number',
        },
    ],
    UI.LineItem #cdstbleReview: [
        {
            $Type: 'UI.DataField',
            Value: cdsState,
            Label: 'Value Type',
        },
        {
            $Type: 'UI.DataField',
            Value: submission.cdsApplicable,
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
            Label: 'Beverages Registeration Number',
        },
    ]
);

annotate SubmitSinglesrv.Submissions with {
    countryOrigin @Common.SideEffects: {TargetProperties: [
        'stateOrigin',
        'stateFieldControl'
    ]};
};

// annotate SubmitSinglesrv.Submissions with {
//     subCategory @(
//         Common.ValueList               : {
//             $Type                       : 'Common.ValueListType',
//             CollectionPath              : 'SubCategories',
//             Parameters                  : [{
//                 $Type            : 'Common.ValueListParameterInOut',
//                 LocalDataProperty: subCategory,
//                 ValueListProperty: 'subCategoryDescription',
//             },

//             ],
//             Label                       : 'Sub Category',
//             PresentationVariantQualifier: 'vh_Product_subCategory',
//         },
//         Common.ValueListWithFixedValues: true,
//         Common.FieldControl            : #Mandatory,
//     )
// };


annotate SubmitSinglesrv.Submissions with {
  subCategory @(
    Common.ValueList: {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'SubCategories',
      Parameters    : [
        // filter SubCategories by the selected Category code in Submissions.category
        {
          $Type            : 'Common.ValueListParameterIn',
          LocalDataProperty: category,            // local field in Submissions
          ValueListProperty: 'categoryCode'       // field in SubCategories
        },
        // write the selected subcategory code into Submissions.subCategory
        {
          $Type            : 'Common.ValueListParameterOut',
          LocalDataProperty: subCategory,
          ValueListProperty: 'subCategoryCode'
        },
        // show description in VH result list
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'subCategoryDescription'
        }
      ],
      Label                       : 'Sub Category',
      PresentationVariantQualifier: 'vh_Product_subCategory' // optional; keep if used
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory
  );
};


annotate SubmitSinglesrv.SubCategories with @(UI.PresentationVariant #vh_Product_subCategory: {
    $Type    : 'UI.PresentationVariantType',
    SortOrder: [{
        $Type     : 'Common.SortOrderType',
        Property  : subCategoryCode,
        Descending: false,
    }, ],
});

annotate SubmitSinglesrv.SubCategories with {
    subCategoryCode @(
        Common.Text                    : subCategoryDescription,
        Common.Text.@UI.TextArrangement: #TextOnly,
    )
};

// annotate SubmitSinglesrv.Submissions with {
//     category @(
//         Common.ValueList               : {
//             $Type         : 'Common.ValueListType',
//             CollectionPath: 'Categories',
//             Parameters    : [{
//                 $Type            : 'Common.ValueListParameterInOut',
//                 LocalDataProperty: category,
//                 ValueListProperty: 'categoryDescription',
//             }, ],
//             Label         : 'Category',
//         },
//         Common.ValueListWithFixedValues: true,
//         Common.FieldControl            : #Mandatory,
//     )
// };


annotate SubmitSinglesrv.Submissions with {
  category @(
    Common.ValueList: {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Categories',
      Parameters    : [
        // write the selected category code into Submissions.category
        {
          $Type            : 'Common.ValueListParameterOut',
          LocalDataProperty: category,
          ValueListProperty: 'categoryCode'
        },
        // show description in the VH result list
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'categoryDescription'
        }
      ],
      Label: 'Category'
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory
  );
};


annotate SubmitSinglesrv.Categories with {
    categoryCode @(
        Common.Text                    : categoryDescription,
        Common.Text.@UI.TextArrangement: #TextOnly,
    )
};

annotate SubmitSinglesrv.Submissions with {
    countryOrigin @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Country',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: countryOrigin,
                ValueListProperty: 'countryCode',
            }, ],
            Label         : 'Country',
        },
        Common.ValueListWithFixedValues: true,
        Common.FieldControl            : #Mandatory,
    )
};


annotate SubmitSinglesrv.Country with {
    countryCode @(
        Common.Text                    : countryDescription,
        Common.Text.@UI.TextArrangement: #TextOnly,
    )
};

annotate SubmitSinglesrv.Submissions with {
    stateOrigin @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'State',
            Parameters    : [
                 {
                    $Type            : 'Common.ValueListParameterIn',
                    LocalDataProperty: countryOrigin,
                    ValueListProperty: 'countryCode'
                },
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: stateOrigin,
                    ValueListProperty: 'stateDescription',
                },
               
                 { $Type : 'Common.ValueListParameterDisplayOnly', ValueListProperty : stateDescription }
            ],
            Label         : 'State',
        },
        Common.SideEffects             : {
            SourceProperties: ['countryOrigin'],
            TargetProperties: ['stateOrigin']
        },
        Common.ValueListWithFixedValues: true,
        Common.FieldControl            : #Mandatory,
    )
};

annotate SubmitSinglesrv.State with {
    stateCode @Common.Text: stateDescription
};

annotate SubmitSinglesrv.Submissions with {
    segment @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Segment',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: segment,
                ValueListProperty: 'segmentDescription',
            }, ],
            Label         : 'Segment',
        },
        Common.ValueListWithFixedValues: true,
        Common.FieldControl            : #Mandatory,
    )
};

annotate SubmitSinglesrv.Segment with {
    segmentCode @Common.Text: segmentDescription
};

annotate SubmitSinglesrv.Submissions with {
    wineVintage @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Vintage',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: wineVintage,
                ValueListProperty: 'vintageDescription',
            }, ],
            Label         : 'Vintage',
        },
        Common.ValueListWithFixedValues: true,
        Common.FieldControl            : #Mandatory,
    )
};

annotate SubmitSinglesrv.Vintage with {
    vintageCode @Common.Text: vintageDescription
};

// annotate SubmitSinglesrv.Submissions with {
//     promoDetails @(
//         UI.MultiLineText : true,
//         Common.FieldControl : #Mandatory,
//         )
// };

// annotate SubmitSinglesrv.Submissions with {
//     submissionDescriptions @Common.FieldControl : #Mandatory
// };

annotate SubmitSinglesrv.Submissions with {
    productBrand       @Common.FieldControl: #Mandatory;
    productDescription @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    wineVarietal @(
        Common.FieldControl            : #Mandatory,
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'WineVarietal',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: wineVarietal,
                ValueListProperty: 'wineVarietalDescription',
            }, ],
            Label         : 'Wine Varietal',
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate SubmitSinglesrv.Submissions with {
    wineRegion @(
        Common.FieldControl            : #Mandatory,
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'WineRegion',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: wineRegion,
                ValueListProperty: 'wineRegion',
            }, ],
            Label         : 'Wine Region',
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate SubmitSinglesrv.Suppliers with {
    description @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Contacts with {
    firstName @Common.FieldControl: #ReadOnly
};

annotate SubmitSinglesrv.Contacts with {
    lastName @Common.FieldControl: #Optional
};

annotate SubmitSinglesrv.Contacts with {
    email @Common.FieldControl: #ReadOnly
};

annotate SubmitSinglesrv.Contacts with {
    countryCode @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Contacts with {
    phoneNumber @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.WineVarietal with {
    wineVarietalCode @Common.Text: wineVarietalDescription
};

annotate SubmitSinglesrv.Submissions with {
    volume @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    volumeUoM @(
        Common.FieldControl            : #Mandatory,
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VolumeUOM',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: volumeUoM,
                ValueListProperty: 'volumeUOMDescription',
            }, ],
            Label         : 'Volume UOM',
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate SubmitSinglesrv.VolumeUOM with {
    volumeUOMDescription @(
        Common.Text                    : volumeUOMCode,
        Common.Text.@UI.TextArrangement: #TextOnly,
    )
};

annotate SubmitSinglesrv.Submissions with {
    containerType @(
        Common.FieldControl            : #Mandatory,
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'ContainerPack',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: containerType,
                ValueListProperty: 'containerPackCode',
            }, ],
            Label         : 'Container Pack',
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate SubmitSinglesrv.ContainerPack with {
    containerPackDescription @(
        Common.Text                    : containerPackCode,
        Common.Text.@UI.TextArrangement: #TextOnly,
    )
};


annotate SubmitSinglesrv.ContainerPack with {
    containerPackCode @Common.Text: containerPackDescription
};

annotate SubmitSinglesrv.Submissions with {
    orderUnit @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    netLUC @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Prices with {
    hasPromoFunding @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    promoFreq @(UI.MultiLineText: true,
    )
};

annotate SubmitSinglesrv.Submissions with {
    currency @(
        Common.FieldControl            : #Mandatory,
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Currency',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: currency,
                ValueListProperty: 'currencyCode',
            }, ],
            Label         : 'Currency',
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate SubmitSinglesrv.Currency with {
    currencyCode @Common.Text: currencyDesc
};

annotate SubmitSinglesrv.Submissions with {
    rangingBanner @(
        Common.FieldControl            : #Mandatory,
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Business',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: rangingBanner,
                ValueListProperty: 'businessCode',
            }, ],
            Label         : 'Business',
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate SubmitSinglesrv.Business with {
    businessCode @Common.Text: businessDesc
};

annotate SubmitSinglesrv.Submissions with {
    dsdViability @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    maxShelfLife @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    tiPalletConfig @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    isHazardous @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    packMaterialType @(
        Common.FieldControl            : #Mandatory,
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'ContainerPack',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: packMaterialType,
                ValueListProperty: 'containerPackCode',
            }, ],
            Label         : 'material',
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate SubmitSinglesrv.Submissions with {
    hiPalletConfig @Common.FieldControl: #Mandatory
};

// annotate SubmitSinglesrv.Submissions with {
//     hasStateCost @Common.FieldControl : #Mandatory
// };

// annotate SubmitSinglesrv.Submissions with {
//     cdsApplicable @Common.FieldControl : #Mandatory
// };

annotate SubmitSinglesrv.cdsDetails with {
    cdsRegNumber @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    productDeleteStm @Common.FieldControl: #Mandatory
};

annotate SubmitSinglesrv.Submissions with {
    submissionReason @(
        Common.FieldControl            : #Mandatory,
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'SubmissionReason',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: submissionReason,
                ValueListProperty: 'submissionReason',
            }, ],
            Label         : 'Submission Reason',
        },
        Common.ValueListWithFixedValues: true,
    )
};


// annotate SubmitSinglesrv.PackSizes with {
//     hasGtin @Common.FieldControl : #Mandatory
// };

annotate SubmitSinglesrv.Submissions with {
    wineSubRegion @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'WineSubRegion',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: wineSubRegion,
                ValueListProperty: 'wineSubRegion',
            }, ],
            Label         : 'Wine Sub Region',
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate SubmitSinglesrv.Submissions with {
    supplierID @Common.FieldControl: #Mandatory
};

// annotate SubmitSinglesrv.Submissions with {
//     productType @(
//         Common.ValueList : {
//             $Type : 'Common.ValueListType',
//             CollectionPath : 'ProductComponent',
//             Parameters : [
//                 {
//                     $Type : 'Common.ValueListParameterInOut',
//                     LocalDataProperty : productType,
//                     ValueListProperty : 'productComponentCode',
//                 },
//             ],
//             Label : 'Product Type',
//         },
//         Common.ValueListWithFixedValues : true,
// )};

annotate SubmitSinglesrv.ProductComponent with {
    productComponentCode @(
        Common.Text                    : productComponentDesc,
        Common.Text.@UI.TextArrangement: #TextOnly,
    )
};
annotate SubmitSinglesrv.PackSizes with {
    productType @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ProductComponent',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : productType,
                    ValueListProperty : 'productComponentDesc',
                },
            ],
            Label : 'Pack Size',
        },
        Common.ValueListWithFixedValues : true,
)};

