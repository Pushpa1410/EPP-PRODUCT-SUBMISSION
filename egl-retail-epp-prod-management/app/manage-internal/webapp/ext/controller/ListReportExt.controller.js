sap.ui.define(['sap/ui/core/mvc/ControllerExtension'], function (ControllerExtension) {
	'use strict';
	return ControllerExtension.extend('esp.productsubmission.manageinternal.ext.controller.ListReportExt', {
		override: 
    {
      onInit: function () {
        // debugger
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
          debugger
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
              debugger
              oApproveBtn.attachPress(() => console.log(`[InlineActions] Row ${idx} approve (attached in onInit)`));
              oApproveBtn.data('initBound', true);
            }
            var oModel = this.base.getExtensionAPI().getModel();
          });
        });
      },
    
onPressApprove: function (oEvent) {
  debugger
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