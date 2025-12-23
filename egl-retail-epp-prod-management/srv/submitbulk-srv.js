import cds from "@sap/cds";
import multer from "multer";
// import * as XLSX from "xlsx";
import ExcelJS from "exceljs";
import { v4 as uuidv4 } from "uuid";
const upload = multer();
const { INSERT, SELECT } = cds.ql;
const bannerAliasToID = {
  "bws": "BWS_MASTER_ID",
  "dan murphy's": "DM_MASTER_ID"
};

// ---------- Helpers ----------
function getUserId(req) {
  // CAP request context is available if this route is behind Approuter/XSUAA
  // Fallbacks are only for local/dev testing.
  return (
    req.user?.id ||
    req.authInfo?.getEmail?.() ||
    req.headers['x-user-id'] ||
    'anonymous'
  );
}
async function assertSubmissionOwner(tx, submissionID, userId) {
  const row = await tx.run(
    SELECT.one
      .from('esp.productsubmission.Submissions')
      .columns('createdBy')
      .where({ submissionID })
  );

  if (!row) {
    const e = new Error('Submission not found');
    e.statusCode = 404;
    throw e;
  }
  if (row.createdBy !== userId) {
    const e = new Error('Forbidden: not your submission');
    e.statusCode = 403;
    throw e;
  }
}
function addRowError(rowErrors, row, message, type = 'validation') {
  if (!row) return;
  if (!message) return;
  rowErrors.push({ row, type, message });
}
function addSkip(skippedFields, fieldName, entity, reason, value, columnIndex) {
  skippedFields.push({
    field: fieldName,
    entity,
    reason,            // 'mapped_but_blank' | 'validation_failed' | 'row_error_prevented_insert' | 'db_error'
    value: value ?? null,
    columnIndex: Number.isFinite(columnIndex) ? columnIndex : undefined
  });
}

// ---------- Header → Entity Mapping ----------
const headerMapping = {
  // Suppliers
  supplierNumber: { field: "supplierNumber", entity: "Suppliers" },
  abn:            { field: "abn",            entity: "Suppliers" },
  description:    { field: "description",    entity: "Suppliers" },
  firstName:      { field: "firstName",      entity: "Suppliers" },
  lastName:       { field: "lastName",       entity: "Suppliers" },
  subRange:       { field: "subRange",       entity: "Suppliers" },

  // Contacts
  countryCode: { field: "countryCode", entity: "Contacts" },
  phoneNumber: { field: "phoneNumber", entity: "Contacts" },
  email:       { field: "email",       entity: "Contacts" },
  // Submissions (core)

// === Submissions (only fields that actually exist in esp.Submissions) ===
submissionDescriptions: { field: "submissionDescriptions", entity: "Submissions" }, // was submissionDescription
rangingBanner:          { field: "rangingBanner",          entity: "Submissions" },
submissionReason:       { field: "submissionReason",       entity: "Submissions" },
stockAvailability:      { field: "stockAvailability",      entity: "Submissions" },
fbe:                    { field: "fbe",                    entity: "Submissions" },
hasConsideredStm:       { field: "hasConsideredStm",       entity: "Submissions" },
productDeleteStm:       { field: "productDeleteStm",       entity: "Submissions" },

// Products
productBrand:      { field: "productBrand",     entity: "Submissions" },
category:          { field: "category",         entity: "Submissions" },
subCategory:       { field: "subCategory",      entity: "Submissions" },
segment:           { field: "segment",          entity: "Submissions" },

countryOrigin:     { field: "countryOrigin",    entity: "Submissions" },
stateOrigin:       { field: "stateOrigin",      entity: "Submissions" },

wineVarietal:      { field: "wineVarietal",     entity: "Submissions" },
wineRegion:        { field: "wineRegion",       entity: "Submissions" },
wineSubRegion:     { field: "wineSubRegion",    entity: "Submissions" },
wineVintage:       { field: "wineVintage",      entity: "Submissions" },

productAge:        { field: "productAge",       entity: "Submissions" },
licenseBrewed:     { field: "licenseBrewed",    entity: "Submissions" },
// hasCiderWet:       { field: "hasCiderWet",      entity: "Submissions" }, // was hasCiderWET

productDescription:{ field: "productDescription",entity: "Submissions" },

volume:            { field: "volume",           entity: "Submissions" },
volumeUoM:         { field: "volumeUoM",        entity: "Submissions" },
alcoholvolume:     { field: "alcoholvolume",    entity: "Submissions" }, // was alcoholVolume
stdDrinks:         { field: "stdDrinks",        entity: "Submissions" },
containerType:     { field: "containerType",    entity: "Submissions" },

orderUnit:         { field: "orderUnit",        entity: "Submissions" },
netLUC:            { field: "netLUC",           entity: "Submissions" }, // moved from Submissions
currency:          { field: "currency",         entity: "Submissions" },

dsdViability:      { field: "dsdViability",     entity: "Submissions" },
supplierRefCode:   { field: "supplierRefCode",  entity: "Submissions" },
goodsLocation:     { field: "goodsLocation",    entity: "Submissions" },
maxShelfLife:      { field: "maxShelfLife",     entity: "Submissions" },
isHazardous:       { field: "isHazardous",      entity: "Submissions" },
isDangerous:       { field: "isDangerous",      entity: "Submissions" },
packMaterialType:  { field: "packMaterialType", entity: "Submissions" },
tiPalletConfig:    { field: "tiPalletConfig",   entity: "Submissions" },
hiPalletConfig:    { field: "hiPalletConfig",   entity: "Submissions" },

// (Optional—present in your schema)
cdsApplicable:     { field: "cdsApplicable",    entity: "Submissions" },
cdsCostModel:      { field: "cdsCostModel",     entity: "Submissions" },

// (Optional—promo meta in Submissions per your schema)
promoDetails:      { field: "promoDetails",     entity: "Submissions" },
promoFreq:         { field: "promoFreq",        entity: "Submissions" },

  // PackSizes  
  cdsCostModel: { field: "cdsCostModel", entity: "PackSizes" },
  hasGtin:      { field: "hasGtin",      entity: "PackSizes" },
  Gtin:         { field: "Gtin",         entity: "PackSizes" },
  size:         { field: "size",         entity: "PackSizes" },
  height:       { field: "height",       entity: "PackSizes" },
  width:        { field: "width",        entity: "PackSizes" },
  length:       { field: "length",       entity: "PackSizes" },
  weight:       { field: "weight",       entity: "PackSizes" },

  // CostDetails 
  firstCostPrice:       { field: "firstCostPrice",       entity: "CostDetails" },
  hasStateCosts:        { field: "hasStateCosts",        entity: "CostDetails" },
  offInvoiceDealVal:    { field: "offInvoiceDealVal",    entity: "CostDetails" },
  offInvoiceDealValPer: { field: "offInvoiceDealValPer", entity: "CostDetails" },
  miscDealVal:          { field: "miscDealVal",          entity: "CostDetails" },
  miscDealValPer:       { field: "miscDealValPer",       entity: "CostDetails" },
  freightValue:         { field: "freightValue",         entity: "CostDetails" },
  freightValuePer:      { field: "freightValuePer",      entity: "CostDetails" },
  miscChargeValue:      { field: "miscChargeValue",      entity: "CostDetails" },
  miscChargeValuePer:   { field: "miscChargeValuePer",   entity: "CostDetails" },
  deferredDeal:         { field: "deferredDeal",         entity: "CostDetails" },
  deferredDealPer:      { field: "deferredDealPer",      entity: "CostDetails" },

  // Prices
  hasPromoFunding: { field: "hasPromoFunding", entity: "Prices" },
  promoDetails:    { field: "promoDetails",    entity: "Prices" },
  promoFreq:       { field: "promoFreq",       entity: "Prices" },
  retailPrice:     { field: "retailPrice",     entity: "Prices" },
  margin:          { field: "margin",          entity: "Prices" },
  promoPrice:      { field: "promoPrice",      entity: "Prices" },

  // CDSDetails 
  cdsActDsDSupplied: { field: "cdsActDsDSupplied", entity: "CDSDetails" },
  cdsApplicable:     { field: "cdsApplicable",     entity: "CDSDetails" },
  cdsState:          { field: "cdsState",          entity: "CDSDetails" },
  serviceCost:       { field: "serviceCost",       entity: "CDSDetails" },
  cdsRegoNumber:     { field: "cdsRegoNumber",     entity: "CDSDetails" },
  // If present in your sheet, you can add:
  // cdsActSalesOrg:    { field: "cdsActSalesOrg",    entity: "CDSDetails" },
};

