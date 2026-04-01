___INFO___

{
  "type": "TAG",
  "id": "agentikas_webmcp",
  "version": 1,
  "securityGroups": [],
  "displayName": "Agentikas WebMCP",
  "brand": {
    "id": "agentikas",
    "displayName": "Agentikas"
  },
  "description": "Make your website visible to AI agents (ChatGPT, Claude, Gemini). Expose structured tools via WebMCP so AI can search products, check availability, make reservations, and more.",
  "containerContexts": [
    "WEB"
  ]
}

___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "businessId",
    "displayName": "Business ID",
    "simpleValueType": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ],
    "help": "Your Agentikas business ID (e.g. 'los-granainos', 'urban-style-madrid')"
  },
  {
    "type": "SELECT",
    "name": "vertical",
    "displayName": "Business Type",
    "selectItems": [
      { "value": "restaurant", "displayValue": "Restaurant" },
      { "value": "retail", "displayValue": "Retail / E-commerce" },
      { "value": "services", "displayValue": "Services (coming soon)" }
    ],
    "simpleValueType": true,
    "defaultValue": "restaurant",
    "help": "Select your business type to expose the right tools to AI agents"
  },
  {
    "type": "CHECKBOX",
    "name": "debug",
    "checkboxText": "Enable debug mode (console logs)",
    "simpleValueType": true,
    "defaultValue": false,
    "help": "When enabled, the SDK logs tool registration and calls to the browser console"
  }
]

___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const setInWindow = require('setInWindow');
const injectScript = require('injectScript');
const log = require('logToConsole');

// Set config in window global
setInWindow('__agentikas_config', {
  businessId: data.businessId,
  vertical: data.vertical,
  debug: data.debug || false
}, true);

// Load SDK from CDN
const url = 'https://cdn.agentikas.ai/webmcp.js';

injectScript(url, function() {
  log('[Agentikas GTM] SDK loaded successfully');
  data.gtmOnSuccess();
}, function() {
  log('[Agentikas GTM] Failed to load SDK');
  data.gtmOnFailure();
}, 'agentikasWebMCP');

___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "vpiVersion": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  { "type": 1, "string": "key" },
                  { "type": 1, "string": "read" },
                  { "type": 1, "string": "write" },
                  { "type": 1, "string": "execute" }
                ],
                "mapValue": [
                  { "type": 1, "string": "__agentikas_config" },
                  { "type": 8, "boolean": true },
                  { "type": 8, "boolean": true },
                  { "type": 8, "boolean": false }
                ]
              }
            ]
          }
        }
      ]
    }
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "vpiVersion": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://cdn.agentikas.ai/*"
              }
            ]
          }
        }
      ]
    }
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "vpiVersion": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    }
  }
]

___TESTS___

scenarios:
- name: Sets config and loads script
  code: |
    mock('injectScript', function(url, onSuccess) {
      assertThat(url).isEqualTo('https://cdn.agentikas.ai/webmcp.js');
      onSuccess();
    });

    runCode({
      businessId: 'test-business',
      vertical: 'restaurant',
      debug: false
    });

    assertApi('gtmOnSuccess').wasCalled();
