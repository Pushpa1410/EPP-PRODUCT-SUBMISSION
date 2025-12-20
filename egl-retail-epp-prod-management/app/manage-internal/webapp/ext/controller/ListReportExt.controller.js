sap.ui.define(['sap/ui/core/mvc/ControllerExtension'], function (ControllerExtension) {
	'use strict';
	return ControllerExtension.extend('esp.productsubmission.manageinternal.ext.controller.ListReportExt', {
		override: 
    {
      onInit: function () {
      
        
        const oView = this.base.getView();
        console.log('[ListReportExt] onInit: trying to fetch InlineActions fragment from table cells');
        // debugger
        const oTable = oView.mAggregations.content[0].mAggregations.content
        // debugger
        // if (!oTable) {

        //   console.warn('ListReport table not found yet. Try after view is ready or use attachEventOnce on the page.');
          
        //   return;
        // }
        oTable.attachEventOnce('updateFinished', () => {
          
          const aItems = oTable.getItems();
          aItems.forEach((oItem, idx) => {
            const aCells = oItem.getCells();
            const oActionsCell = aCells.find(cell => {
              return cell && cell.getAggregation && cell.getAggregation('items')?.some(c => c.isA?.('sap.m.Button'));
            }) || aCells[aCells.length - 1];
            const aButtons = oActionsCell?.getAggregation('items') || [];
            const oApproveBtn = aButtons.find(b => b.getTooltip?.() === 'Approve' || b.getIcon?.() === 'sap-icon://accept');
            const oRejectBtn  = aButtons.find(b => b.getTooltip?.() === 'Reject'  || b.getIcon?.() === 'sap-icon://decline');
            const oAssignBtn  = aButtons.find(b => b.getTooltip?.() === 'Assign'  || b.getIcon?.() === 'sap-icon://account');

            console.log(
              `[InlineActions] Row ${idx}:`,
              'Approve:', !!oApproveBtn,
              'Reject:',  !!oRejectBtn,
              'Assign:',  !!oAssignBtn
            );
            if (oApproveBtn) {
              // debugger
              oApproveBtn.attachPress(() => console.log(`[InlineActions] Row ${idx} approve (attached in onInit)`));
              oApproveBtn.data('initBound', true);
            }
            var oModel = this.base.getExtensionAPI().getModel();
          });
        });
      },
     onAfterRendering:function(oEvent){
// debugger
var aButtons=this.getView().byId("esp.productsubmission.manageinternal::SubmissionsList--fe::table::Submissions::LineItem-innerTable").getHeaderToolbar().getActions();
       aButtons.forEach(function(oItem){
         var oAction=oItem.getAction();
     
        if(oAction.getText()=="Assign"){
           oAction.setIcon("sap-icon://add-contact");
           oAction.setText("");
         }
         else if(oAction.getText()=="Request"){
            oAction.setIcon("sap-icon://shipping-status");
           oAction.setText("");
         }
         else if(oAction.getText()=="Withdraw"){
            oAction.setIcon("sap-icon://undo");
           oAction.setText("");
         }
         else if(oAction.getText()=="Restart"){
            oAction.setIcon("sap-icon://refresh");
           oAction.setText("");
         }
         else if(oAction.getText()=="Reject"){
            oAction.setIcon("sap-icon://decline");
           oAction.setText("");
         }
       else if(oAction.getText()=="Approve"){
            oAction.setIcon("sap-icon://accept");
           oAction.setText("");
         }
         else if(oAction.getText()=="Finalise"){
            oAction.setIcon("sap-icon://validate");
           oAction.setText("");
         }
     });

				this.getView().byId("esp.productsubmission.manageinternal::SubmissionsList--fe::table::Submissions::LineItem::StandardAction::Delete").setVisible(false);
				this.getView().byId("esp.productsubmission.manageinternal::SubmissionsList--fe::table::Submissions::LineItem::StandardAction::Create").setVisible(false);
      },
      onPageReady: async function () {
        // debugger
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

				this.getView().byId("esp.productsubmission.manageinternal::SubmissionsList--fe::table::Submissions::LineItem::StandardAction::Delete").setVisible(false);
				this.getView().byId("esp.productsubmission.manageinternal::SubmissionsList--fe::table::Submissions::LineItem::StandardAction::Create").setVisible(false);
			},
onPressApprove: function (oEvent) {
  
      const ctx = oEvent?.getSource?.getBindingContext?.();
      console.log('[InlineActions] Approve clicked. Key:', ctx?.getProperty?.('submissionID'));
    },
    onPressReject: function (oEvent) {
      const ctx = oEvent?.getSource?.getBindingContext?.();
      console.log('[InlineActions] Reject clicked. Key:', ctx?.getProperty?.('submissionID'));
    },
		}
	});
});