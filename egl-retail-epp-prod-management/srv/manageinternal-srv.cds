using esp.productsubmission as esp from '../db/schema';

service ManageInternal {
   @odata.draft.enabled: true entity Submissions as projection on esp.Submissions;
   entity Suppliers    as projection on esp.Suppliers;
   entity Contacts     as projection on esp.Contacts;
   entity Product      as projection on esp.Products;
   entity costDetails as projection on esp.CostDetails;
   entity cdsDetails as projection on esp.CDSDetails;
   entity PackSizes as projection on esp.PackSizes;
   entity Prices as projection on esp.Prices;
   entity Attachments as projection on esp.Attachments;
   entity SubmissionNotes as projection on esp.SubmissionNotes; 
   entity Categories as projection on esp.Categories;
   entity SubCategories as projection on esp.SubCategories;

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

   










