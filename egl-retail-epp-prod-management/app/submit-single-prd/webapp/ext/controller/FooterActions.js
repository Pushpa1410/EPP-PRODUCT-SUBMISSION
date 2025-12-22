sap.ui.define([
  "sap/m/MessageToast",
  "sap/ui/core/message/Message"
], function (MessageToast, Message) {
  'use strict';
  return {

    override: {
      // Runs before the page is shown
      onAfterRendering: function () {

      }
    },

    /**
     * Generated event handler.
     *
     * @param oContext the context of the page on which the event was fired. `undefined` for list report page.
     * @param aSelectedContexts the selected contexts of the table rows.
     */

    onInit: function () {


    },

    onPressSubmit: function () {
      var oSaveBtn = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::savebtn");
      var oBackButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::BtnBack");
      var oNextButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::ExtObjectPage");
      var oConfirmBtn = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::Confirm");
      var oSubmitButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::SubmitId");
      if (oSubmitButton) { oSubmitButton.setVisible(false); }
      if (oBackButton) { oBackButton.setVisible(false); }
      if (oNextButton) { oNextButton.setVisible(false); }
      if (oConfirmBtn) { oConfirmBtn.setVisible(true); }
      if (oSaveBtn) { oSaveBtn.setVisible(true); }

      var oOP = this._view.getAggregation('content')[0];
      var oAnchorBar = oOP.getAggregation("_anchorBar");
      if (!oAnchorBar || typeof oAnchorBar.attachSelect !== "function") { return; }

      // Collect all navigation targets (sections or subsections)
      var aSections = (oOP.getSections && oOP.getSections()) || [];
      var sCurrentKey = oAnchorBar.getSelectedKey();
      var aTargets = [];
      aSections.forEach(function (oSection) {
        var aSubs = oSection.getSubSections && oSection.getSubSections();
        if (aSubs && aSubs.length) {
          aSubs.forEach(function (oSub) { aTargets.push(oSub); });
        } else {
          aTargets.push(oSection);
        }
      });

      if (!aTargets.length) {
        sap.m.MessageToast.show("No sections available.");
        return;
      }

      // Pick the last target
      var oLastTarget = aTargets[8];
      // var oLastTarget = aSections[aSections.length - 1];
      var sLastId = oLastTarget.getId && oLastTarget.getId();

      // Update the AnchorBar selection to last
      if (oAnchorBar && typeof oAnchorBar.setSelectedKey === "function" && sLastId) {
        oAnchorBar.setSelectedKey(sLastId);
      }

      // Scroll the ObjectPage to the last section
      if (typeof oOP.scrollToSection === "function" && sLastId) {
        oOP.scrollToSection(sLastId, 0);
      }

    },
    //     onPressNext: function () {
    //       debugger;
    //       var oFooter = sap.ui.require("esp/productsubmission/submitsingleprd/ext/controller/FooterActions");


    //       // var that = this;
    //       var oView = this._view || (typeof this.getView === "function" && this.getView());
    //       const oCtx = oView.getBindingContext();            // root OP context (Submissions)
    //       const oModel = oCtx?.getModel();
    //       const sEntityPath = oCtx?.getPath();               // e.g., /Submissions(guid'...')
    //       const oMM = sap.ui.getCore().getMessageManager();
    //       var oOP = this._view.getAggregation('content')[0];
    //       var oAnchorBar = oOP.getAggregation("_anchorBar");
    //       if (!oAnchorBar || typeof oAnchorBar.attachSelect !== "function") { return; }
    //       var aSections = (oOP.getSections && oOP.getSections()) || [];
    //       var sCurrentKey = oAnchorBar.getSelectedKey();
    // var oBinding = oView.getController().currentBinding;
    // var oBoundContext = oBinding.getBoundContext();
    // var sPath = oBinding.getPath();
    // var oModels = oBinding.getModel();
    // var oContextBinding = oModels.bindContext(sPath+"/supplier");
    // //oContextBinding.setProperty(sPath + "/productDescription", "siyad")

    //       //***************validation code for each tab 
    //       //**Product Details Tab Validation */
    //       if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails") {
    //         const sValue1 = oCtx.getProperty("product.productDescription"); 
    //         if (!sValue1 || String(sValue1).trim() === "") {
    //           oMM.addMessages(new Message({
    //             message: "What is the Name of your product?”.",
    //             type: sap.ui.core.MessageType.Error,
    //             target: `${sPath}/product/product.productDescription`, // service property path
    //             processor: oModel
    //           }));

    //         }

    //         else {
    //           oFooter.onPressNavigateTONext(this);
    //         }
    //       } else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::SupplierSection") {
    //         oFooter.onPressNavigateTONext(this);
    //       }
    //       else { oFooter.onPressNavigateTONext(this); }
    //     }, 

    onPressNext: async function () {
      debugger;
      var oFooter = sap.ui.require("esp/productsubmission/submitsingleprd/ext/controller/FooterActions");


      // var that = this;
      var oView = this._view || (typeof this.getView === "function" && this.getView());
      const oCtx = oView.getBindingContext();            // root OP context (Submissions)
      const oModel = oCtx?.getModel();
      const sEntityPath = oCtx?.getPath();               // e.g., /Submissions(guid'...')
      const oMM = sap.ui.getCore().getMessageManager();
      var oOP = this._view.getAggregation('content')[0];
      var oAnchorBar = oOP.getAggregation("_anchorBar");
      if (!oAnchorBar || typeof oAnchorBar.attachSelect !== "function") { return; }
      var aSections = (oOP.getSections && oOP.getSections()) || [];
      var sCurrentKey = oAnchorBar.getSelectedKey();
      var oBinding = oView.getController().currentBinding;
      var sPath = oBinding.getPath();
      var oModels = oBinding.getModel();
      var oContextBindingSupplier = oModels.bindContext(sPath + "/supplier?$select=IsActiveEntity,description,supplierID");
      var oContextBindingProduct = oModels.bindContext(sPath + "/product?$select=IsActiveEntity,productDescription,category");

      //***************validation code for each tab*****************

     if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails") {
            const sValue1 = oCtx.getProperty("productDescription"); 
            const sValue2 = oCtx.getProperty("category"); 
            const sValue3 = oCtx.getProperty("subCategory");
            
             const sValue4 = oCtx.getProperty("productBrand"); 
            const sValue5 = oCtx.getProperty("countryOrigin"); 
            const sValue6 = oCtx.getProperty("stateOrigin"); 
             const sValue7 = oCtx.getProperty("wineVarietal"); 
            const sValue8 = oCtx.getProperty("wineRegion"); 
            const sValue9 = oCtx.getProperty("wineSubRegion"); 
             const sValue10 = oCtx.getProperty("wineVintage"); 
            const sValue11 = oCtx.getProperty("segment"); 
           

            if (!sValue1 || String(sValue1).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is the Name of your product?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/productDescription`, // service property path
                processor: oModel
              }));

            }           
            else if (!sValue2 || String(sValue2).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is the Category of your product?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/category`, // service property path
                processor: oModel
              }));
            }
             else if (!sValue3 || String(sValue3).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is the Sub Category of your product?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/subCategory`, // service property path
                processor: oModel
              }));
            }


             else if (!sValue4 || String(sValue4).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is the Brand of your product?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/productBrand`, // service property path
                processor: oModel
              }));
            } else if (!sValue5 || String(sValue5).trim() === "") {
              oMM.addMessages(new Message({
                message: "In which Country is your product produced?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/countryOrigin`, // service property path
                processor: oModel
              }));
            } else if (!sValue6 || String(sValue6).trim() === "") {
              oMM.addMessages(new Message({
                message: "In which State is your product produced?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/stateOrigin`, // service property path
                processor: oModel
              }));
            } else if (!sValue7 || String(sValue7).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is your product’s predominant wine varietal classification?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/wineVarietal`, // service property path
                processor: oModel
              }));
            }else if (!sValue8 || String(sValue8).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is your product’s wine region classification?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/wineRegion`, // service property path
                processor: oModel
              }));
            } else if (!sValue9 || String(sValue9).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is your product’s wine sub-region classification?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/wineSubRegion`, // service property path
                processor: oModel
              }));
            } else if (!sValue10 || String(sValue10).trim() === "") {
              oMM.addMessages(new Message({
                message: "Does your product have a vintage?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/wineVintage`, // service property path
                processor: oModel
              }));
            } else if (!sValue11 || String(sValue11).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is the Segment of your product?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/segment`, // service property path
                processor: oModel
              }));
            }

            else {
              oFooter.onPressNavigateTONext(this);
            }
          }else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::prodSpecsSection") {
              const volume = oCtx.getProperty("volume"); 
                 const volumeUoM = oCtx.getProperty("volumeUoM"); 
                    const containerType = oCtx.getProperty("containerType"); 
               if (!volume || String(volume).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is the Volume of your product’s lowest sellable unit?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/volume`, // service property path
                processor: oModel
              }));

            }  else   if (!volumeUoM || String(volumeUoM).trim() === "") {
              oMM.addMessages(new Message({
                message: "What Unit is your product’s volume measured in?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/volumeUoM`, // service property path
                processor: oModel
              }));

            }  else   if (!containerType || String(containerType).trim() === "") {
              oMM.addMessages(new Message({
                message: "What type of Container does your product come in?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/containerType`, // service property path
                processor: oModel
              }));

            }  
             else{
               oFooter.onPressNavigateTONext(this);
          }
          }else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail") {
               const orderUnit = oCtx.getProperty("orderUnit"); 
               const netLUC= oCtx.getProperty("netLUC"); 
                const currency = oCtx.getProperty("currency"); 
               const rangingBanner= oCtx.getProperty("rangingBanner"); 
              if (!orderUnit || String(orderUnit).trim() === "") {
              oMM.addMessages(new Message({
                message: "How many units are in the Carton/Case we order from you?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/orderUnit`, // service property path
                processor: oModel
              }));

            }  else  if (!rangingBanner || String(rangingBanner).trim() === "") {
              oMM.addMessages(new Message({
                message: "Which businesses are you seeking ranging?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/rangingBanner`, // service property path
                processor: oModel
              }));

            }  else  if (!currency || String(currency).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is the currency used for Net Landed Unit Cost (NLUC)?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/currency`, // service property path
                processor: oModel
              }));

            }  else  if (!netLUC || String(netLUC).trim() === "") {
              oMM.addMessages(new Message({
                message: "What is the Net Landed Unit Cost (NLUC) of your product?”.",
                type: sap.ui.core.MessageType.Error,
                target: `${sPath}/netLUC`, // service property path
                processor: oModel
              }));

            }  
             else {
              oFooter.onPressNavigateTONext(this);
            }
          }

          else{
               oFooter.onPressNavigateTONext(this);
          }





      //** Tab--2 Product Details***********/
      // if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails") {
      //   oMM.removeAllMessages();
      //   if (sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::ProductDetails::FormElement::DataField::product::productDescription::MultiValueField::_mvf").getAggregation("items").length == 0) {
      //     oMM.addMessages(new Message({
      //       message: "Please provide some details about your product",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/product/productDescription`, // service property path
      //       processor: oModel
      //     }
      //     ));
      //   } else if (sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::ProductDetails::FormElement::DataField::product::category::MultiValueField::_mvf").getAggregation("items").length == 0) {
      //     oMM.addMessages(new Message({
      //       message: "What is the Category of your product",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/product/category`, // service property path
      //       processor: oModel
      //     }
      //     ));
      //   }
      //   else {
      //     oMM.removeAllMessages();
      //     oFooter.onPressNavigateTONext(this);

      //   }

      //   // oContextBindingProduct.requestObject().then(function (data) {
      //   //   if (data.value.length==0) {
      //   //     oMM.addMessages(new Message({
      //   //       message: "Please provide some details about your product",
      //   //       type: sap.ui.core.MessageType.Error,
      //   //       target: `${sPath}/product/productDescription`, // service property path
      //   //       processor: oModel
      //   //     }
      //   //     ));
      //   //   }
      //   //   else {
      //   //     oFooter.onPressNavigateTONext(this);
      //   //   }
      //   // })

      // }
      // //************ Tab--1 Supplier Tab   ***************/
      // else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::SupplierSection") {
      //   oMM.removeAllMessages();
      //   if (sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::SupplierDetails::FormElement::DataField::supplier::description::MultiValueField::_mvf").getAggregation("items").length == 0) {

      //     oMM.addMessages(new Message({
      //       message: "What is the Name of your business?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/supplier/description`,
      //       processor: oModel
      //     }
      //     ));
      //   } else {
      //     oMM.removeAllMessages();
      //     oFooter.onPressNavigateTONext(this);
      //   }
      //   //   oContextBindingSupplier.requestObject().then(function (data) {
      //   //   if (data.value.length==0) {
      //   //     oMM.addMessages(new Message({
      //   //       message: "What is the Name of your business?”.",
      //   //       type: sap.ui.core.MessageType.Error,
      //   //       target: `${sPath}/supplier/description`, 
      //   //       processor: oModel
      //   //     }
      //   //     ));

      //   //   }else{oFooter.onPressNavigateTONext(this); }
      //   // })
      // }
      // else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::prodSpecsSection") {
      //   oMM.removeAllMessages();
      //   if (sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::ProductSpecs::FormElement::DataField::product::volume::MultiValueField::_mvf").getAggregation("items").length == 0) {

      //     oMM.addMessages(new Message({
      //       message: "What is the Volume of your product’s lowest sellable unit”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/product/volume`,
      //       processor: oModel
      //     }
      //     ));
      //   }
      //   else if (sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::ProductSpecs::FormElement::DataField::product::volumeUoM::MultiValueField::_mvf").getAggregation("items").length == 0) {

      //     oMM.addMessages(new Message({
      //       message: "What Unit is your product’s volume measured in?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/product/volumeUoM`,
      //       processor: oModel
      //     }
      //     ));
      //   } else if (sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::ProductSpecs::FormElement::DataField::product::alcoholvolume::MultiValueField::_mvf").getAggregation("items").length == 0) {

      //     oMM.addMessages(new Message({
      //       message: "What is the Alcohol by Volume (ABV) Percentage of your product?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/product/alcoholvolume`,
      //       processor: oModel
      //     }
      //     ));
      //   }
      //   else {
      //     oMM.removeAllMessages();
      //     oFooter.onPressNavigateTONext(this);
      //   }
      // }
      // else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail") {
      //   oMM.removeAllMessages();
      //   if (sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::pricingPromoDetail::FormElement::DataField::product::orderUnit::MultiValueField::_mvf").getAggregation("items").length == 0) {

      //     oMM.addMessages(new Message({
      //       message: "How many units are in the Carton/Case we order from you?",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/product/orderUnit`,
      //       processor: oModel
      //     }
      //     ));
      //   } else if (sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::pricingPromoDetail::FormElement::DataField::product::netLUC::MultiValueField::_mvf").getAggregation("items").length == 0) {

      //     oMM.addMessages(new Message({
      //       message: "What is the Net Landed Unit Cost (NLUC) of your product?",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/product/netLUC`,
      //       processor: oModel
      //     }
      //     ));
      //   } else {
      //     oMM.removeAllMessages();
      //     oFooter.onPressNavigateTONext(this);
      //   }
      // }
      // else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics") {
      //   oMM.removeAllMessages();
      //   if (sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FormContainer::FieldGroup::ProductSpecs::FormElement::DataField::product::alcoholvolume::MultiValueField::_mvf").getAggregation("items").length == 0) {

      //     oMM.addMessages(new Message({
      //       message: "What is the Alcohol by Volume (ABV) Percentage of your product?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/product/alcoholvolume`,
      //       processor: oModel
      //     }
      //     ));
      //   }
      //   else {
      //     oMM.removeAllMessages();
      //     oFooter.onPressNavigateTONext(this);
      //   }
      // }

      // else {
       // oMM.removeAllMessages();
      //  oFooter.onPressNavigateTONext(this);
     // }
    },
    onPressNavigateTONext: function (oController) {
      debugger;
      var that = oController;
      var oView = that._view || (typeof that.getView === "function" && that.getView());
      var oOP = oView.getAggregation('content')[0];
      var oAnchorBar = oOP.getAggregation("_anchorBar");
      if (!oAnchorBar || typeof oAnchorBar.attachSelect !== "function") { return; }

      var aSections = (oOP.getSections && oOP.getSections()) || [];
      var sCurrentKey = oAnchorBar.getSelectedKey();
      var aTargets = [];
      aSections.forEach(function (oSection) {
        var aSubs = oSection.getSubSections && oSection.getSubSections();
        if (aSubs && aSubs.length) {
          aSubs.forEach(function (oSub) { aTargets.push(oSub); });
        } else {
          aTargets.push(oSection);
        }
      });

      // Find current index by id match
      var iCurrent = aTargets.findIndex(function (oCtrl) {
        return oCtrl.getId && oCtrl.getId() === sCurrentKey;
      });

      // If not found (keys may differ), try matching by the section id itself (parent)
      if (iCurrent < 0) {
        iCurrent = aTargets.findIndex(function (oCtrl) {
          var oParentSection = oCtrl.getParent && oCtrl.getParent();
          return oParentSection && oParentSection.getId && oParentSection.getId() === sCurrentKey;
        });
      }

      // Compute next index (no wrap; you can enable wrap if desired)
      var iNext = iCurrent >= 0 ? iCurrent + 1 : 1;
      if (iNext >= aTargets.length) {
        return;
      }

      var oNextTarget = aTargets[iNext];
      var sNextId = oNextTarget.getId && oNextTarget.getId();


      //  Update the anchor bar selection (even when items are disabled)
      if (oAnchorBar && typeof oAnchorBar.setSelectedKey === "function" && sNextId) {
        // oAnchorBar.setSelectedKey(sNextId);
        oOP.setSelectedSection(oNextTarget);
        oOP.getAggregation("_anchorBar").getItems().forEach(function (oItem) {
          if (oItem.getText() == oNextTarget.getTitle()) {
            oItem.setEnabled(true);
          }
          else {
            oItem.setEnabled(false);
          }

        });
      }

      // Scroll the Object Page to the next target
      if (typeof oOP.scrollToSection === "function" && sNextId) {
        oOP.scrollToSection(sNextId, 0); // 0 ms or provide a duration
      }
      /* ************Pregressbar************ */
      var oView = that._view || (typeof that.getView === "function" && that.getView());
      var oProgress = oView.getModel("progressModel");

      if (oProgress) {
        //var total = aTargets.length;
        var total = 8;
        var step = 100 / total;
        var pct = Number(((iNext + 1) * step).toFixed(2));  // 12.5, 25, 37.5, ..., 100

        oProgress.setProperty("/totalTabs", total);
        oProgress.setProperty("/currentIndex", iNext);
        oProgress.setProperty("/percent", pct);
      }



      // ****Submit button visibility
      var oNextButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::ExtObjectPage");
      var oSubmitButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::SubmitId");
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {

        oSubmitButton.setVisible(true);  // Show button
      }
      else {
        oSubmitButton.setVisible(false); // Hide button
      }
      //back button visibility
      var oBackButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::BtnBack");

      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::SupplierSection" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::prodSpecsSection" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {

        oBackButton.setVisible(true);  // Show button
      } else {
        oBackButton.setVisible(false);
      }
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {
        oNextButton.setVisible(false);
      } else { oNextButton.setVisible(true); }


    },

    _navigateToNextSection: function () {
      debugger;
      var oOP = this._view.getAggregation('content')[0];
      var oAnchorBar = oOP.getAggregation("_anchorBar");
      if (!oAnchorBar || typeof oAnchorBar.attachSelect !== "function") { return; }

      var aSections = (oOP.getSections && oOP.getSections()) || [];
      var sCurrentKey = oAnchorBar.getSelectedKey();
      var aTargets = [];
      aSections.forEach(function (oSection) {
        var aSubs = oSection.getSubSections && oSection.getSubSections();
        if (aSubs && aSubs.length) {
          aSubs.forEach(function (oSub) { aTargets.push(oSub); });
        } else {
          aTargets.push(oSection);
        }
      });

      // Find current index by id match
      var iCurrent = aTargets.findIndex(function (oCtrl) {
        return oCtrl.getId && oCtrl.getId() === sCurrentKey;
      });

      // If not found (keys may differ), try matching by the section id itself (parent)
      if (iCurrent < 0) {
        iCurrent = aTargets.findIndex(function (oCtrl) {
          var oParentSection = oCtrl.getParent && oCtrl.getParent();
          return oParentSection && oParentSection.getId && oParentSection.getId() === sCurrentKey;
        });
      }

      // Compute next index (no wrap; you can enable wrap if desired)
      var iNext = iCurrent >= 0 ? iCurrent + 1 : 1;
      if (iNext >= aTargets.length) {
        return;
      }

      var oNextTarget = aTargets[iNext];
      var sNextId = oNextTarget.getId && oNextTarget.getId();


      //  Update the anchor bar selection (even when items are disabled)
      if (oAnchorBar && typeof oAnchorBar.setSelectedKey === "function" && sNextId) {
        // oAnchorBar.setSelectedKey(sNextId);
        oOP.setSelectedSection(oNextTarget);
      }

      // Scroll the Object Page to the next target
      if (typeof oOP.scrollToSection === "function" && sNextId) {
        oOP.scrollToSection(sNextId, 0); // 0 ms or provide a duration
      }
      /* ************Pregressbar************ */

      var oProgress = oView.getModel("progressModel");

      if (oProgress) {
        //var total = aTargets.length;
        var total = 8;
        var step = 100 / total;
        var pct = Number(((iNext + 1) * step).toFixed(2));  // 12.5, 25, 37.5, ..., 100

        oProgress.setProperty("/totalTabs", total);
        oProgress.setProperty("/currentIndex", iNext);
        oProgress.setProperty("/percent", pct);
      }



      // ****Submit button visibility
      var oNextButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::ExtObjectPage");
      var oSubmitButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::SubmitId");
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {

        oSubmitButton.setVisible(true);  // Show button
      }
      else {
        oSubmitButton.setVisible(false); // Hide button
      }
      //back button visibility
      var oBackButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::BtnBack");

      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::SupplierSection" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::prodSpecsSection" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {

        oBackButton.setVisible(true);  // Show button
      } else {
        oBackButton.setVisible(false);
      }
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {
        oNextButton.setVisible(false);
      } else { oNextButton.setVisible(true); }
    },


    _findObjectPage: function (oSource) {
      // walk up the parents to find ObjectPageLayout
      let p = oSource;
      while (p && p.getParent && !(p.getMetadata && p.getMetadata().getName() === "sap.uxap.ObjectPageLayout")) {
        p = p.getParent();
      }
      return p;
    },


    productCancel: function (oEvent) {
      sap.m.MessageToast.show("Cancelled.");
      debugger;
      var oNextButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::ExtObjectPage");
      var oBackButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::BtnBack");
      if (oNextButton) { oNextButton.setVisible(true); }
      if (oBackButton) { oBackButton.setVisible(false); }
      var oSaveBtn = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::savebtn");
      if (oSaveBtn) { oSaveBtn.setVisible(false); }
      try {
        const oView = this._view || (typeof this.getView === "function" && this.getView());
        const oOP = oView && oView.getAggregation && oView.getAggregation('content')[0];
        const oAnchorBar = oOP && oOP.getAggregation && oOP.getAggregation("_anchorBar");

        if (!oOP || !oAnchorBar || typeof oOP.getSections !== "function") {
          return;
        }

        const aSections = oOP.getSections() || [];
        const aTargets = [];
        aSections.forEach(function (oSection) {
          const aSubs = oSection.getSubSections && oSection.getSubSections();
          if (aSubs && aSubs.length) {
            aSubs.forEach(function (oSub) { aTargets.push(oSub); });
          } else {
            aTargets.push(oSection);
          }
        });

        if (!aTargets.length) {
          return;
        }

        const sFirstId = aTargets[0].getId && aTargets[0].getId();
        if (!sFirstId) {
          return;
        }

        // Select in AnchorBar and scroll
        if (typeof oAnchorBar.setSelectedKey === "function") {
          oAnchorBar.setSelectedKey(sFirstId);
        }
        if (typeof oOP.scrollToSection === "function") {
          oOP.scrollToSection(sFirstId, 0);
        }

        // If you sync a progress bar, do it here:
        // if (typeof this._syncProgressWithSectionIndex === "function") {
        //   this._syncProgressWithSectionIndex(aTargets, 0);
        // }
      } catch (navErr) {
        // console.warn("Navigation to first tab failed.", navErr);
      }
    },


    _findObjectPage: function (oSource) {
      // walk up the parents to find ObjectPageLayout
      let p = oSource;
      while (p && p.getParent && !(p.getMetadata && p.getMetadata().getName() === "sap.uxap.ObjectPageLayout")) {
        p = p.getParent();
      }
      return p;
    },


    productCancel: function (oEvent) {
      sap.m.MessageToast.show("Cancelled.");
      var oNextButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::ExtObjectPage");
      var oBackButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::BtnBack");
      if (oNextButton) { oNextButton.setVisible(true); }
      if (oBackButton) { oBackButton.setVisible(false); }
      var oSaveBtn = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::savebtn");
      if (oSaveBtn) { oSaveBtn.setVisible(false); }

      try {
        const oView = this._view || (typeof this.getView === "function" && this.getView());
        const oOP = oView && oView.getAggregation && oView.getAggregation('content')[0];
        const oAnchorBar = oOP && oOP.getAggregation && oOP.getAggregation("_anchorBar");

        if (!oOP || !oAnchorBar || typeof oOP.getSections !== "function") {
          return;
        }

        const aSections = oOP.getSections() || [];
        const aTargets = [];
        aSections.forEach(function (oSection) {
          const aSubs = oSection.getSubSections && oSection.getSubSections();
          if (aSubs && aSubs.length) {
            aSubs.forEach(function (oSub) { aTargets.push(oSub); });
          } else {
            aTargets.push(oSection);
          }
        });

        if (!aTargets.length) {
          return;
        }

        const sFirstId = aTargets[0].getId && aTargets[0].getId();
        if (!sFirstId) {
          return;
        }

        // Select in AnchorBar and scroll
        if (typeof oAnchorBar.setSelectedKey === "function") {
          oAnchorBar.setSelectedKey(sFirstId);
        }
        if (typeof oOP.scrollToSection === "function") {
          oOP.scrollToSection(sFirstId, 0);
        }

        // If you sync a progress bar, do it here:
        // if (typeof this._syncProgressWithSectionIndex === "function") {
        //   this._syncProgressWithSectionIndex(aTargets, 0);
        // }
      } catch (navErr) {
        // console.warn("Navigation to first tab failed.", navErr);
      }
    },


    onPressBack: function () {
      var oOP = this._view.getAggregation('content')[0];
      var oAnchorBar = oOP.getAggregation("_anchorBar");
      if (!oAnchorBar || typeof oAnchorBar.attachSelect !== "function") { return; }

      var aSections = (oOP.getSections && oOP.getSections()) || [];
      var sCurrentKey = oAnchorBar.getSelectedKey();

      var aTargets = [];
      aSections.forEach(function (oSection) {
        var aSubs = oSection.getSubSections && oSection.getSubSections();
        if (aSubs && aSubs.length) {
          aSubs.forEach(function (oSub) { aTargets.push(oSub); });
        } else {
          aTargets.push(oSection);
        }
      });

      // Find current index by id match
      var iCurrent = aTargets.findIndex(function (oCtrl) {
        return oCtrl.getId && oCtrl.getId() === sCurrentKey;
      });

      // If not found (keys may differ), try matching by the section id itself (parent)
      if (iCurrent < 0) {
        iCurrent = aTargets.findIndex(function (oCtrl) {
          var oParentSection = oCtrl.getParent && oCtrl.getParent();
          return oParentSection && oParentSection.getId && oParentSection.getId() === sCurrentKey;
        });
      }

      // Compute next index (no wrap; you can enable wrap if desired)
      var iPrev = iCurrent >= 0 ? iCurrent - 1 : -1;
      if (iPrev >= aTargets.length) {
        MessageToast.show("You are already at the last section.");
        return;
      }

      var oNextTarget = aTargets[iPrev];
      var sNextId = oNextTarget.getId && oNextTarget.getId();

      // ---- Programmatic navigation: select + scroll ----
      // 1) Update the anchor bar selection (even when items are disabled)
      if (oAnchorBar && typeof oAnchorBar.setSelectedKey === "function" && sNextId) {
        oAnchorBar.setSelectedKey(sNextId);
        //var sNextTarget=oOP.getSelectedSection();
        var oNextTarget = sap.ui.getCore().byId(sNextId);
        oOP.getAggregation("_anchorBar").getItems().forEach(function (oItem) {
          if (oItem.getText() == oNextTarget.getTitle()) {
            oItem.setEnabled(true);
          }
          else {
            oItem.setEnabled(false);
          }

        });
      }

      // 2) Scroll the Object Page to the next target
      if (typeof oOP.scrollToSection === "function" && sNextId) {
        oOP.scrollToSection(sNextId, 0); // 0 ms or provide a duration
      }

      // ****Submit button visibility


      // Get the custom Submit button by its generated ID
      var oSubmitButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::SubmitId");
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::ContainerDepositScheme") {

        oSubmitButton.setVisible(true);  // Show button
      }
      else {
        oSubmitButton.setVisible(false); // Hide button
      }
      var oBackButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::BtnBack");

      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails") {
        oBackButton.setVisible(false);
      } else { oBackButton.setVisible(true); }
      var oNextButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::ExtObjectPage");

      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::ContainerDepositScheme" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::prodSpecsSection") {
        oNextButton.setVisible(true);
      } else { oNextButton.setVisible(false); }
      //Progressbar

      this._syncProgressWithSectionIndex(aTargets, iPrev);
    },


    // async _saveDocument(skipBindingToView) {
    //   debugger;
    //   const oView = this.getView();
    //   const context = oView.getBindingContext();
    //   const model = oView.getModel("ui");
    //   const awaitCreateDocuments = []; // was: Promise<void | ODataListBinding>[] in TS

    //   // indicates if we are creating a new row in the OP
    //   let executeSideEffectsOnError = false;

    //   // Lock UI during save
    //   if (typeof BusyLocker?.lock === "function") {
    //     BusyLocker.lock(model);
    //   }

    //   try {
    //     // Collaboration discard dialog flow
    //     if (this.collaborativeDraft && this.collaborativeDraft.isCollaborationEnabled && this.collaborativeDraft.isCollaborationEnabled()) {
    //       try {
    //         const dialogAction = await new CollaborationDiscard(oView, true).getUserAction();

    //         // We cancel the action
    //         if (dialogAction === "cancel") {
    //           return;
    //         }

    //         // We keep the draft and leave for LR
    //         if (dialogAction === "keepDraft") {
    //           if (this.collaborativeDraft.disconnect) {
    //             this.collaborativeDraft.disconnect();
    //           }
    //           if (this._routing && this._routing.navigateBackFromContext) {
    //             await this._routing.navigateBackFromContext(context);
    //           }
    //           return;
    //         }
    //       } catch (err) {
    //         // sap/base/Log
    //         if (typeof Log?.error === "function") {
    //           Log.error(`Something went wrong with collaboration discard: ${err}`);
    //         }
    //       }
    //     }

    //     // Ensure previous edit tasks completed
    //     if (this.editFlow && this.editFlow.syncTask) {
    //       await this.editFlow.syncTask();
    //     }

    //     // Handle creation rows in tables (create nested documents before main save)
    //     const tables = (typeof this._findTables === "function" ? this._findTables() : []) || [];
    //     tables.forEach((table) => {
    //       if (!table) return;

    //       const creationRow = table.getCreationRow && table.getCreationRow();
    //       const tableBinding = this._getTableBinding && this._getTableBinding(table);

    //       // Read the creation row context object safely
    //       const creationCtx = creationRow && creationRow.getBindingContext && creationRow.getBindingContext();
    //       const creationObj = creationCtx && creationCtx.getObject && creationCtx.getObject();
    //       const contextKeys = Object.keys(creationObj || {});

    //       // If there are user-entered keys (not UI5 technical ones), we trigger create
    //       const hasBusinessKeys = contextKeys.some((key) => !String(key).startsWith("@$ui5."));
    //       if (hasBusinessKeys && this.editFlow && this.editFlow.createDocument) {
    //         executeSideEffectsOnError = true;

    //         const creationMode = table.data && table.data("creationMode");
    //         const createAtEndFlag = table.data && table.data("createAtEnd");
    //         const createAtEnd = String(createAtEndFlag) === "true";

    //         awaitCreateDocuments.push(
    //           this.editFlow
    //             .createDocument(tableBinding, {
    //               creationMode: creationMode,
    //               creationRow: creationRow,
    //               createAtEnd: createAtEnd,
    //               // When saving, we skip side effects to avoid batch redundancy
    //               skipSideEffects: true
    //             })
    //             .then(() => tableBinding)
    //         );
    //       }
    //     });

    //     // Detect if the save was triggered by the standard FE Save command
    //     const isStandardSave =
    //       skipBindingToView &&
    //       typeof skipBindingToView === "object" &&
    //       typeof skipBindingToView.getSource === "function" &&
    //       skipBindingToView.getSource() &&
    //       typeof skipBindingToView.getSource().getCommand === "function" &&
    //       skipBindingToView.getSource().getCommand() === "Save";

    //     // Wait for all child creates (if any) and collect bindings
    //     const bindings = await Promise.all(awaitCreateDocuments);

    //     // Main save through editFlow
    //     try {
    //       await this.editFlow.saveDocument(context, {
    //         bExecuteSideEffectsOnError: executeSideEffectsOnError,
    //         bindings: bindings,               // ODataListBinding[] in TS; plain array in JS
    //         mergePatchDraft: this.mergePatchDraft,
    //         skipBindingToView: skipBindingToView,
    //         isStandardSave: isStandardSave
    //       });
    //     } catch (error) {
    //       // Show message popover unless recommendation dialog allowed continuing
    //       if (error !== RecommendationDialogDecision?.Continue) {
    //         if (typeof this._showMessagePopover === "function") {
    //           this._showMessagePopover(error);
    //         }
    //       }
    //       // Bubble up so dataloss popup logic can decide follow-up action
    //       throw error;
    //     }
    //   } finally {
    //     // Always unlock UI
    //     if (typeof BusyLocker?.isLocked === "function" && BusyLocker.isLocked(model) && typeof BusyLocker.unlock === "function") {
    //       BusyLocker.unlock(model);
    //     }
    //   }
    // },

    onPressSave: function () {
      debugger;
      //   this.base.getView().getController()._saveDocument();
      this._controller._saveDocument();
    },
    onPressCancel: async function () {

      const oView = this._view || (typeof this.getView === "function" && this.getView());
      if (!oView) {
        sap.m.MessageToast.show("Unable to access view.");
        return;
      }

      const oModel = oView.getModel && oView.getModel();          // OData V4 model
      const oContext = oView.getBindingContext && oView.getBindingContext(); // OP context

      if (!oModel || !oContext) {
        sap.m.MessageToast.show("Unable to access model or binding context.");
        return;
      }

      // ---- Preferred path: Fiori Elements EditFlow (draft-aware)
      try {
        const oExtAPI = (typeof this.getExtensionAPI === "function") && this.getExtensionAPI();
        const oEditFlow = oExtAPI && oExtAPI.getEditFlow && oExtAPI.getEditFlow();

        if (oEditFlow && typeof oEditFlow.cancel === "function") {
          await oEditFlow.cancel();         // discard changes & exit edit mode
          sap.m.MessageToast.show("All changes discarded.");

          // After success, navigate to first tab
          this._navigateToFirstTab();
          return;
        }
      } catch (e) {
        // Fall back below
        // console.warn("EditFlow cancel failed; using manual fallback.", e);
      }

      // ---- Fallback: Manual handling with OData V4
      try {
        const bIsTransient =
          (typeof oContext.isTransient === "function") && oContext.isTransient();

        // Case A: transient (new draft in create mode) → delete context to clear everything
        if (bIsTransient) {
          await oContext.delete();
          sap.m.MessageToast.show("New draft canceled. Inputs cleared.");

          // Navigate to first tab
          this._navigateToFirstTab();
          return;
        }

        // Case B: existing draft or active entity
        // First, revert pending local changes
        if (typeof oModel.resetChanges === "function") {
          oModel.resetChanges();
        }

        // If requirement is to EMPTY fields (not just revert) → safe clear primitives only
        const oData = (typeof oContext.getObject === "function") && oContext.getObject();
        if (oData && typeof oData === "object") {
          const aSkipKeys = []; // e.g. ["submissionID"] if you must preserve certain keys

          Object.keys(oData).forEach(function (sProp) {
            // Guard against falsy/empty property names
            if (!sProp || typeof sProp !== "string" || !sProp.trim()) {
              return; // avoids "Property '' does not exist" errors
            }

            const vVal = oData[sProp];

            // Skip keys explicitly
            if (aSkipKeys.includes(sProp)) {
              return;
            }

            // Skip draft admin block
            if (sProp === "DraftAdministrativeData") {
              return;
            }

            // Skip associations/navigation & nested objects/arrays
            const isObject = vVal && typeof vVal === "object";
            const isArray = Array.isArray(vVal);
            const looksAssoc = isObject && !isArray &&
              (vVal.__ref || vVal.$ref || vVal.$Type || typeof vVal === "object");
            if (isArray || looksAssoc) {
              return;
            }

            // Clear only scalar primitives (string/number/boolean/date/null)
            // Policy: set to null (or "" if you want empty strings)
            oContext.setProperty(sProp, null);
            // Alternative policy:
            // if (typeof vVal === "string") {
            //   oContext.setProperty(sProp, "");
            // } else {
            //   oContext.setProperty(sProp, null);
            // }
          });

          // If you want immediate persistence to draft on server, uncomment:
          // if (typeof oModel.submitBatch === "function") {
          //   await oModel.submitBatch("$auto");
          // }
        }

        sap.m.MessageToast.show("Inputs cleared.");

        // Navigate to first tab
        this._navigateToFirstTab();
      } catch (err) {
        // console.error("Cancel/clear fallback failed:", err);
        sap.m.MessageToast.show("Cancel failed. Please try again.");
      }

    },

    /**
     * Helper: Navigate Object Page to the first tab (first section/subsection).
     */
    _navigateToFirstTab: function () {
      try {
        const oView = this._view || (typeof this.getView === "function" && this.getView());
        const oOP = oView && oView.getAggregation && oView.getAggregation('content')[0];
        const oAnchorBar = oOP && oOP.getAggregation && oOP.getAggregation("_anchorBar");

        if (!oOP || !oAnchorBar || typeof oOP.getSections !== "function") {
          return;
        }

        const aSections = oOP.getSections() || [];
        const aTargets = [];
        aSections.forEach(function (oSection) {
          const aSubs = oSection.getSubSections && oSection.getSubSections();
          if (aSubs && aSubs.length) {
            aSubs.forEach(function (oSub) { aTargets.push(oSub); });
          } else {
            aTargets.push(oSection);
          }
        });

        if (!aTargets.length) {
          return;
        }

        const sFirstId = aTargets[0].getId && aTargets[0].getId();
        if (!sFirstId) {
          return;
        }

        // Select in AnchorBar and scroll
        if (typeof oAnchorBar.setSelectedKey === "function") {
          oAnchorBar.setSelectedKey(sFirstId);
        }
        if (typeof oOP.scrollToSection === "function") {
          oOP.scrollToSection(sFirstId, 0);
        }

        // If you sync a progress bar, do it here:
        // if (typeof this._syncProgressWithSectionIndex === "function") {
        //   this._syncProgressWithSectionIndex(aTargets, 0);
        // }
      } catch (navErr) {
        // console.warn("Navigation to first tab failed.", navErr);
      }
    },
    // Progressbar 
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
    },

    _increaseProgressStep: function (step) {
      var oPI = this._oProgress || this._findHeaderProgress();
      if (!oPI) { return; }
      var v = oPI.getPercentValue?.() || 0;
      v = Math.min(100, v + (step || 10));
      oPI.setPercentValue(v);
      oPI.setDisplayValue(v + "%");
    },

    _decreaseProgressStep: function (step) {
      var oPI = this._oProgress || this._findHeaderProgress();
      if (!oPI) { return; }
      var v = oPI.getPercentValue?.() || 0;
      v = Math.max(0, v - (step || 10));
      oPI.setPercentValue(v);
      oPI.setDisplayValue(v + "%");
    },

    /* =========================
     * Navigation helpers
     * ========================= */

    _buildTargets: function (aSections) {
      var aTargets = [];
      (aSections || []).forEach(function (oSection) {
        var aSubs = oSection.getSubSections?.();
        if (aSubs && aSubs.length) {
          aSubs.forEach(function (oSub) { aTargets.push(oSub); });
        } else {
          aTargets.push(oSection);
        }
      });
      return aTargets;
    },

    _findIndexByKey: function (aTargets, sKey) {
      var i = aTargets.findIndex(function (oCtrl) {
        return oCtrl.getId?.() === sKey;
      });
      if (i >= 0) { return i; }
      // Try parent section id
      return aTargets.findIndex(function (oCtrl) {
        var p = oCtrl.getParent?.();
        return p?.getId?.() === sKey;
      });
    },

    _getObjectPage: function () {
      var oView = this.base.getView();
      // Common stable id; adjust if different in your app
      return oView.byId("fe::ObjectPage") || this._findOPByType();
    },

    // Fallback: find the ObjectPageLayout in view content
    _findOPByType: function () {
      var oView = this.base.getView();
      var aContent = oView.getContent ? oView.getContent() : [];
      var name = "sap.uxap.ObjectPageLayout";
      var stack = aContent.slice();
      while (stack.length) {
        var c = stack.shift();
        if (c?.getMetadata?.().getName() === name) { return c; }
        var kids = (c?.getItems?.() || c?.getContent?.() || []);
        stack.push.apply(stack, kids);
      }
      return null;
    }

  };
});
