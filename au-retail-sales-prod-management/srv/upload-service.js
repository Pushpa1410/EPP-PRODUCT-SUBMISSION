import cds from '@sap/cds';
import csv from 'csvtojson';
import fs from 'fs';
export default cds.service.impl(async function () {
 const { Suppliers, Contacts, Submissions, Product } = this.entities;
 console.log("pppppppppppppppppppppppp")
//  this.on('uploadBulk', async (req) => {
//   console.log("pppppppppppppppppppppppp222222",req)
//  });
this.on("uploadBulk", async (req) => {
    console
       const file = req.data.file;             
       if (!file) req.error(400, "File missing");
       const buffer = Buffer.from(await file.arrayBuffer());
       const workbook = xlsx.read(buffer, { type: "buffer" });
       const sheet = workbook.Sheets[workbook.SheetNames[0]];
       const rows = xlsx.utils.sheet_to_json(sheet);
       console.logs("rows",rows)
      //  await INSERT.into(Submissions).entries(rows);
       return { success: rows.length };
   });
});