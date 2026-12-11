/* -*- Mode: java; -*- */

/**
 * HLSessionControllerTest.cls
 *
 * Copyright (c) 2017 HelpLightning Inc.
 * https://helplightning.com
 */

@isTest
private class HLSessionControllerTest {

    /**
     * Mocker for the testUpdateCallsCase
     */
    class UpdateCallsCaseMocker implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());

            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/enterprise/sessions/')) {
                // return some help lightning calls.
                List<String> parts = endpoint.getPath().split('/');
                String sessionId = parts.get(parts.size()-1);

                List<Object> calls = new List<Object>();
                if (sessionId == 'aabbccdd') {
                    Map<String,Object> call = new Map<String,Object>{
                            'session_id' => 'aabbccdd',
                            'call_id' => 'abcd',
                            'dialer' => new Map<String,Object>{
                                    'id' => '432',
                                    'name' => 'support',
                                    'email' => 'support@helplightning.com'
                                    },
                            'receiver' => new Map<String,Object>{
                                    'id' => '22',
                                    'name' => 'contact1',
                                    'email' => 'contact1@helplightning.com'
                                    },
                            'start_time' => '2017-06-28T11:30:02-05',
                            'end_time' => '2017-06-28T11:40:02-05',
                            'complete' => true,
                            'successful' => true,
                            'duration' => 600
                            };
                    calls.add(call);
                } else if (sessionId == 'wwxxyyzz') {
                    Map<String,Object> call = new Map<String,Object>{
                            'session_id' => 'wwxxyyzz',
                            'call_id' => 'wxyz',
                            'dialer' => new Map<String,Object>{
                                    'id' => '432',
                                    'name' => 'support',
                                    'email' => 'support@helplightning.com'
                                    },
                            'receiver' => new Map<String,Object>{
                                    'id' => '22',
                                    'name' => 'contact1',
                                    'email' => 'contact1@helplightning.com'
                                    },
                            'start_time' => '2017-06-28T11:36:05-05',
                            'end_time' => '2017-06-28T11:42:05-05',
                            'complete' => true,
                            'successful' => false,
                            'duration' => 360
                            };
                    calls.add(call);
                }

                // return this as a serialized list of maps.
                response.setBody(JSON.serialize(calls));
                response.setStatusCode(200);
            } else if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/enterprise/calls/')) {
                // return some help lightning calls.
                List<String> parts = endpoint.getPath().split('/');
                String callId = parts.get(parts.size()-1);

                Map<String,Object> call = null;
                if (callId == 'abcd') {
                    call = new Map<String,Object>{
                            'call' => new Map<String,Object>{
                                    'session' => 'abcd',
                                    'timeCallStarted' => '1498667402.000',
                                    'timeCallEnded' => '1498668002.000',
                                    'reasonCallEnded' => 'Call Ended',
                                    'callDuration' => 600,
                                    'dialer' => new Map<String,Object>{
                                            'id' => '432',
                                            'name' => 'support',
                                            'email' => 'support@helplightning.com'
                                        },
                                    'receiver' => new Map<String,Object>{
                                            'id' => '22',
                                             'name' => 'contact1',
                                             'email' => 'contact1@helplightning.com'
                                             }
                                }
                        };
                } else if (callId == 'wxyz') {
                    call = new Map<String,Object>{
                            'call' => new Map<String,Object>{
                                    'session' => 'wxyz',
                                    'timeCallStarted' => '1498667765.000',
                                    'timeCallEnded' => '1498668125.000',
                                    'reasonCallEnded' => 'Timed out',
                                    'callDuration' => 360,
                                    'dialer' => new Map<String,Object>{
                                            'id' => '432',
                                            'name' => 'support',
                                            'email' => 'support@helplightning.com'
                                        },
                                    'receiver' => new Map<String,Object>{
                                            'id' => '22',
                                             'name' => 'contact1',
                                             'email' => 'contact1@helplightning.com'
                                             }
                                }
                        };
                }
                response.setBody(JSON.serialize(call));
                response.setStatusCode(200);
            } else {
                // error
                response.setStatusCode(500);
            }

            return response;
        }
    }
    /**
     * Mocker for the testUpdateCallsWorkOrder
     */
    class UpdateCallsWorkOrderMocker implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());

            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/enterprise/sessions/')) {
                // return some help lightning calls.
                List<String> parts = endpoint.getPath().split('/');
                String sessionId = parts.get(parts.size()-1);

                List<Object> calls = new List<Object>();

                if (sessionId == 'jjkkllmmn') {
                    Map<String,Object> call = new Map<String,Object>{
                            'session_id' => 'jjkkllmmn',
                            'call_id' => '',
                            'dialer' => new Map<String,Object>{
                                    'id' => '432',
                                    'name' => 'support',
                                    'email' => 'support@helplightning.com'
                                    },
                            'receiver' => new Map<String,Object>{
                                    'id' => '22',
                                    'name' => 'contact1',
                                    'email' => 'contact1@helplightning.com'
                                    },
                            'start_time' => '2017-06-28T11:36:05-05',
                            'end_time' => '2017-06-28T11:42:05-05',
                            'complete' => true,
                            'successful' => false,
                            'duration' => 360
                            };
                    calls.add(call);
                }

                // return this as a serialized list of maps.
                response.setBody(JSON.serialize(calls));
                response.setStatusCode(200);
            } else {
                // error
                response.setStatusCode(500);
            }

            return response;
        }
    }
    /**
     * Mocker for the testGetSession
     * This is more of a test of the mocker than it is the actual method
     */
    class GetSessionMocker implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());

            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/sessions/')) {
                // return some help lightning calls.
                List<String> parts = endpoint.getPath().split('/');
                String sessionId = parts.get(parts.size()-1);

                HLModelSession result = new HLModelSession(sessionId, 'token', false, new List<helplightning.HLModelSessionUser>());

                // return this as a serialized list of maps.
                response.setBody(JSON.serialize(result));
                response.setStatusCode(200);
            } else {
                // error
                response.setStatusCode(500);
            }

            return response;
        }
    }
    /**
     * Mocker for the isHLUser
     */
    class IsHLUserMocker implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());

            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1/search')) {
                Map<String,Object> body = (Map<String,Object>)JSON.deserializeUntyped(req.getBody());

                List<Object> result = new List<Object>();
                if (body.get('search_term') == 'support@helplightning.com') {
                    result.add(new Map<String,Object>{
                            'id' => 234,
                            'name' => 'Support',
                            'username' => 'support',
                            'active' => true,
                            'token' => 'my-token',
                            'avatar' => new Map<String,String> {
                                    'original' => '/path/to/avatar.jpg',
                                    'thumb' => '/path/to/avatar-thumb.jpg'
                            }
                        });
                }

                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else {
                response.setStatusCode(500);
            }
            return response;
        }
    }
    /**
     * Mocker for the checkRegistration
     */
    class CheckRegistrationMocker implements HttpCalloutMock {
        // this flag is used to simulate how many workspaces
        // this user might be in. Setting this to 0 is going to
        // indicate that the key used is a key for a workspace.
        // Settings this to > 0, indicates that the key is for
        // a Site, and we need to find an alias user. Ideally,
        // there is only 1 workspace, but if there are more than
        // that, this will fail unless the user has set a default.
        Integer numWorkspaces;
        // when true, the first workspace (id 50) is returned as deactivated
        Boolean firstInactive = false;
        CheckRegistrationMocker(Integer numWorkspaces) {
          this.numWorkspaces = numWorkspaces;
        }
        CheckRegistrationMocker(Integer numWorkspaces, Boolean firstInactive) {
          this.numWorkspaces = numWorkspaces;
          this.firstInactive = firstInactive;
        }
        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());

            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/enterprise/users')) {
                Map<String, Object> result = new Map<String, Object>();

                if (endpoint.getQuery() == 'filter=email%3Dsupport%40helplightning.com') {
                    result.put('total_entries', 1);
                    result.put('entries', new List<Object> {
                            new Map<String,Object>{
                                'id' => 24,
                                'name' => 'Support',
                                'username' => 'support',
                                'email' => 'support@helplightning.com',
                                'available' => true,
                                'status' => 0,
                                'avatar' => new Map<String,String> {
                                        'original' => 'orig.jpg',
                                        'thumb' => 'thumb.jpg'
                                    },
                                'token' => 'valid-token'
                                }
                        });
                } else if (endpoint.getQuery() == 'filter=email%3Doverride1534%40helplightning.com') {
                    // this is a valid user, but we are going to fake
                    //  not return a valid token
                    result.put('total_entries', 1);
                    result.put('entries', new List<Object> {
                            new Map<String,Object>{
                                'id' => 242,
                                'name' => 'Override',
                                'username' => 'override1534',
                                'email' => 'override1534@helplightning.com',
                                'available' => true,
                                'status' => 0,
                                'avatar' => new Map<String,String> {
                                        'original' => 'orig.jpg',
                                        'thumb' => 'thumb.jpg'
                                    },
                                'token' => 'valid-token'
                                }
                        });
                } else {
                    result.put('total_entries', 0);
                    result.put('entries', new List<Object>{});
                }
                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1r1/enterprise/workspaces')) {
              Map<String, Object> result = new Map<String, Object>();
              result.put('total_entries', numWorkspaces);
              result.put('total_pages', 1);
              List<Map<String,Object>> entries = new List<Map<String,Object>>();
              for (Integer i = 0; i < numWorkspaces; i++) {
                  Integer workspaceId = 50 + i;
                  System.debug('adding workspace entry ' + workspaceId);
                  entries.add(new Map<String,Object>{
                          'id' => workspaceId,
                          'name' => 'name_' + workspaceId,
                          'token' => 'valid-token',
                          'active' => !(firstInactive && i == 0)
                      });
              }
              result.put('entries', entries);

              System.debug('returning result');
              response.setStatusCode(200);
              response.setBody(JSON.serialize(result));
            }  else {
                response.setStatusCode(500);
            }
            return response;
        }
    }
    /**
     * Mocker for the testMakeSessionWith
     */
    class MakeSessionWithMocker implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());

            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/enterprise/users')) {
                Map<String, Object> result = new Map<String, Object>();

                if (endpoint.getQuery() == 'filter=email%3Dsupport%40helplightning.com') {
                    result.put('total_entries', 1);
                    result.put('entries', new List<Object> {
                            new Map<String,Object>{
                                'id' => 24,
                                'name' => 'Support',
                                'username' => 'support',
                                'email' => 'support@helplightning.com',
                                'available' => true,
                                'status' => 0,
                                'avatar' => new Map<String,String> {
                                        'original' => 'orig.jpg',
                                        'thumb' => 'thumb.jpg'
                                    },
                                'token' => 'valid-token'
                                }
                        });
                } else {
                    result.put('total_entries', 0);
                    result.put('entries', new List<Object>{});
                }
                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));

            } else if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1/search')) {
                Map<String,Object> body = (Map<String,Object>)JSON.deserializeUntyped(req.getBody());

                List<Object> result = new List<Object>();
                if (body.get('search_term') == 'contact1@helplightning.com') {
                    result.add(new Map<String,Object>{
                            'id' => 265,
                            'name' => 'Contact 1',
                            'username' => 'contact1',
                            'active' => true,
                            'token' => 'my-token',
                            'avatar' => new Map<String,String> {
                                    'original' => '/path/to/avatar.jpg',
                                    'thumb' => '/path/to/avatar-thumb.jpg'
                            }
                        });
                }

                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));

            } else if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1/sessions')) {
                Map<String,Object> result = new Map<String,Object>{
                        'id' => 'session_abcd',
                        'token' => 'session_abcd_token',
                        'video_active' => false,
                        'users' => new List<Object>{
                                new Map<String,Object> {
                                    'id' => 5,
                                    'name' => 'Support',
                                    'token' => 'support-public-token',
                                    'username' => 'support',
                                    'avatar' => new Map<String,String> {
                                            'original' => 'avatar1.jpg',
                                            'thumb' => 'avatar1_thumb.jpg'
                                            }
                                },
                                new Map<String,Object> {
                                    'id' => 265,
                                    'name' => 'Contact 1',
                                    'token' => 'contact-public-token',
                                    'username' => 'contact1',
                                    'avatar' => new Map<String,String> {
                                            'original' => 'avatar2.jpg',
                                            'thumb' => 'avatar2_thumb.jpg'
                                            }
                                }
                            }
                    };

                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));

            } else if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1/session/video')) {
                Map<String,Object> result = new Map<String,Object>{
                        'gss_info' => new Map<String,Object>{
                                'token' => 'gss-token',
                                'server' => 'gss+ssl://gss-001.helplightning.net',
                                'wsserver' => 'wss://gss-001.helplightning.net'
                            }
                    };

                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));

            } else {
                response.setStatusCode(500);
            }

            return response;
        }
    }
    /**
     * Mocker for the testSendOneTimeUseLink
     */
    class SendOneTimeUseLinkMocker implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());

            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/enterprise/users')) {
                Map<String, Object> result = new Map<String, Object>();

                if (endpoint.getQuery() == 'filter=email%3Dsupport%40helplightning.com') {
                    result.put('total_entries', 1);
                    result.put('entries', new List<Object> {
                            new Map<String,Object>{
                                'id' => 234,
                                'name' => 'Support',
                                'username' => 'support',
                                'active' => true,
                                'token' => 'my-token',
                                'avatar' => new Map<String,String> {
                                        'original' => '/path/to/avatar.jpg',
                                        'thumb' => '/path/to/avatar-thumb.jpg'
                                }
                            }
                        });
                } else if (endpoint.getQuery() == 'filter=email%3Dsupport3%40helplightning.com') {
                    // this is a valid user, but we are going to fake
                    //  not return a valid token
                    result.put('total_entries', 1);
                    result.put('entries', new List<Object> {
                            new Map<String,Object>{
                                'id' => 234,
                                'name' => 'Support 3',
                                'username' => 'support3',
                                'active' => true,
                                'avatar' => new Map<String,String> {
                                        'original' => '/path/to/avatar.jpg',
                                        'thumb' => '/path/to/avatar-thumb.jpg'
                                }
                            }
                        });
                } else {
                    result.put('total_entries', 0);
                    result.put('entries', new List<Object>{});
                }
                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1/sessions/link/invite')) {
                Map<String,Object> body = (Map<String,Object>)JSON.deserializeUntyped(req.getBody());
                if (body.get('recipientEmail') == 'invalid-user@helplightning.com') {
                    // simulate invalid
                    response.setStatusCode(500);
                } else {
                    response.setStatusCode(200);
                    response.setBody(JSON.serialize(true));
                }
            } else if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/info')) {
                Map<String, Object> result = new Map<String, Object>{
                        'id' => 234,
                        'name' => 'Support',
                        'username' => 'support',
                        'email' => 'support@helplightning.com',
                        'avatar' => new Map<String,String> {
                                'original' => '/path/to/avatar.jpg',
                                'thumb' => '/path/to/avatar-thumb.jpg'
                                },
                        'available' => true,
                        'active' => true,
                        'status' => 0,
                        'personal_room_url' => '/meet/support',
                        'personal_room_session_id' => 'xxx-yyyy-zzz'
                        };

                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/sessions/xxx-yyyy-zzz')) {
                Map<String,Object> result = new Map<String,Object>{
                        'id' => 'xxx-yyyy-zzz',
                        'token' => 'session_token',
                        'video_active' => false,
                        'users' => new List<Object>{
                                new Map<String,Object> {
                                    'id' => 5,
                                    'name' => 'Support',
                                    'token' => 'support-public-token',
                                    'username' => 'support',
                                    'avatar' => new Map<String,String> {
                                            'original' => 'avatar1.jpg',
                                            'thumb' => 'avatar1_thumb.jpg'
                                            }
                                }
                            }
                    };
                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1/session/video')) {
                Map<String,Object> result = new Map<String,Object>{
                        'gss_info' => new Map<String,Object>{
                                'token' => 'gss-token',
                                'server' => 'gss+ssl://gss-001.helplightning.net',
                                'wsserver' => 'wss://gss-001.helplightning.net'
                            }
                    };

                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1r1/workboxes')) {
                // Create workbox endpoint
                Map<String,Object> result = new Map<String,Object>{
                        'id' => 12345,
                        'token' => 'workbox-token-123',
                        'status' => 'REPORTED',
                        'title' => 'Test Workbox'
                    };
                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1r1/workbox/invite')) {
                // Send workbox invite endpoint
                Map<String,Object> body = (Map<String,Object>)JSON.deserializeUntyped(req.getBody());
                if (body.get('email') == 'invalid-user@helplightning.com') {
                    response.setStatusCode(500);
                } else {
                    Map<String,Object> result = new Map<String,Object>{
                            'guests' => new List<Object>{
                                new Map<String,Object>{
                                    'id' => 98765,
                                    'name' => 'Guest User',
                                    'uuid' => 'guest-uuid-123',
                                    'has_joined' => false
                                }
                            }
                        };
                    response.setStatusCode(200);
                    response.setBody(JSON.serialize(result));
                }
            } else if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1r1/workboxes/')) {
                // Get workbox by ID endpoint
                Map<String,Object> result = new Map<String,Object>{
                        'id' => 12345,
                        'token' => 'workbox-token-123',
                        'status' => 'REPORTED',
                        'title' => 'Test Workbox',
                        'ticketFieldsFull' => new List<Object>(),
                        'fields' => new List<Object>(),
                        'participants' => new List<Object>(),
                        'guests' => new List<Object>()
                    };
                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else {
                response.setStatusCode(500);
            }

            return response;
        }
    }

    /**
     * Mocker that returns a small image blob for chat-photo download callouts.
     * Responds to any GET (the signed media URL) with a valid JPEG body.
     */
    class ChatPhotoImageMocker implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            HttpResponse response = new HttpResponse();

            if (req.getMethod() == 'GET') {
                // a tiny valid base64 JPEG used as the downloaded image body
                String base64Img = '/9j/4AAQSkZJRgABAQEBLAEsAAD//gATQ3JlYXRlZCB3aXRoIEdJTVD/4gKwSUNDX1BST0ZJTEUAAQEAAAKgbGNtcwQwAABtbnRyUkdCIFhZWiAH5QAMABUAFAA2AC1hY3NwQVBQTAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA9tYAAQAAAADTLWxjbXMAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA1kZXNjAAABIAAAAEBjcHJ0AAABYAAAADZ3dHB0AAABmAAAABRjaGFkAAABrAAAACxyWFlaAAAB2AAAABRiWFlaAAAB7AAAABRnWFlaAAACAAAAABRyVFJDAAACFAAAACBnVFJDAAACFAAAACBiVFJDAAACFAAAACBjaHJtAAACNAAAACRkbW5kAAACWAAAACRkbWRkAAACfAAAACRtbHVjAAAAAAAAAAEAAAAMZW5VUwAAACQAAAAcAEcASQBNAFAAIABiAHUAaQBsAHQALQBpAG4AIABzAFIARwBCbWx1YwAAAAAAAAABAAAADGVuVVMAAAAaAAAAHABQAHUAYgBsAGkAYwAgAEQAbwBtAGEAaQBuAABYWVogAAAAAAAA9tYAAQAAAADTLXNmMzIAAAAAAAEMQgAABd7///MlAAAHkwAA/ZD///uh///9ogAAA9wAAMBuWFlaIAAAAAAAAG+gAAA49QAAA5BYWVogAAAAAAAAJJ8AAA+EAAC2xFhZWiAAAAAAAABilwAAt4cAABjZcGFyYQAAAAAAAwAAAAJmZgAA8qcAAA1ZAAAT0AAACltjaHJtAAAAAAADAAAAAKPXAABUfAAATM0AAJmaAAAmZwAAD1xtbHVjAAAAAAAAAAEAAAAMZW5VUwAAAAgAAAAcAEcASQBNAFBtbHVjAAAAAAAAAAEAAAAMZW5VUwAAAAgAAAAcAHMAUgBHAEL/2wBDAAMCAgMCAgMDAwMEAwMEBQgFBQQEBQoHBwYIDAoMDAsKCwsNDhIQDQ4RDgsLEBYQERMUFRUVDA8XGBYUGBIUFRT/2wBDAQMEBAUEBQkFBQkUDQsNFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBT/wgARCAAEAAQDAREAAhEBAxEB/8QAFAABAAAAAAAAAAAAAAAAAAAABP/EABQBAQAAAAAAAAAAAAAAAAAAAAf/2gAMAwEAAhADEAAAAWHhz//EABcQAAMBAAAAAAAAAAAAAAAAAAIEBQb/2gAIAQEAAQUCy1ZoIX//xAAcEQAABgMAAAAAAAAAAAAAAAAAAQIDBVEGQmH/2gAIAQMBAT8BncqmFSLhm9WqaLg//8QAHhEAAQMEAwAAAAAAAAAAAAAAAQIDBAAFBkERElL/2gAIAQIBAT8BzmzwYWQyWGG+Ejrs+EnZr//EABsQAQAABwAAAAAAAAAAAAAAAAEAAwQhIkJS/9oACAEBAAY/AqYJtstTpj//xAAYEAACAwAAAAAAAAAAAAAAAAAAARExwf/aAAgBAQABPyGC8lcI/9oADAMBAAIAAwAAABA//8QAFREBAQAAAAAAAAAAAAAAAAAAACH/2gAIAQMBAT8QrJW//8QAGBEBAAMBAAAAAAAAAAAAAAAAAREhMQD/2gAIAQIBAT8QyDeSxLrR1W3v/8QAFxAAAwEAAAAAAAAAAAAAAAAAABFBMf/aAAgBAQABPxDATDNaf//Z';

                response.setHeader('Content-Type', 'application/octet-stream');
                response.setBodyAsBlob(EncodingUtil.base64Decode(base64Img));
                response.setStatusCode(200);
            } else {
                response.setStatusCode(500);
            }

            return response;
        }
    }

    class GetWorkboxByCallIdMocker implements HttpCalloutMock {
      public HTTPResponse respond(HTTPRequest req) {
          URL endpoint = new URL(req.getEndpoint());

          HttpResponse response = new HttpResponse();
          response.setHeader('Content-Type', 'application/json');

          if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1r1/enterprise/workboxes/by_call_id/')) {
              Map<String,Object> responseWrapper = new Map<String,Object>{
                  'workbox' => new Map<String,Object>{
                      'id' => 12345,
                      'token' => 'test_token',
                      'status' => 'active',
                      'ticketFieldsFull' => new List<Map<String,Object>>{
                          new Map<String,Object>{
                              'name' => 'field1',
                              'value' => 'value1'
                          },
                          new Map<String,Object>{
                              'name' => 'field2',
                              'value' => 'value2'
                          }
                      }
                  }
              };

              response.setBody(JSON.serialize(responseWrapper));
              response.setStatusCode(200);
          } else {
              response.setStatusCode(500);
          }

          return response;
      }
    }

    class GetWorkboxByCallIdNullMocker implements HttpCalloutMock {
      public HTTPResponse respond(HTTPRequest req) {
          URL endpoint = new URL(req.getEndpoint());

          HttpResponse response = new HttpResponse();
          response.setHeader('Content-Type', 'application/json');

          if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1r1/enterprise/workboxes/by_call_id/')) {
              // Return null response to test the null check in HLModelWorkboxDetails.build()
              response.setBody('null');
              response.setStatusCode(200);
          } else {
              response.setStatusCode(500);
          }

          return response;
      }
    }

    class SaveCustomFieldsMocker implements HttpCalloutMock {
      public HTTPResponse respond(HTTPRequest req) {
          URL endpoint = new URL(req.getEndpoint());

          HttpResponse response = new HttpResponse();
          response.setHeader('Content-Type', 'application/json');

          if (req.getMethod() == 'PUT' && endpoint.getPath().startsWith('/api/v1r1/workbox/custom_fields')) {
              // Verify the request body contains the expected values
              Map<String, Object> requestBody = (Map<String, Object>)JSON.deserializeUntyped(req.getBody());
              System.assertNotEquals(null, requestBody, 'Request body should not be null');
              System.assertNotEquals(null, requestBody.get('values'), 'Values should not be null');

              // Return a success response
              response.setStatusCode(200);
              response.setBody('{"success": true}');
          } else {
              response.setStatusCode(500);
          }

          return response;
      }
    }

    class CloseWorkboxMocker implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());

            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1r1/workbox/close')) {
                // Return a success response
                response.setStatusCode(200);
                response.setBody('{"success": true}');
            } else {
                response.setStatusCode(500);
            }

            return response;
        }
    }


    /**
     * Mocker for the testCreateOneTimeUseLink
     */
    class CreateOneTimeUseLinkMocker implements HttpCalloutMock {
      public HTTPResponse respond(HTTPRequest req) {
          URL endpoint = new URL(req.getEndpoint());

          HttpResponse response = new HttpResponse();
          response.setHeader('Content-Type', 'application/json');

          if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/enterprise/users')) {
              Map<String, Object> result = new Map<String, Object>();

              if (endpoint.getQuery() == 'filter=email%3Dsupport%40helplightning.com') {
                  result.put('total_entries', 1);
                  result.put('entries', new List<Object> {
                          new Map<String,Object>{
                              'id' => 234,
                              'name' => 'Support',
                              'username' => 'support',
                              'active' => true,
                              'token' => 'user-auth-token',
                              'avatar' => new Map<String,String> {
                                      'original' => '/path/to/avatar.jpg',
                                      'thumb' => '/path/to/avatar-thumb.jpg'
                              }
                          }
                      });
              } else {
                  result.put('total_entries', 0);
                  result.put('entries', new List<Object>{});
              }
              response.setStatusCode(200);
              response.setBody(JSON.serialize(result));
          } else if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1/sessions/link')) {
              Map<String,Object> linkResult = new Map<String,Object>{
                  'link' => 'https://short.link/abcdef12345',
                  'long_link' => 'https://app.helplightning.net/invite/abcdef12345?sig=xyz',
                  'signature' => 'test-signature-123'
              };
              response.setStatusCode(200);
              response.setBody(JSON.serialize(linkResult));
          } else if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1/info')) {
              Map<String, Object> accountResult = new Map<String, Object>{
                      'id' => 234,
                      'name' => 'User',
                      'username' => 'test-user',
                      'email' => 'test-user@helplightning.com',
                      'avatar' => new Map<String,String> {
                              'original' => '/path/to/avatar.jpg',
                              'thumb' => '/path/to/avatar-thumb.jpg'
                              },
                      'available' => true,
                      'active' => true,
                      'status' => 0,
                      'personal_room_url' => '/meet/test-user',
                      'personal_room_session_id' => 'personal-room-session-123'
                      };

              response.setStatusCode(200);
              response.setBody(JSON.serialize(accountResult));
          } else if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1r1/workboxes')) {
              // Create workbox endpoint
              Map<String,Object> result = new Map<String,Object>{
                      'id' => 12345,
                      'token' => 'workbox-token-123',
                      'status' => 'REPORTED',
                      'title' => 'Test Workbox'
                  };
              response.setStatusCode(200);
              response.setBody(JSON.serialize(result));
          } else if (req.getMethod() == 'POST' && endpoint.getPath().startsWith('/api/v1r1/workbox/invite/silent')) {
              // Silent invite endpoint for copy link
              Map<String,Object> result = new Map<String,Object>{
                      'link' => 'https://short.link/workbox12345',
                      'workbox' => new Map<String,Object>{
                          'id' => 12345,
                          'token' => 'workbox-token-123'
                      }
                  };
              response.setStatusCode(200);
              response.setBody(JSON.serialize(result));
          } else if (req.getMethod() == 'GET' && endpoint.getPath().startsWith('/api/v1r1/workboxes/')) {
              // Get workbox by ID endpoint
              Map<String,Object> result = new Map<String,Object>{
                      'id' => 12345,
                      'token' => 'workbox-token-123',
                      'status' => 'REPORTED',
                      'title' => 'Test Workbox',
                      'ticketFieldsFull' => new List<Object>(),
                      'fields' => new List<Object>(),
                      'participants' => new List<Object>(),
                      'guests' => new List<Object>()
                  };
              response.setStatusCode(200);
              response.setBody(JSON.serialize(result));
          } else {
              response.setStatusCode(500);
          }

          return response;
      }
    }

    @testSetup static void setup() {
        // create some data.

        // create an admin user
        Profile p = [SELECT Id FROM Profile WHERE Name='System Administrator'];
        User u = new User(Alias = 'admin', Email='test-admin@helplightning.com',
                          EmailEncodingKey='UTF-8', LastName='Admin', LanguageLocaleKey='en_US',
                          LocaleSidKey='en_US', ProfileId = p.Id,
                          TimeZoneSidKey='America/Chicago', UserName='test-admin@helplightning.com');
        insert u;
        // assign them to the HelpLightning permission set!
        PermissionSet permissionSet = [SELECT id, Name from PermissionSet WHERE Name='HelpLightning'];
        PermissionSetAssignment psa = new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = permissionSet.Id);
        insert psa;

        // create a non admin user
        Profile p2 = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u2 = new User(Alias = 'standard', Email='test-user@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='User', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p2.Id,
                           TimeZoneSidKey='America/Chicago', UserName='test-user@helplightning.com');
        insert u2;
        // assign them to the HelpLightning permission set!
        psa = new PermissionSetAssignment(AssigneeId = u2.Id, PermissionSetId = permissionSet.Id);
        insert psa;

        // Do this inside this block to avoid MIXED_DML_OPERATIONS
        System.runAs(u2) {
            // create some contacts
            List<Contact> contacts = new List<Contact>();
            contacts.add(new Contact(FirstName = 'Contact',
                                     LastName = '1',
                                     Email = 'contact1@helplightning.com'));
            contacts.add(new Contact(FirstName = 'Contact',
                                     LastName = '2',
                                     Email = 'contact2@helplightning.com'));
            contacts.add(new Contact(FirstName = 'Contact',
                                     LastName = '3',
                                     Email = 'contact3@helplightning.com'));
            insert contacts;

            Contact contact1 = contacts.get(0);
            Contact contact2 = contacts.get(1);

            // Create a case
            Case case1 = new Case(Subject = 'Case 1',
                                  Status = 'New',
                                  Origin = 'Phone',
                                  ContactId = contact1.Id);
            insert case1;

            // Create a case without a contact
            Case case2 = new Case(Subject = 'Case 2',
                                  Status = 'New',
                                  Origin = 'Phone');
            insert case2;

            // create a work order
            WorkOrder workOrder = new WorkOrder(Subject = 'Work Order 1',
                                                ContactId = contact2.Id);
            insert workOrder;

             // create a work order without a contact
            WorkOrder workOrder2 = new WorkOrder(Subject = 'Work Order 2');
            insert workOrder2;

            // create some fake calls for case 1
            List<helplightning__HLCall__c> calls = new List<helplightning__HLCall__c>();
            calls.add(new helplightning__HLCall__c(helplightning__Session_Id__c = 'aabbccdd',
                                                   helplightning__Complete__c = true,
                                                   helplightning__Successful__c = true,
                                                   helplightning__Start_Time__c = DateTime.newInstanceGMT(2017, 6, 28, 11, 30, 0),
                                                   helplightning__Duration__c = 60,
                                                   helplightning__Contact_Email__c = 'contact1@helplightning.com',
                                                   helplightning__Contact_Phone__c = '555-555-5555',
                                                   helplightning__Type__c = 'Direct',
                                                   helplightning__Case__c = case1.Id));
            calls.add(new helplightning__HLCall__c(helplightning__Session_Id__c = 'wwxxyyzz',
                                                   helplightning__HLCall_Id__c = 'wxyz',
                                                   helplightning__Complete__c = false,
                                                   helplightning__Successful__c = false,
                                                   helplightning__Start_Time__c = DateTime.newInstanceGMT(2017, 6, 28, 11, 36, 0),
                                                   helplightning__Duration__c = 0,
                                                   helplightning__Contact_Email__c = 'contact1@helplightning.com',
                                                   helplightning__Contact_Phone__c = '555-555-5555',
                                                   helplightning__Type__c = 'Direct',
                                                   helplightning__Case__c = case1.Id));
            // add some calls to the work order
            calls.add(new helplightning__HLCall__c(helplightning__Session_Id__c = 'jjkkllmm',
                                                   helplightning__HLCall_Id__c = 'jklm',
                                                   helplightning__Complete__c = true,
                                                   helplightning__Successful__c = false,
                                                   helplightning__Start_Time__c = DateTime.newInstanceGMT(2017, 6, 24, 14, 55, 0),
                                                   helplightning__Duration__c = 0,
                                                   helplightning__Contact_Email__c = 'contact2@helplightning.com',
                                                   helplightning__Contact_Phone__c = '555-555-5555',
                                                   helplightning__Type__c = 'Direct',
                                                   helplightning__Work_Order__c = workOrder.Id));
            calls.add(new helplightning__HLCall__c(helplightning__Session_Id__c = 'jjkkllmmn',
                                                   helplightning__HLCall_Id__c = '',
                                                   helplightning__Complete__c = false,
                                                   helplightning__Successful__c = false,
                                                   helplightning__Start_Time__c = DateTime.newInstanceGMT(2016, 6, 24, 14, 55, 0),
                                                   helplightning__Duration__c = 0,
                                                   helplightning__Contact_Email__c = 'contact2@helplightning.com',
                                                   helplightning__Contact_Phone__c = '555-555-5555',
                                                   helplightning__Type__c = 'Direct',
                                                   helplightning__Work_Order__c = workOrder.Id));
            insert calls;
        }

        System.RunAs(u) {
            // create a fake configuration
            helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
            config.helplightning__Enterprise_id__c = '1';
            config.Private_Key_1__c = 'MIICdwIBADANBgkqhkiG9w0BAQEFAASCAmEwggJdAgEAAoGBAMZPAm05lQqKpmm0nyBhnqSq9X0e7dEZKvoGpVv6jVrULGCG+icPcdaY5DuZ6bT9PTd7kN7ftAX0aRFPB3FPvyGr96ytiDOr0k4rRckTkB5BmC1369FLieNQXqKVts9oPEaHkF0ST3UgliNZmREE4eLrhghqZcTcHBj9rprLZBx5AgMBAAECgYBBSjgJUAEC9H0vpjkRxzIdEvA';
            config.Private_Key_2__c = '6Hpm70yZ0JQYCT26ErgBiU24+t/YJ6lKSUO1CGnIyNyuORWaW405IVZWkt9W8IuSWGdDvxM85KcdX5+3UzTABUoZ8XQ0YrLfInFc8GT4bP9qfF0jf55MBYNYUHXA1GgE/R4YylQjqxHtAip5EhQJBAOZNgCpDMGErgdl/R2nYFZ6v5LZ1hNgUd2xdcZEPgbKVT3oJhea8L/UgZf/FZjT22TVaP4EfmwXRZqBnqtm1I0sCQQDcb5xg05fiq9pLt/';
            config.Private_Key_3__c = 'DOZSbRwzOeZ6Ks++6v2tRnDCuR3dISW2rKDLNx4HACGGwpXFNUBhyYGn0urSB5UxMKb2DLAkEAqL4yYUT3psrtCoLSvX/hX3M7nmD/JB/i3NiexI3bFxGFuUJPBR/v96h0c/KcD8SqpAfrLd4NhTbH/lHXAktRfwJAUBKC3XE/FOmUDDku0epQZZXgpEPFBc0l8N8ulJgJI51N97kZW3etn0oFpd01PPj6k+T8cgv9OP1OdIPGwN2gbQJBAJqaa';
            config.Private_Key_4__c = 'ppC/arTlRa1amSTnFgEubLcFvDgA6LuxLsdVBCXD4QqUx81fIUMXlw4UiXmlg8ZoFvTtJa+NKJROM1JMl4=';
            upsert config helplightning__Help_Lightning_Config__c.Id;

            // validate this was updated
            System.assertEquals('1', config.helplightning__Enterprise_id__c);
        }
    }

    /**
     * Make sure we can get the necessary
     *  contact information for our supported
     *  records of type Case and WorkOrder
     */
    @isTest
    static void testGetContactForRecord() {
        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        Id case2Id = [SELECT Id from Case WHERE Subject = 'Case 2' LIMIT 1].Id;
        Id workOrderId = [SELECT Id from WorkOrder WHERE Subject = 'Work Order 1' LIMIT 1].Id;
        Contact contact1 = [SELECT Contact.Id, Contact.Name, Contact.Email FROM Contact
                            WHERE Email='contact1@helplightning.com' LIMIT 1];
        Contact contact2 = [SELECT Contact.Id, Contact.Name, Contact.Email FROM Contact
                            WHERE Email='contact2@helplightning.com' LIMIT 1];

        Contact c;
        // look up a valid case
        c = helplightning.HLSessionController.getContactForRecord('Case', caseId);
        System.assertNotEquals(c, null);
        System.assertEquals(c.Id, contact1.Id);
        System.assertEquals(c.Name, contact1.Name);
        System.assertEquals(c.Email, contact1.Email);

        // look up a valid work order
        c = helplightning.HLSessionController.getContactForRecord('WorkOrder', workOrderId);
        System.assertNotEquals(c, null);
        System.assertEquals(c.Id, contact2.Id);
        System.assertEquals(c.Name, contact2.Name);
        System.assertEquals(c.Email, contact2.Email);

        // look up an invalid case and work order
        c = helplightning.HLSessionController.getContactForRecord('Case', workOrderId);
        System.assertEquals(c, null);
        c = helplightning.HLSessionController.getContactForRecord('WorkOrder', caseId);
        System.assertEquals(c, null);

        // look up a valid case missing a contact
        c = helplightning.HLSessionController.getContactForRecord('Case', case2Id);
        System.assertEquals(c, null);

        // look up an unsupported record type
        c = helplightning.HLSessionController.getContactForRecord('Contact', contact1.Id);
        System.assertEquals(c, null);
    }

    /**
     * Try to get a contact for a record for a user
     *  that doesn't have permission.
     */
    @isTest
    static void testGetContactForRecordInsufficientPermission() {
        // create a very limited user
        Profile p = [SELECT Id FROM Profile WHERE Name='Chatter Free User'];
        User u = new User(Alias = 'chatter', Email='chatter-free-record@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='User', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='chatter-free-record@helplightning.com');
        insert u;

        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        Id workOrderId = [SELECT Id from WorkOrder WHERE Subject = 'Work Order 1' LIMIT 1].Id;

        Contact result = null;
        System.RunAs(u) {
            // try a case
            result = helplightning.HLSessionController.getContactForRecord('Case', caseId);
            System.assertEquals(null, result);

            // try a work order
            result = helplightning.HLSessionController.getContactForRecord('WorkOrder', workOrderId);
            System.assertEquals(null, result);
        }
    }


    /**
     * Test getting a specific case based on its Id
     */
    @isTest
    static void testGetCase() {
        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        Id case2Id = [SELECT Id from Case WHERE Subject = 'Case 2' LIMIT 1].Id;
        Contact contact = [SELECT Contact.Id, Contact.Name, Contact.Email FROM Contact
                           WHERE Email='contact1@helplightning.com' LIMIT 1];

        Case c;

        c = helplightning.HLSessionController.getCase(caseId);
        System.assertEquals(c.Id, caseId);
        System.assertEquals(c.ContactId, contact.Id);
        System.assertEquals(c.ContactEmail, contact.Email);
        System.assertEquals(c.Contact.Name, contact.Name);

        // null id
        System.assertEquals(helplightning.HLSessionController.getCase(null), null);

        // case with no contacts
        c = helplightning.HLSessionController.getCase(case2Id);
        System.assertEquals(c.Id, case2Id);
        System.assertEquals(c.ContactId, null);
        System.assertEquals(c.ContactEmail, null);
        System.assertEquals(c.Contact.Name, null);

    }

    /**
     * Test getting a specific case based on its Id
     */
    @isTest
    static void testGetWorkOrder() {
        Id workOrderId = [SELECT Id from WorkOrder WHERE Subject = 'Work Order 1' LIMIT 1].Id;
        Id workOrder2Id = [SELECT Id from WorkOrder WHERE Subject = 'Work Order 2' LIMIT 1].Id;
        Contact contact = [SELECT Contact.Id, Contact.Name, Contact.Email FROM Contact
                           WHERE Email='contact2@helplightning.com' LIMIT 1];

        WorkOrder w;

        w = helplightning.HLSessionController.getWorkOrder(workOrderId);
        System.assertEquals(w.Id, workOrderId);
        System.assertEquals(w.ContactId, contact.Id);

        // null id
        System.assertEquals(helplightning.HLSessionController.getWorkOrder(null), null);

        // work order with no contacts
        w = helplightning.HLSessionController.getWorkOrder(workOrder2Id);
        System.assertEquals(w.Id, workOrder2Id);
        System.assertEquals(w.ContactId, null);
    }

    /**
     * Test getting a specific case based on its Id
     *  with a user with insufficient privilieges
     */
    @isTest
    static void testGetCaseInsufficientPermission() {
        // create a very limited user
        Profile p = [SELECT Id FROM Profile WHERE Name='Chatter Free User'];
        User u = new User(Alias = 'chatter', Email='chatter-free-record@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='User', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='chatter-free-record@helplightning.com');
        insert u;

        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;

        System.RunAs(u) {
            Case c = helplightning.HLSessionController.getCase(caseId);
            System.assertEquals(null, c);
        }
    }

    /**
     * Test getting a specific workorder based on its Id
     *  with a user with insufficient privilieges
     */
    @isTest
    static void testGetWorkOrderInsufficientPermission() {
        // create a very limited user
        Profile p = [SELECT Id FROM Profile WHERE Name='Chatter Free User'];
        User u = new User(Alias = 'chatter', Email='chatter-free-record@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='User', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='chatter-free-record@helplightning.com');
        insert u;

        Id workOrderId = [SELECT Id from WorkOrder WHERE Subject = 'Work Order 1' LIMIT 1].Id;

        System.RunAs(u) {
            WorkOrder w = helplightning.HLSessionController.getWorkOrder(workOrderId);
            System.assertEquals(null, w);
        }
    }

    /**
     * Test getting calls for a Case.
     */
    @isTest
    static void testGetCallsForRecordCase() {
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        System.RunAs(u) {
            Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
            Id invalidId = [SELECT Id from WorkOrder WHERE Subject = 'Work Order 1' LIMIT 1].Id;

            List<helplightning__HLCall__c> calls = helplightning.HLSessionController.getCallsForRecord('Case', caseId);

            System.assertEquals(2, calls.size());

            // test for an invalid Id
            calls = helplightning.HLSessionController.getCallsForRecord('Case', invalidId);
            System.assertEquals(0, calls.size());

            // null Id
            calls = helplightning.HLSessionController.getCallsForRecord('Case', null);
            System.assertEquals(0, calls.size());
        }

        Test.stopTest();
    }

    /**
     * Test getting calls for a WorkOrder.
     */
    @isTest
    static void testGetCallsForRecordWorkOrder() {
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        System.RunAs(u) {
            Id workOrderId = [SELECT Id from WorkOrder WHERE Subject = 'Work Order 1' LIMIT 1].Id;
            Id invalidId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;

            List<helplightning__HLCall__c> calls = helplightning.HLSessionController.getCallsForRecord('WorkOrder', workOrderId);

            System.assertEquals(2, calls.size());

            // test for an invalid Id
            calls = helplightning.HLSessionController.getCallsForRecord('WorkOrder', invalidId);
            System.assertEquals(0, calls.size());

            // null Id
            calls = helplightning.HLSessionController.getCallsForRecord('WorkOrder', null);
            System.assertEquals(0, calls.size());
        }

        Test.stopTest();
    }

    /**
     * Test getting calls for an invalid record type.
     */
    @isTest
    static void testGetCallsForRecordInvalid() {
        List<helplightning__HLCall__c> calls = helplightning.HLSessionController.getCallsForRecord('InvalidType', null);
        System.assertEquals(0, calls.size());
    }

    /**
     * Test saving a call
     */
    @isTest
    static void testSaveCall() {
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        System.RunAs(u) {
            helplightning__HLCall__c call = [SELECT Id, helplightning__Complete__c from helplightning__HLCall__c WHERE helplightning__Complete__c = false LIMIT 1];
            call.helplightning__Complete__c = true;

            call = helplightning.HLSessionController.saveCall(call);
            System.assertEquals(true, call.helplightning__Complete__c);

            // validate this doesn't bomb with a null call.
            call = helplightning.HLSessionController.saveCall(null);
            System.assertEquals(null, call);
        }

        Test.stopTest();
    }

    /**
     * Test saving an HLCall with insufficient rights
     */
    @isTest
    static void testSaveCallInsufficientRights() {
        // create a limited user
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u = new User(Alias = 'standard', Email='test-save-call@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='User', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='test-save-call@helplightning.com');
        insert u;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        System.RunAs(u) {
            helplightning__HLCall__c call = [SELECT Id, helplightning__Complete__c from helplightning__HLCall__c WHERE helplightning__Complete__c = false LIMIT 1];
            call.helplightning__Complete__c = true;

            call = helplightning.HLSessionController.saveCall(call);
            System.assertEquals(null, call);
        }

        Test.stopTest();
    }


    /**
     * Test updating the calls for a case
     */
    @isTest
    static void testUpdateCallsCase() {
        // Have config insert events
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        config.helplightning__Create_Events__c = true;
        config.helplightning__Save_Attachments__c = true;
        upsert config;

        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;

        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up the mock
        Test.setMock(HttpCalloutMock.class, new UpdateCallsCaseMocker());

        System.RunAs(u) {
            List<helplightning__HLCall__c> calls = helplightning.HLSessionController.updateCalls('Case', caseId);

            // validate we have 2 calls
            System.assertEquals(2, calls.size());

            // validate that call id 'wxyz'
            //  has been set to complete.
            helplightning__HLCall__c wxyz = null;
            for (helplightning__HLCall__c c: calls) {
                if (c.helplightning__HLCall_Id__c == 'wxyz')
                    wxyz = c;
            }

            System.assertNotEquals(null, wxyz);
            System.assertEquals(true, wxyz.helplightning__Complete__c);
            System.assertEquals(360, wxyz.helplightning__Duration__c);
        }

        Test.stopTest();
    }

    /**
     * Test updating the calls for a case with an invalid config
     */
    @isTest
    static void testUpdateCallsCaseMissingConfig() {
        // remove the config
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        config.helplightning__Enterprise_Id__c = null;
        config.helplightning__Private_Key_1__c = null;
        config.helplightning__Private_Key_2__c = null;
        config.helplightning__Private_Key_3__c = null;
        config.helplightning__Private_Key_4__c = null;
        upsert config helplightning__Help_Lightning_Config__c.Id;

        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;

        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];


        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up the mock
        Test.setMock(HttpCalloutMock.class, new UpdateCallsCaseMocker());

        System.RunAs(u) {
            try {
                helplightning.HLSessionController.updateCalls('Case', caseId);
                System.assert(false, 'Exception wasn\'t raised');
            } catch (AuraHandledException e) {
                // expected path
                System.assert(true);
            } catch (Exception e) {
                System.assert(false, 'Caught incorrect exception');
            }
        }

        Test.stopTest();
    }

    /**
     * Test updating the calls for a work order
     */
    @isTest
    static void testUpdateCallsWorkOrder() {
        // Have config insert events
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        config.helplightning__Create_Events__c = true;
        config.helplightning__Save_Attachments__c = true;
        upsert config;

        Id workOrderId = [SELECT Id from WorkOrder WHERE Subject = 'Work Order 1' LIMIT 1].Id;

        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up the mock
        Test.setMock(HttpCalloutMock.class, new UpdateCallsWorkOrderMocker());

        System.RunAs(u) {
            List<helplightning__HLCall__c> calls = helplightning.HLSessionController.updateCalls('WorkOrder', workOrderId);

            // validate we have 2 calls
            System.assertEquals(2, calls.size());
        }

        Test.stopTest();
    }

    /**
     * Test updating calls for an unsupported record type
     */
    @isTest
    static void testUpdateCallsInvalid() {
        Id contactId = [SELECT Id FROM Contact WHERE Email='contact1@helplightning.com' LIMIT 1].Id;
        List<helplightning__HLCall__c> calls;

        calls = helplightning.HLSessionController.updateCalls('Case', null);
        System.assertEquals(0, calls.size());

        calls = helplightning.HLSessionController.updateCalls('Contacts', contactId);
        System.assertEquals(0, calls.size());
    }

    @isTest
    static void testUpdateCallId() {
        helplightning__HLCall__c call = [SELECT Id FROM helplightning__HLCall__c WHERE helplightning__Session_Id__c = 'jjkkllmm' LIMIT 1];
        System.assertEquals(true, helplightning.HLSessionController.updateCallId('blah', call.Id));
        System.assertEquals(false, helplightning.HLSessionController.updateCallId('blah', 'a00000000000000'));
    }

    /**
     * Test if a user is a help lightning user.
     */
    @isTest
    static void testIsHLUser() {
        Test.setMock(HttpCalloutMock.class, new IsHLUserMocker());
        Boolean result;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // test a "valid user"
        result = helplightning.HLSessionController.isHLUser('support@helplightning.com');
        System.assertEquals(true, result);

        // test a non help lightning user
        result = helplightning.HLSessionController.isHLUser('invalid@helplightning.com');
        System.assertEquals(false, result);

        Test.stopTest();
    }

    /**
     * Test if a user is a help lightning user with an invalid configuration
     */
    @isTest
    static void testIsHLUserMissingConfig() {
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        delete config;

        Test.setMock(HttpCalloutMock.class, new IsHLUserMocker());
        Boolean result;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // test a "valid user"
        try {
            helplightning.HLSessionController.isHLUser('support@helplightning.com');
            System.assert(false, 'Exception wasn\'t raised');
        } catch (AuraHandledException e) {
            // expected path
            System.assert(true);
        } catch (Exception e) {
            System.assert(false, 'Caught incorrect exception');
        }

        Test.stopTest();
    }

    /**
     * Test makeSessionWith
     */
    @isTest
    static void testMakeSessionWith() {
        // run as a support@helplightning.com user, since this
        //  looks up the current user to find a match.
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u = new User(Alias = 'support', Email='support@helplightning.com',
                          EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                          LocaleSidKey='en_US', ProfileId = p.Id,
                          TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u;
        User u2 = new User(Alias = 'support2', Email='support2@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support 2', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support2@helplightning.com');
        insert u2;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up the mock
        Test.setMock(HttpCalloutMock.class, new MakeSessionWithMocker());

        System.RunAs(u) {
            // try a valid case
            Map<String,Object> authInfo = helplightning.HLSessionController.makeSessionWith('contact1@helplightning.com');
            Map<String,Object> gssInfo = (Map<String,Object>)authInfo.get('gssInfo');
            System.assertEquals('valid-token', authInfo.get('token'));
            System.assertEquals('session_abcd', authInfo.get('sessionId'));
            System.assertEquals('Support', authInfo.get('displayName'));
            System.assertEquals('gss-token', gssInfo.get('token'));
            System.assertEquals('gss+ssl://gss-001.helplightning.net', gssInfo.get('serverURL'));
            System.assertEquals('wss://gss-001.helplightning.net', gssInfo.get('serverWSURL'));

            //System.assertEquals('aabbccddeeff', sessionId);

            // try an invalid case
            authInfo = helplightning.HLSessionController.makeSessionWith('invalid-user@helplightning.com');
            System.assertEquals(null, authInfo);
        }
        System.RunAs(u2) {
            // try as a user that isn't part of this enterprise
            try {
                helplightning.HLSessionController.makeSessionWith('contact1@helplightning.com');
                System.assert(false, 'Exception wasn\'t raised');
            } catch (AuraHandledException e) {
                // expected path
                System.assert(true);
            } catch (Exception e) {
                System.assert(false, 'Caught incorrect exception');
            }
        }

        Test.stopTest();
    }

    /**
     * Test makeSessionWith with invalid configuration
     */
    @isTest
    static void testMakeSessionWithMissingConfig() {
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        delete config;

        // run as a support@helplightning.com user, since this
        //  looks up the current user to find a match.
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u = new User(Alias = 'support', Email='support@helplightning.com',
                          EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                          LocaleSidKey='en_US', ProfileId = p.Id,
                          TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up the mock
        Test.setMock(HttpCalloutMock.class, new MakeSessionWithMocker());

        System.RunAs(u) {
            // try a valid case
            try {
                helplightning.HLSessionController.makeSessionWith('contact1@helplightning.com');
                System.assert(false, 'Exception wasn\'t raised');
            } catch (AuraHandledException e) {
                // expected path
                System.assert(true);
            } catch (Exception e) {
                System.assert(false, 'Caught incorrect exception');
            }
        }

        Test.stopTest();
    }

    /**
     * Test getSession
     */
    @isTest
    static void testGetSession() {
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u;

        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new GetSessionMocker());

        System.RunAs(u) {
            helplightning.HLModelSession session = helplightning.HLGaldrClient.getSession('fake', '12345');

            System.assertEquals('12345', session.id);
            System.assertEquals('token', session.token);
            System.assertEquals(0, session.users.size());
        }

        Test.stopTest();
    }

    /**
     * Test sendOneTimeUseLink
     */
    @isTest
    static void testSendOneTimeUseLink() {
        // Get the case created in test setup
        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        
        // run as a support@helplightning.com user, since this
        //  looks up the current user to find a match.
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u1;
        User u2 = new User(Alias = 'support2', Email='support2@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support 2', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support2@helplightning.com');
        insert u2;
        User u3 = new User(Alias = 'support3', Email='support3@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support 3', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support3@helplightning.com');
        insert u3;

        // Pre-create the HLWorkbox__c record to avoid DML during callout
        // This is needed because getOrCreateWorkbox would otherwise insert a record
        helplightning__HLWorkbox__c workbox = new helplightning__HLWorkbox__c(
            helplightning__Case__c = caseId,
            helplightning__Workbox_Id__c = 12345
        );
        insert workbox;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up the mock
        Test.setMock(HttpCalloutMock.class, new SendOneTimeUseLinkMocker());

        System.RunAs(u1) {
            Map<String,Object> result;

            // try a valid case - method now returns workbox info
            result = helplightning.HLSessionController.sendOneTimeUseLink('Other User', 'other@helplightning.com', '', '', 'Case', caseId);

            // Verify result is not null and contains expected keys
            System.assertNotEquals(null, result, 'Result should not be null');
            System.assert(result.containsKey('workboxId'), 'Result should contain workboxId');
            System.assert(result.containsKey('workboxToken'), 'Result should contain workboxToken');

            // try an invalid user email
            result = helplightning.HLSessionController.sendOneTimeUseLink('Invalid User', 'invalid-user@helplightning.com', '', '', 'Case', caseId);
            System.assertEquals(null, result);
        }

        System.RunAs(u2) {
            Map<String,Object> result;

            // try a other user, but we are not part of this enterprise
            result = helplightning.HLSessionController.sendOneTimeUseLink('Other User', 'other@helplightning.com', '', '', 'Case', caseId);
            System.assertEquals(null, result);
        }
        System.RunAs(u3) {
            Map<String,Object> result;

            // simulate us not correctly returning a token
            result = helplightning.HLSessionController.sendOneTimeUseLink('Other User', 'other@helplightning.com', '', '', 'Case', caseId);
            System.assertEquals(null, result);
        }

        Test.stopTest();
    }

    /**
     * Test sendOneTimeUseLink with invalid configuration
     */
    @isTest
    static void testSendOneTimeUseLinkMissingConfig() {
        // Get the case created in test setup
        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        delete config;

        // run as a support@helplightning.com user, since this
        //  looks up the current user to find a match.
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u1;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up the mock
        Test.setMock(HttpCalloutMock.class, new SendOneTimeUseLinkMocker());

        System.RunAs(u1) {
            try {
                helplightning.HLSessionController.sendOneTimeUseLink('Other User', 'other@helplightning.com', '', '', 'Case', caseId);
                System.assert(false, 'Exception wasn\'t raised');
            } catch (AuraHandledException e) {
                // expected path
                System.assert(true);
            } catch (Exception e) {
                System.assert(false, 'Caught incorrect exception');
            }

        }

        Test.stopTest();
    }

    /**
     * Test checkRegistration
     */
    @isTest
    static void testCheckRegistration() {
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u1;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up a mock
        Test.setMock(HttpCalloutMock.class, new CheckRegistrationMocker(0));

        System.RunAs(u1) {
            Boolean result = helplightning.HLSessionController.checkRegistration();
            System.assertEquals(true, result);
        }

        Test.stopTest();
    }

    /**
     * Test checkRegistration with a login override
     * DML exception when including in the first test
     */
    @isTest
    static void testCheckRegistrationLoginOverride() {
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u2 = new User(Alias = 'support2', Email='support2@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support2', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support2@helplightning.com');
        insert u2;
        User u3 = new User(Alias = 'support3', Email='support3@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support 3', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support3@helplightning.com');
        insert u3;
        // set an override for u2
        System.RunAs(u2) {
            HLConfiguration.setLoginOverride('override1534@helplightning.com');
        }

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up a mock
        Test.setMock(HttpCalloutMock.class, new CheckRegistrationMocker(0));

        // make sure it works for u2 with an override.
        System.RunAs(u2) {
          Boolean result = helplightning.HLSessionController.checkRegistration();
          System.assertEquals(true, result);
        }

        // test an invalid user.
        System.RunAs(u3) {
          Boolean result = helplightning.HLSessionController.checkRegistration();
          System.assertEquals(false, result);
        }

        Test.stopTest();
    }

    /**
     * Test checkRegistration with an invalid configuration
     */
    @isTest
    static void testCheckRegistrationMissingConfig() {
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        delete config;


        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u1;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up a mock
        Test.setMock(HttpCalloutMock.class, new CheckRegistrationMocker(1));


        System.RunAs(u1) {
            try {
                helplightning.HLSessionController.checkRegistration();
                System.assert(false, 'Exception wasn\'t raised');
            } catch (AuraHandledException e) {
                // expected path
                System.assert(true);
            } catch (Exception e) {
                System.assert(false, 'Caught incorrect exception');
            }
        }

        System.RunAs(u1) {
          try {
              helplightning.HLSessionController.checkForDefaultWorkspace(null);
              System.assert(false, 'Exception wasn\'t raised');
          } catch (Exception e) {
              System.assert(true);
          }
        }

        Test.stopTest();
    }

    /**
     * Test checkRegistration when the partner key is
     *  at the site level
     */
    @isTest
    static void testCheckRegistrationSiteLevel() {
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u1;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up a mock with 1 workspace, which means our key was a
        //  site level key
        Test.setMock(HttpCalloutMock.class, new CheckRegistrationMocker(1));

        System.RunAs(u1) {
            Boolean result = helplightning.HLSessionController.checkRegistration();
            System.assertEquals(true, result);
        }

        Test.stopTest();
    }

    /**
     * Test checkRegistration when the partner key is
     *  at the site level AND the user has multiple
     *  aliases AND a default workspace
     */
    @isTest
    static void testCheckRegistrationSiteLevelMultipleAliases() {
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u1;

        // set a default workspace override
        System.RunAs(u1) {
            HLConfiguration.setWorkspaceId('51');
        }

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up a mock with 2 workspaces, which means our key was a
        //  site level key, AND we have 2 aliases
        Test.setMock(HttpCalloutMock.class, new CheckRegistrationMocker(2));

        System.RunAs(u1) {
            Boolean result = helplightning.HLSessionController.checkRegistration();
            System.assertEquals(true, result);
            // a valid saved workspace is kept
            System.assertEquals('51', HLConfiguration.getWorkspaceId());
        }

        Test.stopTest();
    }

    /**
     * Test checkRegistration when the partner key is
     *  at the site level AND the user has multiple
     *  aliases AND NO default workspace has been set
     */
    @isTest
    static void testCheckRegistrationSiteLevelMultipleAliasesNoDefaultWorkspace() {
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u1;

        // This user will have no defaultWorkspaceId override,
        //  and since they are in two workspaces, it will just pick
        //  the first one available
        System.RunAs(u1) {
            HLConfiguration.setWorkspaceId(null);
        }

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up a mock with 2 workspaces, which means our key was a
        //  site level key, AND we have 2 aliases
        Test.setMock(HttpCalloutMock.class, new CheckRegistrationMocker(2));

        System.RunAs(u1) {
            Boolean result = helplightning.HLSessionController.checkRegistration();
            System.assertEquals(true, result);
        }

        Test.stopTest();
    }

    /**
     * Test checkRegistration when the partner key is
     *  at the site level AND the user doesn't exist in
     *  any of the workspaces
     */
    @isTest
    static void testCheckRegistrationSiteLevelNoAliases() {
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'noexist', Email='noexist@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='noexist@helplightning.com');
        insert u1;

        // This user will have no defaultWorkspaceId override,
        //  and since they are in two workspaces, it will just pick
        //  the first one available
        System.RunAs(u1) {
            HLConfiguration.setWorkspaceId(null);
        }

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up a mock with 2 workspaces, which means our key was a
        //  site level key, AND we have 0 aliases
        Test.setMock(HttpCalloutMock.class, new CheckRegistrationMocker(2));

        System.RunAs(u1) {
            Boolean result = helplightning.HLSessionController.checkRegistration();
            System.assertEquals(false, result);
        }

        Test.stopTest();
    }

    /**
     * Test checkRegistration when the partner key is
     *  at the site level AND the user has multiple
     *  aliases AND the defaultWorkspaceId is set incorrectly
     */
    @isTest
    static void testCheckRegistrationSiteLevelMultipleAliasesWrongDefaultWorkspace() {
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u1;

        // This user will have an unknown defaultWorkspaceId override,
        //  which should be ignored and replaced with the detected workspace
        System.RunAs(u1) {
            HLConfiguration.setWorkspaceId('23434');
        }

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up a mock with 2 workspaces, which means our key was a
        //  site level key, AND we have 2 aliases, but our default is invalid
        Test.setMock(HttpCalloutMock.class, new CheckRegistrationMocker(2));

        System.RunAs(u1) {
            Boolean result = helplightning.HLSessionController.checkRegistration();
            System.assertEquals(true, result);
            System.assertEquals('50', HLConfiguration.getWorkspaceId());
        }

        Test.stopTest();
    }

    /**
     * Test checkRegistration when the saved default workspace
     *  has been deactivated. The user should be moved to the
     *  next active workspace they belong to.
     */
    @isTest
    static void testCheckRegistrationDeactivatedDefaultWorkspace() {
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u1;

        System.RunAs(u1) {
            HLConfiguration.setWorkspaceId('50');
        }

        Test.startTest();

        // workspace 50 is deactivated, workspace 51 is active
        Test.setMock(HttpCalloutMock.class, new CheckRegistrationMocker(2, true));

        System.RunAs(u1) {
            Boolean result = helplightning.HLSessionController.checkRegistration();
            System.assertEquals(true, result);
            System.assertEquals('51', HLConfiguration.getWorkspaceId());
        }

        Test.stopTest();
    }

    /**
     * Test checkRegistration when the saved default workspace
     *  is stale AND the user isn't in any active workspace.
     *  The stale workspace should be cleared.
     */
    @isTest
    static void testCheckRegistrationStaleDefaultWorkspaceNoAliases() {
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'noexist', Email='noexist@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='noexist@helplightning.com');
        insert u1;

        System.RunAs(u1) {
            HLConfiguration.setWorkspaceId('23434');
        }

        Test.startTest();

        Test.setMock(HttpCalloutMock.class, new CheckRegistrationMocker(2));

        System.RunAs(u1) {
            Boolean result = helplightning.HLSessionController.checkRegistration();
            System.assertEquals(false, result);
            System.assert(String.isBlank(HLConfiguration.getWorkspaceId()), 'Stale workspace was not cleared');
        }

        Test.stopTest();
    }

    /**
     * Test saving Help Thread chat photos to a Case record.
     */
    @isTest
    static void testSaveChatPhotos() {
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        config.helplightning__Save_Attachments__c = true;
        upsert config;

        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        String photosJson = JSON.serialize(new List<Map<String,Object>>{
            new Map<String,Object>{
                'fileName' => 'chat_photo_1.png',
                'mimeType' => 'image/png',
                'url' => 'https://fieldbit-assets.proda.helplightning.net/org/1/chat_photo_1.png?signed'
            }
        });

        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new ChatPhotoImageMocker());
        System.RunAs(u) {
            helplightning.HLSessionController.saveChatPhotos(caseId, photosJson);
        }
        Test.stopTest();

        // The file is linked to the Case via ContentDocumentLink. Query the
        //  ContentVersion through that link so we don't depend on the saving
        //  user's private library being visible to the test-running context.
        List<ContentDocumentLink> links =
            [SELECT ContentDocumentId FROM ContentDocumentLink WHERE LinkedEntityId = :caseId];
        System.assertEquals(1, links.size());

        Set<Id> docIds = new Set<Id>();
        for (ContentDocumentLink link : links) {
            docIds.add(link.ContentDocumentId);
        }
        List<ContentVersion> contentVersions =
            [SELECT Id, Title FROM ContentVersion WHERE ContentDocumentId IN :docIds AND IsLatest = true];
        System.assertEquals(1, contentVersions.size());
        System.assertEquals('chat_photo_1.png', contentVersions.get(0).Title);
    }

    /**
     * Test that a chat photo already on the record is not saved a second time.
     */
    @isTest
    static void testSaveChatPhotosDuplicate() {
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        config.helplightning__Save_Attachments__c = true;
        upsert config;

        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        String photosJson = JSON.serialize(new List<Map<String,Object>>{
            new Map<String,Object>{
                'fileName' => 'dup_photo.png',
                'mimeType' => 'image/png',
                'url' => 'https://fieldbit-assets.proda.helplightning.net/org/1/dup_photo.png?signed'
            }
        });

        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new ChatPhotoImageMocker());
        System.RunAs(u) {
            // Save twice with the same filename; the second call should be a no-op.
            helplightning.HLSessionController.saveChatPhotos(caseId, photosJson);
            helplightning.HLSessionController.saveChatPhotos(caseId, photosJson);
        }
        Test.stopTest();

        List<ContentDocumentLink> links =
            [SELECT Id FROM ContentDocumentLink WHERE LinkedEntityId = :caseId];
        System.assertEquals(1, links.size());
    }

    /**
     * Test saving Help Thread chat photos to a Work Order record.
     */
    @isTest
    static void testSaveChatPhotosWorkOrder() {
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        config.helplightning__Save_Attachments__c = true;
        upsert config;

        Id workOrderId = [SELECT Id from WorkOrder WHERE Subject = 'Work Order 1' LIMIT 1].Id;
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        String photosJson = JSON.serialize(new List<Map<String,Object>>{
            new Map<String,Object>{
                'fileName' => 'wo_photo.png',
                'mimeType' => 'image/png',
                'url' => 'https://fieldbit-assets.proda.helplightning.net/org/1/wo_photo.png?signed'
            }
        });

        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new ChatPhotoImageMocker());
        System.RunAs(u) {
            helplightning.HLSessionController.saveChatPhotos(workOrderId, photosJson);
        }
        Test.stopTest();

        List<ContentDocumentLink> links =
            [SELECT Id FROM ContentDocumentLink WHERE LinkedEntityId = :workOrderId];
        System.assertEquals(1, links.size());
    }

    /**
     * Test that chat photos are not saved when the config gate is off.
     */
    @isTest
    static void testSaveChatPhotosConfigOff() {
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        config.helplightning__Save_Attachments__c = false;
        upsert config;

        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        String photosJson = JSON.serialize(new List<Map<String,Object>>{
            new Map<String,Object>{
                'fileName' => 'gated_photo.png',
                'mimeType' => 'image/png',
                'url' => 'https://fieldbit-assets.proda.helplightning.net/org/1/gated_photo.png?signed'
            }
        });

        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new ChatPhotoImageMocker());
        System.RunAs(u) {
            helplightning.HLSessionController.saveChatPhotos(caseId, photosJson);
        }
        Test.stopTest();

        List<ContentVersion> contentVersions = [SELECT Id FROM ContentVersion];
        System.assertEquals(0, contentVersions.size());
    }

    @isTest
    static void testGetWorkboxByCallId() {
        Test.setMock(HttpCalloutMock.class, new GetWorkboxByCallIdMocker());

        Test.startTest();
        HLModelWorkboxDetails result = HLSessionController.getWorkboxByCallId('test_call_123');
        Test.stopTest();

        System.assertNotEquals(null, result);
        System.assertEquals(12345, result.workboxId);
        System.assertEquals('test_token', result.workboxToken);
        System.assertEquals('active', result.status);

        // Verify custom fields
        System.assertNotEquals(null, result.customFields);
        System.assertEquals(2, result.customFields.size());
    }

    @isTest
    static void testGetWorkboxByCallIdWithNullResponse() {
        Test.setMock(HttpCalloutMock.class, new GetWorkboxByCallIdNullMocker());

        Test.startTest();
        HLModelWorkboxDetails result = HLSessionController.getWorkboxByCallId('test_call_123');
        Test.stopTest();

        // Verify that the result is null when the response is null
        System.assertEquals(null, result, 'Result should be null when response is null');
    }

    @isTest
    static void testSaveCustomFields() {
        Test.setMock(HttpCalloutMock.class, new SaveCustomFieldsMocker());

        // Create a test payload
        HLModelUpdateWorkbox payload = new HLModelUpdateWorkbox();
        payload.workboxId = 12345;
        payload.workboxToken = 'test_token';
        payload.values = new Map<String, Object>{
            'field1' => 'value1',
            'field2' => 'value2'
        };
        payload.close = false;

        Test.startTest();
        Boolean result = helplightning.HLGaldrClient.saveCustomFields('test_token', payload);
        System.assertEquals(true, result, 'saveCustomFields should return true when successful');
    }

    @isTest
    static void testCloseWorkbox() {
        Test.setMock(HttpCalloutMock.class, new CloseWorkboxMocker());

        Test.startTest();
        Boolean result = helplightning.HLGaldrClient.closeWorkbox('test_token');
        Test.stopTest();

        System.assertEquals(true, result, 'closeWorkbox should return true when successful');
    }

    @isTest
    static void testCreateOneTimeUseLink() {
        // Get the case created in test setup
        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        User u1 = new User(Alias = 'support', Email='support@helplightning.com',
                           EmailEncodingKey='UTF-8', LastName='Support', LanguageLocaleKey='en_US',
                           LocaleSidKey='en_US', ProfileId = p.Id,
                           TimeZoneSidKey='America/Chicago', UserName='support@helplightning.com');
        insert u1;

        // Pre-create the HLWorkbox__c record to avoid DML during callout
        helplightning__HLWorkbox__c workbox = new helplightning__HLWorkbox__c(
            helplightning__Case__c = caseId,
            helplightning__Workbox_Id__c = 12345
        );
        insert workbox;

        // We are not allowed to do an DML operations
        //  before doing a call-out. But, we need test data
        //  to be inserted first.
        // This start/stopTest hack works around this.
        // https://salesforce.stackexchange.com/questions/46438/unit-test-you-have-uncommitted-work-pending-please-commit-or-rollback-before-c
        Test.startTest();

        // set up the mock
        Test.setMock(HttpCalloutMock.class, new CreateOneTimeUseLinkMocker());

        System.RunAs(u1) {
            Map<String,Object> result = helplightning.HLSessionController.createOneTimeUseLink('Case', caseId);

            // Simplified assertions - just check that it's not null and has expected structure
            System.assertNotEquals(null, result, 'Result should not be null');
            System.assert(result.containsKey('link'), 'Result should contain link key');
            System.assert(result.containsKey('workboxId'), 'Result should contain workboxId key');
        }

        Test.stopTest();
    }

    /**
     * Tests for Help Thread methods
     */
    @isTest
    static void testHelpThreadMethods() {
        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        // Pre-create workbox
        helplightning__HLWorkbox__c workbox = new helplightning__HLWorkbox__c(
            helplightning__Case__c = caseId,
            helplightning__Workbox_Id__c = 12345
        );
        insert workbox;

        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new HelpThreadMocker());

        System.RunAs(u) {
            // Test getWorkboxDetails
            HLModelWorkboxDetails details = helplightning.HLSessionController.getWorkboxDetails('Case', caseId);
            System.assertNotEquals(null, details);

            // Test getOpenChatInfo
            Map<String,Object> chatInfo = helplightning.HLSessionController.getOpenChatInfo('Case', caseId);
            System.assertNotEquals(null, chatInfo);

            // Test getEnvironmentUrl
            String url = helplightning.HLSessionController.getEnvironmentUrl();
            System.assertNotEquals(null, url);

            // Test initWorkbox (workbox already exists)
            Map<String,Object> initResult = helplightning.HLSessionController.initWorkbox('Case', caseId);
            System.assertNotEquals(null, initResult);

            // Test resendGuestInvite
            helplightning.HLSessionController.resendGuestInvite('Case', caseId, 'guest-uuid-123');

            // Test removeGuest
            helplightning.HLSessionController.removeGuest('Case', caseId, 'guest-uuid-123');

            // Test closeWorkbox
            helplightning.HLSessionController.closeWorkbox('Case', caseId);

            // Test reopenWorkbox
            helplightning.HLSessionController.reopenWorkbox('Case', caseId);

            // Test saveCustomFields
            List<Map<String,Object>> fieldValues = new List<Map<String,Object>>();
            fieldValues.add(new Map<String,Object>{'id' => 1, 'value' => 'test'});
            helplightning.HLSessionController.saveCustomFields('Case', caseId, fieldValues);
        }

        Test.stopTest();
    }

    /**
     * Mock for Help Thread methods
     */
    class HelpThreadMocker implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());
            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (endpoint.getPath().startsWith('/api/v1/enterprise/users')) {
                Map<String, Object> result = new Map<String, Object>();
                result.put('total_entries', 1);
                result.put('entries', new List<Object> {
                    new Map<String,Object>{
                        'id' => 234,
                        'name' => 'Support',
                        'username' => 'support',
                        'email' => 'support@test.com',
                        'available' => true,
                        'status' => 0,
                        'active' => true,
                        'token' => 'user-token-123',
                        'avatar' => new Map<String,String>{
                            'original' => '/path/to/avatar.jpg',
                            'thumb' => '/path/to/avatar-thumb.jpg'
                        }
                    }
                });
                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else if (endpoint.getPath().startsWith('/api/v1r1/workboxes/')) {
                Map<String,Object> result = new Map<String,Object>{
                    'id' => 12345,
                    'token' => 'workbox-token-123',
                    'status' => 'REPORTED',
                    'title' => 'Test',
                    'ticketFieldsFull' => new List<Object>(),
                    'fields' => new List<Object>(),
                    'participants' => new List<Object>(),
                    'guests' => new List<Object>()
                };
                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else if (endpoint.getPath().startsWith('/api/v1r1/workbox/invite/')) {
                response.setStatusCode(200);
                response.setBody('{}');
            } else if (endpoint.getPath().startsWith('/api/v1r1/workbox/close')) {
                response.setStatusCode(200);
                response.setBody('{}');
            } else if (endpoint.getPath().startsWith('/api/v1r1/workbox/reopen')) {
                response.setStatusCode(200);
                response.setBody('{}');
            } else if (endpoint.getPath().startsWith('/api/v1r1/workbox/custom_fields')) {
                response.setStatusCode(200);
                response.setBody('{}');
            } else {
                response.setStatusCode(200);
                response.setBody('{}');
            }

            return response;
        }
    }

    /**
     * Mock for the enterprise info used by getStartCallSettings
     */
    class StartCallSettingsMocker implements HttpCalloutMock {
        private String mode;

        public StartCallSettingsMocker(String mode) {
            this.mode = mode;
        }

        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());
            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (mode == 'exception') {
                throw new CalloutException('Simulated callout failure');
            }

            if (req.getMethod() == 'GET' && endpoint.getPath() == '/api/v1r1/enterprise' && mode != 'error') {
                List<Object> features = new List<Object>{
                    new Map<String,Object>{ 'var' => 'help_threads' }
                };
                if (mode == 'on') {
                    features.add(new Map<String,Object>{ 'var' => 'call_launchpad' });
                }
                response.setStatusCode(200);
                response.setBody(JSON.serialize(new Map<String,Object>{
                    'id' => 1,
                    'features' => features
                }));
            } else {
                response.setStatusCode(500);
            }

            return response;
        }
    }

    static Map<String,Object> runGetStartCallSettings(String mode, Boolean showCustomFields) {
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        config.helplightning__Show_Custom_Fields__c = showCustomFields;
        upsert config helplightning__Help_Lightning_Config__c.Id;

        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];
        Map<String,Object> result;

        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new StartCallSettingsMocker(mode));
        System.RunAs(u) {
            result = helplightning.HLSessionController.getStartCallSettings();
        }
        Test.stopTest();

        return result;
    }

    @isTest
    static void testGetStartCallSettingsEnabled() {
        Map<String,Object> result = runGetStartCallSettings('on', true);
        System.assertEquals(true, result.get('startCallMode'));
        System.assertEquals(true, result.get('showCustomFields'));
    }

    @isTest
    static void testGetStartCallSettingsEnabledWithoutCustomFields() {
        Map<String,Object> result = runGetStartCallSettings('on', false);
        System.assertEquals(true, result.get('startCallMode'));
        System.assertEquals(false, result.get('showCustomFields'));
    }

    @isTest
    static void testGetStartCallSettingsDisabled() {
        Map<String,Object> result = runGetStartCallSettings('off', true);
        System.assertEquals(false, result.get('startCallMode'));
        System.assertEquals(true, result.get('showCustomFields'));
    }

    @isTest
    static void testGetStartCallSettingsDisabledWithoutCustomFields() {
        Map<String,Object> result = runGetStartCallSettings('off', false);
        System.assertEquals(false, result.get('startCallMode'));
        System.assertEquals(false, result.get('showCustomFields'));
    }

    @isTest
    static void testGetStartCallSettingsErrorResponse() {
        Map<String,Object> result = runGetStartCallSettings('error', false);
        System.assertEquals(false, result.get('startCallMode'));
        System.assertEquals(false, result.get('showCustomFields'));
    }

    @isTest
    static void testGetStartCallSettingsCalloutException() {
        Map<String,Object> result = runGetStartCallSettings('exception', true);
        System.assertEquals(false, result.get('startCallMode'));
        System.assertEquals(true, result.get('showCustomFields'));
    }

    @isTest
    static void testGetStartCallSettingsMissingConfig() {
        helplightning__Help_Lightning_Config__c config = helplightning__Help_Lightning_Config__c.getOrgDefaults();
        delete config;

        Map<String,Object> result;
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new StartCallSettingsMocker('on'));
        result = helplightning.HLSessionController.getStartCallSettings();
        Test.stopTest();

        System.assertEquals(false, result.get('startCallMode'));
        System.assertEquals(false, result.get('showCustomFields'));
    }

    /**
     * Tracks reopen calls made against the ClosedWorkboxMocker
     */
    static Integer reopenCalls = 0;

    /**
     * When true, the ClosedWorkboxMocker fails the reopen call.
     */
    static Boolean failReopen = false;

    /**
     * Mock where the record's existing workbox has been closed
     */
    class ClosedWorkboxMocker implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
            URL endpoint = new URL(req.getEndpoint());
            String path = endpoint.getPath();
            HttpResponse response = new HttpResponse();
            response.setHeader('Content-Type', 'application/json');

            if (req.getMethod() == 'GET' && path.startsWith('/api/v1/enterprise/users')) {
                Map<String, Object> result = new Map<String, Object>();
                result.put('total_entries', 1);
                result.put('entries', new List<Object> {
                    new Map<String,Object>{
                        'id' => 234,
                        'name' => 'Support',
                        'username' => 'support',
                        'active' => true,
                        'token' => 'user-token-123',
                        'avatar' => new Map<String,String>{
                            'original' => '/path/to/avatar.jpg',
                            'thumb' => '/path/to/avatar-thumb.jpg'
                        }
                    }
                });
                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else if (req.getMethod() == 'GET' && path.startsWith('/api/v1r1/workboxes/')) {
                Map<String,Object> result = new Map<String,Object>{
                    'id' => 12345,
                    'token' => 'workbox-token-123',
                    'status' => 'CLOSED',
                    'title' => 'Test',
                    'ticketFieldsFull' => new List<Object>(),
                    'fields' => new List<Object>(),
                    'participants' => new List<Object>(),
                    'guests' => new List<Object>()
                };
                response.setStatusCode(200);
                response.setBody(JSON.serialize(result));
            } else if (req.getMethod() == 'POST' && path.startsWith('/api/v1r1/workbox/reopen')) {
                if (HLSessionControllerTest.failReopen) {
                    response.setStatusCode(500);
                    response.setBody('{}');
                    return response;
                }
                HLSessionControllerTest.reopenCalls++;
                response.setStatusCode(200);
                response.setBody('{}');
            } else if (req.getMethod() == 'POST' && path.startsWith('/api/v1r1/workbox/invite/silent')) {
                response.setStatusCode(200);
                response.setBody(JSON.serialize(new Map<String,Object>{
                    'link' => 'https://short.link/workbox12345'
                }));
            } else if (req.getMethod() == 'POST' && path.startsWith('/api/v1r1/workbox/invite')) {
                response.setStatusCode(200);
                response.setBody('{}');
            } else {
                response.setStatusCode(500);
            }

            return response;
        }
    }

    static Id insertClosedWorkboxForCase() {
        Id caseId = [SELECT Id from Case WHERE Subject = 'Case 1' LIMIT 1].Id;
        insert new helplightning__HLWorkbox__c(
            helplightning__Case__c = caseId,
            helplightning__Workbox_Id__c = 12345
        );
        return caseId;
    }

    @isTest
    static void testSendOneTimeUseLinkReopensClosedWorkbox() {
        HLSessionControllerTest.failReopen = false;
        Id caseId = insertClosedWorkboxForCase();
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new ClosedWorkboxMocker());
        Map<String,Object> result;
        System.RunAs(u) {
            result = helplightning.HLSessionController.sendOneTimeUseLink('Guest', 'guest@helplightning.com', '', '', 'Case', caseId);
        }
        Test.stopTest();

        System.assertNotEquals(null, result);
        System.assertEquals(12345, result.get('workboxId'));
        System.assertEquals(1, reopenCalls, 'Closed workbox should be reopened before inviting');
    }

    @isTest
    static void testSendOneTimeUseLinkStopsWhenReopenFails() {
        HLSessionControllerTest.failReopen = true;
        Id caseId = insertClosedWorkboxForCase();
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        Boolean threw = false;
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new ClosedWorkboxMocker());
        System.RunAs(u) {
            try {
                helplightning.HLSessionController.sendOneTimeUseLink('Guest', 'guest@helplightning.com', '', '', 'Case', caseId);
            } catch (AuraHandledException e) {
                threw = true;
            }
        }
        Test.stopTest();

        System.assertEquals(true, threw, 'Invite should stop when reopen fails');
        System.assertEquals(0, reopenCalls, 'A failed reopen is not a successful reopen');
    }

    @isTest
    static void testCreateOneTimeUseLinkReopensClosedWorkbox() {
        HLSessionControllerTest.failReopen = false;
        Id caseId = insertClosedWorkboxForCase();
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new ClosedWorkboxMocker());
        Map<String,Object> result;
        System.RunAs(u) {
            result = helplightning.HLSessionController.createOneTimeUseLink('Case', caseId);
        }
        Test.stopTest();

        System.assertNotEquals(null, result);
        System.assertEquals('https://short.link/workbox12345', result.get('link'));
        System.assertEquals(1, reopenCalls, 'Closed workbox should be reopened before creating a link');
    }

    /**
     * The Help Thread panel relies on closed workboxes staying closed,
     *  so the shared workbox lookups must never reopen them.
     */
    @isTest
    static void testHelpThreadMethodsLeaveClosedWorkboxClosed() {
        Id caseId = insertClosedWorkboxForCase();
        User u = [SELECT Id from User WHERE UserName='test-user@helplightning.com' LIMIT 1];

        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new ClosedWorkboxMocker());
        System.RunAs(u) {
            Map<String,Object> initResult = helplightning.HLSessionController.initWorkbox('Case', caseId);
            System.assertNotEquals(null, initResult);
            System.assertEquals(false, initResult.get('isNew'));

            Map<String,Object> chatInfo = helplightning.HLSessionController.getOpenChatInfo('Case', caseId);
            System.assertNotEquals(null, chatInfo);

            HLModelWorkboxDetails details = helplightning.HLSessionController.getWorkboxDetails('Case', caseId);
            System.assertEquals('CLOSED', details.status);
        }
        Test.stopTest();

        System.assertEquals(0, reopenCalls, 'Help Thread methods must not reopen a closed workbox');
    }
}