// ---------- Utilities ----------
function normalizeStr(s) {
  return String(s || '')
    .trim()
    .replace(/\s+/g, ' ')
    .toLowerCase();
}
function cleanHeader(raw) {
  if (raw == null) return '';
  return String(raw).trim().replace(/\u00A0/g, ' '); // remove non-breaking spaces
}
function buildNameToIDMap(masterRows) {
  const map = {};
  for (const r of masterRows || []) {
    const label = normalizeStr(r.name || r.bannerName || r.title || r.Label || r.Banner);
    const id = r.ID || r.id || r.bannerID;
    if (label && id) map[label] = id;
  }
  return map;
}
function extractBannerIDs(rangingBannerStr, nameToID) {
  if (!rangingBannerStr) return [];
  const s = normalizeStr(rangingBannerStr)
    .replace(/\s*-\s*\d+/g, '') // remove " - 123" suffixes if present
    .replace(/;/g, ',');        // unify separators
  const parts = s.split(',').map(p => p.trim()).filter(Boolean);
  const ids = new Set();
  for (const p of parts) {
    // Exact match
    if (nameToID[p]) { ids.add(nameToID[p]); continue; }
    // Partial contains match
    for (const name in nameToID) {
      if (p.includes(name)) ids.add(nameToID[name]);
    }
    // Alias fallbacks
    if (p.includes('bws') && bannerAliasToID['bws']) {
      ids.add(bannerAliasToID['bws']);
    }
    if ((p.includes('dan') || p.includes('murphy')) && bannerAliasToID["dan murphy's"]) {
      ids.add(bannerAliasToID["dan murphy's"]);
    }
  }
  return Array.from(ids).filter(Boolean);
}

