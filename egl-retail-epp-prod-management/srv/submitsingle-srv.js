
// srv/productsubmission-service.js
// Ensure Status = 'SUBMITTED' and SubmitDate = current UTC timestamp
// for ProductSubmissions during draft creation and final save.

const cds = require('@sap/cds');

module.exports = cds.service.impl(async (srv) => {
  // Bind only to your service (good hygiene if multiple services exist)
  if (srv.name !== 'SubmitSinglesrv') return;

  const ENTITY = 'Submissions';

  // Helper to set defaults using projection alias names
  const setDefaults = (req) => {
    req.data.Status = 'SUBMITTED';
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

});
