
// srv/productsubmission-service.js
// Ensure Status = 'SUBMITTED' and SubmitDate = current UTC timestamp
// for ProductSubmissions during draft creation and final save.

const cds = require('@sap/cds');

module.exports = cds.service.impl(async (srv) => {
  // Bind only to your service (good hygiene if multiple services exist)
  if (srv.name !== 'ProductSubmissionService') return;

  const ENTITY = 'ProductSubmissions';

  // Helper to set defaults using projection alias names
  const setDefaults = (req) => {
    req.data.Status = 'Submitted';
    req.data.SubmitDate = new Date().toISOString();
    req.data.Workstream = 'Placeholder'
    // ISO UTC, valid for CDS Timestamp
  };

  // 1) When user opens the Create form (draft instance is created)
  srv.before('NEW', ENTITY, (req) => {
    setDefaults(req);
  });

  // 2) When the draft is activated / final row inserted
  srv.before('CREATE', ENTITY, (req) => {
    setDefaults(req);
  });

  // 3) (Optional) Protect SubmitDate from being changed later
  //    If you want dateCreated immutable after creation, uncomment:
  // srv.before('UPDATE', ENTITY, (req) => {
  //   if ('SubmitDate' in req.data) delete req.data.SubmitDate;
  // });

  // 4) (Optional) If your "Submit" header action should also force Status & date
  //    Implement the unbound action defined in service.cds:
  // srv.on('submit', async (req) => {
  //   const { SubmissionID } = req.data;
  //   const now = new Date().toISOString();
  //   await UPDATE(ENTITY)
  //     .set({ Status: 'SUBMITTED', SubmitDate: now })
  //     .where({ SubmissionID });
  //   const updated = await SELECT.one.from(ENTITY).where({ SubmissionID });
  //   return updated;
  // });
});
