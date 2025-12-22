using esp.productsubmission as db from '../db/schema';

service ManageInternal {
  
entity Submissions @odata.draft.enabled
    as projection on db.Submissions;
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

  action assignedTo(submissionID : String) returns Boolean;
  action approveSubmission(submissionID : String) returns Boolean;
  action rejectSubmission(submissionID : String) returns Boolean;
  action withdrawSubmission(submissionID : String) returns Boolean;
  action RequestSample(submissionID : String) returns Boolean;
  action restartSubmission(submissionID : String) returns Boolean;
  action finaliseSubmission(submissionID : String) returns Boolean;
   
}

/*.............
entity Submissions as projection on esp.Submissions actions {
    action createTravelByTemplate();
    action reject();
    action accept();
    
  };
/*-------------------
annotate ManageInternal.Submissions with @UI : {
LineItem : [
    { $Type  : 'UI.DataFieldForAction',
      Action : 'Manageinternal.Approve',
      Label  : 'Approve'  ,
      Inline : true },
        {
            $Type : 'UI.DataField',
            Value : submissionID,
        },
        {
            $Type : 'UI.DataField',
            Value : product.productDescription,
            Label : 'Product Name',
        },
  ]
};

   ..............*/



