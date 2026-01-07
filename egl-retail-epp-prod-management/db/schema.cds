namespace esp.productsubmission;
using { managed } from '@sap/cds/common';

// type Status : String(20) enum {
//   New        = 'New';
//   Submitted  = 'Submitted';
//   InReview   = 'InReview';
//   Approved   = 'Approved';
//   Rejected   = 'Rejected';
  
// }
entity Statuses{
    key status : String(100);  
}

entity Suppliers {
    key supplierID     : UUID;
        abn            : String(11);
        description    : String @mandatory;
        supplierNumber : Integer;
        subRange       : String;
        //Currently not in use consider for future use
        // contacts       : Composition of many Contacts
        //                  on contacts.supplier = $self;
        // 1:N supplier to many contacts
        // contacts       : Composition of many Contacts
        //                      on contacts.supplierID = supplierID;
        // 1:1 supllier to one submission
        // submission     : Composition of many Submissions
        //                      on submission.supplierID = supplierID;
}

entity Contacts {
    key contactID    : UUID;
        //fk for supplier
        // supplierID   : UUID;
        // supplier     : Association to Suppliers
        //                    on supplierID = supplier.supplierID;
        //fk for submission
        // submissionID : UUID;
        // submission   : Association to Submissions
        //                    on submissionID = submission.submissionID;/
        // supplier      : Association to Suppliers;
        countryCode  : String @readonly;
        email        : String @readonly;
        firstName    : String(40) @readonly;
        lastName     : String(40) @readonly;
        phoneNumber  : String @readonly;
}

entity Submissions:managed{
    key submissionID           : UUID;
        // 1:1 product
        // productID              : UUID;
        // product                : Composition of many Products
        //                              on productID = product.productID;
        assignedTo             : String(255);
        // assignedWorkstream     : String;
        //1:1 contact
        // contactID              : UUID;
        // contact                : Composition of many Contacts
        //                              on contactID = contact.contactID;
        // 1: 1 supplier
        supplierID             : String;
         supplier         : Association to Suppliers;
        // supplier               : Composition of many Suppliers
        //                              on supplierID = supplier.supplierID;
        dateCreated            : Timestamp;
       // createdby              : String;
        dateInfoProvided       : Timestamp;
        dateLive               : Timestamp;
        dateMadeSuccessful     : Timestamp;
        deliveryInstruction    : String;
        fbe                    : Boolean;
        hasConsideredStm       : Boolean;
        productDeleteStm       : String @mandatory;
        rangingBanner          : String @mandatory;//Code List
        sampleStatus           : String;//code list
        stockAvailability      : Date @mandatory;
        submissionDescriptions : String(75);
        submissionReason       : String;//Code  List
        subrange               : String;
        unitsStoreWeekBWS      : Integer;
        unitsStoreWeekDM       : Integer;
        status : String(100);
        actionRequired: String;
        // 1:n added
        costDetails            : Composition of many CostDetails
                                     on costDetails.submission = $self;
        cdsDetails             : Composition of many CDSDetails
                                     on cdsDetails.submission = $self;
        packSizes              : Composition of many PackSizes
                                     on packSizes.submission = $self;
        attachments            : Composition of many Attachments
                                     on attachments.submission = $self;
        submissionNotes        : Composition of many SubmissionNotes
                                     on submissionNotes.submission = $self;
      assignedWorkstream : String;
        alcoholvolume      : Double;
        category           : String @mandatory;//Code List
        cdsApplicable      : Boolean;
        cdsCostModel       : String;//Code List
        containerType      : String  @mandatory;//Code List
        costQualifier      : Integer;
        countryOrigin      : String @mandatory;//Code List
        currency           : String @mandatory;//Code List
        dsdViability       : String @mandatory;
        goodsLocation      : String;
        hasCiderWet        : Boolean;
        hasStateCost       : Boolean;
        hiPalletConfig     : Integer @mandatory;
        isDangerous        : Boolean;
        isHazardous        : Boolean;
        licenseBrewed      : Boolean;
        maxShelfLife       : Integer @mandatory;
        minShelfLife       : Integer;
        netLUC             : Decimal(10, 2)  @mandatory;
        orderUnit          : Integer @mandatory;
        packMaterialType   : String @mandatory;
        productAge         : Integer;
        productBrand       : String(40) @mandatory;
        productDescription : String;
        productHasGtin     : Boolean;
        productNumber      : Integer;
        promoDetails       : String;
        promoFreq          : String;
        segment            : String @mandatory;
        smarticle          : Integer;
        stateOrigin        : String @mandatory;
        stdDrinks          : Integer;
        subCategory        : String @mandatory;
        supplierRefCode    : String;
        tiPalletConfig     : Integer @mandatory;
        volume             : Decimal  @mandatory;
        volumeUoM          : String  @mandatory;
        wineRegion         : String;
        wineSubRegion      : String;
        wineVarietal       : String @mandatory;
        wineVintage        : String @mandatory;
        stateFieldControl  : Integer;
        Progress           : Integer;       
}

