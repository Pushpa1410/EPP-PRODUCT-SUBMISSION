using esp.productsubmission as esp from '../db/schema';

service SubmitSinglesrv  {  
   @odata.draft.enabled: true entity Submissions as projection on esp.Submissions;
   entity Suppliers    as projection on esp.Suppliers;
   entity Contacts     as projection on esp.Contacts;
   entity Product  as projection on esp.Products;
   entity costDetails as projection on esp.CostDetails;
   entity cdsDetails as projection on esp.CDSDetails;
   entity PackSizes as projection on esp.PackSizes;
   entity Prices as projection on esp.Prices;
   entity Attachments as projection on esp.Attachments;
   entity SubmissionNotes as projection on esp.SubmissionNotes;
   entity Categories as projection on esp.Categories;
   entity SubCategories as projection on esp.SubCategories;
}