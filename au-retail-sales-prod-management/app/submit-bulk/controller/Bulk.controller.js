sap.ui.define([
 "sap/ui/core/mvc/Controller",
 "sap/m/MessageToast",
 "sap/m/MessageBox",
 "sap/ui/model/json/JSONModel"
], function (Controller, MessageToast, MessageBox, JSONModel) {
 "use strict";
 return Controller.extend("product.submission.ui.controller.Bulk", {
   onInit: function () {
     this.getView().setModel(new JSONModel({
       fileName: "",
       fileData: ""
     }), "uploadModel");
   },
  //  onFileChange: async function (oEvent) {
  //    const oFile = oEvent.getParameter("files")[0];
  //    if (!oFile) {
  //      MessageToast.show("No file selected.");
  //      return;
  //    }
  //    if (!oFile.name.endsWith(".xlsx") && !oFile.name.endsWith(".xls")) {
  //      MessageBox.error("Invalid file type. Please select an Excel (.xlsx) file.");
  //      return;
  //    }
  //    const reader = new FileReader();
  //    reader.onload = (e) => {
  //      const base64File = e.target.result.split(",")[1];
  //      this.getView().getModel("uploadModel").setProperty("/fileName", oFile.name);
  //      this.getView().getModel("uploadModel").setProperty("/fileData", base64File);
  //      MessageToast.show("File selected: " + oFile.name);
  //    };
  //    reader.readAsDataURL(oFile);
  //  },
   
//   onUploadPress: async function () {
//    try {
//        const oModel = this.getView().getModel("uploadModel");
//        const fileName = oModel.getProperty("/fileName");
//        const fileData = oModel.getProperty("/fileData");
//        const mimeType = oModel.getProperty("/mimeType");
//        if (!fileData) {
//            sap.m.MessageToast.show("Please select an Excel file first.");
//            return;
//        }
//        sap.m.MessageToast.show("Uploading file...");
//        const response = await fetch("/odata/v4/upload/uploadBulk", {
//            method: "POST",
//            headers: {
//                "Content-Type": "application/json"
//            },
//            body: JSON.stringify({
//                file: fileData,
//                fileName: fileName,
//                mimeType: mimeType
//            })
//        });
//        const result = await response.json();
//        if (response.ok) {
//            sap.m.MessageBox.success(`Upload Successful:\n${result.success} records added\n${result.failed} failed`);
//        } else {
//            sap.m.MessageBox.error("Upload failed: " + (result.error || response.statusText));
//        }
//    } catch (err) {
//        console.error(err);
//        sap.m.MessageBox.error("Unexpected error during upload: " + err.message);
//    }
// },

onFileChange: function (oEvent) {
   const file = oEvent.getParameter("files")[0];
   if (!file) {
       MessageToast.show("No file selected.");
       return;
   }
   const ext = file.name.split(".").pop().toLowerCase();
   if (ext !== "xlsx") {
       MessageBox.error("Invalid file type. Please upload a .xlsx Excel file.");
       this.byId("fileUploader").clear();
       return;
   }
   const sizeMB = file.size / (1024 * 1024);
   if (sizeMB > 5) {
       MessageBox.error("File too large. Maximum allowed size is 5MB.");
       this.byId("fileUploader").clear();
       return;
   }
   const oModel = this.getView().getModel("uploadModel");
   oModel.setProperty("/file", file);
   oModel.setProperty("/fileName", file.name);
   MessageToast.show("Selected file: " + file.name);
},
onUploadPress: async function () {
   const oModel = this.getView().getModel("uploadModel");
   const file = oModel.getProperty("/file");
   const fileName = oModel.getProperty("/fileName");
   if (!file) {
       MessageToast.show("Please select an Excel file first.");
       return;
   }
   const formData = new FormData();
   formData.append("file", file, fileName);
   MessageToast.show("Uploading...");
   try {
       const response = await fetch("/odata/v4/upload/uploadBulk", {
           method: "POST",
           body: formData,  
           credentials:"include"  
       });
       const result = await response.json();
       if (response.ok) {
           MessageBox.success("Uploaded successfully. Rows: " + result.success);
       } else {
           MessageBox.error("Upload failed: " + JSON.stringify(result.error || result));
       }
   } catch (err) {
       MessageBox.error("Unexpected error: " + err.message);
   }
},
   onUploadComplete: function () {
     MessageToast.show("File upload complete.");
   },
   onBackPress: function () {
     const oRouter = this.getOwnerComponent().getRouter();
     if (oRouter) oRouter.navTo("main");
     else MessageToast.show("Router not found.");
   }
 });
});