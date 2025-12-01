// Logic for old  template


// import cds from "@sap/cds";
// import multer from "multer";
// import * as XLSX from "xlsx";
// import { v4 as uuidv4 } from "uuid";

// const upload = multer();

// //Header → Field Mapping Dictionary
// const headerMapping = {
//   // Submissions
//   "What is your Product Name?": { field: "submissionDescriptions", entity: "Submissions" },
//   "Please select the reason for your submission": { field: "submissionReason", entity: "Submissions" },
//   "Which Brands are you submitting for?": { field: "rangingBanner", entity: "Submissions" },
//   "When will this product be available for stock delivery within Endeavour?": { field: "stockAvailability", entity: "Submissions" },
//   "Would you like to learn more about Fulfilled By Endeavour (fbe)?": { field: "fbe", entity: "Submissions" },
//   "Do you have a potential deletion in your current portfolio of products ranged to Endeavour Group to facilitate speed to market launch of your new product?": { field: "hasConsideredStm", entity: "Submissions" },
//   "What is the suggested product?": { field: "productDeleteStm", entity: "Submissions" },
//   "What is your proposed Units Per Store Per Week?": { field: "unitsStoreWeekBWS", entity: "Submissions" },

//   // Suppliers
//   "What is the name of your business?": { field: "description", entity: "Suppliers" },
//   "What is your Endeavour Supplier (Vendor) Number?": { field: "supplierNumber", entity: "Suppliers" },
//   "If applicable, please input your Vendor Sub Range (VSR) number.": { field: "subRange", entity: "Suppliers" },

//   // Contacts
//   "Please provide your name": { field: "firstName", entity: "Contacts" },
//   "Please provide your phone number": { field: "phoneNumber", entity: "Contacts" },
//   "Please provide your email address": { field: "email", entity: "Contacts" },

//   // Products
//   "What is the maximum shelf life of your product in days?": { field: "maxShelfLife", entity: "Products" },
//   "Is your submission considered a Hazardous or Dangerous Good?": { field: "isDangerous", entity: "Products" },
//   "Is your submission considered a Hazardous or Dangerous Good?": { field: " isHazardous", entity: "Products" },
//   "Do you have any state specific cost price deals or charges for your product?": { field: "hasStateCost", entity: "Products" },
//   "Is your product Container Deposit Scheme (CDS) applicable?": { field: "cdsApplicable", entity: "Products" },
//   "What material does your product come in?": { field: "packMaterialType", entity: "Products" },
//   "What is your reference code for your product within your business?": { field: "supplierRefCode", entity: "Products" },
//   "What is the Brand of your product?": { field: "productBrand", entity: "Products" },
//   "What is your product's Category?": { field: "category", entity: "Products" },
//   "What is your product's Sub Category?": { field: "subCategory", entity: "Products" },
//   "What is your product's Segment?": { field: "segment", entity: "Products" },
//   "What is your Endeavour Product Number?": { field: "productNumber", entity: "Products" },
//   "What is the Volume of your Product for the lowest purchasable unit?": { field: "volume", entity: "Products" },
//   "What Unit is your product's volume measured in?": { field: "volumeUoM", entity: "Products" },
//   "What type of container does your product come in?": { field: "containerType", entity: "Products" },
//   "Do you have a GTIN (Barcode)?": { field: "productHasGtin", entity: "Products" },
//   "In which Country is your product produced?": { field: "countryOrigin", entity: "Products" },
//   "In which State is your product produced?": { field: "stateOrigin", entity: "Products" },
//   "Is your Product Brewed Under License?": { field: "licenseBrewed", entity: "Products" },
//   "What is your product's Alcohol by Volume (ABV) Percentage?": { field: "alcoholvolume", entity: "Products" },
//   "How many standard drinks does your product contain?": { field: "stdDrinks", entity: "Products" },
//   "What is your product's predominant wine varietal classification?": { field: "wineVarietal", entity: "Products" },
//   "What is your product's wine region classification?": { field: "wineRegion", entity: "Products" },
//   "What is your product's wine sub-region classification?": { field: "wineSubRegion", entity: "Products" },
//   "Does your product have a vintage?": { field: "wineVintage", entity: "Products" },
//   "What is your product's age statement?": { field: "productAge", entity: "Products" },
//   "Is your Cider product WET applicable?": { field: "hasCiderWet", entity: "Products" },
//   "Do you have capability to provide Direct to Store Delivery (DSD) or Fulfilled by Endeavour Direct (fbe) for this product?": { field: "dsdViability", entity: "Products" },
//   "What is the Net Landed Unit Cost (LUC) of your product, excluding GST?": { field: "netLUC", entity: "Products" },
//   "What is the currency used for Net Landed Unit Cost (LUC)?": { field: "currency", entity: "Products" },
//   "Please provide details to the type of promotional funding support.": { field: "promoDetails", entity: "Products" },
//   "What is your proposed promotional frequency?": { field: "promoFreq", entity: "Products" },

