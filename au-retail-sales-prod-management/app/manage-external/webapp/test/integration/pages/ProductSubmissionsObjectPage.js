sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'sales.product.manageexternal',
            componentId: 'ProductSubmissionsObjectPage',
            contextPath: '/ProductSubmissions'
        },
        CustomPageDefinitions
    );
});