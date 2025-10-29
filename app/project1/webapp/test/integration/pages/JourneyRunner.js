sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/SalesOrderHeader0082List",
	"project1/test/integration/pages/SalesOrderHeader0082ObjectPage",
	"project1/test/integration/pages/SalesOrderItem0082ObjectPage"
], function (JourneyRunner, SalesOrderHeader0082List, SalesOrderHeader0082ObjectPage, SalesOrderItem0082ObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onTheSalesOrderHeader0082List: SalesOrderHeader0082List,
			onTheSalesOrderHeader0082ObjectPage: SalesOrderHeader0082ObjectPage,
			onTheSalesOrderItem0082ObjectPage: SalesOrderItem0082ObjectPage
        },
        async: true
    });

    return runner;
});