// ---------- Validation helpers & schema ----------
const LISTS = {
  Category: new Set(['WINE','BEER','PREMIX','SPIRITS','CIDER','OTHER']),
  Country: new Set(['Australia','New Zealand','France','Italy','USA']),
  StateAU: new Set(['NSW','VIC','QLD','SA','WA','TAS','ACT','NT']),
  Vessel: new Set(['Bottle','Can','Keg']),
  Currency: new Set(['AUD','NZD','USD','EUR']),
  ContainerPack: new Set(['Glass','Aluminium','PET']),
  CostModel: new Set(['Explicit','OnInvoice']),
  CategoryList: new Set([
    'BEER', 'GLASS SPIRITS', 'COMPLEMENTARY', 'WINE', 'CIDER', 'PREMIX DRINKS'
  ]),
  SubCategory: new Set([
    'CHAMPAGNE', 'ROSE WINE', 'SPARKLING WINE', 'FORTIFIED WINES', 'WHITE WINE',
    'RED WINE', 'CASK WINE', 'LOW ALCOHOL WINE', 'NO ALCOHOL WINE',
    'PREMIUM BEER INTERNATIONAL', 'PREMIUM BEER AUSTRALIAN', 'STOUT'
  ]),
  State: new Set([
    'Australian Capital Territory','New South Wales','Northern Territory','Queensland',
    'South Australia','Tasmania','Victoria','Western Australia','Multiple States'
  ]),
  Country: new Set([
    'Australia','Afghanistan','Akrotiri','Albania','Algeria','American Samoa','Andorra',
    'Angola','Anguilla','Antarctica','Antigua and Barbuda','Argentina','Armenia','Aruba',
    // ... continues with all 257 countries from your sheet
  ]),
  Segment: new Set([
    'RED - CABERNET SAUVIGNON','Blend','RED - SHIRAZ','Agiorgitiko','RED - MERLOT & MERLOT BLENDS',
    // ... all 17 segments
  ]),
  wineVarietal: new Set([
    'Abruzzo','Aconcagua Costa','Ajaccio','Multiple Vintages','No','Yes', // etc.
    // ... all 119 varietals
  ]),
  wineRegion: new Set([
    'Aconcagua Valley','Adelaide Hills','Albany','Alexandra', // ...
    // ... all 211 regions
  ]),
  wineSubRegion: new Set([
    'Non Vintage','EA \\ Each','Other','Albariño','Ahr', // ...
    // ... all 266 sub-regions
  ]),
  wineVintage: new Set([
    '2026.0','2025.0','2024.0','2023.0','2022.0', /* ... down to 1910.0 */
  ]),
  licenseBrewed: new Set(['Yes', 'No']),
  hasCiderWET: new Set(['Yes', 'No']),
  Attachments: new Set(['Yes', 'No']),
  'Submission Deck': new Set(['Yes', 'No']),
  volumeUoM: new Set(['ML \\ Millilitres','G \\ Grams','EA \\ Each']),
  hasGtin: new Set(['Yes', 'No']),
  containerType: new Set(['Bottle', 'Can', 'Other']),
  currency: new Set([
    'AUD \\ Australian Dollar','NZD \\ New Zealand Dollars','USD \\ United States Dollar',
    'GBP \\ British Pound','EUR \\ European Euro','CAD \\ Canadian Dollar',
    'CHF \\ Swiss Franc','CNY \\ Chinese Renminbi','SGD \\ Singapore Dollar',
    'THB \\ Thailand Baht','ZAR \\ South African Rand'
  ]),
  rangingBanner: new Set(['BWS','Dan Murphys','BWS & Dans']),
  submissionReason: new Set(['Next Available Range Review','Local Ranging Only','Seasonal/ Job Buy','Vendor Changeover']),
  packMaterialType: new Set([
    '01-Aluminium','02-Glass-Clear','03-PET-Clear','04-Steel','05-LPB-Liquid Paper Brd',
    '06-HDPE-HiDnstyPlyethyl','07-Other Plastics','08-Other Materials','09-PET-Coloured',
    '10-Glass-Coloured'
  ]),
  cdsCostModel: new Set(['On-Invoice (ZCDO)', 'Deferred (ZCDD)']),

};

const inSet = (set, val) => {
  const s = String(val || '');
  return set.has(s) || set.has(s.toUpperCase());
};
const isDate = v => !isNaN(new Date(v).getTime());
const normalize = s => String(s || '').trim().toLowerCase();
const toBool = v => {
  if (typeof v === 'boolean') return v;
  if (v == null) return false;
  const s = String(v).trim().toLowerCase();
  return ['y','yes','true','t','1'].includes(s);
};

function requiresRetailPriceForBannerPack(entityData, priceRow) {
  const rb = normalize(entityData.Submissions?.rangingBanner || '');
  const soldEA  = !!entityData.PackSizes?.__soldAsEA;
  const soldMPK = !!entityData.PackSizes?.__soldAsMPK;
  const soldCAR = !!entityData.PackSizes?.__soldAsCAR;
  if (rb.includes('dan murphy') || rb.includes('dm')) return (soldEA || soldMPK || soldCAR);
  if (rb.includes('bws')) return (soldEA || soldMPK || soldCAR);
  return false;
}

