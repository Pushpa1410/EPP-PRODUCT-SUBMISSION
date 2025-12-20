sap.ui.define(['sap/ui/core/mvc/ControllerExtension'], function (ControllerExtension) {
	'use strict';

	return ControllerExtension.extend('sales.product.manageexternal.ext.controller.ExtObjectPage', {
		// this section allows to extend lifecycle hooks or hooks provided by Fiori elements
		override: {
			/**
             * Called when a controller is instantiated and its View controls (if available) are already created.
             * Can be used to modify the View before it is displayed, to bind event handlers and do other one-time initialization.
             * @memberOf sales.product.manageexternal.ext.controller.ExtObjectPage
             */
			onInit: function () {
				// you can access the Fiori elements extensionAPI via this.base.getExtensionAPI
				var oModel = this.base.getExtensionAPI().getModel();
			},
			onPageReady: async function () {
			this.getView().byId("sales.product.manageexternal::ProductSubmissionsObjectPage--fe::StandardAction::Edit").setVisible(false);
			this.getView().byId("sales.product.manageexternal::ProductSubmissionsObjectPage--fe::StandardAction::Delete").setVisible(false);
			this.getView().byId("sales.product.manageexternal::ProductSubmissionsObjectPage--fe::DataFieldForAction::ProductSubmissionService.submit").setVisible(false);
		}

		}
	});
});
