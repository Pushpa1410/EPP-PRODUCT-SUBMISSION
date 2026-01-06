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



    onCountryChanged: function () {
      const oAPI = this.base.getExtensionAPI();
      const ctx = oAPI.getBindingContext();
      // 1) Clear state when country changes
      ctx.setProperty("stateOrigin", null);
      // (FE will re-filter the State value help because you already defined SideEffects)
    },

    onPressSubmit: function () {
      var oFooter = sap.ui.require("esp/productsubmission/submitsingleprd/ext/controller/FooterActions");
      var oView = this._view || (typeof this.getView === "function" && this.getView());
      const oCtx = oView.getBindingContext();
      const oModel = oCtx?.getModel();

      const oMM = sap.ui.getCore().getMessageManager();
      var oOP = this._view.getAggregation('content')[0];
      var oAnchorBar = oOP.getAggregation("_anchorBar");
      if (!oAnchorBar || typeof oAnchorBar.attachSelect !== "function") { return; }

      var sCurrentKey = oAnchorBar.getSelectedKey();
      var oBinding = oView.getController().currentBinding;
      var sPath = oBinding.getPath();
      // if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics") {
      //   oMM.removeAllMessages();
      //   const orderUnit = oCtx.getProperty("orderUnit");
      //   const submissionReason = oCtx.getProperty("submissionReason");
      //   const stockAvailability = oCtx.getProperty("stockAvailability");
      //   const productDeleteStm = oCtx.getProperty("productDeleteStm");
      //   const dsdViability = oCtx.getProperty("dsdViability");


      //   if (!orderUnit || String(orderUnit).trim() === "") {
      //     oMM.addMessages(new Message({
      //       message: "What is your proposed Units Per Store Per Week?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/orderUnit`,
      //       processor: oModel
      //     }));
      //   } else if (!submissionReason || String(submissionReason).trim() === "") {
      //     oMM.addMessages(new Message({
      //       message: "Are you submitting for Local Ranging, Seasonal / Job Buy, or the next available Range Review?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/submissionReason`,
      //       processor: oModel
      //     }));
      //   }
      //   else if (!stockAvailability || String(stockAvailability).trim() === "") {
      //     oMM.addMessages(new Message({
      //       message: "When will this product be available for stock delivery within Endeavour?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/stockAvailability`,
      //       processor: oModel
      //     }));
      //   }
      //   else if (!dsdViability || String(dsdViability).trim() === "") {
      //     oMM.addMessages(new Message({
      //       message: "Do you have capability to provide Direct to Store Delivery (DSD) or Fulfilled by Endeavour Direct (fbe) for your product?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/dsdViability`,
      //       processor: oModel
      //     }));
      //   }
      //   else if (!productDeleteStm || String(productDeleteStm).trim() === "") {
      //     oMM.addMessages(new Message({
      //       message: "What is the suggested product?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/productDeleteStm`,
      //       processor: oModel
      //     }));
      //   }
      //   else {
      //     oFooter.onPressNavigateTOSubmit(this);
      //   }
      // } else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail") {
      //   oMM.removeAllMessages();
      //   const maxShelfLife = oCtx.getProperty("maxShelfLife");
      //   const isHazardous = oCtx.getProperty("isHazardous");
      //   const packMaterialType = oCtx.getProperty("packMaterialType");
      //   const tiPalletConfig = oCtx.getProperty("tiPalletConfig");
      //   const hiPalletConfig = oCtx.getProperty("hiPalletConfig");
      //   if (!maxShelfLife || String(maxShelfLife).trim() === "") {
      //     oMM.addMessages(new Message({
      //       message: "What is the maximum shelf life of your product in days?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/maxShelfLife`,
      //       processor: oModel
      //     }));
      //   } else if (!isHazardous || String(isHazardous).trim() === "") {
      //     oMM.addMessages(new Message({
      //       message: "Is your submission considered as a hazardous or Dangerous goods?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/isHazardous`,
      //       processor: oModel
      //     }));
      //   } else if (!hiPalletConfig || String(hiPalletConfig).trim() === "") {
      //     oMM.addMessages(new Message({
      //       message: "What is the number of layers of Cartons/Cases of a pallet(HI)",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/hiPalletConfig`,
      //       processor: oModel
      //     }));
      //   }
      //   else if (!packMaterialType || String(packMaterialType).trim() === "") {
      //     oMM.addMessages(new Message({
      //       message: "What material does your product''s lowest sellable unit come in?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/packMaterialType`,
      //       processor: oModel
      //     }));
      //   } else if (!tiPalletConfig || String(tiPalletConfig).trim() === "") {
      //     oMM.addMessages(new Message({
      //       message: "What is the number of cartons/cases on a layer of a pallet(TI)?”.",
      //       type: sap.ui.core.MessageType.Error,
      //       target: `${sPath}/tiPalletConfig`,
      //       processor: oModel
      //     }));
      //   }
      //   else {
      //     oFooter.onPressNavigateTOSubmit(this);
      //   }
      // }
      // else {
        oFooter.onPressNavigateTOSubmit(this);
      //}
    },
    onPressNavigateTOSubmit: function (oController) {
      var that = oController;

      // Resolve all footer buttons once (we'll toggle visibility depending on user choice)
      var oSaveBtn = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::savebtn");
      var oBackButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::BtnBack");
      var oNextButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::ExtObjectPage");
      var oConfirmBtn = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::Confirm");
      var oSubmitButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::SubmitId");
      sap.m.MessageBox.confirm("Do you want to Submit?", {
        title: "Confirm",
        actions: [sap.m.MessageBox.Action.OK, sap.m.MessageBox.Action.CANCEL],
        emphasizedAction: sap.m.MessageBox.Action.OK,
        onClose: function (sAction) {
          if (sAction === sap.m.MessageBox.Action.OK) {
            var oView = that._view || (typeof that.getView === "function" && that.getView());
            const oProgress = oView.getModel("progressModel");
            if (oProgress) {
              oProgress.setProperty("/labels", "Step 9- Review");
            }

            if (oSubmitButton) { oSubmitButton.setVisible(false); }
            if (oBackButton) { oBackButton.setVisible(false); }
            if (oNextButton) { oNextButton.setVisible(false); }
            if (oConfirmBtn) { oConfirmBtn.setVisible(true); }
            if (oSaveBtn) { oSaveBtn.setVisible(true); }

            var oOP = that._view.getAggregation('content')[0];
            var oAnchorBar = oOP.getAggregation("_anchorBar");
            if (!oAnchorBar || typeof oAnchorBar.attachSelect !== "function") { return; }

            // Collect all navigation targets (sections or subsections)
            var aSections = (oOP.getSections && oOP.getSections()) || [];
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

            // Pick the last target (you were using index 19; keep that if intentional)
            var oLastTarget = aTargets[19] || aTargets[aTargets.length - 1];
            var sLastId = oLastTarget && oLastTarget.getId && oLastTarget.getId();

            // Update the AnchorBar selection to last
            if (oAnchorBar && typeof oAnchorBar.setSelectedKey === "function" && sLastId) {
              oAnchorBar.setSelectedKey(sLastId);
            }

            // Scroll the ObjectPage to the last section
            if (typeof oOP.scrollToSection === "function" && sLastId) {
              oOP.scrollToSection(sLastId, 0);

              oOP.setSelectedSection(oLastTarget);
              oOP.getAggregation("_anchorBar").getItems().forEach(function (oItem) {
                if (oItem.getText() === oLastTarget.getTitle()) {
                  oItem.setEnabled(true);
                } else {
                  oItem.setEnabled(false);
                }
              });
            }
          } else {
            // User cancelled: restore original footer visibility (optional)
            if (oSubmitButton) { oSubmitButton.setVisible(true); }
            if (oBackButton) { oBackButton.setVisible(true); }
            if (oNextButton) { oNextButton.setVisible(true); }
            if (oConfirmBtn) { oConfirmBtn.setVisible(false); }
            if (oSaveBtn) { oSaveBtn.setVisible(false); }
          }
        }
      });
    },

    onPressNext: async function () {
      var oFooter = sap.ui.require("esp/productsubmission/submitsingleprd/ext/controller/FooterActions");
      var oView = this._view || (typeof this.getView === "function" && this.getView());
      const oCtx = oView.getBindingContext();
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
      //***************validation code for each tab*****************
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::SupplierSection") {
        oMM.removeAllMessages();
        const supplierID = oCtx.getProperty("supplierID");
        if (!supplierID || String(supplierID).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the name of your business?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/supplierID`,
            processor: oModel
          }));
        } else {
          oFooter.onPressNavigateTONext(this);
        }

      } else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails") {
        oMM.removeAllMessages();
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
            target: `${sPath}/productDescription`,
            processor: oModel
          }));

        }
        else if (!sValue2 || String(sValue2).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the Category of your product?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/category`,
            processor: oModel
          }));
        }
        else if (!sValue3 || String(sValue3).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the Sub Category of your product?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/subCategory`,
            processor: oModel
          }));
        }


        else if (!sValue4 || String(sValue4).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the Brand of your product?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/productBrand`,
            processor: oModel
          }));
        } else if (!sValue5 || String(sValue5).trim() === "") {
          oMM.addMessages(new Message({
            message: "In which Country is your product produced?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/countryOrigin`,
            processor: oModel
          }));
        } else if (!sValue6 || String(sValue6).trim() === "") {
          oMM.addMessages(new Message({
            message: "In which State is your product produced?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/stateOrigin`,
            processor: oModel
          }));
        } else if (!sValue7 || String(sValue7).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is your product’s predominant wine varietal classification?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/wineVarietal`,
            processor: oModel
          }));
        } else if (!sValue8 || String(sValue8).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is your product’s wine region classification?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/wineRegion`,
            processor: oModel
          }));
        } else if (!sValue9 || String(sValue9).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is your product’s wine sub-region classification?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/wineSubRegion`,
            processor: oModel
          }));
        } else if (!sValue10 || String(sValue10).trim() === "") {
          oMM.addMessages(new Message({
            message: "Does your product have a vintage?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/wineVintage`,
            processor: oModel
          }));
        } else if (!sValue11 || String(sValue11).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the Segment of your product?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/segment`,
            processor: oModel
          }));
        }

        else {
          oFooter.onPressNavigateTONext(this);
        }
      } else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::prodSpecsSection") {
        oMM.removeAllMessages();
        const volume = oCtx.getProperty("volume");
        const volumeUoM = oCtx.getProperty("volumeUoM");
        const containerType = oCtx.getProperty("containerType");
        if (!volume || String(volume).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the Volume of your product’s lowest sellable unit?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/volume`,
            processor: oModel
          }));

        } else if (!volumeUoM || String(volumeUoM).trim() === "") {
          oMM.addMessages(new Message({
            message: "What Unit is your product’s volume measured in?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/volumeUoM`,
            processor: oModel
          }));

        } else if (!containerType || String(containerType).trim() === "") {
          oMM.addMessages(new Message({
            message: "What type of Container does your product come in?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/containerType`,
            processor: oModel
          }));

        }
        else {
          oFooter.onPressNavigateTONext(this);
        }
      } else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail") {
        oMM.removeAllMessages();
        const orderUnit = oCtx.getProperty("orderUnit");
        const netLUC = oCtx.getProperty("netLUC");
        const currency = oCtx.getProperty("currency");
        const rangingBanner = oCtx.getProperty("rangingBanner");
        if (!orderUnit || String(orderUnit).trim() === "") {
          oMM.addMessages(new Message({
            message: "How many units are in the Carton/Case we order from you?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/orderUnit`,
            processor: oModel
          }));

        } else if (!rangingBanner || String(rangingBanner).trim() === "") {
          oMM.addMessages(new Message({
            message: "Which businesses are you seeking ranging?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/rangingBanner`,
            processor: oModel
          }));

        } else if (!currency || String(currency).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the currency used for Net Landed Unit Cost (NLUC)?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/currency`,
            processor: oModel
          }));

        } else if (!netLUC || String(netLUC).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the Net Landed Unit Cost (NLUC) of your product?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/netLUC`,
            processor: oModel
          }));

        }
        else {
          oFooter.onPressNavigateTONext(this);
        }
      } else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics") {
        oMM.removeAllMessages();
        const orderUnit = oCtx.getProperty("orderUnit");
        const submissionReason = oCtx.getProperty("submissionReason");
        const stockAvailability = oCtx.getProperty("stockAvailability");
        const productDeleteStm = oCtx.getProperty("productDeleteStm");
        const dsdViability = oCtx.getProperty("dsdViability");


        if (!orderUnit || String(orderUnit).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is your proposed Units Per Store Per Week?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/orderUnit`,
            processor: oModel
          }));
        } else if (!submissionReason || String(submissionReason).trim() === "") {
          oMM.addMessages(new Message({
            message: "Are you submitting for Local Ranging, Seasonal / Job Buy, or the next available Range Review?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/submissionReason`,
            processor: oModel
          }));
        }
        else if (!stockAvailability || String(stockAvailability).trim() === "") {
          oMM.addMessages(new Message({
            message: "When will this product be available for stock delivery within Endeavour?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/stockAvailability`,
            processor: oModel
          }));
        }
        else if (!dsdViability || String(dsdViability).trim() === "") {
          oMM.addMessages(new Message({
            message: "Do you have capability to provide Direct to Store Delivery (DSD) or Fulfilled by Endeavour Direct (fbe) for your product?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/dsdViability`,
            processor: oModel
          }));
        }
        else if (!productDeleteStm || String(productDeleteStm).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the suggested product?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/productDeleteStm`,
            processor: oModel
          }));
        }
        else {
          oFooter.onPressNavigateTONext(this);
        }
      } else if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail") {
        oMM.removeAllMessages();
        const maxShelfLife = oCtx.getProperty("maxShelfLife");
        const isHazardous = oCtx.getProperty("isHazardous");
        const packMaterialType = oCtx.getProperty("packMaterialType");
        const tiPalletConfig = oCtx.getProperty("tiPalletConfig");
        const hiPalletConfig = oCtx.getProperty("hiPalletConfig");
        if (!maxShelfLife || String(maxShelfLife).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the maximum shelf life of your product in days?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/maxShelfLife`,
            processor: oModel
          }));
        } else if (!isHazardous || String(isHazardous).trim() === "") {
          oMM.addMessages(new Message({
            message: "Is your submission considered as a hazardous or Dangerous goods?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/isHazardous`,
            processor: oModel
          }));
        } else if (!hiPalletConfig || String(hiPalletConfig).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the number of layers of Cartons/Cases of a pallet(HI)",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/hiPalletConfig`,
            processor: oModel
          }));
        }
        else if (!packMaterialType || String(packMaterialType).trim() === "") {
          oMM.addMessages(new Message({
            message: "What material does your product''s lowest sellable unit come in?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/packMaterialType`,
            processor: oModel
          }));
        } else if (!tiPalletConfig || String(tiPalletConfig).trim() === "") {
          oMM.addMessages(new Message({
            message: "What is the number of cartons/cases on a layer of a pallet(TI)?”.",
            type: sap.ui.core.MessageType.Error,
            target: `${sPath}/tiPalletConfig`,
            processor: oModel
          }));
        }
        else {
          oFooter.onPressNavigateTONext(this);
        }
      } else {
        oFooter.onPressNavigateTONext(this);
      }
    },
    onPressNavigateTONext: function (oController) {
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
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::SupplierSection") {
        var lbl = "Step 2 — Product Details    ";
      }
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails") {
        var lbl = "Step 3 — Product Specificationss    ";
      }
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::prodSpecsSection") {
        var lbl = "Step 4 — Pricing & Promo Details";
      }

      if (sCurrentKey === "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail") {
        var lbl = "Step 5 — Ranging & Logistics";
      } if (sCurrentKey === "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics") {
        var lbl = "Step 6 — Additional Product Detail";
      } if (sCurrentKey === "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail") {
        var lbl = "Step 7 — Cost Details";
      } if (sCurrentKey === "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {
        var lbl = "Step 8 — Container Deposit Scheme";
      }

      const oCtx = oView.getBindingContext();

      if (oProgress) {

        var total = 8;
        var step = 100 / total;
        var pct = Number(((iNext + 1) * step).toFixed(2));  // 12.5, 25, 37.5, ..., 100

        oProgress.setProperty("/totalTabs", total);
        oProgress.setProperty("/currentIndex", iNext);
        oProgress.setProperty("/percent", pct);
        oProgress.setProperty("/labels", lbl);
        oCtx.setProperty("Progress", pct);
      }



      // ****Submit button visibility
      var oNextButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::ExtObjectPage");
      var oSubmitButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::SubmitId");
     // if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {
       if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {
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
      // var sCurrentKey = oAnchorBar.getSelectedKey();
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails") {
        var lbl = "Product Details";
      }
      var oProgress = oView.getModel("progressModel");

      if (oProgress) {
        //var total = aTargets.length;
        var total = 8;
        var step = 100 / total;
        var pct = Number(((iNext + 1) * step).toFixed(2));  // 12.5, 25, 37.5, ..., 100

        oProgress.setProperty("/totalTabs", total);
        oProgress.setProperty("/currentIndex", iNext);
        oProgress.setProperty("/percent", pct);
        oProgress.setProperty("/labels", lbl);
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



    _findObjectPage: function (oSource) {
      // walk up the parents to find ObjectPageLayout
      let p = oSource;
      while (p && p.getParent && !(p.getMetadata && p.getMetadata().getName() === "sap.uxap.ObjectPageLayout")) {
        p = p.getParent();
      }
      return p;
    },

    //original
    // onPressCancel: function (oEvent) {
    //   new Promise(function (resolve) {
    //     sap.m.MessageBox.confirm(
    //       "You are closing the submission form. Do you want to save a draft and continue later?",
    //       {
    //         icon: sap.m.MessageBox.Icon.WARNING,
    //         title: "Confirm Cancel",
    //         actions: [sap.m.MessageBox.Action.YES, sap.m.MessageBox.Action.NO],
    //         onClose: function (sAction) {
    //           resolve(sAction === sap.m.MessageBox.Action.YES);
    //         }
    //       }
    //     );
    //   }).then(function (bConfirmed) {
    //     if (!bConfirmed) {
    //       return;
    //     }
    //     const oView = this._view || (typeof this.getView === "function" && this.getView());
    //     var oContext = oView.getBindingContext();
    //     oContext.delete("$direct").then(function () {

    //     }).catch(function (oError) {
    //       HTMLFormControlsCollection.log(oError);
    //     });
    //     window.top.location.replace("#Shell-home");
    //     var oProgress = oView.getModel("progressModel");

    //     if (oProgress) {

    //       oProgress.setProperty("/labels", "Step 1- Supplier Details");
    //     }
    //     var oNextButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::ExtObjectPage");
    //     var oBackButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::BtnBack");
    //     if (oNextButton) { oNextButton.setVisible(true); }
    //     if (oBackButton) { oBackButton.setVisible(false); }

    //     var oSaveBtn = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::savebtn");
    //     if (oSaveBtn) { oSaveBtn.setVisible(false); }
    //   }.bind(this)); // bind 'this' so inside then() you can access controller instance
    // },

    onPressCancel: function (oEvent) {
      var oFooter = sap.ui.require("esp/productsubmission/submitsingleprd/ext/controller/FooterActions");
      new Promise(function (resolve) {
        sap.m.MessageBox.confirm(
          "You are closing the submission form. Do you want to save a draft and continue later?",
          {
            icon: sap.m.MessageBox.Icon.WARNING,
            title: "Confirm Cancel",
            actions: [sap.m.MessageBox.Action.YES, sap.m.MessageBox.Action.NO],
            onClose: function (sAction) {
              resolve(sAction === sap.m.MessageBox.Action.YES);
            }
          }
        );
      }).then(function (bConfirmed) {
        if (!bConfirmed) {
          // 👉 User clicked NO → call your method
          oFooter._navigateToFirstTab(this);
          return; // exit after calling test()
        }

        // 👉 User clicked YES → proceed with your existing YES flow
        const oView = this._view || (typeof this.getView === "function" && this.getView());
        const oContext = oView.getBindingContext();

        // If this is intended to discard the current draft, keep it; otherwise remove this block.
        oContext.delete("$direct").then(function () {
          // Successfully deleted (discarded) context/draft
        }).catch(function (oError) {
          // Use a valid logger
          console.error(oError);
          sap.m.MessageBox.error(oError.message || "Failed to discard draft/context");
        });

        // Navigate back to FLP home
        window.top.location.replace("#Shell-home");

        // Update progress model label (optional UI reset)
        const oProgress = oView.getModel("progressModel");
        if (oProgress) {
          oProgress.setProperty("/labels", "Step 1- Supplier Details");
        }

        // Footer buttons visibility reset
        const oNextButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::ExtObjectPage");
        const oBackButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::BtnBack");
        if (oNextButton) { oNextButton.setVisible(true); }
        if (oBackButton) { oBackButton.setVisible(false); }

        const oSaveBtn = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::savebtn");
        if (oSaveBtn) { oSaveBtn.setVisible(false); }
      }.bind(this)); // bind 'this' so inside then() you can access controller instance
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

      /* ************ Progress bar (decrease) ************ */
      var oView = this._view || (typeof this.getView === "function" && this.getView());
      var oProgress = oView.getModel("progressModel");

      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::productDetails") {
        var lbl = "Step 1- Supplier Details";
      }
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::prodSpecsSection") {
        var lbl = "Step 2 — Product Details    ";
      }

      if (sCurrentKey === "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail") {
        var lbl = "Step 3 — Product Specificationss    ";
      } if (sCurrentKey === "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics") {
        var lbl = "Step 4 — Pricing & Promo Details";
      } if (sCurrentKey === "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail") {
        var lbl = "Step 5 — Ranging & Logistics";
      } if (sCurrentKey === "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {
        var lbl = "Step 6 — Additional Product Detail";
      }
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::ContainerDepositScheme") {
        var lbl = "Step 7 — Cost Details";
      }
      if (oProgress) {
        var total = 8;
        var step = 100 / total;
        var pct = Number(((iPrev + 1) * step).toFixed(2)); // 12.5, 25, ..., based on previous index

        oProgress.setProperty("/totalTabs", total);
        oProgress.setProperty("/currentIndex", iPrev);
        oProgress.setProperty("/percent", pct);
        oProgress.setProperty("/labels", lbl);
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
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::CustomSection::SupplierReview") {
        oNextButton.setVisible(false);
      }
      //Progressbar

      this._syncProgressWithSectionIndex(aTargets, iPrev);
    },


    // onPressSave: function () {

    //   //   this.base.getView().getController()._saveDocument();
    //   this._controller._saveDocument();
    // },

    // onPressSave: function () {
    //   sap.m.MessageBox.confirm(
    //     "Do you want to submit the changes?", // Confirmation text
    //     {
    //       title: "Confirm Submit",            // Dialog title
    //       actions: [sap.m.MessageBox.Action.OK, sap.m.MessageBox.Action.CANCEL],
    //       emphasizedAction: sap.m.MessageBox.Action.OK,
    //       onClose: function (oAction) {
    //         if (oAction === sap.m.MessageBox.Action.OK) {
    //           // Proceed with save
    //         }
    //       }.bind(this) // Ensure 'this' refers to your controller extension
    //     }
    //   );
    // },



    onPressSave: function () {


      sap.m.MessageBox.confirm(
        "Do you want to submit the changes?",
        {
          title: "Confirm Submit",
          actions: [sap.m.MessageBox.Action.OK, sap.m.MessageBox.Action.CANCEL],
          emphasizedAction: sap.m.MessageBox.Action.OK,
          onClose: async function (oAction) {
            if (oAction === sap.m.MessageBox.Action.OK) {
              var oView = this._view || (typeof this.getView === "function" && this.getView());      // FE controller extension
              const oCtx = oView.getBindingContext();  // V4 Context

              try {
                // ✅ V4 way: set on the context, not the model
                await oCtx.setProperty("status", "Submitted");
                // Alternative: await oCtx.update({ status: "Submitted" });

                // Then trigger FE save (handles draft save/activate)
                await this._controller._saveDocument();

                sap.m.MessageToast.show("Product Submitted Sucessfully");
                  window.top.location.replace("#Shell-home");
              } catch (e) {
                sap.m.MessageBox.error(e.message || "Save failed");
              }
            }
          }.bind(this)
        }
      );

    },


    _navigateToFirstTab: function (controller) {
          var that = controller;
        var oView = that._view || (typeof that.getView === "function" && that.getView());
       const oProgress = oView.getModel("progressModel");
    if (oProgress) {
      oProgress.setProperty("/labels", "Step 1- Supplier Details");
    }
  

      try {
        const oView = that._view || (typeof that.getView === "function" && that.getView());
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
