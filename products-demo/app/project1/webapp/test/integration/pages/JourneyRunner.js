sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/ust/project1/test/integration/pages/ProductsList",
	"com/ust/project1/test/integration/pages/ProductsObjectPage",
	"com/ust/project1/test/integration/pages/OrdersObjectPage"
], function (JourneyRunner, ProductsList, ProductsObjectPage, OrdersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/ust/project1') + '/test/flp.html#app-preview',
        pages: {
			onTheProductsList: ProductsList,
			onTheProductsObjectPage: ProductsObjectPage,
			onTheOrdersObjectPage: OrdersObjectPage
        },
        async: true
    });

    return runner;
});

