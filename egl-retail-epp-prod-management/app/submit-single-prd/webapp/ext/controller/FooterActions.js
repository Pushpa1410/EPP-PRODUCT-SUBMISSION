sap.ui.define([
  "sap/m/MessageToast"
], function (MessageToast) {
  'use strict';
  return {

    override: {
      // Runs before the page is shown
      onBeforeRendering: function () {
        debugger
      }
    },

    /**
     * Generated event handler.
     *
     * @param oContext the context of the page on which the event was fired. `undefined` for list report page.
     * @param aSelectedContexts the selected contexts of the table rows.
     */

    onInit: function () {
      debugger
      // FE V4 ObjectPage has a stable id "fe::ObjectPage" in most templates.
      // If not found, inspect the view (Ctrl+Shift+P: Support Assistant or UI5 Inspector).
      // var oView = this.base.getView();
      // var oOP = oView.byId("fe::ObjectPage");
      // if (oOP && oOP.attachSectionChange) {
      //   oOP.attachSectionChange(this._onSectionChange, this);
      // } else {
      //   // Fallback (delayed) because OP might not be in the DOM at init time
      //   setTimeout(function () {
      //     var oOP2 = oView.byId("fe::ObjectPage");
      //     if (oOP2 && oOP2.attachSectionChange) {
      //       oOP2.attachSectionChange(this._onSectionChange, this);
      //     }
      //   }.bind(this), 500);
      // }
    },

    onPressSubmit: function () {
      debugger;

   

 debugger;

  var oOP = this._view.getAggregation('content')[0];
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

  // Pick the last target
  var oLastTarget = aTargets[aTargets.length - 1];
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


   
    onPressNext: function () {
      debugger;
      MessageToast.show("Custom handler invoked.");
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
        MessageToast.show("You are already at the last section.");
        return;
      }

      var oNextTarget = aTargets[iNext];
      var sNextId = oNextTarget.getId && oNextTarget.getId();


      //  Update the anchor bar selection (even when items are disabled)
      if (oAnchorBar && typeof oAnchorBar.setSelectedKey === "function" && sNextId) {
        oAnchorBar.setSelectedKey(sNextId);
      }

      // Scroll the Object Page to the next target
      if (typeof oOP.scrollToSection === "function" && sNextId) {
        oOP.scrollToSection(sNextId, 0); // 0 ms or provide a duration
      }
      //Pregressbar
      // this._syncProgressWithSectionIndex(aTargets, iNext);

     // ****Submit button visibility


      // Get the custom Submit button by its generated ID
      var oSubmitButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::SubmitId");
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::pricingPromoDetail" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::rangingLogistics" || sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail" ||  sCurrentKey =="esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails") {
        debugger;
        oSubmitButton.setVisible(true);  // Show button
      }
      else {
        oSubmitButton.setVisible(false); // Hide button
      }

    
    },

  
   _findObjectPage: function(oSource) {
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

},


    onPressBack: function () {
      MessageToast.show("Back section.");

      debugger;
      MessageToast.show("Custom handler invoked.");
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
      }

      // 2) Scroll the Object Page to the next target
      if (typeof oOP.scrollToSection === "function" && sNextId) {
        oOP.scrollToSection(sNextId, 0); // 0 ms or provide a duration
      }

          // ****Submit button visibility


      // Get the custom Submit button by its generated ID
      var oSubmitButton = sap.ui.getCore().byId("esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FooterBar::CustomAction::SubmitId");
      if (sCurrentKey == "esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::AdditionalProductDetail" ||  sCurrentKey =="esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::CostDetails" || sCurrentKey=="esp.productsubmission.submitsingleprd::SubmissionsObjectPage--fe::FacetSection::ContainerDepositScheme") {
        debugger;
        oSubmitButton.setVisible(true);  // Show button
      }
      else {
        oSubmitButton.setVisible(false); // Hide button
      }

      //Progressbar

      this._syncProgressWithSectionIndex(aTargets, iPrev);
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
