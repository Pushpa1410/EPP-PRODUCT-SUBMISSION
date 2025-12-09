namespace esp.productsubmission;

type Status : String(20) enum {
  New        = 'New';
  Submitted  = 'Submitted';
  InReview   = 'InReview';
  Approved   = 'Approved';
  Rejected   = 'Rejected';
  
}

entity Suppliers {
    key supplierID     : String;
        abn            : String(11);
        description    : String;
        supplierNumber : Integer;
        subRange       : String;
        // 1:N supplier to many contacts
        contacts       : Composition of many Contacts
                             on contacts.supplierID = supplierID;
        // 1:1 supllier to one submission
        submission     : Association to Submissions
                             on submission.supplierID = supplierID;
        


 

}

entity Contacts {
    key contactID    : UUID;
        //fk for supplier
        supplierID   : String;
        supplier     : Association to Suppliers
                           on supplierID = supplier.supplierID;
        //fk for submission
        submissionID : UUID;
        submission   : Association to Submissions
                           on submissionID = submission.submissionID;
        countryCode  : String;
        email        : String;
        firstName    : String;
        lastName     : String;
        phoneNumber  : String;
}

entity Submissions {
    key submissionID           : UUID;
        // 1:1 product
        productID              : UUID;
        product                : Association to Products
                                     on productID = product.productID;
        assignedTo             : String;
        assignedWorkstream     : String;
        //1:1 contact
        contactID              : UUID;
        contact                : Association to Contacts
                                     on contactID = contact.contactID;
        // 1: 1 supplier
        supplierID             : String;
        supplier               : Association to Suppliers
                                     on supplierID = supplier.supplierID;
        dateCreated            : Timestamp;
        dateInfoProvided       : Timestamp;
        dateLive               : Timestamp;
        dateMadeSuccessful     : Timestamp;
        deliveryInstruction    : String;
        fbe                    : Boolean;
        hasConsideredStm       : Boolean;
        productDeleteStm       : String @mandatory;
        rangingBanner          : String @mandatory;
        sampleStatus           : String;
        stockAvailability      : Date @mandatory;
        submissionDescriptions : String(75) @mandatory;
        submissionReason       : String;
        subrange               : String;
        unitsStoreWeekBWS      : Integer;
        unitsStoreWeekDM       : Integer;
        status               : Status;  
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
      

}

entity Products {
    key productID          : UUID;
        alcoholvolume      : Double;
        category           : String @mandatory;
        cdsApplicable      : Boolean;
        cdsCostModel       : String;
        containerType      : String  @mandatory;
        costQualifier      : Integer;
        countryOrigin      : String @mandatory;
        currency           : String @mandatory;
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
}

entity CostDetails {
    key stateID              : String;
    key submissionID         : UUID;
        submission           : Association to Submissions
                                   on submissionID = submission.submissionID;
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

entity CDSDetails {
    key stateID          : String;
    key submissionID     : UUID;
        submission       : Association to Submissions
                               on submissionID = submission.submissionID;
        cdsActDsSupplied : Decimal;
        cdsActSalesOrg   : String;
        cdsRegNumber     : String;
        cdsServiceCost   : Decimal(10, 2);
        cdsState         : String;
}

entity PackSizes {
    key packSizeID    : UUID;
    key submissionID  : UUID;
        submission    : Association to Submissions
                            on submissionID = submission.submissionID;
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

entity Prices {
    key packSizeID      : UUID;
    key rangingBannerID : String;
        packSize        : Association to PackSizes
                              on packSizeID = packSize.packSizeID;
        hasPromoFunding : Boolean @mandatory;
        proposedPromo   : Decimal(10, 2);
        proposedMargin  : Decimal(5, 2);
        retailPrice     : Decimal(10, 2);
        promoFreq       : String(40);
}

entity Attachments {
    key attachmentID : UUID;
    key submissionID : String;
        submission   : Association to Submissions
                           on submissionID = submission.submissionID;
        attachment   : LargeString;
}

entity SubmissionNotes {
    key noteID       : UUID;
    key submissionID : UUID;
        submission   : Association to Submissions
                           on submissionID = submission.submissionID;
        type         : String enum {
            external;
            internal;
        };
        creator      : String;
        note         : String;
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

entity Country {
    key ID                 : UUID;
        countryCode        : String(5);
        countryDescription : String(100);
}

entity State {
    key ID               : UUID;
        stateCode        : String(5);
        stateDescription : String(100);
        country          : Association to Country;
}
entity Segment {
    key ID               : UUID;
        segmentCode        : String(10);
        segmentDescription : String(100);
}
entity Vintage {
    key ID               : UUID;
        vintageCode        : String(5);
        vintageDescription : String(100);
}
entity WineVarietal {
    key ID               : UUID;
        wineVarietalCode        : String(5);
        wineVarietalDescription : String(100);
} 
entity VolumeUOM {
    key ID               : UUID;
        volumeUOMCode        : String(5);
        volumeUOMDescription : String(100);
}  
entity ContainerPack {
    key ID               : UUID;
        containerPackCode        : String(5);
        containerPackDescription : String(100);
} 
entity ProductComponent{
    key ID               : UUID;
        productComponentCode        : String(5);
        productComponentDesc : String(100);
} 
entity Currency{
    key ID               : UUID;
        currencyCode        : String(5);
        currencyDesc : String(100);
} 
entity Business{
    key ID               : UUID;
        businessCode        : String(5);
        businessDesc : String(100);
} 
entity  SubmissionReason{
    key ID               : UUID;
        submissionReason       : String(100)
} 
