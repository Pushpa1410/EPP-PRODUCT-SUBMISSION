import cds from "@sap/cds";
import multer from "multer";
import * as XLSX from "xlsx";
import { v4 as uuidv4 } from "uuid";

const upload = multer();

//Header → Field Mapping Dictionary
const headerMapping = {
  // Submissions
  "What is your Product Name?": { field: "submissionDescriptions", entity: "Submissions" },
  "Please select the reason for your submission": { field: "submissionReason", entity: "Submissions" },
  "Which Brands are you submitting for?": { field: "rangingBanner", entity: "Submissions" },
  "When will this product be available for stock delivery within Endeavour?": { field: "stockAvailability", entity: "Submissions" },
  "Would you like to learn more about Fulfilled By Endeavour (fbe)?": { field: "fbe", entity: "Submissions" },
  "Do you have a potential deletion in your current portfolio of products ranged to Endeavour Group to facilitate speed to market launch of your new product?": { field: "hasConsideredStm", entity: "Submissions" },
  "What is the suggested product?": { field: "productDeleteStm", entity: "Submissions" },
  "What is your proposed Units Per Store Per Week?": { field: "unitsStoreWeekBWS", entity: "Submissions" },

  // Suppliers
  "What is the name of your business?": { field: "description", entity: "Suppliers" },
  "What is your Endeavour Supplier (Vendor) Number?": { field: "supplierNumber", entity: "Suppliers" },
  "If applicable, please input your Vendor Sub Range (VSR) number.": { field: "subRange", entity: "Suppliers" },

  // Contacts
  "Please provide your name": { field: "firstName", entity: "Contacts" },
  "Please provide your phone number": { field: "phoneNumber", entity: "Contacts" },
  "Please provide your email address": { field: "email", entity: "Contacts" },

  // Products
  "What is the maximum shelf life of your product in days?": { field: "maxShelfLife", entity: "Products" },
  "Is your submission considered a Hazardous or Dangerous Good?": { field: "isDangerous", entity: "Products" },
  "Is your submission considered a Hazardous or Dangerous Good?": { field: " isHazardous", entity: "Products" },
  "Do you have any state specific cost price deals or charges for your product?": { field: "hasStateCost", entity: "Products" },
  "Is your product Container Deposit Scheme (CDS) applicable?": { field: "cdsApplicable", entity: "Products" },
  "What material does your product come in?": { field: "packMaterialType", entity: "Products" },
  "What is your reference code for your product within your business?": { field: "supplierRefCode", entity: "Products" },
  "What is the Brand of your product?": { field: "productBrand", entity: "Products" },
  "What is your product's Category?": { field: "category", entity: "Products" },
  "What is your product's Sub Category?": { field: "subCategory", entity: "Products" },
  "What is your product's Segment?": { field: "segment", entity: "Products" },
  "What is your Endeavour Product Number?": { field: "productNumber", entity: "Products" },
  "What is the Volume of your Product for the lowest purchasable unit?": { field: "volume", entity: "Products" },
  "What Unit is your product's volume measured in?": { field: "volumeUoM", entity: "Products" },
  "What type of container does your product come in?": { field: "containerType", entity: "Products" },
  "Do you have a GTIN (Barcode)?": { field: "productHasGtin", entity: "Products" },
  "In which Country is your product produced?": { field: "countryOrigin", entity: "Products" },
  "In which State is your product produced?": { field: "stateOrigin", entity: "Products" },
  "Is your Product Brewed Under License?": { field: "licenseBrewed", entity: "Products" },
  "What is your product's Alcohol by Volume (ABV) Percentage?": { field: "alcoholvolume", entity: "Products" },
  "How many standard drinks does your product contain?": { field: "stdDrinks", entity: "Products" },
  "What is your product's predominant wine varietal classification?": { field: "wineVarietal", entity: "Products" },
  "What is your product's wine region classification?": { field: "wineRegion", entity: "Products" },
  "What is your product's wine sub-region classification?": { field: "wineSubRegion", entity: "Products" },
  "Does your product have a vintage?": { field: "wineVintage", entity: "Products" },
  "What is your product's age statement?": { field: "productAge", entity: "Products" },
  "Is your Cider product WET applicable?": { field: "hasCiderWet", entity: "Products" },
  "Do you have capability to provide Direct to Store Delivery (DSD) or Fulfilled by Endeavour Direct (fbe) for this product?": { field: "dsdViability", entity: "Products" },
  "What is the Net Landed Unit Cost (LUC) of your product, excluding GST?": { field: "netLUC", entity: "Products" },
  "What is the currency used for Net Landed Unit Cost (LUC)?": { field: "currency", entity: "Products" },
  "Please provide details to the type of promotional funding support.": { field: "promoDetails", entity: "Products" },
  "What is your proposed promotional frequency?": { field: "promoFreq", entity: "Products" },

  // PackSizes

  "What is the Weight (in kilograms) of your product's Carton?": { field: " weight", entity: "PackSizes" },
  "What is the Length (in millimetres) of your product's Carton?": { field: "length", entity: "PackSizes" },
  "What is the Width (in millimetres) of your product's Carton?": { field: "width", entity: "PackSizes" },
  "What is the Height (in millimetres) of your product's Carton?": { field: "height", entity: "PackSizes" },
  "Please provide the GTIN of the Carton/Case": { field: "gtin", entity: "PackSizes" },
  "What is the Weight (in kilograms) of your product's Multipack?": { field: " weight", entity: "PackSizes" },
  "What is the Length (in millimetres) of your product's Multipack?": { field: "length", entity: "PackSizes" },
  "What is the Width (in millimetres) of your product's Multipack?": { field: "width", entity: "PackSizes" },
  "What is the Height (in millimetres) of your product's Multipack?": { field: "height", entity: "PackSizes" },
  "Please provide the GTIN of the Multipack": { field: "gtin", entity: "PackSizes" },
  "What is the Weight (in kilograms) of your product's lowest purchasable unit?": { field: " weight", entity: "PackSizes" },
  "What is the Length (in millimetres) of your product's lowest purchasable unit?": { field: "length", entity: "PackSizes" },
  "What is the Width (in millimetres) of your product's lowest purchasable unit?": { field: "width", entity: "PackSizes" },
  "What is the Height (in millimetres) of your product's lowest purchasable unit?": { field: "height", entity: "PackSizes" },
  "If applicable, please indicate the provisional multipack (inner pack) size of your product.": { field: "size", entity: "PackSizes" },
  "Is the GTIN present on the lowest purchasable unit?": { field: "hasGtin", entity: "PackSizes" },
  "Please provide the GTIN (Barcode) of the lowest purchasable unit": { field: "gtin", entity: "PackSizes" },
  //Cost Details
"What is the First Cost Price? \n(Wholesale Price, excluding all taxes & deductions)": { field: "firstCostPrice", entity: "CostDetails" },
"Off Invoice $ Deal Value": { field: "offInvoiceDealVal", entity: "CostDetails" },
"Off Invoice % Deal Value": { field: "offInvoiceDealValPer", entity: "CostDetails" },
"Misc. $ Deal Value": { field: "miscDealVal", entity: "CostDetails" },
"Misc. % Deal Value": { field: "miscDealValPer", entity: "CostDetails" },
"Freight $ Value": { field: "freightValue", entity: "CostDetails" },
"Freight % Value": { field: "freightValuePer", entity: "CostDetails" },
"Misc. $ Charge Value": { field: "miscChangeValue", entity: "CostDetails" },
"Misc. % Charge Value": { field: "miscChargeValuePer", entity: "CostDetails" },
"Deferred Deal $ Value": { field: "deferredDeal", entity: "CostDetails" },
"Deferred Deal % Value": { field: "deferredDealPer", entity: "CostDetails" },

  // Prices
  "What is your BWS Proposed Retail Price for your Lowest Purchasable Unit?": { field: "retailPrice", entity: "Prices" },
  "What is your BWS Proposed Margin at Average Shelf Price (ASP)?": { field: "proposedMargin", entity: "Prices" },
  "Would you be willing to provide promotional funding support?": { field: "hasPromoFunding", entity: "Prices" },
  "What is your BWS Proposed Promotional Price for your Lowest Purchasable Unit?": { field: "proposedPromo", entity: "Prices" },

  // CDSDetails
  
  "What is your CDS Service Cost for TAS (per Carton)?": { field: "cdsServiceCost", entity: "CDSDetails" },
  "What is your Beverage Registration Number for TAS?": { field: "cdsRegNumber", entity: "CDSDetails" },

  // Additional
  "Is your product Container Deposit Scheme (CDS) applicable?": { field: "cdsApplicable", entity: "Products" },
  "What is the cost model used for Container Deposit Scheme (CDS)?": { field: "cdsCostModel", entity: "Products" }
};