// ---------- Validator with skipCollector ----------
function basicValidate(value, rule, fullObj, entityName, fieldName, entityContext, skipCollector) {
  const errors = [];
  const present = !(value === null || value === '' || typeof value === 'undefined');
  const required = rule.required || (rule.requiredIf && rule.requiredIf(entityContext, fullObj));

  if (required && !present) {
    errors.push(`${entityName}.${fieldName} is mandatory`);
    if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
    return errors;
  }
  if (!present) return errors;

  switch (rule.type) {
    case 'string': {
      const str = String(value);
      if (rule.minLen && str.trim().length < rule.minLen) {
        errors.push(`${entityName}.${fieldName} must be at least ${rule.minLen} characters`);
        if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
      }
      if (rule.maxLen && str.trim().length > rule.maxLen) {
        errors.push(`${entityName}.${fieldName} must be at most ${rule.maxLen} characters`);
        if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
      }
      if (rule.regex && !rule.regex.test(str)) {
        errors.push(rule.message || `${entityName}.${fieldName} has invalid format`);
        if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
      }
      if (rule.inList && rule.inList instanceof Set && !inSet(rule.inList, str)) {
        errors.push(`${entityName}.${fieldName} must be one of the allowed list values`);
        if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
      }
      break;
    }
    case 'number': {
      const num = typeof value === 'number' ? value : Number(value);
      if (Number.isNaN(num)) {
        errors.push(`${entityName}.${fieldName} must be a number`);
        if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
      }
      if (rule.min != null && num < rule.min) {
        errors.push(`${entityName}.${fieldName} must be ≥ ${rule.min}`);
        if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
      }
      if (rule.max != null && num > rule.max) {
        errors.push(`${entityName}.${fieldName} must be ≤ ${rule.max}`);
        if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
      }
      break;
    }
    case 'date': {
      if (!isDate(value)) {
        errors.push(`${entityName}.${fieldName} must be a valid date`);
        if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
      } else if (rule.gtToday) {
        const t = new Date(value).getTime();
        const today = new Date(); today.setHours(0,0,0,0);
        if (t <= today.getTime()) {
          errors.push(`${entityName}.${fieldName} must be later than today`);
          if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
        }
      }
      break;
    }
    case 'boolean': {
      if (typeof value !== 'boolean') {
        errors.push(`${entityName}.${fieldName} must be true/false`);
        if (skipCollector) addSkip(skipCollector, fieldName, entityName, 'validation_failed', value);
      }
      break;
    }
  }
  return errors;
}

function runEntityValidation(schema, entityName, obj, entityContext, skipCollector) {
  const rules = schema[entityName] || {};
  const errors = [];
  for (const field of Object.keys(rules)) {
    const rule = rules[field];
    errors.push(...basicValidate(obj[field], rule, obj, entityName, field, entityContext, skipCollector));
  }
  return errors;
}

function compoundValidations(entityData) {
  const errs = [];

  // category=WINE → varietal & region mandatory
  if (entityData.Submissions?.category === 'WINE') {
    if (!entityData.Submissions.wineVarietal) errs.push('Submissions.wineVarietal is mandatory for WINE');
    if (!entityData.Submissions.wineRegion)   errs.push('Submissions.wineRegion is mandatory for WINE');
  }

  // Pack sold → dims & weight required
  const soldEA  = !!entityData.PackSizes?.__soldAsEA;
  const soldMPK = !!entityData.PackSizes?.__soldAsMPK;
  const soldCAR = !!entityData.PackSizes?.__soldAsCAR;
  if (soldEA || soldMPK || soldCAR) {
    ['height','width','length','weight'].forEach(dim => {
      const v = entityData.PackSizes[dim];
      if (v == null || v === '') errs.push(`PackSizes.${dim} is mandatory when pack is sold as EA/MPK/CAR`);
    });
  }

  // GTIN rule when hasGtin=true
  if (entityData.PackSizes?.hasGtin === true) {
    const g = entityData.PackSizes?.Gtin;
    if (!g || String(g).length < 5 || String(g).length > 20)
      errs.push('PackSizes.Gtin must be 5–20 characters when hasGtin is TRUE');
  }

  // promoPrice ≤ listPrice (if listPrice present)
  for (const p of entityData.Prices || []) {
    const lp = Number(p.listPrice), pp = Number(p.promoPrice);
    if (!Number.isNaN(lp) && !Number.isNaN(pp) && pp > lp) {
      errs.push('Prices.promoPrice must be ≤ listPrice');
    }
  }

  // CDS rules when applicable
  if (entityData.PackSizes?.cdsApplicable === true) {
    if (!entityData.PackSizes?.cdsCostModel) errs.push('PackSizes.cdsCostModel is mandatory when CDS is applicable');

    const states = entityData.CDSDetails?.cdsState || entityData.Submissions?.cdsState;
    if (!states || !Array.isArray(states) || states.length === 0)
      errs.push('CDSDetails.cdsState must contain at least one state when CDS is applicable');

    if (entityData.CDSDetails?.serviceCost != null) {
      const sc = Number(entityData.CDSDetails.serviceCost);
      if (Number.isNaN(sc) || sc <= 0) errs.push('CDSDetails.serviceCost must be > 0 when provided');
    }
  }

  return errs;
}

