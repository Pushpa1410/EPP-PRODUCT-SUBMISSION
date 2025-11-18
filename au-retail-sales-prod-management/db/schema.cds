namespace esp.productsubmission;

entity Suppliers {
 key supplierID : String;
 abn            : String(11);
 description    : String;
 supplierNumber : Integer;
 subRange       : String;
 contacts       : Composition of many Contacts on contacts.contact =$self;
}
entity Contacts {
 key contactID  : String;
 contact        : Association to Suppliers;
 key supplierID : String;
 countryCode    : String;
 email          : String;
 firstName      : String;
 lastName       : String;
 phoneNumber    : String;
}

entity Submissions {
 key submissionID     : String;
 assignedTo           : String;
 assignedWorkstream   : String;
 contactID            : String;
 supplierID           : String;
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
 products             : Composition of many Products on products.submission =$self;
costDetails : Composition of many CostDetails on costDetails.submission = $self;
cdsDetails : Composition of many CDSDetails on cdsDetails.submission = $self;
packSizes : Composition of many PackSizes on packSizes.submission = $self;
attachments : Composition of many Attachments on attachments.submission = $self;
internalNotes : Composition of many SubmissionInternalNotes on internalNotes.submission = $self;
externalNotes : Composition of many SubmissionExternalNotes on externalNotes.submission = $self;
}

entity Products {
 key ID           : UUID;
 submission       : Association to Submissions;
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
 licenceBrewed    : Boolean;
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
 key submissionID   : String;
 key stateID          : String;
 costState            : String;
 submission           : Association to Submissions;
 deferredDeal         : Decimal;
 deferredDealPer      : Decimal;
 firstCostPrice       : Decimal(10,2);
 freightValue         : Decimal(10,2);
 freightValuePer      : Decimal;
 miscChangeValue      : Decimal(10,2);
 miscChargeValuePer   : String;
 miscDealVal          :  Decimal;
 miscDealValPer       :  Decimal;
 offInvoiceDealVal    : Decimal;
 offInvoiceDealValPer : String;

}

entity CDSDetails {
 key submissionID   : String;
 submission         : Association to Submissions;
 cdsActDsSupplied   : Decimal;
 cdsActSalesOrg     : String;
 cdsRegNumber       : String;
 cdsServiceCost     : Decimal(10,2);
 cdsState           : String;
}

entity PackSizes {
 key packSizeID   : String;
 key submissionID : String;
 submission:Association to Submissions;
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
 key packSizeID : String;
 key rangingBannerID      : String;
 packSize         : Association to PackSizes ;
 bannerID         : String;
 hasPromoFounding         : Boolean;
 proposedPromo       : Decimal(10,2);
 proposedMargin           : Decimal(5,2);
 retailPrice      : Decimal(10,2);
}

entity Attachments {
 key attachmentID : UUID;
 submission       :Association to Submissions;
 key submissionID : String;
 attachment       : LargeString;
}

entity SubmissionInternalNotes {
 key noteID       : UUID;
 key submissionID : String;
 submission       :Association to Submissions;
 creator          : String;
 note             : String;
}
entity SubmissionExternalNotes {
 key noteID       : UUID;
 key submissionID : String;
 submission       :Association to Submissions;
 creator          : String;
 note             : String;
}