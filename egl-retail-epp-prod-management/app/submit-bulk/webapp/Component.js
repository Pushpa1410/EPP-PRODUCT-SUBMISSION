sap.ui.define(["sap/ui/core/UIComponent","sap/ui/Device"], 
function (UIComponent, ODataModel) {
  "use strict";
  return UIComponent.extend("product.submission.ui.Component", {
    metadata: { manifest: "json" },
    init: function () {
      UIComponent.prototype.init.apply(this, arguments);
      sap.ui.getCore().attachThemeChanged(()=>{
          this.getRouter().initialize();
      })
      
      // this.getRouter().initialize(); 
    },
     getContentDensityClass: function () {
 return "sapUiSizeCompact";}
    
  });
});
