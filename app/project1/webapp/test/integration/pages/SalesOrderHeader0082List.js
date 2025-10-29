sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'project1',
            componentId: 'SalesOrderHeader0082List',
            contextPath: '/SalesOrderHeader0082'
        },
        CustomPageDefinitions
    );
});