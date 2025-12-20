using { esp.productsubmission as db } from '../db/schema';

service ProductSubmissionService {

  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.UpdateRestrictions.Updatable  : true
  @Capabilities.DeleteRestrictions.Deletable : false

//  entity ProductSubmissions as projection on db.Submissions;
 entity Suppliers    as projection on db.Suppliers;
   entity Contacts     as projection on db.Contacts;
   entity Product  as projection on db.Products;
   entity costDetails as projection on db.CostDetails;
   entity cdsDetails as projection on db.CDSDetails;
   entity PackSizes as projection on db.PackSizes;
   entity Prices as projection on db.Prices;
   entity Attachments as projection on db.Attachments;
   entity SubmissionNotes as projection on db.SubmissionNotes;
   entity Categories as projection on db.Categories;
   entity SubCategories as projection on db.SubCategories;
   entity Country as projection on db.Country;
   entity State as projection on db.State;
   entity Segment as projection on db.Segment;
   entity Vintage as projection on db.Vintage;
   entity WineVarietal as projection on db.WineVarietal;
   entity VolumeUOM as projection on db.VolumeUOM;
   entity ContainerPack as projection on db.ContainerPack;
   entity ProductComponent as projection on db.ProductComponent;
   entity Currency as projection on db.Currency;
   entity Business as projection on db.Business;
   entity SubmissionReason as projection on db.SubmissionReason;
  entity ProductSubmissions
    @odata.draft.enabled
    as projection on db.Submissions 
    {
      // Key
      key submissionID               as SubmissionID,
      // --- Fields for List Report & Filters ---
      product.productDescription     as ProductName,
      product.category               as Category,
      product.subCategory            as SubCategory,
      product.alcoholvolume          as alcoholvolume,
      costDetails.stateID as stateID,
      rangingBanner  as rangingBanner,
      status                   as Status,
      submissionReason               as ActionRequired,
      assignedWorkstream             as Workstream,
      dateCreated                    as SubmitDate,
      fbe as fbe,
      supplier.abn as abn,
      supplier.description    as description,
      supplier.supplierNumber as supplierNumber,
      supplier.subRange as subRange,
      contact.countryCode as countryCode,
       contact.email as email,  
       contact.firstName  as firstName, 
       contact.lastName  as lastName,  
       contact.phoneNumber  as phoneNumber,
       product.cdsApplicable as cdsApplicable,   
       product.cdsCostModel  as cdsCostModel,    
       product.containerType as containerType,     
       product.costQualifier as costQualifier,     
       product.countryOrigin as countryOrigin,     
       product.currency   as currency,       
       product.dsdViability   as dsdViability,   
       product.goodsLocation    as goodsLocation,  
       product.hasCiderWet  as hasCiderWet,     
       product.hasStateCost as hasStateCost,      
       product.hiPalletConfig  as hiPalletConfig,  
       product.isDangerous     as isDangerous,   
       product.isHazardous as isHazardous,      
       product.licenseBrewed  as licenseBrewed, 
       product.maxShelfLife as maxShelfLife,      
       product.minShelfLife as minShelfLife,    
       product.netLUC as netLUC,          
       product.orderUnit as orderUnit,         
       product.packMaterialType as packMaterialType, 
       product.productAge as productAge,   
       product.productBrand as  productBrand, 
       product.productHasGtin as productHasGtin,     
       product.productNumber  as productNumber,   
       product.promoDetails   as promoDetails, 
       product.promoFreq  as promoFreq,         
       product.segment  as segment,          
       product.smarticle as smarticle,         
       product.stateOrigin as stateOrigin,       
       product.stdDrinks as stdDrinks,         
       product.supplierRefCode as supplierRefCode,   
       product.tiPalletConfig as tiPalletConfig,    
       product.volume as volume,            
       product.volumeUoM as volumeUoM,        
       product.wineRegion  as wineRegion,       
       product.wineSubRegion as wineSubRegion,      
       product.wineVarietal as wineVarietal,     
       product.wineVintage as wineVintage,
      costDetails.costState as costState,           
       costDetails.deferredDeal as deferredDeal,     
       costDetails.deferredDealPer as deferredDealPer, 
       costDetails.firstCostPrice  as firstCostPrice,    
       costDetails.freightValue    as freightValue,     
       costDetails.freightValuePer  as freightValuePer,    
       costDetails.miscChangeValue   as miscChangeValue,   
       costDetails.miscChargeValuePer as miscChargeValuePer,  
       costDetails.miscDealVal    as miscDealVal,      
       costDetails.miscDealValPer   as miscChargeValPer,   
       costDetails.offInvoiceDealVal   as offInvoiceDealVal, 
       costDetails.offInvoiceDealValPer as offInvoiceDealValPer,
       cdsDetails.cdsActDsSupplied as cdsActDsSupplied,
       cdsDetails.cdsActSalesOrg  as cdsActSalesOrg,
       cdsDetails.cdsRegNumber as  cdsRegNumber,
       cdsDetails.cdsServiceCost as cdsServiceCost,
       cdsDetails.cdsState  as   cdsState,  
        packSizes.gtin   as gtin, 
       packSizes.hasGtin  as hasGtin,   
       packSizes.height    as height,   
       packSizes.length  as length,      
       packSizes.overMaxWeight as overMaxWeight,
       packSizes.size as size,     
       packSizes.width as width,       
       packSizes.weight as weight,  
       packSizes.prices.hasPromoFunding as  hasPromoFunding,
      
  };
  
  // ==========================================================
  //  Unbound actions for header buttons (3 actions only)
  //  (Behavior will be implemented in productsubmission-service.js)
  // ==========================================================

  @Common.Label : 'Create a Request'
  action createRequest(SubmissionID : UUID)
    returns ProductSubmissions;

  @Common.Label : 'Withdraw'
  action withdraw(SubmissionID : UUID)
    returns ProductSubmissions;

  @Common.Label : 'Submit'
  action submit(SubmissionID : UUID)
    returns ProductSubmissions;
}
