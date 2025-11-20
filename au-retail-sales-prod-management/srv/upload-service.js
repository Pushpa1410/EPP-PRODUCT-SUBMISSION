import cds from "@sap/cds";
import multer from "multer";
import * as XLSX from "xlsx";
const upload = multer();
export default cds.service.impl(async function () {
   const app = cds.app;
   app.post("/uploadBulk", upload.single("file"), async (req, res) => {
       try {
           console.log("/uploadBulk hit");
           if (!req.file) {
               return res.status(400).json({ error: "No file uploaded" });
           }
           const buffer = req.file.buffer;
           const workbook = XLSX.read(buffer, { type: "buffer" });
           console.log("📄 Sheets:", workbook.SheetNames);
           let result = {};
           workbook.SheetNames.forEach(sheetName => {
               const sheet = workbook.Sheets[sheetName];
               const rows = XLSX.utils.sheet_to_json(sheet, { defval: null });
               console.log(`Sheet ${sheetName}:`, rows);
               result[sheetName] = rows;
           });
           return res.json({
               message: "Excel parsed successfully",
               preview: result
           });
       } catch (err) {
           console.error("❌ Parsing error:", err);
           res.status(500).json({ error: err.message });
       }
   });
});