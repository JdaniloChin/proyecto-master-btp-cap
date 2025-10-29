sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'project1',
            componentId: 'SalesOrderItem0082ObjectPage',
            contextPath: '/SalesOrderHeader0082/Items'
        },
        CustomPageDefinitions
    );
});