//   // PackSizes

//   "What is the Weight (in kilograms) of your product's Carton?": { field: " weight", entity: "PackSizes" },
//   "What is the Length (in millimetres) of your product's Carton?": { field: "length", entity: "PackSizes" },
//   "What is the Width (in millimetres) of your product's Carton?": { field: "width", entity: "PackSizes" },
//   "What is the Height (in millimetres) of your product's Carton?": { field: "height", entity: "PackSizes" },
//   "Please provide the GTIN of the Carton/Case": { field: "gtin", entity: "PackSizes" },
//   "What is the Weight (in kilograms) of your product's Multipack?": { field: " weight", entity: "PackSizes" },
//   "What is the Length (in millimetres) of your product's Multipack?": { field: "length", entity: "PackSizes" },
//   "What is the Width (in millimetres) of your product's Multipack?": { field: "width", entity: "PackSizes" },
//   "What is the Height (in millimetres) of your product's Multipack?": { field: "height", entity: "PackSizes" },
//   "Please provide the GTIN of the Multipack": { field: "gtin", entity: "PackSizes" },
//   "What is the Weight (in kilograms) of your product's lowest purchasable unit?": { field: " weight", entity: "PackSizes" },
//   "What is the Length (in millimetres) of your product's lowest purchasable unit?": { field: "length", entity: "PackSizes" },
//   "What is the Width (in millimetres) of your product's lowest purchasable unit?": { field: "width", entity: "PackSizes" },
//   "What is the Height (in millimetres) of your product's lowest purchasable unit?": { field: "height", entity: "PackSizes" },
//   "If applicable, please indicate the provisional multipack (inner pack) size of your product.": { field: "size", entity: "PackSizes" },
//   "Is the GTIN present on the lowest purchasable unit?": { field: "hasGtin", entity: "PackSizes" },
//   "Please provide the GTIN (Barcode) of the lowest purchasable unit": { field: "gtin", entity: "PackSizes" },
//   //Cost Details
// "What is the First Cost Price? \n(Wholesale Price, excluding all taxes & deductions)": { field: "firstCostPrice", entity: "CostDetails" },
// "Off Invoice $ Deal Value": { field: "offInvoiceDealVal", entity: "CostDetails" },
// "Off Invoice % Deal Value": { field: "offInvoiceDealValPer", entity: "CostDetails" },
// "Misc. $ Deal Value": { field: "miscDealVal", entity: "CostDetails" },
// "Misc. % Deal Value": { field: "miscDealValPer", entity: "CostDetails" },
// "Freight $ Value": { field: "freightValue", entity: "CostDetails" },
// "Freight % Value": { field: "freightValuePer", entity: "CostDetails" },
// "Misc. $ Charge Value": { field: "miscChangeValue", entity: "CostDetails" },
// "Misc. % Charge Value": { field: "miscChargeValuePer", entity: "CostDetails" },
// "Deferred Deal $ Value": { field: "deferredDeal", entity: "CostDetails" },
// "Deferred Deal % Value": { field: "deferredDealPer", entity: "CostDetails" },

//   // Prices
//   "What is your BWS Proposed Retail Price for your Lowest Purchasable Unit?": { field: "retailPrice", entity: "Prices" },
//   "What is your BWS Proposed Margin at Average Shelf Price (ASP)?": { field: "proposedMargin", entity: "Prices" },
//   "Would you be willing to provide promotional funding support?": { field: "hasPromoFunding", entity: "Prices" },
//   "What is your BWS Proposed Promotional Price for your Lowest Purchasable Unit?": { field: "proposedPromo", entity: "Prices" },

