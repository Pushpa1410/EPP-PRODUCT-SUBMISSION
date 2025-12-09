sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"esp/productsubmission/manageinternal/test/integration/pages/SubmissionsList",
	"esp/productsubmission/manageinternal/test/integration/pages/SubmissionsObjectPage"
], function (JourneyRunner, SubmissionsList, SubmissionsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('esp/productsubmission/manageinternal') + '/test/flp.html#app-preview',
        pages: {
			onTheSubmissionsList: SubmissionsList,
			onTheSubmissionsObjectPage: SubmissionsObjectPage
        },
        async: true
    });

    return runner;
});