entity CostDetails:managed {
    key stateID              : UUID;
    //key submissionID         : UUID;
     submission    : Association to Submissions not null;
        // submission           : Association to Submissions
        //                            on submissionID = submission.submissionID;
        costState            : String;
        deferredDeal         : Decimal;
        deferredDealPer      : Decimal;
        firstCostPrice       : Decimal(10, 2);
        freightValue         : Decimal(10, 2);
        freightValuePer      : Decimal;
        miscChangeValue      : Decimal(10, 2);
        miscChargeValuePer   : Decimal;
        miscDealVal          : Decimal;
        miscDealValPer       : Decimal;
        offInvoiceDealVal    : Decimal;
        offInvoiceDealValPer : String;

}

entity CDSDetails:managed {
    key stateID          : UUID;
     submission    : Association to Submissions not null;
   // key submissionID     : UUID;
        // submission       : Association to Submissions
        //                        on submissionID = submission.submissionID;
        cdsActDsSupplied : Decimal;
        cdsActSalesOrg   : String;
        cdsRegNumber     : String;
        cdsServiceCost   : Decimal(10, 2);
        cdsState         : String;
}

entity PackSizes: managed{
    key packSizeID    : UUID;
    // key submissionID  : UUID;
        submission    : Association to Submissions not null;
        productType   : String;                     
        gtin          : String;
        hasGtin       : Boolean;
        height        : Integer  @mandatory;
        length        : Integer @mandatory;
        overMaxWeight : Boolean;
        size          : Integer;
        width         : Integer  @mandatory;
        weight        : Double  @mandatory;
        prices        : Composition of many Prices
                            on prices.packSize = $self;
}

entity Prices:managed {
    key priceID      : UUID;
    key rangingBannerID : UUID;
      //submission    : Association to Submissions not null;
        packSize        : Association to PackSizes not null;
                            //   on packSizeID = packSize.packSizeID;
        hasPromoFunding : Boolean;
        proposedPromo   : Decimal(10, 2);
        proposedMargin  : Decimal(5, 2);
        retailPrice     : Decimal(10, 2);
        promoFreq       : String(40);
}

entity Attachments:managed {
    key attachmentID : UUID;
    //key submissionID : UUID;
     submission    : Association to Submissions not null;
        // submission   : Association to Submissions
        //                    on submissionID = submission.submissionID;
        attachment   : LargeString;
}

entity SubmissionNotes:managed {
    key noteID       : UUID;
     submission    : Association to Submissions not null;
    //key submissionID : UUID;
        // submission   : Association to Submissions
        //                    on submissionID = submission.submissionID;
        type         : String enum {
            external;
            internal;
        };
        creator      : String;
        note         : String;
}

entity Categories {
     key categoryCode        : String(5);
        categoryDescription : String(100);
        subCategories       : Composition of many SubCategories
                                  on subCategories.category = $self;
}

entity SubCategories {
     key categoryCode           : String(10);
       key subCategoryCode        : String(5);
        subCategoryDescription : String(100);
        category               : Association to Categories;
}

entity Country {
    key ID : String(5);
    countryCode        : String(5);
    countryDescription : String(100);
        

}

entity State {
       key stateCode        : String(5);
        stateDescription : String(100);
        countryCode        : String(5);
}
entity Segment {
      key  segmentCode        : String(10);
        segmentDescription : String(100);
}
entity Vintage {
       key vintageCode        : String(5);
        vintageDescription : String(100);
}
entity WineVarietal {
      key  wineVarietalCode        : String(5);
        wineVarietalDescription : String(100);
} 
entity VolumeUOM {
      key  volumeUOMCode        : String(5);
        volumeUOMDescription : String(100);
}  
entity ContainerPack {
       key containerPackCode        : String(5);
        containerPackDescription : String(100);
} 
entity ProductComponent{
      key  productComponentCode        : String(5);
        productComponentDesc : String(100);
} 
entity Currency{
      key  currencyCode        : String(5);
        currencyDesc : String(100);
}
entity Business{
      key  businessCode        : String(5);
        businessDesc : String(100);
} 
entity  SubmissionReason{
       key submissionReason       : String(100)
} 
entity ActionsRequired{
  key actions : String;
}
entity WineRegion {
        key wineRegion : String;
}

entity WineSubRegion {
        key wineSubRegion : String;       
}