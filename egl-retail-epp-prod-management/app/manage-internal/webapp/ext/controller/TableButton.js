sap.ui.define([
 "sap/m/MessageToast"
], function (MessageToast) {
 "use strict";
 return {
   onAfterRendering: function () {
    
     const oTable = this.byId("esp.productsubmission.manageinternal::SubmissionsList--fe::table::Submissions::LineItem");
     if (!oTable) {
       return;
     }
     const oToolbar = oTable.getHeaderToolbar();
     if (!oToolbar) {
       return;
     }
     oToolbar.getContent().forEach(function (btn) {
       if (btn.getText && btn.getText() === "Assign") {
         btn.setIcon("sap-icon://add-user");
         btn.setText("");
       }
       if (btn.getText && btn.getText() === "Request") {
         btn.setIcon("sap-icon://request");
         btn.setText("");
       }
       if (btn.getText && btn.getText() === "Withdraw") {
         btn.setIcon("sap-icon://undo");
         btn.setText("");
       }
       if (btn.getText && btn.getText() === "Restart") {
         btn.setIcon("sap-icon://refresh");
         btn.setText("");
       }
       if (btn.getText && btn.getText() === "Reject") {
         btn.setIcon("sap-icon://decline");
         btn.setText("");
       }
     });
   },
   AssignToUser: function () {
     MessageToast.show("Custom handler invoked.");
   },
   RequestSample: function () {
     MessageToast.show("Custom handler invoked.");
   },
   Withdraw: function () {
     MessageToast.show("Custom handler invoked.");
   },
   Restart: function () {
     MessageToast.show("Custom handler invoked.");
   },
   Reject: function () {
     MessageToast.show("Custom handler invoked.");
   },
   Approve: function (){
     MessageToast.show("Custom handler invoked.");
   },
   Finalise: function(){
     MessageToast.show("Custom handler invoked.");
   }
 };
});