({
    handleOpenChat : function(component, event, helper) {
        // Forward the LWC event to the parent Aura component
        var workboxId = event.getParam('workboxId');
        var actionType = event.getParam('actionType');
        var auraEvent = component.getEvent('onOpenChatClick');
        auraEvent.setParam("workboxId", workboxId);
        auraEvent.setParam("actionType", actionType || null);
        auraEvent.fire();
    },

    handleSendInvite : function(component, event, helper) {
        // Forward the Start a Call invite to the parent Aura component
        var auraEvent = component.getEvent('onInviteClick');
        auraEvent.setParam("name", event.getParam('name'));
        auraEvent.setParam("email", event.getParam('email'));
        auraEvent.setParam("phone", event.getParam('phone'));
        auraEvent.setParam("message", '');
        auraEvent.fire();
    },

    handleCopyLink : function(component, event, helper) {
        // Forward the Start a Call copy link to the parent Aura component
        var auraEvent = component.getEvent('onCopyLinkClick');
        auraEvent.fire();
    }
})
