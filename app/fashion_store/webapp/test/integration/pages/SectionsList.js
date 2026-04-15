sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'fashion.store.fashionstore',
            componentId: 'SectionsList',
            contextPath: '/Sections'
        },
        CustomPageDefinitions
    );
});