export default cds.service.impl(async function () {
  const app = cds.app;

  app.post("/uploadBulk", upload.single("file"), async (req, res) => {
    try {
      if (!req.file) return res.status(400).json({ error: "No file uploaded" });

      //Parse Excel file
      const buffer = req.file.buffer;
      const workbook = XLSX.read(buffer, { type: "buffer" });
      const inputSheet = workbook.Sheets["Input"];
      if (!inputSheet) return res.status(400).json({ error: "Input sheet not found" });
      const sheetData = XLSX.utils.sheet_to_json(inputSheet, { header: 1, defval: null });


const headerRowIndex = 3; 
const headers = [];
for (let col = 8; col < sheetData[headerRowIndex].length; col++) {
  const header = sheetData[headerRowIndex][col];
  if (!header || header === "") break; 
  headers.push(header);
}

const dataRows = [];
for (let i = 8; i < sheetData.length; i++) {
  const row = sheetData[i];
  if (!row || row.every(cell => cell === null || cell === "")) break; // Stop at blank row

  const rowData = [];
  for (let col = 8; col < row.length; col++) {
    const cellValue = row[col];
    if (cellValue === null || cellValue === "") break; // Stop at first blank cell in this row
    rowData.push(cellValue);
  }

  if (rowData.length > 0) {
    dataRows.push(rowData);
  }
}

      const structuredData = [];

      for (const row of dataRows) {
        const entityData = {
          Suppliers: {},
          Contacts: {},
          Submissions: {},
          Products: {},
          PackSizes: {},
          CostDetails:{},
          Prices: [],
          CDSDetails: {}
        };

        headers.forEach((header, idx) => {
          const mapping = headerMapping[header];
          if (mapping) {
            const value = row[idx];
            if (value !== null && value !== "") {
              entityData[mapping.entity][mapping.field] = value;
            }
          }
        });

        // Generate IDs and relationships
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

        structuredData.push(entityData);
      }

      // ✅ Insert into CDS
      for (const entry of structuredData) {
        await INSERT.into("esp.productsubmission.Suppliers").entries(entry.Suppliers);
        await INSERT.into("esp.productsubmission.Contacts").entries(entry.Contacts);
        await INSERT.into("esp.productsubmission.Products").entries(entry.Products);
        await INSERT.into("esp.productsubmission.Submissions").entries(entry.Submissions);
        await INSERT.into("esp.productsubmission.PackSizes").entries(entry.PackSizes);
        await INSERT.into("esp.productsubmission.CostDetails").entries(entry.CostDetails);
        if (entry.Prices.length > 0) {
          await INSERT.into("esp.productsubmission.Prices").entries(entry.Prices);
        }
        if (Object.keys(entry.CDSDetails).length > 0) {
          await INSERT.into("esp.productsubmission.CDSDetails").entries(entry.CDSDetails);
        }
      }

     
   return res.json({
    message: "Excel parsed successfully",
    headeers: headers ,
    previewCount: structuredData.length,
    previewData: structuredData
    });


    } catch (err) {
      console.error("❌ Error:", err);
      return res.status(500).json({ error: err.message });
    }
  });
});