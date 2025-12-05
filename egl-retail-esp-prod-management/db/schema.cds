namespace esp.productsubmission;

entity Suppliers {
 key supplierID : String;
 abn            : String(11);
 description    : String;
 supplierNumber : Integer;
 subRange       : String;
 // 1:N supplier to many contacts
 contacts       : Composition of many Contacts on contacts.supplierID = supplierID;
 // 1:1 supllier to one submission
 submission     : Association to Submissions on submission.supplierID = supplierID;
}
entity Contacts {
 key contactID  : UUID;
 //fk for supplier
 supplierID     : String;
 supplier       : Association to Suppliers on supplierID = supplier.supplierID;
 //fk for submission
 submissionID   : UUID;
 submission     : Association to Submissions on submissionID = submission.submissionID;
 countryCode    : String;
 email          : String;
 firstName      : String;
 lastName       : String;
 phoneNumber    : String;
}

entity Submissions {
 key submissionID     : UUID;
 // 1:1 product
 productID            : UUID;
 product              : Association to Products on productID = product.productID;
 assignedTo           : String;
 assignedWorkstream   : String;
 //1:1 contact
 contactID            : UUID;
 contact              : Association to Contacts on contactID = contact.contactID;
 // 1: 1 supplier
 supplierID           : String;
 supplier             : Association to Suppliers on supplierID = supplier.supplierID;
 dateCreated          : Timestamp; 
 dateInfoProvided     : Timestamp;
 dateLive             : Timestamp;
 dateMadeSuccessful   : Timestamp;
 deliveryInstruction  : String;
 fbe                  : Boolean;
 hasConsideredStm     : Boolean;
 productDeleteStm     : Boolean;
 rangingBanner        : String;
 sampleStatus         : String;
 stockAvailability    : Date;
 submissionDescriptions: String;
 submissionReason      : String;
 subrange             : String;
 unitsStoreWeekBWS       : Integer;
 unitsStoreWeekDM      : Integer;
 // 1:n added
costDetails : Composition of many CostDetails on costDetails.submission = $self;
cdsDetails : Composition of many CDSDetails on cdsDetails.submission = $self;
packSizes : Composition of many PackSizes on packSizes.submission = $self;
attachments : Composition of many Attachments on attachments.submission = $self;
submissionNotes : Composition of many SubmissionNotes on submissionNotes.submission = $self;

}

entity Products {
 key productID           : UUID;
 alcoholvolume    : Double;
 category         : String;
 cdsApplicable    : Boolean;
 cdsCostModel     : String;
 containerType    : String;
 costQualifier    : Integer;
 countryOrigin    : String;
 currency         : String;
 dsdViability     : String;
 goodsLocation    : String;
 hasCiderWet      : Boolean;
 hasStateCost     : Boolean;
 hiPalletConfig   : Integer;
 isDangerous      : Boolean;
 isHazardous      : Boolean;
 licenseBrewed    : Boolean;
 maxShelfLife     : Integer;
 minShelfLife     : Integer;
 netLUC           : Decimal(10,2);
 orderUnit        : Integer;
 packMaterialType : String;
 productAge       : Integer;
 productBrand     : String;
 productDescription : String;
 productHasGtin    : Boolean;
 productNumber     : Integer;
 promoDetails      : String;
 promoFreq         : String;
 segment           : String;
 smarticle         : Integer;
 stateOrigin       : String;
 stdDrinks         : Integer;
 subCategory       : String;
 supplierRefCode   : String;
 tiPalletConfig    : Integer;
 volume            : Decimal;
 volumeUoM         : String;
 wineRegion        : String;
 wineSubRegion     : String;
 wineVarietal      : String;
 wineVintage       : String;
}

entity CostDetails {
 key stateID          : String;
 key submissionID     : UUID;
 submission           : Association to Submissions on submissionID = submission.submissionID;
 costState            : String;
 deferredDeal         : Decimal;
 deferredDealPer      : Decimal;
 firstCostPrice       : Decimal(10,2);
 freightValue         : Decimal(10,2);
 freightValuePer      : Decimal;
 miscChangeValue      : Decimal(10,2);
 miscChargeValuePer   : Decimal;
 miscDealVal          :  Decimal;
 miscDealValPer       :  Decimal;
 offInvoiceDealVal    : Decimal;
 offInvoiceDealValPer : String;

}

entity CDSDetails {
 key stateID        : String;
 key submissionID   : UUID;
 submission         : Association to Submissions on submissionID = submission.submissionID;
 cdsActDsSupplied   : Decimal;
 cdsActSalesOrg     : String;
 cdsRegNumber       : String;
 cdsServiceCost     : Decimal(10,2);
 cdsState           : String;
}

entity PackSizes {
 key packSizeID   : UUID;
 key submissionID : UUID;
 submission       : Association to Submissions on submissionID = submission.submissionID;
 gtin             : String;
 hasGtin          : Boolean;
 height           : Integer;
 length           : Integer;
 overMaxWeight    : Boolean;
 size             : Integer;
 width            : Integer;
 weight           : Double;
 prices           : Composition of many Prices on prices.packSize =$self;
}

entity Prices {
 key packSizeID           : UUID;
 key rangingBannerID      : String;
 packSize                 : Association to PackSizes on packSizeID = packSize.packSizeID ;
 hasPromoFunding         : Boolean;
 proposedPromo            : Decimal(10,2);
 proposedMargin           : Decimal(5,2);
 retailPrice              : Decimal(10,2);
}

entity Attachments {
 key attachmentID : UUID;
 key submissionID : String;
 submission       : Association to Submissions on submissionID = submission.submissionID;
 attachment       : LargeString;
}

entity SubmissionNotes {
 key noteID       : UUID;
 key submissionID : UUID;
 submission       : Association to Submissions on submissionID = submission.submissionID;
 type             : String enum { external; internal; };
 creator          : String;
 note             : String;
}
entity Categories {
    key ID                  : UUID;
        categoryCode        : String(5);
        categoryDescription : String(100);
        subCategories       : Composition of many SubCategories
                                  on subCategories.category = $self;
}
entity SubCategories {
    key ID                     : UUID;
        subCategoryCode        : String(5);
        subCategoryDescription : String(100);
        category               : Association to Categories;
}
 