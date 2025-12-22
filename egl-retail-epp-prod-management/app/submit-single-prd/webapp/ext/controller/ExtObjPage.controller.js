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

				debugger;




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
					//oView.mAggregations.content[0].mAggregations.footer.mAggregations.content.mAggregations.content[4].setVisible(false);
					//oView.mAggregations.content[0].mAggregations.footer.mAggregations.content.mAggregations.content[10].setVisible(false);
				}.bind(this), 300)
				// setTimeout(function () {
				// 	oView.mAggregations.content[0].mAggregations.footer.mAggregations.content.mAggregations.content[4].setVisible(false);
				// 	oView.mAggregations.content[0].mAggregations.footer.mAggregations.content.mAggregations.content[10].setVisible(false);
				// }.bind(this), 3000)

			},
			onPageReady: async function () {
				this.getView().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::StandardAction::Save").setVisible(false);
                this.getView().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::StandardAction::Cancel").setVisible(false);
				if(sap.ushell.Container){var oUserFirstname = sap.ushell.Container.getService("UserInfo").getUser().getFirstName();
				var oUserEmail=sap.ushell.Container.getService("UserInfo").getUser().getEmail();
				var oUserLastName=sap.ushell.Container.getService("UserInfo").getUser().getLastName();
				this.getView().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::SupplierDetails::FormElement::DataField::contact::firstName::MultiValueField::_mvf").getAggregation("_content")[0].setValue(oUserFirstname);
				this.getView().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::SupplierDetails::FormElement::DataField::contact::lastName::MultiValueField::_mvf").getAggregation("_content")[0].setValue(oUserLastName);
				this.getView().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::SupplierDetails::FormElement::DataField::contact::email::MultiValueField::_mvf").getAggregation("_content")[0].setValue(oUserEmail);
				this.getView().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::SupplierDetails::FormElement::DataField::contact::firstName::MultiValueField::_mvf").getAggregation("_content")[0].setValue(oUserFirstname);
				this.getView().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::SupplierDetails::FormElement::DataField::contact::lastName::MultiValueField::_mvf").getAggregation("_content")[0].setValue(oUserLastName);
				this.getView().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::SupplierDetails::FormElement::DataField::contact::email::MultiValueField::_mvf").getAggregation("_content")[0].setValue(oUserEmail);
				}
			},

			onAfterRendering: function () {
				debugger
			// var oFooter =	this.base.getFooter();
			// var oFooterAction= oFooter.actions;
			// oFooterAction[4].setVisible(false);
	// var oView = this.base.getView().[4].setVisible(false);
	
	// 	oView.mAggregations.content[0].mAggregations.footer.mAggregations.content.mAggregations.content[4].setVisible(false);
	// 	oView.mAggregations.content[0].mAggregations.footer.mAggregations.content.mAggregations.content[10].setVisible(false);
				// 	if (sap.ushell?.Container?.getUser) {
				// 	const oUser = sap.ushell.Container.getUser();
				// 	const sFullName = oUser.getFullName();
				// 	const sEmail = oUser.getEmail();

				// 	var oViews = this._view || (typeof this.getView === "function" && this.getView());
				// 	const oCtx = oViews.getBindingContext();            // root OP context (Submissions)				
				// 	if (!oCtx) return;
				// 	// set value
				// 	oCtx.setProperty("contact.email", sEmail);
				// 	oCtx.setProperty("contact.firstName", sFullName);
				// }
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