const validationSchema = {
  // Suppliers: {
  //   supplierNumber: { requiredIf: d => !!d.supplierNumber, type: 'string', regex: /^[0-9]{10}$/, message: 'Supplier Number must be 10 digits' },
  //   abn:            { requiredIf: d => !!d.abn,            type: 'string', regex: /^[0-9]{11}$/, message: 'ABN must be 11 digits' },
  //   description:    { required: true, type: 'string', minLen: 2, maxLen: 200 }
  // },
  // Contacts: {
  //   email:       { required: true, type: 'string', regex: /^[^\s@]+@[^\s@]+\.[^\s@]+$/, message: 'Invalid email' },
  //   phoneNumber: { required: true, type: 'string', regex: /^[0-9+\-()\s]{7,15}$/, message: 'Phone must be up to 15 digits' },
  //   countryCode: { required: true, type: 'string' }
  // },
  Submissions: {
    // submissionDescriptions: { required: true, type: 'string', maxLen: 200 }, // from submissionDescription

    rangingBanner:    { required: true,  type: 'string', inList: LISTS.rangingBanner },
    submissionReason: { required: true,  type: 'string', inList: LISTS.submissionReason },
    // CDS mandatory (not in your original JSON):
    stockAvailability:     { required: true, type: 'date' },
    productDeleteStm:      { required: true, type: 'string' },
    // Optional fields you may include later if needed:
    // sampleStatus:        { required: false, type: 'string' },
    // deliveryInstruction: { required: false, type: 'string' },
    // hasConsideredStm:    { required: false, type: 'boolean' },
    // fbe:                 { required: false, type: 'boolean' },
  },

  Submissions: {
  // licenseBrewed:    { required: false, type: 'string', inList: LISTS.licenseBrewed },
  // hasCiderWET:      { required: false, type: 'string', inList: LISTS.hasCiderWET },
  packMaterialType: { required: false, type: 'string', inList: LISTS.packMaterialType },
  category:         { required: true,  type: 'string', inList: LISTS.CategoryList },
  subCategory:      { required: true,  type: 'string', inList: LISTS.SubCategory },
  segment:          { required: true,  type: 'string', inList: LISTS.Segment },
  countryOrigin:    { required: true,  type: 'string', inList: LISTS.Country },
  stateOrigin:      { required: true,  type: 'string', inList: LISTS.State },
  wineVarietal:     { required: false, type: 'string', inList: LISTS.wineVarietal },
  wineRegion:       { required: false, type: 'string', inList: LISTS.wineRegion },
  // wineSubRegion:    { required: false, type: 'string', inList: LISTS.wineSubRegion },
  wineVintage:      { required: false, type: 'string', inList: LISTS.wineVintage },
  // currency:         { required: true,  type: 'string', inList: LISTS.currency },
  productDescription: { required: false, type: 'string', maxLen: 1000 }, // client-side cap 1000 ok
    category:           { required: true, type: 'string', inList: LISTS.Category },
    subCategory:        { required: true, type: 'string' }, // TODO: drive list from Category
    segment:            { required: true, type: 'string' }, // TODO: drive list from SubCategory
    productBrand:       { required: true, type: 'string', maxLen: 40 },
    countryOrigin:      { required: true, type: 'string', inList: LISTS.Country },
    wineVarietal:       { required: true, type: 'string' }, // CDS says mandatory
    wineRegion:         { required: false, type: 'string' },
    wineVintage:        { required: true, type: 'string' }, // CDS mandatory
    volume:             { required: true, type: 'number', min: 0.001 }, // will persist to Decimal
    volumeUoM:          { required: true, type: 'string', inList: LISTS.VolumeUoM }, // NEW CDS mandatory
    // alcoholVolume:      { required: true, type: 'number', min: 0, max: 100 }, // map to alcoholvolume (Double)
    containerType:      { required: true, type: 'string', inList: LISTS.Vessel },
    orderUnit:          { required: true, type: 'integer', min: 1 }, // CDS expects Integer
    netLUC:             { required: true, type: 'number', min: 0.0001, decimals: 2 }, // enforce 2 dp
    // currency:           { required: true, type: 'string', inList: LISTS.Currency },
    dsdViability:       { required: true, type: 'string', inList: LISTS.DSDViability },
    hiPalletConfig:     { required: true, type: 'integer', min: 0 },
    tiPalletConfig:     { required: true, type: 'integer', min: 0 },
    maxShelfLife:       { required: true, type: 'integer', min: 0 },
    packMaterialType:   { required: true, type: 'string', inList: LISTS.PackMaterialType },
    stateOrigin:        { required: true, type: 'string', inList: LISTS.State },
    // Optional/derived fields you may add later:
    // cdsApplicable:     { required: false, type: 'boolean' },
    // cdsCostModel:      { required: false, type: 'string' },
    // productHasGtin:    { required: false, type: 'boolean' },
    // stdDrinks:         { required: false, type: 'integer' },
  },
  PackSizes: {
    hasGtin:          { required: true,  type: 'string', inList: LISTS.hasGtin },
    height:  { requiredIf: d => d.__soldAsEA || d.__soldAsMPK || d.__soldAsCAR, type: 'number', min: 0.001 },
    width:   { requiredIf: d => d.__soldAsEA || d.__soldAsMPK || d.__soldAsCAR, type: 'number', min: 0.001 },
    length:  { requiredIf: d => d.__soldAsEA || d.__soldAsMPK || d.__soldAsCAR, type: 'number', min: 0.001 },
    weight:  { requiredIf: d => d.__soldAsEA || d.__soldAsMPK || d.__soldAsCAR, type: 'number', min: 0.001 },
    size:    { requiredIf: d => d.__soldAsMPK || d.__soldAsCAR, type: 'number', min: 1 },
  },
  Prices: {
    promoPrice:      { required: false, type: 'number', min: 0 },
    retailPrice:     { requiredIf: (entityData, priceRow) => requiresRetailPriceForBannerPack(entityData, priceRow), type: 'number', min: 0.0001 },
    rangingBannerID: { required: true, type: 'string' },
  },
  CDSDetails: {
    stateID: { required: true, type: 'string' },
      cdsCostModel:     { required: false, type: 'string', inList: LISTS.cdsCostModel },
  // cdsState:         { required: false, type: 'string', inList: LISTS.State },
  }
};

