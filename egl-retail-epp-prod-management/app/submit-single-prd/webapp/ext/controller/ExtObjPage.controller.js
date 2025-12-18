sap.ui.define(['sap/ui/core/mvc/ControllerExtension'], function (ControllerExtension) {
	'use strict';

	return ControllerExtension.extend('esp.productsubmission.submitsingleprd.ext.controller.ExtObjPage', {
		// this section allows to extend lifecycle hooks or hooks provided by Fiori elements
		override: {
			/**
			 * Called when a controller is instantiated and its View controls (if available) are already created.
			 * Can be used to modify the View before it is displayed, to bind event handlers and do other one-time initialization.
			 * @memberOf esp.productsubmission.submitsingleprd.ext.controller.ExtObjPage
			 */

			onInit: function () {

				var _this = this;

				var oSubmitButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::SubmitId");
				if (oSubmitButton) {

				}

				//esp.productsubmission.submitsingleprd::ProductObjectPage--fe::ObjectPage-scroll
				//section   esp.productsubmission.submitsingleprd::ProductObjectPage--fe::ObjectPage-anchorBar
				// you can access the Fiori elements extensionAPI via this.base.getExtensionAPI
				var oModel = this.base.getExtensionAPI().getModel();

				var oView = this.base.getView();
				// var oOP = oView.byId("esp.productsubmission.submitsingleprd::ProductObjectPage--fe::ObjectPage");
				// Wait briefly until the ObjectPage is in the view
				setTimeout(function () {
					var oOP = oView.byId("fe::ObjectPage"); // verify this ID with UI5 Inspector
					if (!oOP || !oOP.getAggregation) { return; }

					// In IconTabBar mode, the ObjectPage's anchorBar is an IconTabBar
					var oAnchorBar = oOP.getAggregation("_anchorBar");
					if (!oAnchorBar || !oAnchorBar.getItems) { return; }

					// Disable all tabs so they can’t be clicked.. need to add code for highlight selected tab
					oAnchorBar.getItems().forEach(function (oItem) {
						if (typeof oItem.setEnabled === "function") {
							oItem.setEnabled(false);
						}

					});

	//const sTargetSectionId = (oOP.getSelectedSection() || oOP.getSections()[0]).getId();				
//   // 2) Re-enable ONLY the selected tab (so keyboard focus can highlight it)
//   const aItems = oAnchorBar.getItems();
//   aItems.forEach(function (oItem) {
//     const sKey = (typeof oItem.getKey === "function") ? oItem.getKey() : oItem.getId();
//     if (sKey === sTargetSectionId && typeof oItem.setEnabled === "function") {
//       oItem.setEnabled(true);
//     }
//   });


					// Progressbar
					// setTimeout(function () {
					// this._oProgress = this.base._findHeaderProgress();
					// this.base._syncProgressWithSectionIndex(); // initialize progress to current position
					// }.bind(this), 300);
					//var oCreteBtn= oView.mAggregations.content[0].mAggregations.footer.mAggregations.content.mAggregations.content[4];

				}.bind(this), 300)
				setTimeout(function () {
					oView.mAggregations.content[0].mAggregations.footer.mAggregations.content.mAggregations.content[4].setVisible(false);
					 oView.mAggregations.content[0].mAggregations.footer.mAggregations.content.mAggregations.content[10].setVisible(false);
				}.bind(this), 4000)

			},

			onAfterRendering: function () {
				
				// Try typical FE V4 Create button ID
				const oBundle = this.getView().getModel("i18n").getResourceBundle();
				var oCreateButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::StandardAction::Save");
				if (oCreateButton) {
					//oCreateButton.setVisible(false);
					oCreateButton.setText(oBundle.getText("CREATE_OBJECT"));
				}
			},

			onCancel: function () {

				// var oFooter = this.base.getView().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::ObjectPage-footerWrapper");
				// var aButtons = oFooter.getContent();
				// aButtons.forEach(function (btn) {
				//     if (btn.getText() === "Submit") {
				//         btn.attachPress(this.onSubmitPress.bind(this));
				//     }
				// }.bind(this));

			},

			onPressSubmit: function () {

				// MessageToast.show("Custom handler invoked.");
			},
			onPressBack: function () {

			},
			_findHeaderProgress: function () {
				var oView = this.base.getView();

				// Preferred: stable fragment id
				var oPI = oView.byId("headerProgress");
				if (oPI) { return oPI; }

				// Fallback: walk header title content
				var oOP = this._getObjectPage();
				var oHeaderTitle = oOP?.getHeaderTitle?.();
				var aContent = oHeaderTitle?.getContent?.() || [];

				var fnFindPI = function (aCtrls) {
					for (var i = 0; i < aCtrls.length; i++) {
						var c = aCtrls[i];
						if (c?.getMetadata?.().getName() === "sap.m.ProgressIndicator") {
							return c;
						}
						var aChildren = (c?.getItems?.() || c?.getContent?.() || []);
						var r = fnFindPI(aChildren);
						if (r) { return r; }
					}
					return null;
				};
				return fnFindPI(aContent) || null;
			},

			// Sync progress from current index over total targets
			_syncProgressWithSectionIndex: function (aTargets, idx) {
				var oPI = this._oProgress || this._findHeaderProgress();
				if (!oPI) { return; }

				var oOP = this._getObjectPage();
				var aSections = (oOP?.getSections?.() || []);
				aTargets = aTargets || this._buildTargets(aSections);

				if (idx === undefined) {
					var oAnchorBar = oOP?.getAggregation?.("anchorBar");
					var sKey = oAnchorBar?.getSelectedKey?.() || aTargets[0]?.getId?.();
					idx = this._findIndexByKey(aTargets, sKey);
					if (idx < 0) { idx = 0; }
				}

				var total = aTargets.length;
				var percent = total > 1 ? Math.round((idx + 1) * 100 / total) : 100;

				oPI.setPercentValue(percent);
				oPI.setDisplayValue(percent + "%");
			}
		}
	});
});