//   // CDSDetails
  
//   "What is your CDS Service Cost for TAS (per Carton)?": { field: "cdsServiceCost", entity: "CDSDetails" },
//   "What is your Beverage Registration Number for TAS?": { field: "cdsRegNumber", entity: "CDSDetails" },

//   // Additional
//   "Is your product Container Deposit Scheme (CDS) applicable?": { field: "cdsApplicable", entity: "Products" },
//   "What is the cost model used for Container Deposit Scheme (CDS)?": { field: "cdsCostModel", entity: "Products" }
// };

// export default cds.service.impl(async function () {
//   const app = cds.app;

//   app.post("/uploadBulk", upload.single("file"), async (req, res) => {
//     try {
//       if (!req.file) return res.status(400).json({ error: "No file uploaded" });

//       //Parse Excel file
//       const buffer = req.file.buffer;
//       const workbook = XLSX.read(buffer, { type: "buffer" });
//       const inputSheet = workbook.Sheets["Input"];
//       if (!inputSheet) return res.status(400).json({ error: "Input sheet not found" });
//       const sheetData = XLSX.utils.sheet_to_json(inputSheet, { header: 1, defval: null });


// const headerRowIndex = 3; 
// const headers = [];
// for (let col = 8; col < sheetData[headerRowIndex].length; col++) {
//   const header = sheetData[headerRowIndex][col];
//   if (!header || header === "") break; 
//   headers.push(header);
// }

// const dataRows = [];
// for (let i = 8; i < sheetData.length; i++) {
//   const row = sheetData[i];
//   if (!row || row.every(cell => cell === null || cell === "")) break; // Stop at blank row

//   const rowData = [];
//   for (let col = 8; col < row.length; col++) {
//     const cellValue = row[col];
//     if (cellValue === null || cellValue === "") break; // Stop at first blank cell in this row
//     rowData.push(cellValue);
//   }

//   if (rowData.length > 0) {
//     dataRows.push(rowData);
//   }
// }

//       const structuredData = [];

//       for (const row of dataRows) {
//         const entityData = {
//           Suppliers: {},
//           Contacts: {},
//           Submissions: {},
//           Products: {},
//           PackSizes: {},
//           CostDetails:{},
//           Prices: [],
//           CDSDetails: {}
//         };

//         headers.forEach((header, idx) => {
//           const mapping = headerMapping[header];
//           if (mapping) {
//             const value = row[idx];
//             if (value !== null && value !== "") {
//               entityData[mapping.entity][mapping.field] = value;
//             }
//           }
//         });

//         // Generate IDs and relationships
//         const supplierID = uuidv4();
//         const submissionID = uuidv4();
//         const productID = uuidv4();
//         const contactID = uuidv4();
//         const packSizeID = uuidv4();
//         entityData.CDSDetails.stateID = "DEFAULT" + Math.random().toString(36).substring(2, 8);
//         entityData.CostDetails.stateID = "DEFAULT" + Math.random().toString(36).substring(2, 8);
//         entityData.Suppliers.supplierID = supplierID;
//         entityData.Submissions.submissionID = submissionID;
//         entityData.Submissions.supplierID = supplierID;
//         entityData.Submissions.productID = productID;
//         entityData.Products.productID = productID;
//         entityData.Contacts.contactID = contactID;
//         entityData.Contacts.supplierID = supplierID;
//         entityData.Contacts.submissionID = submissionID;
//         entityData.PackSizes.packSizeID = packSizeID;
//         entityData.PackSizes.submissionID = submissionID;

//         structuredData.push(entityData);
//       }

