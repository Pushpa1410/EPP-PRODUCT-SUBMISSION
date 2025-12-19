const cds = require('@sap/cds');

module.exports = async function () {
  const { Submissions } = this.entities;

  const _fetchSubmission = async (tx, submissionID) => {
    if (!submissionID) throw new Error('Parameter "submissionID" is required');
    const row = await tx.read(Submissions, submissionID);
    if (!row) throw new Error(`Submission not found: ${submissionID}`);
    return row;
  };

 
  const _updateSubmission = async (tx, submissionID, data) => {
    const affected = await tx.update(Submissions, submissionID).set(data);
    if (!affected) throw new Error(`No rows updated for submissionID: ${submissionID}`);
  };

 
  this.on('approveSubmission', async (req) => {
    const { submissionID } = req.data || {};
    const tx = cds.tx(req);
    try {
      await _fetchSubmission(tx, submissionID);
      await _updateSubmission(tx, submissionID, { status: 'Approved' });
      req.info(`Approved submission ${submissionID}`);
      return true;
    } catch (err) {
      req.error(400, err.message);
      return false;
    }
  });

  this.on('rejectSubmission', async (req) => {
    const { submissionID } = req.data || {};
    const tx = cds.tx(req);
    try {
      await _fetchSubmission(tx, submissionID);
      await _updateSubmission(tx, submissionID, { status: 'Rejected' });
      req.info(`Rejected submission ${submissionID}`);
      return true;
    } catch (err) {
      req.error(400, err.message);
      return false;
    }
  });

  
  this.on('withdrawSubmission', async (req) => {
    const { submissionID } = req.data || {};
    const tx = cds.tx(req);
    try {
      await _fetchSubmission(tx, submissionID);
      await _updateSubmission(tx, submissionID, { status: 'Withdrawn' });
      req.info(`Withdrew submission ${submissionID}`);
      return true;
    } catch (err) {
      req.error(400, err.message);
      return false;
    }
  });

 
  this.on('RequestSample', async (req) => {
    const { submissionID } = req.data || {};
    const tx = cds.tx(req);
    try {
      await _fetchSubmission(tx, submissionID);
      await _updateSubmission(tx, submissionID, { sampleStatus: 'Requested' });
      req.info(`Requested sample for submission ${submissionID}`);
      return true;
    } catch (err) {
      req.error(400, err.message);
      return false;
    }
  });

 
  this.on('restartSubmission', async (req) => {
    const { submissionID } = req.data || {};
    const tx = cds.tx(req);
    try {
      await _fetchSubmission(tx, submissionID);
      await _updateSubmission(tx, submissionID, { status: 'InReview' });
      req.info(`Restarted submission ${submissionID}`);
      return true;
    } catch (err) {
      req.error(400, err.message);
      return false;
    }
  });

 
  this.on('finaliseSubmission', async (req) => {
    const { submissionID } = req.data || {};
    const tx = cds.tx(req);
    try {
      await _fetchSubmission(tx, submissionID);
      await _updateSubmission(tx, submissionID, {
        status: 'Approved',
        dateLive: new Date()
      });
      req.info(`Finalised submission ${submissionID}`);
      return true;
    } catch (err) {
      req.error(400, err.message);
      return false;
    }
  });

  
  this.on('assignedTo', async (req) => {
    const { submissionID /*, assignee*/ } = req.data || {};
    const tx = cds.tx(req);
    try {
      await _fetchSubmission(tx, submissionID);
      // If assignee is intended, uncomment CDS param and set assignedTo: assignee
      await _updateSubmission(tx, submissionID, { assignedTo: req.user?.id || 'System' });
      req.info(`Assigned submission ${submissionID} to ${req.user?.id || 'System'}`);
      return true;
    } catch (err) {
      req.error(400, err.message);
      return false;
    }
   });
  }