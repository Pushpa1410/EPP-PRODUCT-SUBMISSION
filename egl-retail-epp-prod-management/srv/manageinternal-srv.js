
// srv/manageinternal-srv.js
const cds = require('@sap/cds');

module.exports = (srv) => {

  // Validate on draftActivate
  srv.before('draftActivate', 'Submissions', async (req) => {
    // Load the current draft row so we validate server-side values (not relying on UI payload)
    const { submissionID } = req.params || req.data || {};
    const row = await cds.tx(req).run(
      SELECT.one.from('esp.productsubmission.Submissions')
        .where({ submissionID, IsActiveEntity: false })
    );

    if (!row) return; // nothing to validate

    const missing = [];

    // --- Submissions level mandatory fields (adjust to your CDS) ---
    const mustHave = [
      'category','subCategory','segment','productBrand',
      'countryOrigin','stateOrigin',
      'volume','volumeUoM','containerType',
      'orderUnit','netLUC','currency',
      'maxShelfLife','tiPalletConfig','packMaterialType','hiPalletConfig',
      // include any others your CDS marks mandatory
    ];

    for (const f of mustHave) {
      if (row[f] == null || row[f] === '') missing.push(`Submissions/${f}`);
    }

    // --- PackSizes (to-many) – validate at least one with dimensions ---
    const packSizes = await cds.tx(req).run(
      SELECT.from('esp.productsubmission.PackSizes')
        .where({ submission_submissionID: submissionID, IsActiveEntity: false })
    );
    if (!packSizes || packSizes.length === 0) {
      missing.push('packSizes'); // no rows at all
    } else {
      const p0 = packSizes[0]; // validate first row; iterate all if needed
      ['height','width','length','weight'].forEach(dim => {
        if (p0[dim] == null || p0[dim] === '') missing.push(`packSizes/${dim}`);
      });
      // If hasGtin === true, GTIN must be provided
      if (p0.hasGtin === true && (!p0.gtin || String(p0.gtin).trim() === '')) {
        missing.push('packSizes/gtin');
      }
    }

    // --- Prices (to-many) – validate required price fields ---
    const prices = await cds.tx(req).run(
      SELECT.from('esp.productsubmission.Prices')
        .where({ submission_submissionID: submissionID, IsActiveEntity: false })
    );
    if (!prices || prices.length === 0) {
      missing.push('prices'); // no rows
    } else {
      const pr0 = prices[0];
      if (pr0.rangingBannerID == null || pr0.rangingBannerID === '')
        missing.push('prices/rangingBannerID');
      if (pr0.retailPrice == null || pr0.retailPrice === '')
        missing.push('prices/retailPrice');
      if (pr0.proposedMargin == null || pr0.proposedMargin === '')
        missing.push('prices/proposedMargin');
      // if promoFreq is mandatory in your UI/CDS:
      // if (!pr0.promoFreq) missing.push('prices/promoFreq');
    }

    // Return a targeted, user-friendly error
    if (missing.length) {
      // Target the first missing field so FE highlights it
      const first = missing[0];
      req.error(400, `Please provide: ${missing.join(', ')}`, { target: first });
    }
  });

};