//       // ✅ Insert into CDS
//       for (const entry of structuredData) {
//         await INSERT.into("esp.productsubmission.Suppliers").entries(entry.Suppliers);
//         await INSERT.into("esp.productsubmission.Contacts").entries(entry.Contacts);
//         await INSERT.into("esp.productsubmission.Products").entries(entry.Products);
//         await INSERT.into("esp.productsubmission.Submissions").entries(entry.Submissions);
//         await INSERT.into("esp.productsubmission.PackSizes").entries(entry.PackSizes);
//         await INSERT.into("esp.productsubmission.CostDetails").entries(entry.CostDetails);
//         if (entry.Prices.length > 0) {
//           await INSERT.into("esp.productsubmission.Prices").entries(entry.Prices);
//         }
//         if (Object.keys(entry.CDSDetails).length > 0) {
//           await INSERT.into("esp.productsubmission.CDSDetails").entries(entry.CDSDetails);
//         }
//       }

     
//    return res.json({
//     message: "Excel parsed successfully",
//     headeers: headers ,
//     previewCount: structuredData.length,
//     previewData: structuredData
//     });


//     } catch (err) {
//       console.error("❌ Error:", err);
//       return res.status(500).json({ error: err.message });
//     }
//   });
// });

// // Logic for template given 27-11-2025 validations not added

import cds from "@sap/cds";
import multer from "multer";
import * as XLSX from "xlsx";
import { v4 as uuidv4 } from "uuid";

const upload = multer();
const { INSERT, SELECT } = cds.ql;


function cleanHeader(h) {
  return String(h || "").trim().replace(/\u200B/g, ""); // remove zero-width space
}
function normalizeStr(s) {
  return String(s || "").toLowerCase().trim();
}

