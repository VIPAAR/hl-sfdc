/* -*- Mode: java; -*- */

/**
 * HLWorkboxDetailsController.cls
 *
 * Copyright (c) 2021 HelpLightning Inc.
 * https://helplightning.com
 */
public with sharing class HLWorkboxDetailsController {

  @AuraEnabled
  public static Boolean updateWorkbox(HLModelUpdateWorkbox payload) {
      try {
          // Null values means nothing changed: close without writing fields.
          // An empty or partial write would clear fields the form did not touch.
          if (payload.values != null) {
              Boolean saveResult = helplightning.HLGaldrClient.saveCustomFields(payload.workboxToken, payload);
              if (!saveResult) {
                  return false;
              }
          }

          if (payload.close) {
            Boolean closeResult = helplightning.HLGaldrClient.closeWorkbox(payload.workboxToken);
            if (!closeResult) {
                return false;
            }
          }
          return true;

      } catch (helplightning.HLConfigurationException e) {
          throw new AuraHandledException('The Help Lightning component must be configured first.');
      }
  }
}