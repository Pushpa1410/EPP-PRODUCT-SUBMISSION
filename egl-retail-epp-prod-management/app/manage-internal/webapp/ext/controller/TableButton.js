sap.ui.define([
    "sap/m/MessageToast"
], function(MessageToast) {
    'use strict';

    return {
        /**
         * Generated event handler.
         *
         * @param oContext the context of the page on which the event was fired. `undefined` for list report page.
         * @param aSelectedContexts the selected contexts of the table rows.
         */
        fragment: function(oContext, aSelectedContexts) {
            MessageToast.show("Custom handler invoked.");
        },
        AssignToUser: function() {
            MessageToast.show("Custom handler invoked.");
        },
        RequestSample: function() {
            MessageToast.show("Custom handler invoked.");
        },
        Withdraw: function() {
            MessageToast.show("Custom handler invoked.");
        },
        Restart: function() {
            MessageToast.show("Custom handler invoked.");
        },
        Reject: function() {
            MessageToast.show("Custom handler invoked.");
        }
    };
});