const headerMapping = {
  // Suppliers
  supplierNumber: { field: "supplierNumber", entity: "Suppliers" },
  abn: { field: "abn", entity: "Suppliers" },
  description: { field: "description", entity: "Suppliers" },
  firstName: { field: "firstName", entity: "Suppliers" },
  lastName: { field: "lastName", entity: "Suppliers" },
  subRange: { field: "subRange", entity: "Suppliers" },

  // Contacts
  countryCode: { field: "countryCode", entity: "Contacts" },
  phoneNumber: { field: "phoneNumber", entity: "Contacts" },
  email: { field: "email", entity: "Contacts" },

  // Submissions (core)
  submissionDescription: { field: "submissionDescription", entity: "Submissions" },
  category: { field: "category", entity: "Submissions" },
  subCategory: { field: "subCategory", entity: "Submissions" },
  segment: { field: "segment", entity: "Submissions" },
  productBrand: { field: "productBrand", entity: "Submissions" },
  countryOrigin: { field: "countryOrigin", entity: "Submissions" },
  stateOrigin: { field: "stateOrigin", entity: "Submissions" },
  wineVarietal: { field: "wineVarietal", entity: "Submissions" },
  wineRegion: { field: "wineRegion", entity: "Submissions" },
  wineSubRegion: { field: "wineSubRegion", entity: "Submissions" },
  wineVintage: { field: "wineVintage", entity: "Submissions" },
  productAge: { field: "productAge", entity: "Submissions" },
  licenseBrewed: { field: "licenseBrewed", entity: "Submissions" },
  hasCiderWET: { field: "hasCiderWET", entity: "Submissions" },
  productDescription: { field: "productDescription", entity: "Submissions" },
  volume: { field: "volume", entity: "Submissions" },
  volumeUoM: { field: "volumeUoM", entity: "Submissions" },
  alcoholVolume: { field: "alcoholVolume", entity: "Submissions" },
  stdDrinks: { field: "stdDrinks", entity: "Submissions" },
  containerType: { field: "containerType", entity: "Submissions" },
  orderUnit: { field: "orderUnit", entity: "Submissions" },
  netLUC: { field: "netLUC", entity: "Submissions" },
  currency: { field: "currency", entity: "Submissions" },
  rangingBanner: { field: "rangingBanner", entity: "Submissions" },
  unitsStoreWeek: { field: "unitsStoreWeek", entity: "Submissions" },
  submissionReason: { field: "submissionReason", entity: "Submissions" },
  stockAvailability: { field: "stockAvailability", entity: "Submissions" },
  fbe: { field: "fbe", entity: "Submissions" },
  dsdViability: { field: "dsdViability", entity: "Submissions" },
  hasConsideredStm: { field: "hasConsideredStm", entity: "Submissions" },
  productDeleteStm: { field: "productDeleteStm", entity: "Submissions" },
  supplierRefCode: { field: "supplierRefCode", entity: "Submissions" },
  goodsLocation: { field: "goodsLocation", entity: "Submissions" },
  maxShelfLife: { field: "maxShelfLife", entity: "Submissions" },
  isHazardous: { field: "isHazardous", entity: "Submissions" },
  isDangerous: { field: "isDangerous", entity: "Submissions" },
  packMaterialType: { field: "packMaterialType", entity: "Submissions" },
  tiPalletConfig: { field: "tiPalletConfig", entity: "Submissions" },
  hiPalletConfig: { field: "hiPalletConfig", entity: "Submissions" },

  // Products (optional—only if your model requires product-level attributes)
  cdsCostModel: { field: "cdsCostModel", entity: "Products" },

  // PackSizes
  hasGtin: { field: "hasGtin", entity: "PackSizes" },
  Gtin: { field: "Gtin", entity: "PackSizes" },
  size: { field: "size", entity: "PackSizes" },
  height: { field: "height", entity: "PackSizes" },
  width: { field: "width", entity: "PackSizes" },
  length: { field: "length", entity: "PackSizes" },
  weight: { field: "weight", entity: "PackSizes" },

  // CostDetails (normalized from Costs)
  firstCostPrice: { field: "firstCostPrice", entity: "CostDetails" },
  hasStateCosts: { field: "hasStateCosts", entity: "CostDetails" },
  offInvoiceDealVal: { field: "offInvoiceDealVal", entity: "CostDetails" },
  offInvoiceDealValPer: { field: "offInvoiceDealValPer", entity: "CostDetails" },
  miscDealVal: { field: "miscDealVal", entity: "CostDetails" },
  miscDealValPer: { field: "miscDealValPer", entity: "CostDetails" },
  freightValue: { field: "freightValue", entity: "CostDetails" },
  freightValuePer: { field: "freightValuePer", entity: "CostDetails" },
  miscChargeValue: { field: "miscChargeValue", entity: "CostDetails" },
  miscChargeValuePer: { field: "miscChargeValuePer", entity: "CostDetails" },
  deferredDeal: { field: "deferredDeal", entity: "CostDetails" },
  deferredDealPer: { field: "deferredDealPer", entity: "CostDetails" },

  // Prices
  hasPromoFunding: { field: "hasPromoFunding", entity: "Prices" },
  promoDetails: { field: "promoDetails", entity: "Prices" },
  promoFreq: { field: "promoFreq", entity: "Prices" },
  retailPrice: { field: "retailPrice", entity: "Prices" },
  margin: { field: "margin", entity: "Prices" },
  promoPrice: { field: "promoPrice", entity: "Prices" },

  // CDSDetails (normalized from CDS)
  cdsApplicable: { field: "cdsApplicable", entity: "CDSDetails" },
  cdsState: { field: "cdsState", entity: "CDSDetails" },
  serviceCost: { field: "serviceCost", entity: "CDSDetails" },
  cdsRegoNumber: { field: "cdsRegoNumber", entity: "CDSDetails" }
};

const bannerAliasToID = {
  "bws": "BWS",            
  "dan murphy's": "DM",
  "dan murphys": "DM",
  "dans": "DM"
};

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
  const s = normalizeStr(rangingBannerStr).replace(/\s*-\s*\d+/g, "").replace(/;/g, ",");
  const parts = s.split(",").map(p => p.trim()).filter(Boolean);
  const ids = new Set();
  for (const p of parts) {
    if (nameToID[p]) { ids.add(nameToID[p]); continue; }
    for (const name in nameToID) if (p.includes(name)) ids.add(nameToID[name]);
    if (p.includes("bws") && bannerAliasToID["bws"]) ids.add(bannerAliasToID["bws"]);
    if ((p.includes("dan") || p.includes("murphy")) && bannerAliasToID["dan murphy's"]) ids.add(bannerAliasToID["dan murphy's"]);
  }
  return Array.from(ids).filter(Boolean);
}

