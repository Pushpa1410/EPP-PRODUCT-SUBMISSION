// using esp.productsubmission as esp from '../db/schema';

// service UploadService {
//    entity Submissions as projection on esp.Submissions;
//    entity Suppliers    as projection on esp.Suppliers;
//    entity Contacts     as projection on esp.Contacts;
//    entity Product      as projection on esp.Products;
//    entity costDetails as projection on esp.CostDetails;
//    entity cdsDetails as projection on esp.CDSDetails;
//    entity PackSizes as projection on esp.PackSizes;
//    entity Prices as projection on esp.Prices;
//    entity Attachments as projection on esp.Attachments;
//    entity SubmissionNotes as projection on esp.SubmissionNotes;

//    @path: '/uploadBulk'
//     @upload
//     action uploadBulk() 
// }


using esp.productsubmission as esp from '../db/schema';

service UploadService {

  /* -------------------- Submissions: clean column list -------------------- */
  @UI: {
    HeaderInfo: {
      TypeName: 'Submission',
      TypeNamePlural: 'Submissions',
      Title: { Value: submissionDescription }
    },
   
LineItem: [
    { Value: submissionID,          Label: 'Submission ID' },
    // { Value: submissionDescriptions,Label: 'Description' },
    { Value: rangingBanner,         Label: 'Ranging Banner' },
    { Value: stockAvailability,     Label: 'Stock Availability' },
    // { Value: submissionReason,      Label: 'Reason' },
    // { Value: fbe,                   Label: 'FBE' },
    // { Value: hasConsideredStm,      Label: 'Considered STM' },
    // { Value: productDeleteStm,      Label: 'Product Delete STM' },
    // { Value: unitsStoreWeekBWS,     Label: 'Units/Store/Wk (BWS)' },
    // { Value: unitsStoreWeekDM,      Label: 'Units/Store/Wk (DM)' }
  ]

  }
  entity Submissions as projection on esp.Submissions;

  /* -------------------- Suppliers ---------------------------------------- */
  @UI: {
    HeaderInfo: {
      TypeName: 'Supplier',
      TypeNamePlural: 'Suppliers',
      Title: { Value: description }
    },
    LineItem: [
      { Value: supplierID,     Label: 'Supplier ID' },
      { Value: supplierNumber, Label: 'Supplier Number' },
      { Value: description,    Label: 'Name' },
      { Value: abn,            Label: 'ABN' },
      { Value: subRange,       Label: 'VSR' },
      { Value: firstName,      Label: 'First Name' },
      { Value: lastName,       Label: 'Last Name' }
    ]
  }
  entity Suppliers as projection on esp.Suppliers;

  /* -------------------- Contacts ----------------------------------------- */
  @UI: {
    HeaderInfo: {
      TypeName: 'Contact',
      TypeNamePlural: 'Contacts',
      Title: { Value: email }
    },
    LineItem: [
      { Value: contactID,   Label: 'Contact ID' },
      { Value: email,       Label: 'Email' },
      { Value: phoneNumber, Label: 'Phone' },
      { Value: countryCode, Label: 'Country Code' }
    ]
  }
  entity Contacts as projection on esp.Contacts;

  /* -------------------- PackSizes ---------------------------------------- */
  @UI: {
    HeaderInfo: {
      TypeName: 'Pack Size',
      TypeNamePlural: 'Pack Sizes',
      Title: { Value: packSizeID }
    },
    LineItem: [
      { Value: packSizeID,  Label: 'Pack Size ID' },
      { Value: size,        Label: 'Size (units)' },
      { Value: height,      Label: 'Height' },
      { Value: width,       Label: 'Width' },
      { Value: length,      Label: 'Length' },
      { Value: weight,      Label: 'Weight' },
      { Value: hasGtin,     Label: 'Has GTIN' },
      { Value: Gtin,        Label: 'GTIN' },
      { Value: cdsCostModel,Label: 'CDS Cost Model' }
    ]
  }
  entity PackSizes as projection on esp.PackSizes;

  /* -------------------- Prices ------------------------------------------- */
  @UI: {
    HeaderInfo: {
      TypeName: 'Price',
      TypeNamePlural: 'Prices',
      Title: { Value: retailPrice }
    },
    LineItem: [
      { Value: submissionID,    Label: 'Submission ID' },
      { Value: rangingBannerID, Label: 'Banner ID' },
      { Value: retailPrice,     Label: 'Retail Price' },
      { Value: margin,          Label: 'Margin' },
      { Value: promoPrice,      Label: 'Promo Price' },
      { Value: hasPromoFunding, Label: 'Promo Funding' },
      { Value: promoDetails,    Label: 'Promo Details' },
      { Value: promoFreq,       Label: 'Promo Freq' }
    ]
  }
  entity Prices as projection on esp.Prices;

  /* -------------------- Cost Details ------------------------------------- */
  @UI: {
    HeaderInfo: {
      TypeName: 'Cost Detail',
      TypeNamePlural: 'Cost Details',
      Title: { Value: firstCostPrice }
    },
    LineItem: [
      { Value: submissionID,        Label: 'Submission ID' },
      { Value: firstCostPrice,      Label: 'First Cost Price' },
      { Value: offInvoiceDealVal,   Label: 'Off Invoice $' },
      { Value: offInvoiceDealValPer,Label: 'Off Invoice %' },
      { Value: miscDealVal,         Label: 'Misc $' },
      { Value: miscDealValPer,      Label: 'Misc %' },
      { Value: freightValue,        Label: 'Freight $' },
      { Value: freightValuePer,     Label: 'Freight %' },
      { Value: miscChargeValue,     Label: 'Misc Charge $' },
      { Value: miscChargeValuePer,  Label: 'Misc Charge %' },
      { Value: deferredDeal,        Label: 'Deferred $' },
      { Value: deferredDealPer,     Label: 'Deferred %' }
    ]
  }
  entity costDetails as projection on esp.CostDetails;

  /* -------------------- CDS Details -------------------------------------- */
  @UI: {
    HeaderInfo: {
      TypeName: 'CDS Detail',
      TypeNamePlural: 'CDS Details',
      Title: { Value: cdsRegoNumber }
    },
    LineItem: [
      { Value: submissionID,  Label: 'Submission ID' },
      { Value: cdsApplicable, Label: 'CDS Applicable' },
      { Value: cdsState,      Label: 'CDS States' },
      { Value: serviceCost,   Label: 'Service Cost' },
      { Value: cdsRegoNumber, Label: 'Rego Number' }
    ]
  }
  entity cdsDetails as projection on esp.CDSDetails;

  /* ----------------------------------------------------------------------- */
  /* OPTION 1: Product (show ONLY Product fields, no blobs)                  */
  /* ----------------------------------------------------------------------- */
  @UI: {
    HeaderInfo: {
      TypeName: 'Product',
      TypeNamePlural: 'Products',
      Title: { Value: productID }   // Adjust if you have a productName field
    },
    LineItem: [
      { Value: productID, Label: 'Product ID' },
       { Value: productBrand, Label: 'Brand' },
        { Value: category, Label: 'Category' },
         { Value: subCategory, Label: 'Sub Category' },
         { Value: productDescription, Label: 'Description' },
          { Value: stateOrigin, Label: 'State' }
    ]
  }
  entity Product as projection on esp.Products;

  
  /* -------------------- Attachments & Notes ------------------------------ */
  entity Attachments     as projection on esp.Attachments;
  entity SubmissionNotes as projection on esp.SubmissionNotes;

  /* -------------------- Action endpoint (unchanged) ---------------------- */
  @path: '/uploadBulk'
  @upload
  action uploadBulk();
}

