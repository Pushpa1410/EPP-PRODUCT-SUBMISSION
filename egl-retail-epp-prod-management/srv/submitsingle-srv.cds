using esp.productsubmission as esp from '../db/schema';

service SubmitSinglesrv  {  
   @odata.draft.enabled
   entity Submissions as projection on esp.Submissions;
   entity Suppliers    as projection on esp.Suppliers;
   entity Contacts     as projection on esp.Contacts;
   entity costDetails as projection on esp.CostDetails;
   entity cdsDetails as projection on esp.CDSDetails;
   entity PackSizes as projection on esp.PackSizes;
   entity Prices as projection on esp.Prices;
   entity Attachments as projection on esp.Attachments;
   entity SubmissionNotes as projection on esp.SubmissionNotes;
   entity Categories as projection on esp.Categories;
   entity SubCategories as projection on esp.SubCategories;
   entity Country as projection on esp.Country;
   entity State as projection on esp.State;
   entity Segment as projection on esp.Segment;
   entity Vintage as projection on esp.Vintage;
   entity WineVarietal as projection on esp.WineVarietal;
   entity VolumeUOM as projection on esp.VolumeUOM;
   entity ContainerPack as projection on esp.ContainerPack;
   entity ProductComponent as projection on esp.ProductComponent;
   entity Currency as projection on esp.Currency;
   entity Business as projection on esp.Business;
   entity SubmissionReason as projection on esp.SubmissionReason;
   entity WineRegion  as projection on esp.WineRegion;
   entity WineSubRegion  as projection on esp.WineSubRegion;
}