export default cds.service.impl(async function () {
  const app = cds.app;

  app.post("/uploadBulk", upload.single("file"), async (req, res) => {
    try {
      if (!req.file) return res.status(400).json({ error: "No file uploaded" });

      // Parse Excel
      const buffer = req.file.buffer;
      const workbook = XLSX.read(buffer, { type: "buffer" });
      const inputSheet = workbook.Sheets["Updated Input Tab"];
      if (!inputSheet) return res.status(400).json({ error: "Updated Input Tab sheet not found" });

      const sheetData = XLSX.utils.sheet_to_json(inputSheet, { header: 1, defval: null });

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
        if (!header || header === "-" || header === "--") continue;
        headers.push(header);
        headerColIdx.push(col);
      }

      /** Build header questions — map (unique keys), list (preserve duplicates), and tagged list */
      const headerQuestionsMap = {};          // FieldName -> Question (unique)
      const headerQuestionsList = [];         // [{ fieldName, question, columnIndex }]
      const headerQuestionsListTagged = [];   // [{ fieldNameTagged, baseFieldName, question, columnIndex }]
      const questionRow = sheetData[headerQuestionRowIndex] || [];

      // Track duplicate counts to produce tags like field#1, field#2 ...
      const fieldCounts = {};
      headers.forEach((fieldName, idx) => {
        const actualCol = headerColIdx[idx];
        const qRaw = questionRow[actualCol];
        const qText = qRaw == null ? "" : String(qRaw).trim();

        // Unique map (last one wins for duplicates)
        headerQuestionsMap[fieldName] = qText;

        // List (preserves duplicates and order)
        headerQuestionsList.push({
          fieldName,
          question: qText,
          columnIndex: actualCol
        });

        // Tagged list (duplicate-aware)
        fieldCounts[fieldName] = (fieldCounts[fieldName] || 0) + 1;
        const occ = fieldCounts[fieldName];
        const tagged = fieldCounts[fieldName] > 1 ? `${fieldName}#${occ}` : `${fieldName}#1`;
        headerQuestionsListTagged.push({
          fieldNameTagged: tagged,
          baseFieldName: fieldName,
          question: qText,
          columnIndex: actualCol
        });
      });

      // Build a grouped map only for duplicates: { baseFieldName: [{ fieldNameTagged, question, columnIndex }, ...] }
      const duplicateHeaderQuestionsMap = {};
      for (const item of headerQuestionsListTagged) {
        const base = item.baseFieldName;
        const count = fieldCounts[base] || 0;
        if (count > 1) {
          if (!duplicateHeaderQuestionsMap[base]) duplicateHeaderQuestionsMap[base] = [];
          duplicateHeaderQuestionsMap[base].push({
            fieldNameTagged: item.fieldNameTagged,
            question: item.question,
            columnIndex: item.columnIndex
          });
        }
      }

      /** Helper: is entire row segment blank across real header columns */
      function isRowSegmentBlank(rowArr) {
        for (const col of headerColIdx) {
          const v = rowArr[col];
          if (v !== null && v !== "") return false;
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
        const bannerMaster = await cds.run(SELECT.from("esp.productsubmission.RangingBanners"));
        nameToID = buildNameToIDMap(bannerMaster);
      } catch (e) {
        nameToID = {};
      }

      /** Transform to structured entries (unchanged logic) */
      const structuredData = [];
      for (const row of dataRows) {
        const entityData = {
          Suppliers: {},
          Contacts: {},
          Submissions: {},
          Products: {},
          PackSizes: {},
          CostDetails: {},
          Prices: [],
          CDSDetails: {}
        };
        const priceObj = {};

        headers.forEach((fieldName, idx) => {
          const value = row[idx];
          if (value === null || value === "") return;
          const mapping = headerMapping[fieldName];
          if (mapping) {
            const { entity, field } = mapping;
            if (entity === "Prices") {
              priceObj[field] = value;
            } else {
              entityData[entity][field] = value;
            }
          } else {
            entityData.Submissions[fieldName] = value; // fallback
          }
        });

        if (Object.keys(priceObj).length > 0) entityData.Prices.push(priceObj);

        // IDs & relationships
        const supplierID = uuidv4();
        const submissionID = uuidv4();
        const productID = uuidv4();
        const contactID = uuidv4();
        const packSizeID = uuidv4();

        entityData.CDSDetails.stateID = "DEFAULT" + Math.random().toString(36).substring(2, 8);
        entityData.CostDetails.stateID = "DEFAULT" + Math.random().toString(36).substring(2, 8);

        entityData.Suppliers.supplierID = supplierID;

        entityData.Submissions.submissionID = submissionID;
        entityData.Submissions.supplierID = supplierID;
        entityData.Submissions.productID = productID;

        entityData.Products.productID = productID;

        entityData.Contacts.contactID = contactID;
        entityData.Contacts.supplierID = supplierID;
        entityData.Contacts.submissionID = submissionID;

        entityData.PackSizes.packSizeID = packSizeID;
        entityData.PackSizes.submissionID = submissionID;

        entityData.CostDetails.submissionID = submissionID;
        entityData.CDSDetails.submissionID = submissionID;

        // Ensure rangingBannerID on Prices
        const bannerIDs = extractBannerIDs(entityData.Submissions.rangingBanner, nameToID);
        if (entityData.Prices && entityData.Prices.length > 0) {
          if (bannerIDs.length > 0) {
            entityData.Prices = bannerIDs.map(bid => ({ ...entityData.Prices[0], submissionID, rangingBannerID: bid }));
          } else {
            const defaultBannerID =
              Object.values(nameToID)[0] ||
              bannerAliasToID["bws"] ||
              bannerAliasToID["dan murphy's"] ||
              null;
            if (defaultBannerID) {
              entityData.Prices = entityData.Prices.map(p => ({ ...p, submissionID, rangingBannerID: defaultBannerID }));
            } else {
              entityData.__error = "Missing rangingBannerID";
            }
          }
        }

        structuredData.push(entityData);
      }

      /** Inserts via transaction (unchanged) */
      const tx = cds.transaction(req);
      const rowErrors = [];
      for (const entry of structuredData) {
        try {
          if (entry.__error) { rowErrors.push(entry.__error); continue; }
          if (Object.keys(entry.Suppliers).length) await tx.run(INSERT.into("esp.productsubmission.Suppliers").entries(entry.Suppliers));
          if (Object.keys(entry.Contacts).length) await tx.run(INSERT.into("esp.productsubmission.Contacts").entries(entry.Contacts));
          if (Object.keys(entry.Products).length) await tx.run(INSERT.into("esp.productsubmission.Products").entries(entry.Products));
          if (Object.keys(entry.Submissions).length) await tx.run(INSERT.into("esp.productsubmission.Submissions").entries(entry.Submissions));
          if (Object.keys(entry.PackSizes).length) await tx.run(INSERT.into("esp.productsubmission.PackSizes").entries(entry.PackSizes));
          if (Object.keys(entry.CostDetails).length) await tx.run(INSERT.into("esp.productsubmission.CostDetails").entries(entry.CostDetails));
          if (entry.Prices && entry.Prices.length > 0) await tx.run(INSERT.into("esp.productsubmission.Prices").entries(entry.Prices));
          if (Object.keys(entry.CDSDetails).length) await tx.run(INSERT.into("esp.productsubmission.CDSDetails").entries(entry.CDSDetails));
        } catch (e) {
          rowErrors.push(e?.message || String(e));
        }
      }

      /** Response — includes duplicate-aware tagging */
      return res.json({
        message: "Excel parsed successfully",

        // Counts
        headerCount: headers.length,                               // total columns (real headers only)
        headerQuestionsCount: headerQuestionsList.length,          // equals headerCount
        uniqueHeaderQuestionsCount: Object.keys(headerQuestionsMap).length, // unique field names
        rowCount: dataRows.length,

        // Original header artifacts
        headers,
        headerQuestionsMap,          // FieldName → Question (unique keys)
        headerQuestionsList,         // one per column (preserves duplicates)

        // NEW: duplicate-aware tagging
        headerQuestionsListTagged,   // one per column with tags: field#1, field#2, ...
        duplicateHeaderQuestionsMap, // only duplicated fields grouped with their tagged entries

        // Preview + errors (unchanged)
        previewCount: structuredData.length,
        errors: rowErrors,
        previewData: structuredData
      });
    } catch (err) {
      console.error("❌ Error:", err);
      return res.status(500).json({ error: err.message });
    }
  });
});
