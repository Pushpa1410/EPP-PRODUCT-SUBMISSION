sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"esp/productsubmission/submitsingle/test/integration/pages/ProductObjectPage"
], function (JourneyRunner, ProductObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('esp/productsubmission/submitsingle') + '/test/flp.html#app-preview',
        pages: {
			onTheProductObjectPage: ProductObjectPage
        },
        async: true
    });

    return runner;
});

