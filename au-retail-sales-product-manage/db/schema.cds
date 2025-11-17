namespace esp.productsubmission;

entity Suppliers {
 key supplierID : String;
 abn            : String;
 description    : String;
 number         : String;
 contacts       : Composition of many Contacts;
}
entity Contacts {
 key contactID  : String;
 parent         : Association to Suppliers;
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
 banner               : String;
 cmNotes              : String;
 contact              : Association to Contacts;
 supplier             : Association to Suppliers;
 dateCreated          : DateTime;
 dateLive             : DateTime;
 deliveryInstruction  : String;
 fbe                  : Boolean;
 hasConsideredStm     : Boolean;
 productDeleteStm     : Boolean;
 reason               : String;
 referenceCode        : String;
 sampleStatus         : String;
 stockAvailability    : String;
 subrange             : String;
 unitsStoreWeek       : Integer;
 // 1:n added
 products             : Composition of many Products;
 costDetails          : Composition of many CostDetails;
 cdsDetails           : Composition of many CDSDetails;
 packSizes            : Composition of many PackSizes;
 attachments          : Composition of many Attachments;
 internalNotes        : Composition of many SubmissionInternalNotes;
 externalNotes        : Composition of many SubmissionExternalNotes;
}

entity Products {
 key ID           : UUID;
 parent           : Association to Submissions;
 brand            : String;
 category         : String;
 description      : String;
 netLUC           : Decimal(10,2);
 originCountry    : String;
 originState      : String;
 currency         : String;
}

entity CostDetails {
 key submissionID : String;
 key stateID      : String;
 parent           : Association to Submissions;
 deferred         : Boolean;
 deferredPer      : String;
 firstCost        : Decimal(10,2);
 freight          : Decimal(10,2);
 freightPer       : String;
 misc             : Decimal(10,2);
 miscPer          : String;
 offInvoice       : Decimal(10,2);
 offInvoicePer    : String;
 state            : String;
}

entity CDSDetails {
 key submissionID : String;
 key stateID      : String;
 parent           : Association to Submissions;
 actDsSupplied    : Boolean;
 actSalesOrg      : String;
 regoNumber       : String;
 serviceCost      : Decimal(10,2);
 state            : String;
}

entity PackSizes {
 key packSizeID   : String;
 parent           : Association to Submissions;
 gtin             : String;
 hasGtin          : Boolean;
 height           : Decimal(10,2);
 length           : Decimal(10,2);
 overMaxWeight    : Boolean;
 size             : String;
 width            : Decimal(10,2);
 weight           : Decimal(10,2);

 prices           : Composition of many Prices;
}

entity Prices {
 key priceID      : UUID;
 parent           : Association to PackSizes;
 bannerID         : String;
 hasPromo         : Boolean;
 margin           : Decimal(5,2);
 promoPrice       : Decimal(10,2);
 retailPrice      : Decimal(10,2);
}

entity Attachments {
 key attachmentID : UUID;
 parent           : Association to Submissions;
 attachment       : LargeString;
}

entity SubmissionInternalNotes {
 key noteID       : UUID;
 parent           : Association to Submissions;
 creator          : String;
 note             : String;
}
entity SubmissionExternalNotes {
 key noteID       : UUID;
 parent           : Association to Submissions;
 creator          : String;
 note             : String;
}