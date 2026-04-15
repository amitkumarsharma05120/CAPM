sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'fashion.store.fashionstore',
            componentId: 'FassionTypesObjectPage',
            contextPath: '/Sections/fassion_types'
        },
        CustomPageDefinitions
    );
});