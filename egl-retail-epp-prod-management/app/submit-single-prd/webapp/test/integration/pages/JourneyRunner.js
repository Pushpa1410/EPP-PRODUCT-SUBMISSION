sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"esp/productsubmission/submitsingleprd/test/integration/pages/SubmissionsObjectPage"
], function (JourneyRunner, SubmissionsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('esp/productsubmission/submitsingleprd') + '/test/flp.html#app-preview',
        pages: {
			onTheSubmissionsObjectPage: SubmissionsObjectPage
        },
        async: true
    });

    return runner;
});

