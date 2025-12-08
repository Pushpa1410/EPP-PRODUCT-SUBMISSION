sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"sales/product/manageexternal/test/integration/pages/ProductSubmissionsList",
	"sales/product/manageexternal/test/integration/pages/ProductSubmissionsObjectPage"
], function (JourneyRunner, ProductSubmissionsList, ProductSubmissionsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('sales/product/manageexternal') + '/test/flp.html#app-preview',
        pages: {
			onTheProductSubmissionsList: ProductSubmissionsList,
			onTheProductSubmissionsObjectPage: ProductSubmissionsObjectPage
        },
        async: true
    });

    return runner;
});

