sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"fashion/store/fashionstore/test/integration/pages/SectionsList",
	"fashion/store/fashionstore/test/integration/pages/SectionsObjectPage",
	"fashion/store/fashionstore/test/integration/pages/FassionTypesObjectPage"
], function (JourneyRunner, SectionsList, SectionsObjectPage, FassionTypesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('fashion/store/fashionstore') + '/test/flp.html#app-preview',
        pages: {
			onTheSectionsList: SectionsList,
			onTheSectionsObjectPage: SectionsObjectPage,
			onTheFassionTypesObjectPage: FassionTypesObjectPage
        },
        async: true
    });

    return runner;
});

