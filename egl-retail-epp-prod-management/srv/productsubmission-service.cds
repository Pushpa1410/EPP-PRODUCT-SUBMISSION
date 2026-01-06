using { esp.productsubmission as db } from '../db/schema';

service ProductSubmissionService {

  @Capabilities.InsertRestrictions.Insertable : true
  @Capabilities.UpdateRestrictions.Updatable  : true
  @Capabilities.DeleteRestrictions.Deletable : true

//  entity ProductSubmissions as projection on db.Submissions;
   entity Suppliers    as projection on db.Suppliers;
   entity Contacts     as projection on db.Contacts;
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
   entity Statuses as projection on db.Statuses;
  entity ProductSubmissions
    @odata.draft.enabled
    as projection on db.Submissions 
    {
      // Key
      key submissionID               as SubmissionID,
      // --- Fields for List Report & Filters ---
      productDescription     as ProductName,
      category               as Category,
      subCategory            as SubCategory,
      alcoholvolume          as alcoholvolume,
      costDetails.stateID as stateID,
      rangingBanner  as rangingBanner,
      status                   as Status,
      submissionReason               as ActionRequired,
      assignedWorkstream             as Workstream,
      dateCreated                    as SubmitDate,
      fbe as fbe,
      supplier.abn as abn,
      supplier.description    as description,
      supplierID as supplierID,
      supplier.supplierNumber as supplierNumber,
      supplier.subRange as subRange,
      // countryCode as countryCode,
      //  email as email,  
      //  firstName  as firstName, 
      //  lastName  as lastName,  
      //  phoneNumber  as phoneNumber,
       cdsApplicable as cdsApplicable,   
       cdsCostModel  as cdsCostModel,    
       containerType as containerType,     
       costQualifier as costQualifier,     
       countryOrigin as countryOrigin,     
       currency   as currency,       
       dsdViability   as dsdViability,   
       goodsLocation    as goodsLocation,  
       hasCiderWet  as hasCiderWet,     
       hasStateCost as hasStateCost,      
       hiPalletConfig  as hiPalletConfig,  
       isDangerous     as isDangerous,   
       isHazardous as isHazardous,      
       licenseBrewed  as licenseBrewed, 
       maxShelfLife as maxShelfLife,      
       minShelfLife as minShelfLife,    
       netLUC as netLUC,          
       orderUnit as orderUnit,         
       packMaterialType as packMaterialType, 
       productAge as productAge,   
       productBrand as  productBrand, 
       productHasGtin as productHasGtin,     
       productNumber  as productNumber,   
       promoDetails   as promoDetails, 
       promoFreq  as promoFreq,     
      packSizes as packSizes,    
       segment  as segment,          
       smarticle as smarticle,         
       stateOrigin as stateOrigin,       
       stdDrinks as stdDrinks,         
       supplierRefCode as supplierRefCode,   
       tiPalletConfig as tiPalletConfig,    
       volume as volume,            
       volumeUoM as volumeUoM,        
       wineRegion  as wineRegion,       
       wineSubRegion as wineSubRegion,      
       wineVarietal as wineVarietal,     
       wineVintage as wineVintage,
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
       stockAvailability as stockAvailability ,
       submissionReason  as submissionReason ,
       productDeleteStm  as productDeleteStm ,
      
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
  action submit()
    returns ProductSubmissions;
}
