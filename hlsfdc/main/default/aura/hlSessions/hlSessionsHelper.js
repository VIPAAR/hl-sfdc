({
    /**
     * Make sure we support this component type.
     * If not, set an error and return false.
     */
    isSupportedComponent : function(component, sObjectName) {
        var supportedComponent = (sObjectName === "Case" || sObjectName === "WorkOrder");
        if (!supportedComponent) {
            console.log("Unsupported component");

            component.set("v.hasErrors", true);
            component.set("v.errorMessage", "Help Lightning is not available for this component.");

            return false;
        }

        return true;
    },

    /**
     * Check if the user we are logged in as is a
     *  valid help lightning user and is part of
     *  the enterprise associated with the configured key.
     */
    checkRegistration : function(component, helper, callback) {
        var action = component.get("c.checkRegistration");
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (component.isValid() && state == "SUCCESS") {
                var result = false;

                var isRegistered = response.getReturnValue();
                if (isRegistered) {
                    result = true;
                } else {
                    // we can't continue
                    component.set("v.hasErrors", true);
                    component.set("v.errorMessage",
                                  "Unable to log in to Help Lightning. Please <a href=\"/apex/HelpLightning_UserSetup\" class=\"uiOutputURL\" target=\"_blank\">configure</a> your Help Lightning account in your Custom Settings.");

                    result = false;
                }
            } else if (component.isValid && state == "ERROR") {
                helper.setErrors(component, "checkRegistration", response);

                result = false;
            }

            // execute our callback
            callback(result);
        });

        $A.enqueueAction(action);
    },

    /**
     * Load the Start a Call settings (workspace call_launchpad
     *  feature and the show custom fields admin setting).
     * Any failure keeps the standard Help Thread view and never
     *  surfaces an error to the user.
     */
    checkStartCallSettings : function(component, helper, callback) {
        var action = component.get("c.getStartCallSettings");
        action.setCallback(this, function(response) {
            var startCallMode = false;
            var showCustomFields = false;

            var state = response.getState();
            var result = response.getReturnValue();
            if (component.isValid() && state == "SUCCESS" && result) {
                startCallMode = result.startCallMode === true;
                showCustomFields = result.showCustomFields === true;
            } else {
                console.log("HL::checkStartCallSettings failed, using Help Thread view:", state);
            }

            if (component.isValid()) {
                component.set("v.startCallMode", startCallMode);
                component.set("v.showCustomFields", showCustomFields);
            }

            callback();
        });

        $A.enqueueAction(action);
    },

    /**
     * Open the end of call custom fields modal for this record's
     *  Help Thread. Only used by the Start a Call view.
     * Skips the modal when the thread has no custom fields.
     */
    openCustomFieldsModal : function(component, helper) {
        var action = component.get("c.getWorkboxDetails");
        action.setParams({
            "sObjectName": component.get("v.sObjectName"),
            "recordId": component.get("v.recordId")
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            var result = response.getReturnValue();
            if (component.isValid() && state == "SUCCESS" && result) {
                var fields = result.customFields || [];
                var hasVisible = fields.some(function(field) {
                    return field.hidden !== true &&
                        (field.type === "TEXT" || field.type === "BOOLEAN" || field.type === "LIST");
                });
                var host = component.find("closeWorkboxHost");
                if (hasVisible && host) {
                    host.openModal(result);
                }
            } else {
                console.error("HL::openCustomFieldsModal failed:", state, response.getError());
            }
        });

        $A.enqueueAction(action);
    },

    /**
     * Initialize the workbox for this Case/WorkOrder.
     * Creates a new workbox if one doesn't already exist.
     */
    initWorkbox : function(component, helper, sObjectName, recordId) {
        var action = component.get("c.initWorkbox");
        action.setParams({
            "sObjectName": sObjectName,
            "recordId": recordId
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (component.isValid() && state == "SUCCESS") {
                var result = response.getReturnValue();
                if (result) {
                    console.log("HL::initWorkbox - workboxId:", result.workboxId, "isNew:", result.isNew);
                    component.set("v.workboxId", result.workboxId);
                }
            } else if (component.isValid() && state == "ERROR") {
                console.error("HL::initWorkbox failed:", response.getError());
            }
        });

        $A.enqueueAction(action);
    },

    /**
     * Enqueue an invite action. In the Start a Call view, first make
     *  sure the record has a workbox in its own transaction, since
     *  Apex can't make the invite callout after saving a new
     *  HLWorkbox__c record in the same transaction.
     */
    enqueueInviteAction : function(component, action, failureMessage) {
        if (!component.get("v.startCallMode")) {
            $A.enqueueAction(action);
            return;
        }

        var initAction = component.get("c.initWorkbox");
        initAction.setParams({
            "sObjectName": component.get("v.sObjectName"),
            "recordId": component.get("v.recordId")
        });
        initAction.setCallback(this, function(response) {
            if (!component.isValid()) {
                return;
            }
            if (response.getState() == "SUCCESS" && response.getReturnValue()) {
                $A.enqueueAction(action);
            } else {
                console.error("HL::initWorkbox failed:", response.getError());
                var toastEvent = $A.get("e.force:showToast");
                toastEvent.setParams({
                    "type": "error",
                    "message": failureMessage
                });
                toastEvent.fire();
            }
        });
        $A.enqueueAction(initAction);
    },

    /**
     * Check to see if this record has a valid contact.
     *
     * Calls the callback with a return value of either:
     *  false -> No valid contact
     *  email:String -> the contact's email
     */
    getContactForRecord : function(component, helper, callback) {
        var rId = component.get("v.recordId");
        var sObjectName = component.get("v.sObjectName");

        var recordAction = component.get("c.getContactForRecord");
        recordAction.setParams({"sObjectName": sObjectName,
                                "recordId": rId});
        recordAction.setCallback(this, function(response) {
            var result = false;

            var state = response.getState();
            if (component.isValid() && state == "SUCCESS") {
                var contact = response.getReturnValue();

                // It is possible that this record does not have
                //  a contact associated with it.
                if (contact != null) {
                    component.set("v.contact", contact);
                    result = contact.Email;
                }
            } else if (component.isValid() && state == "ERROR") {
                helper.setErrors(component, "getContactForRecord", response);
            }

            // execute our callback
            callback(result);
        });

        $A.enqueueAction(recordAction);
    },

    /**
     * Check if an email of a contact is a registered
     *  help lightning user.
     */
    contactIsHLUser : function(component, helper, email, callback) {
        // check if our contact is a Help Lightning User
        var action = component.get("c.isHLUser");
        action.setParams({"email": email});
        action.setCallback(this, function(response) {
            var result = false;

            var state = response.getState();
            if (component.isValid() && state == "SUCCESS") {
                result = response.getReturnValue();
                component.set("v.contactIsHLUser", response.getReturnValue());
            } else if (component.isValid && state == "ERROR") {
                helper.setErrors(component, "isHLUser", response);
            }

            // execute our callback
            callback(result);
        });

        $A.enqueueAction(action);
    },

    /**
     * Open a Help Thread popup window and attach message handler.
     * No HLCall is created upfront - it will be created on CALL_CONNECTED.
     */
    openHelpThreadPopup : function(component, helper, url) {
        console.log("HL::openHelpThreadPopup opening URL:", url);
        var callWindow = window.open(url, "hlPopupWindow", "width=1050,height=700");
        if (callWindow) {
            component.set("v.callWindow", callWindow);
            helper.addMessageHandler(component, helper);
        } else {
            console.error("HL::openHelpThreadPopup - POPUP BLOCKED!");
            var toastEvent = $A.get("e.force:showToast");
            toastEvent.setParams({
                "type": "error",
                "message": "Failed to open window. Please allow popups for this site."
            });
            toastEvent.fire();
        }
    },

    /**
     * Handler for messages from Help Lightning
     */
    messageHandler : function(component, helper, event) {
        var callWindow = component.get("v.callWindow");
        console.log("HL::messageHandler received message:", event.data);
        if (event.source !== callWindow) {
            // This is not our message.
            //
            // Check if our callWindow is still valid and open. If
            // now, remove this handler, it isn't useful anymore
            console.log("HL::messageHandler - message source does not match callWindow, ignoring");
            if (!callWindow || callWindow.closed) {
                helper.removeMessageHandler(component);
            }
            return;
        } else {
            const message = event.data;
            console.log("HL::messageHandler - message from callWindow:", JSON.stringify(message));
            var callId = message.callId;
            console.log("HL::messageHandler - type:", message.type, "callId:", callId);
            if (message.type === 'CALL_CONNECTED') {
                console.log("HL::messageHandler - CALL_CONNECTED received");
                if (callId) {
                    // Create HLCall record now that a call has actually started
                    helper.createCallRecord(component, helper, callId);
                }
            } else if (message.type === 'CALL_DISCONNECTED') {
                console.log("HL::messageHandler - CALL_DISCONNECTED received");
                if (component.get("v.startCallMode")) {
                    helper.handleStartCallEnded(component, helper);
                }
                // Otherwise keep popup open and skip Salesforce call-end modal flow.
                // Help Thread close/custom-field handling lives in the HL popup.
            } else if (message.type === 'CHAT_PHOTO_ADDED') {
                helper.saveChatPhotos(component, helper, [message]);
            } else if (message.type === 'CHAT_PHOTOS_SYNC') {
                helper.saveChatPhotos(component, helper, message.photos || []);
            } else {
                console.log("HL::messageHandler - unrecognized message type:", message.type);
            }
        }
    },

    /**
     * End of call handling for the Start a Call view: close the
     *  popup, refresh the call timeline, and optionally show the
     *  custom fields modal.
     */
    handleStartCallEnded : function(component, helper) {
        helper.removeMessageHandler(component);

        var callWindow = component.get("v.callWindow");
        if (callWindow) {
            setTimeout($A.getCallback(function() {
                callWindow.close();
                if (component.isValid()) {
                    component.set("v.callWindow", null);
                }
            }), 2000);
        }

        helper.pollCalls(component, helper);

        if (component.get("v.showCustomFields")) {
            helper.openCustomFieldsModal(component, helper);
        }
    },

    /**
     * Create an HLCall record when a call actually connects.
     * Uses the pending invite info stored in the component.
     */
    createCallRecord : function(component, helper, callId) {
        var sObjectName = component.get("v.sObjectName");
        var recordId = component.get("v.recordId");
        var email = component.get("v.pendingInviteEmail") || '';
        var phone = component.get("v.pendingInvitePhone") || '';
        var callType = component.get("v.pendingInviteType") || 'Direct';

        var startTime = new Date().toISOString();
        
        var newCall;
        if (sObjectName === "Case") {
            newCall = {'sobjectType': 'helplightning__HLCall__c',
                       'helplightning__Case__c': recordId,
                       'helplightning__Contact_Email__c': email,
                       'helplightning__Contact_Phone__c': phone,
                       'helplightning__HLCall_Id__c': callId,
                       'helplightning__Start_Time__c': startTime,
                       'helplightning__Type__c': callType};
        } else if (sObjectName === "WorkOrder") {
            newCall = {'sobjectType': 'helplightning__HLCall__c',
                       'helplightning__Work_Order__c': recordId,
                       'helplightning__Contact_Email__c': email,
                       'helplightning__Contact_Phone__c': phone,
                       'helplightning__HLCall_Id__c': callId,
                       'helplightning__Start_Time__c': startTime,
                       'helplightning__Type__c': callType};
        } else {
            console.error("HL::createCallRecord - unsupported sObjectName:", sObjectName);
            return;
        }

        var action = component.get("c.saveCall");
        action.setParams({"call": newCall});
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (component.isValid() && state == "SUCCESS") {
                var savedCall = response.getReturnValue();

                // Add to the calls list
                var sessions = component.get("v.calls") || [];
                sessions.splice(0, 0, savedCall);
                component.set("v.calls", sessions);

                // Begin polling for call updates
                helper.beginPolling(component, helper);
            } else {
                console.error("HL::createCallRecord saveCall failed:", state, response.getError());
            }
        });

        $A.enqueueAction(action);
    },

    /**
     * Save Help Thread images relayed from the Help Lightning popup to the linked
     * record. Accepts an array of CHAT_PHOTO_ADDED messages or CHAT_PHOTOS_SYNC
     * photo entries; both expose fileName/mimeType/url. Apex de-dupes by file
     * title, so resends are harmless.
     */
    saveChatPhotos : function(component, helper, photos) {
        if (!photos || photos.length === 0) {
            return;
        }

        var recordId = component.get("v.recordId");
        if (!recordId) {
            console.error("HL::saveChatPhotos - no recordId, skipping");
            return;
        }

        // Normalize and drop entries missing a url or fileName
        var cleaned = [];
        for (var i = 0; i < photos.length; i++) {
            var p = photos[i];
            if (p && p.url && p.fileName) {
                cleaned.push({ fileName: p.fileName, mimeType: p.mimeType, url: p.url });
            }
        }
        if (cleaned.length === 0) {
            return;
        }

        var action = component.get("c.saveChatPhotos");
        action.setParams({ "recordId": recordId, "photosJson": JSON.stringify(cleaned) });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (component.isValid() && state === "SUCCESS") {
                console.log("HL::saveChatPhotos - relayed", cleaned.length, "image(s) for", recordId);
            } else if (component.isValid() && state === "ERROR") {
                console.error("HL::saveChatPhotos failed:", response.getError());
            }
        });

        $A.enqueueAction(action);
    },

    /**
     * Set up a message handler
     *
     * If one exists, remove it first
     */
    addMessageHandler : function(component, helper) {
        // remove any existing one
        helper.removeMessageHandler(component);

        var eventHandler = component.get("v.eventHandler");
        if (eventHandler) {
            window.addEventListener('message', eventHandler);
        }
    },

    /**
     * Remove our message event handler from the main window
     */
    removeMessageHandler : function(component) {
        var eventHandler = component.get("v.eventHandler");
        if (eventHandler) {
            window.removeEventListener('message', eventHandler);
        }
    },

    /**
     * Do an initial update of the calls associated
     *  with this record, and begin polling if
     *  necessary
     */
    updateCalls : function(component, helper, callback) {
        var rId = component.get("v.recordId");
        var sObjectName = component.get("v.sObjectName");

        // get all the known calls associated with this case
        var action = component.get("c.updateCalls");
        action.setParams({"sObjectName": sObjectName,
                           "recordId": rId});
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (component.isValid() && state == "SUCCESS") {
                component.set("v.calls", response.getReturnValue());
            } else if (component.isValid && state == "ERROR") {
                helper.setErrors(component, "updateCalls", response);
            }

            // begin polling for new calls
            helper.beginPolling(component, helper);

            // call our callback.
            callback(true);
        });

        $A.enqueueAction(action);
    },

    createNewCall : function(component, helper, sObjectName, recordId, email, phone, sessionId, fromInvite, url) {
        console.log("creating new session and attaching it to a " + sObjectName);
        var supportedComponent = (sObjectName === "Case" || sObjectName === "WorkOrder");
        if (!supportedComponent) {
            console.log('Unable to createNewCall for unsupported component: ' + sObjectName);
            return;
        }

        var newCall;

        var callType = fromInvite ? "Invitation" : "Direct"

        if (sObjectName === "Case") {
                newCall = {'sobjectType': 'helplightning__HLCall__c',
                           'helplightning__Case__c': recordId,
                           'helplightning__Contact_Email__c': email,
                           'helplightning__Contact_Phone__c': phone,
                           'helplightning__Session_Id__c': sessionId,
                           'helplightning__Type__c': callType}
        } else if (sObjectName == "WorkOrder") {
                newCall = {'sobjectType': 'helplightning__HLCall__c',
                           'helplightning__Work_Order__c': recordId,
                           'helplightning__Contact_Email__c': email,
                           'helplightning__Contact_Phone__c': phone,
                           'helplightning__Session_Id__c': sessionId,
                           'helplightning__Type__c': callType}
        }

        var action = component.get("c.saveCall");
        action.setParams({"call": newCall})
        action.setCallback(this, function(response) {
            var state = response.getState();
            console.log("HL::createNewCall saveCall response state:", state);
            if (component.isValid() && state == "SUCCESS") {
                var sessions = component.get("v.calls");
                var newHLCall = response.getReturnValue();
                console.log("HL::createNewCall newHLCall:", newHLCall);

                // insert at the beginning
                sessions.splice(0, 0, newHLCall);
                component.set("v.calls", sessions);

                url = url + '&callbackState=' + newHLCall.Id;
                console.log("HL::createNewCall opening popup with URL:", url);
                var w = window.open(url, 'webcall', 'toolbar=0,status=0,width=1500,height=900');
                console.log("HL::createNewCall popup window:", w);
                if (!w) {
                    console.error("HL::createNewCall - POPUP BLOCKED! window.open returned null/undefined");
                }
                component.set("v.callWindow", w);
                helper.addMessageHandler(component, helper);
            } else {
                console.error("HL::createNewCall saveCall failed:", state, response.getError());
            }
        });

        $A.enqueueAction(action);

        // begin polling
        helper.beginPolling(component, helper);
    },

    // callId is the call id generated by gss, hlCallId is the id of the HLCall object in salesforce
    // this is backwards from the variable names within a HLCall object, but I think consistent with the rest of the code
    updateCallId : function(component, callId, hlCallId) {
        var action = component.get("c.updateCallId");
        action.setParams({ "callId": callId, "hlCallId": hlCallId });
        $A.enqueueAction(action);
    },

    beginPolling : function(component, helper) {
        var timer = component.get("v.pollTimer");
        if (timer != null) {
            // nothing to do, timer is already working
            return
        } else {
            // create a timer and begin polling
            var timer = window.setInterval(
                $A.getCallback(function() {
                    helper.pollCalls(component, helper)
                }), 30000);

            component.set("v.pollTimer", timer);
        }
    },

    pollCalls : function(component, helper) {
        var rId = component.get("v.recordId");
        var sObjectName = component.get("v.sObjectName");

        var action = component.get("c.updateCalls");
        action.setParams({"sObjectName": sObjectName,
                           "recordId": rId});
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (component.isValid() && state == "SUCCESS") {
                var calls = response.getReturnValue();
                component.set("v.calls", calls);

                // if all the calls are complete, stop
                var complete = calls.every(function(call) {
                    return call.helplightning__Complete__c == true;
                });
                if (complete) {
                    // stop polling
                    var timer = component.get("v.pollTimer");
                    if (timer) {
                        window.clearInterval(timer);

                        // clear out the timer
                        component.set("v.pollTimer", null);
                    } else {
                        console.log("HL: Tried to stop polling, but timer doesn't exist anymore");
                    }
                }
            } else {
                // there was an error polling for calls
                //  let it try again later.
                console.log("HL:updateCalls failed: " + state);
            }
        });

        $A.enqueueAction(action);
    },

    setErrors : function(component, method, response) {
        component.set("v.hasErrors", true);

        var errors = response.getError();
        if (errors) {
            if (errors[0] && errors[0].message) {
                component.set("v.errorMessage", errors[0].message);
            }
        } else {
            console.log("HL::" + method + " response failed: " + response);
        }
    }
})
