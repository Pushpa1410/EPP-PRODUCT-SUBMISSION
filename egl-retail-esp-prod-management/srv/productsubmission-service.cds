using { esp.productsubmission as db } from '../db/schema';

service ProductSubmissionService {

  @Capabilities.InsertRestrictions.Insertable  : true
  @Capabilities.UpdateRestrictions.Updatable   : true
  @Capabilities.DeleteRestrictions.Deletable   : true

  entity ProductSubmissions
    @odata.draft.enabled
    as projection on db.Submissions {

      // Key
      key submissionID               as SubmissionID,

      // --- Fields for List Report & Filters ---
      product.productDescription     as ProductName,
      product.category               as Category,
      product.subCategory            as SubCategory,
      sampleStatus                   as Status,
      submissionReason               as ActionRequired,
      assignedWorkstream             as Workstream,
      dateCreated                    as SubmitDate
  };
}