// ---------- Service ----------
export default cds.service.impl(async function () {
  const app = cds.app;

    // -------------------- RLS for OData access --------------------
  // Applies to OData endpoints for UploadService/Submissions
  // External users will only see their own rows (createdBy = current user) and guessing other submission wont work
  this.before('READ', 'Submissions', (req) => {
    const userId = req.user?.id;
    if (!userId) return; // if no user (dev), do nothing

    // If internal/admin should bypass later, add:
    // if (req.user.is('Submission.DisplayAll')) return;

    req.query.where({ createdBy: userId });
  });

  // Block updates/deletes on submissions not created by the user
  this.before(['UPDATE', 'DELETE'], 'Submissions', async (req) => {
    const userId = req.user?.id;
    if (!userId) return req.reject(403);

    const submissionID =
      req.data?.submissionID;

    if (!submissionID) return req.reject(400, 'submissionID missing');

    const row = await SELECT.one
      .from('esp.productsubmission.Submissions')
      .columns('createdBy')
      .where({ submissionID });

    if (!row) return req.reject(404, 'Submission not found');
    if (row.createdBy !== userId) return req.reject(403, 'Forbidden');
  });

  app.post('/uploadBulk', upload.single('file'), async (req, res) => {
    const ownerUserId = getUserId(req);
    try {
      if (!req.file) return res.status(400).json({ error: 'No file uploaded' });

      // Parse Excel (exceljs)
      const buffer = req.file.buffer;
      const wb = new ExcelJS.Workbook();
      await wb.xlsx.load(buffer);

      // Log available sheet names
      console.log('Available sheets:', wb.worksheets.map(w => w.name));

      const worksheet = wb.getWorksheet('Updated Input Tab')

      if (!worksheet) {
        return res.status(400).json({ error: 'Updated Input Tab sheet not found' });
      }

      function normalizeCellValue(v) {
        if (v == null || v === '') return null;
        if (v instanceof Date) return v; // keep Date instances
        if (typeof v === 'object') {
          const anyV = v;
          if (anyV && anyV.text != null) return anyV.text;           // RichText/plain text
          if (anyV && anyV.result != null) return anyV.result;        // Formula result
          if (anyV && anyV.hyperlink && anyV.text != null) return anyV.text;
          return String(v);                                           // fallback stringify
        }
        return v; // number, string, boolean
      }

      // More robust 2D array builder
      function worksheetToArray(ws) {
        const rows = [];
        let globalMaxCol = ws.columnCount;

        // In case columnCount under-reports (merged/empty tails), probe rows:
        ws.eachRow({ includeEmpty: true }, (row) => {
          const probe = Math.max(
            ws.columnCount || 0,
            (row.values?.length || 1) - 1,       // row.values is 1-indexed; index 0 is empty
            row.cellCount || 0
          );
          if (probe > globalMaxCol) globalMaxCol = probe;
        });

        ws.eachRow({ includeEmpty: true }, (row) => {
          const arr = new Array(globalMaxCol).fill(null);
          for (let c = 1; c <= globalMaxCol; c++) {
            const cell = row.getCell(c);
            arr[c - 1] = normalizeCellValue(cell.value);
          }
          rows.push(arr);
        });

        return rows;
      }

      const sheetData = worksheetToArray(worksheet);
      console.log('Row count:', sheetData.length);
      console.log('First header row (index 6, i.e. Excel row 7):', sheetData[6]?.slice(9, 20));
      console.log('Header question row (index 8):', sheetData[8]?.slice(9, 20));

      // Template specifics
      const headerRowIndex = 6;        // Excel row 7 (Field Names)
      const headerQuestionRowIndex = 8; // Excel row 9 (Header Questions)
      const startDataRowIndex = 11;    // Excel row 12 (data)
      const startColIndex = 9;         // Column J

      /** Build headers from row 7: skip "-" and blanks; track their actual column indexes */
      const headers = [];
      const headerColIdx = [];
      const headerRow = sheetData[headerRowIndex] || [];
      for (let col = startColIndex; col < headerRow.length; col++) {
        const raw = headerRow[col];
        const header = cleanHeader(raw);
        if (!header || header === '-' || header === '--') continue;
        headers.push(header);
        headerColIdx.push(col);
      }

      /** Build header questions (optional enrichment) */
      const headerQuestionsMap = {};
      const questionRow = sheetData[headerQuestionRowIndex] || [];
      headers.forEach((fieldName, idx) => {
        const actualCol = headerColIdx[idx];
        const qRaw = questionRow[actualCol];
        const qText = qRaw == null ? '' : String(qRaw).trim();
        headerQuestionsMap[fieldName] = qText;
      });

      /** Helper: is entire row segment blank across real header columns */
      function isRowSegmentBlank(rowArr) {
        for (const col of headerColIdx) {
          const v = rowArr[col];
          if (v !== null && v !== '') return false;
        }
        return true;
      }

      /** Collect data rows → start at row 12 and stop at first fully blank row */
      const dataRows = [];
      for (let i = startDataRowIndex; i < sheetData.length; i++) {
        const row = sheetData[i] || [];
        if (isRowSegmentBlank(row)) break;
        const rowData = [];
        for (const col of headerColIdx) {
          rowData.push(row[col] ?? null);
        }
        dataRows.push(rowData);
      }

      /** Load banner master (optional) */
      let nameToID = {};
      try {
        const bannerMaster = await cds.run(SELECT.from('esp.productsubmission.RangingBanners'));
        nameToID = buildNameToIDMap(bannerMaster);
      } catch (e) {
        nameToID = {};
      }

      /** Transform to structured entries */
      const structuredData = [];
      for (const row of dataRows) {
        const entityData = {
          Suppliers: {},
          Contacts: {},
          Submissions: {},
          Submissions: {},
          PackSizes: {},
          CostDetails: {},
          Prices: [],
          CDSDetails: {}
        };

        const priceObj = {};
        const skippedFields = [];   // per-row skip collector

        headers.forEach((fieldName, idx) => {
          const actualCol = headerColIdx[idx];
          const value = row[idx];

          const mapping = headerMapping ? headerMapping[fieldName] : null;

          if (!mapping) {
            // Fallback: keep unmapped non-blank values in Submissions (not counted as "skipped")
            if (!(value === null || value === '')) {
              entityData.Submissions[fieldName] = value;
            } else {
              // Unmapped & blank → expose for visibility
              addSkip(skippedFields, fieldName, 'Unknown', 'mapped_but_blank', value, actualCol);
            }
            return;
          }

          // Mapped but blank → record skip
          if (value === null || value === '') {
            addSkip(skippedFields, fieldName, mapping.entity, 'mapped_but_blank', value, actualCol);
            return;
          }

          // Normal mapping
          const { entity, field } = mapping;
          if (entity === 'Prices') {
            priceObj[field] = value;
          } else {
            entityData[entity][field] = value;
          }
        });

        if (Object.keys(priceObj).length > 0) entityData.Prices.push(priceObj);

        // IDs & relationships
        const supplierID   = uuidv4();
        const submissionID = uuidv4();
        
        const contactID    = uuidv4();
        const packSizeID   = uuidv4();

        entityData.CDSDetails.stateID   = 'DEFAULT' + Math.random().toString(36).substring(2, 8);
        entityData.CostDetails.stateID  = 'DEFAULT' + Math.random().toString(36).substring(2, 8);
        entityData.Submissions.status   = 'Submitted';
        entityData.Submissions.dateCreated = new Date().toISOString().split('T')[0];
        entityData.Submissions.assignedWorkstream = 'Placeholder';

        entityData.Suppliers.supplierID         = supplierID;
        entityData.Submissions.submissionID     = submissionID;
        
              // -------------------- RLS stamp ownership --------------------
        entityData.Submissions.createdBy = ownerUserId;

        entityData.Submissions.supplierID       = supplierID;
        // entityData.Submissions.productID        = productID;
        // entityData.Submissions.productID           = productID;
        entityData.Contacts.contactID           = contactID;
        entityData.Contacts.supplierID          = supplierID;
        entityData.Contacts.submissionID        = submissionID;
        
entityData.PackSizes.submission_submissionID = submissionID;   // FK → Submissions
entityData.CostDetails.submission_submissionID = submissionID; // FK → Submissions
 entityData.CDSDetails.submission_submissionID = submissionID;  // FK → Submissions

        entityData.CDSDetails.submissionID      = submissionID;

        // Ensure rangingBannerID on Prices
        const bannerIDs = extractBannerIDs(entityData.Submissions.rangingBanner, nameToID);
        if (entityData.Prices && entityData.Prices.length > 0) {
          if (bannerIDs.length > 0) {
            // Expand one price row into multiple rows per banner ID
            entityData.Prices = bannerIDs.map(bid => ({
              ...entityData.Prices[0],
            
//  priceID: uuidv4(),                        // key (UUID)
   submission_submissionID: submissionID,    // FK → Submissions
   packSize_packSizeID: packSizeID,          // FK → PackSizes
   rangingBannerID: bid 

            }));
          } else {
            const defaultBannerID =
              Object.values(nameToID)[0] ||
              (bannerAliasToID ? bannerAliasToID['bws'] : undefined) ||
              (bannerAliasToID ? bannerAliasToID["dan murphy's"] : undefined) ||
              null;
            if (defaultBannerID) {
              entityData.Prices = entityData.Prices.map(p => ({
                ...p,
                submissionID,
                rangingBannerID: defaultBannerID
              }));
            } else {
              entityData.__error = 'Missing rangingBannerID';
            }
          }
        }

        // robust sold-as flags (Excel may provide strings)
        entityData.PackSizes.__soldAsEA  = toBool(entityData.Submissions?.soldEA);
        entityData.PackSizes.__soldAsMPK = toBool(entityData.Submissions?.soldMPK);
        entityData.PackSizes.__soldAsCAR = toBool(entityData.Submissions?.soldCAR);

        // Run schema validations per entity with full context (pass skip collector)
        let vErrors = []
          .concat(runEntityValidation(validationSchema, 'Suppliers',   entityData.Suppliers,   entityData, skippedFields))
          .concat(runEntityValidation(validationSchema, 'Contacts',    entityData.Contacts,    entityData, skippedFields))
          .concat(runEntityValidation(validationSchema, 'Submissions',    entityData.Submissions,    entityData, skippedFields))
          .concat(runEntityValidation(validationSchema, 'Submissions', entityData.Submissions, entityData, skippedFields))
          .concat(runEntityValidation(validationSchema, 'PackSizes',   entityData.PackSizes,   entityData, skippedFields))
          .concat(runEntityValidation(validationSchema, 'CDSDetails',  entityData.CDSDetails,  entityData, skippedFields))
          .concat((entityData.Prices || []).flatMap(p => runEntityValidation(validationSchema, 'Prices', p, entityData, skippedFields)));

        // Cross-field rules
        vErrors = vErrors.concat(compoundValidations(entityData));

        // ensure at least one price row exists
        if (!entityData.Prices || entityData.Prices.length === 0) {
          vErrors.push('Prices record is mandatory');
        }

        // attach errors to this row
        if (vErrors.length) {
          entityData.__error = (entityData.__error ? entityData.__error + '; ' : '') + vErrors.join('; ');
        }

        // attach skip collector
        entityData.__skippedFields = skippedFields;

        structuredData.push(entityData);
      }

      // ---- Inserts via per-row transactions with better logging & error reporting ----
      const rowErrors = [];
      const rowResults = [];

      for (let idx = 0; idx < structuredData.length; idx++) {
        const entry = structuredData[idx];
        const excelRowNum = startDataRowIndex + idx + 1; // human-friendly row number

        // Always create a clean transaction per row
        const txRow = cds.transaction(req);

        try {
          // Skip rows that already carry validation errors
          if (entry.__error) {
            // mark mapped fields as skipped due to row-level error
            const mappedFields = []
              .concat(Object.entries(entry.Suppliers).map(([f,v]) => ({ entity: 'Suppliers',   field: f, value: v })))
              .concat(Object.entries(entry.Contacts).map(([f,v]) => ({ entity: 'Contacts',    field: f, value: v })))
              .concat(Object.entries(entry.Submissions).map(([f,v]) => ({ entity: 'Submissions',    field: f, value: v })))
              .concat(Object.entries(entry.Submissions).map(([f,v]) => ({ entity: 'Submissions',field: f, value: v })))
              .concat(Object.entries(entry.PackSizes).map(([f,v]) => ({ entity: 'PackSizes',  field: f, value: v })))
              .concat(Object.entries(entry.CostDetails).map(([f,v]) => ({ entity: 'CostDetails',field: f, value: v })))
              .concat((entry.Prices || []).flatMap(p => Object.entries(p).map(([f,v]) => ({ entity: 'Prices', field: f, value: v }))))
              .concat(Object.entries(entry.CDSDetails).map(([f,v]) => ({ entity: 'CDSDetails',field: f, value: v })));

            for (const m of mappedFields) {
              addSkip(entry.__skippedFields, m.field, m.entity, 'row_error_prevented_insert', m.value);
            }

            addRowError(rowErrors, excelRowNum, entry.__error, 'validation');
            try { await txRow.rollback(new Error(entry.__error)); } catch {}
            continue;
          }

          // Insert in deterministic order
          if (Object.keys(entry.Suppliers).length)
            await txRow.run(INSERT.into('esp.productsubmission.Suppliers').entries(entry.Suppliers));
          if (Object.keys(entry.Contacts).length)
            await txRow.run(INSERT.into('esp.productsubmission.Contacts').entries(entry.Contacts));
          if (Object.keys(entry.Submissions).length)
            await txRow.run(INSERT.into('esp.productsubmission.Submissions').entries(entry.Submissions));
          if (Object.keys(entry.PackSizes).length)
            await txRow.run(INSERT.into('esp.productsubmission.PackSizes').entries(entry.PackSizes));
          if (Object.keys(entry.CostDetails).length)
            await txRow.run(INSERT.into('esp.productsubmission.CostDetails').entries(entry.CostDetails));
          if (entry.Prices && entry.Prices.length > 0)
            await txRow.run(INSERT.into('esp.productsubmission.Prices').entries(entry.Prices));
          if (Object.keys(entry.CDSDetails).length)
            await txRow.run(INSERT.into('esp.productsubmission.CDSDetails').entries(entry.CDSDetails));

          await txRow.commit();
          rowResults.push({ row: excelRowNum, status: 'success' });
          console.log(`[Row ${excelRowNum}] ✅ Inserted successfully`);
        } catch (e) {
          console.error(`[Row ${excelRowNum}] ❌ Insert failed:`, e?.message || e);

          // mark mapped fields as skipped due to DB error
          const mappedFields = []
            .concat(Object.entries(entry.Suppliers).map(([f,v]) => ({ entity: 'Suppliers',   field: f, value: v })))
            .concat(Object.entries(entry.Contacts).map(([f,v]) => ({ entity: 'Contacts',    field: f, value: v })))
            .concat(Object.entries(entry.Submissions).map(([f,v]) => ({ entity: 'Submissions',    field: f, value: v })))
            .concat(Object.entries(entry.Submissions).map(([f,v]) => ({ entity: 'Submissions',field: f, value: v })))
            .concat(Object.entries(entry.PackSizes).map(([f,v]) => ({ entity: 'PackSizes',  field: f, value: v })))
            .concat(Object.entries(entry.CostDetails).map(([f,v]) => ({ entity: 'CostDetails',field: f, value: v })))
            .concat((entry.Prices || []).flatMap(p => Object.entries(p).map(([f,v]) => ({ entity: 'Prices', field: f, value: v }))))
            .concat(Object.entries(entry.CDSDetails).map(([f,v]) => ({ entity: 'CDSDetails',field: f, value: v })));

          for (const m of mappedFields) {
            addSkip(entry.__skippedFields, m.field, m.entity, 'db_error', m.value);
          }

          addRowError(rowErrors, excelRowNum, entry.__error, 'validation');
          addRowError(rowErrors, excelRowNum, e?.message || String(e), 'db');

          try { await txRow.rollback(e); } catch {}
        }
      }

      // ---- Response: status reflects success / partial / failure ----
      const totalRows = structuredData.length;
      const successRows = rowResults.length;

      const responseBody = {
        row:successRows,
        message:
          successRows === totalRows
            ? 'Upload processed successfully'
            : successRows === 0
              ? 'Upload failed — validation/database errors'
              : 'Upload processed with partial success',
        summary: {
          rowsProcessed: totalRows,
          rowsInserted: successRows,
          rowsErrored: rowErrors.length,
        },
        errors: rowErrors, // [{ row, type, message }]
        skippedByRow: structuredData.map((entry, idx) => ({
          row: startDataRowIndex + idx + 1,         // Excel row number
          skippedFields: entry.__skippedFields || []
        })),
        previewData: structuredData, // keep for debugging if needed
      };

      if (successRows === totalRows) {
        return res.status(200).json(responseBody);
      } else if (successRows === 0) {
        return res.status(422).json(responseBody);
      } else {
        // Partial success
        return res.status(207).json(responseBody);
      }
    } catch (err) {
      console.error('❌ Error:', err);
      return res.status(500).json({ errors: err });
    }
  });
});


