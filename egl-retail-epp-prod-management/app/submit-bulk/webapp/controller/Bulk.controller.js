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
//file change logic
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
//continue button click upload api call
onUploadPress: async function () {
   const oModel = this.getView().getModel("uploadModel");
   const oPage = this.byId("bulkPageId")
   const file = oModel.getProperty("/file");
   const fileName = oModel.getProperty("/fileName");
   if (!file) {
       MessageToast.show("Please select an Excel file first.");
       return;
   }
   const formData = new FormData();
   formData.append("file", file, fileName);
   MessageToast.show("Uploading...");
  oPage.setBusy(true); // busy loader call

   try {
       const response = await fetch("/uploadBulk", {
           method: "POST",
           body: formData,  
           credentials:"include"  
       });
       const result = await response.json();
       if (response.ok) {
           
MessageBox.success("Uploaded successfully. Rows Inserted: " + result.row, {
        onClose: function () {
            // Refresh the page after user clicks OK
            location.reload();
        }
    });

       } else {
        
           MessageBox.error("Upload failed: " + JSON.stringify(result.error || result));
       }
   } catch (err) {
       MessageBox.error("Unexpected error: " + err.message);
   }
finally {
    oPage.setBusy(false); //END busy loadr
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