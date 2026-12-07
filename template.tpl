___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Heap (unofficial)",
  "categories": [
    "ANALYTICS"
  ],
  "brand": {
    "id": "mbaersch",
    "displayName": "mbaersch",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABABAMAAABYR2ztAAAAMFBMVEUAAAAAAAAx25Mv15AAAABV/6ot4ZYA//8/v38x2JEAAABVqqoq1H9VqlV//38Af3+fY6BtAAAAEHRSTlMA/PxZWAMRAQSrnwMGAwICMxBNXgAAALdJREFUeNpjYKA5YEblOn7k5PmGIsJEyIThoYAFqyh3LQNDBVYZR0FBEewmuDAw7IELsv8xYGDQXYDihrNnzy6AK/jH9v79e4aCkRTUwzLBHHZg+HMAn4I/ewbekRUCDP8r8SnoIGDCh+ILDMwXf+JWMOH8BwbGf6MJZpAn2pkMDNPggpxfyxkYjqMqCEPW9YkhnUA5yVsNLyexK/hcMRoXaIARlZvGwMA2hbS6G80E9gKGnxNQRABZBSdcVLOdZQAAAABJRU5ErkJggg=="
  },
  "description": "Unofficial Heap server tag: sends events in same user and session as heap.js, converts GA4 ecommerce. Uses Heap server API (track, identify, user / account properties).",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "GROUP",
    "name": "connectionGroup",
    "displayName": "Heap",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "envId",
        "displayName": "Environment ID",
        "simpleValueType": true,
        "valueHint": "e.g. 1234567890",
        "help": "Number in heap.load(\"...\") of your snippet.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "SELECT",
        "name": "region",
        "displayName": "Data center",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "eu",
            "displayValue": "EU (c.eu.heap-api.com)"
          },
          {
            "value": "us",
            "displayValue": "US (heapanalytics.com)"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "eu",
        "help": "Must match data center of your Heap account."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "actionGroup",
    "displayName": "Action",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "action",
        "displayName": "Action",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "track",
            "displayValue": "Track event"
          },
          {
            "value": "identify",
            "displayValue": "Identify (assign Heap user to identity)"
          },
          {
            "value": "user_properties",
            "displayValue": "Add user properties"
          },
          {
            "value": "account_properties",
            "displayValue": "Add account properties"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "track",
        "alwaysInSummary": true
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "userGroup",
    "displayName": "User",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "GROUP",
        "name": "heapUserGroup",
        "displayName": "",
        "groupStyle": "NO_ZIPPY",
        "subParams": [
          {
            "type": "RADIO",
            "name": "userSource",
            "displayName": "Heap user",
            "radioItems": [
              {
                "value": "cookie",
                "displayValue": "From Heap cookie (same user and session as in browser)"
              },
              {
                "value": "field",
                "displayValue": "From field"
              },
              {
                "value": "none",
                "displayValue": "None (identity only)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "cookie",
            "help": "Cookie _hp5_meta.<environment ID> of heap.js. Not readable with compressed cookies or metadata in localStorage. Identify needs a Heap user."
          },
          {
            "type": "TEXT",
            "name": "heapUserId",
            "displayName": "Heap user ID",
            "simpleValueType": true,
            "valueHint": "{{Event Data heap_user_id}}",
            "help": "Numeric user ID of heap.js (heap.getUserId()), e.g. heap_user_id of ready event of Heap web template, sent along as event parameter. Track: optional, empty uses identity. Identify: required.",
            "enablingConditions": [
              {
                "paramName": "userSource",
                "paramValue": "field",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "sessionId",
            "displayName": "Heap session ID",
            "simpleValueType": true,
            "valueHint": "{{Event Data heap_session_id}}",
            "help": "Track only. Optional.",
            "enablingConditions": [
              {
                "paramName": "userSource",
                "paramValue": "field",
                "type": "EQUALS"
              }
            ]
          }
        ],
        "enablingConditions": [
          {
            "paramName": "action",
            "paramValue": "user_properties",
            "type": "NOT_EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "identity",
        "displayName": "Identity",
        "simpleValueType": true,
        "valueHint": "{{User ID}}",
        "help": "Empty: user_id of event. Track uses it only if no Heap user is available."
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "account_properties",
        "type": "NOT_EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "trackGroup",
    "displayName": "Event",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "eventName",
        "displayName": "Event name",
        "simpleValueType": true,
        "valueHint": "e.g. Order Completed",
        "help": "Empty: event_name of event."
      },
      {
        "type": "RADIO",
        "name": "paramsMode",
        "displayName": "Event parameters as properties",
        "radioItems": [
          {
            "value": "none",
            "displayValue": "None"
          },
          {
            "value": "all",
            "displayValue": "All (except GA4 internals)"
          },
          {
            "value": "list",
            "displayValue": "Selected parameters"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "none",
        "help": "Heap accepts strings and numbers. Booleans are sent as strings, lists as a||b, objects are dropped."
      },
      {
        "type": "TEXT",
        "name": "paramsExcluded",
        "displayName": "Excluded parameters",
        "simpleValueType": true,
        "valueHint": "e.g. debug_mode, page_referrer",
        "help": "Comma separated.",
        "enablingConditions": [
          {
            "paramName": "paramsMode",
            "paramValue": "all",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "paramsIncluded",
        "displayName": "Parameters",
        "simpleValueType": true,
        "valueHint": "e.g. transaction_id, coupon",
        "help": "Comma separated.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "paramsMode",
            "paramValue": "list",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "eventProperties",
        "displayName": "Additional properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property"
      },
      {
        "type": "CHECKBOX",
        "name": "ecommerceEnabled",
        "checkboxText": "Convert GA4 ecommerce events",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "Adds value, currency and transaction data, summarizes items as flat properties."
      },
      {
        "type": "TEXT",
        "name": "idempotencyKey",
        "displayName": "Idempotency key",
        "simpleValueType": true,
        "valueHint": "e.g. {{Event Data event_id}}",
        "help": "Heap ignores further events with same key. Empty: purchase / refund with transaction_id are deduplicated per event name and transaction (with ecommerce conversion)."
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "track",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "userPropertiesGroup",
    "displayName": "User properties",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "email",
        "displayName": "Email",
        "simpleValueType": true,
        "help": "Built-in Email property of Heap."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "userProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property"
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "user_properties",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "accountGroup",
    "displayName": "Account",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "accountId",
        "displayName": "Account ID",
        "simpleValueType": true,
        "valueHint": "e.g. acme-inc",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "accountProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property"
      }
    ],
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "account_properties",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "advancedGroup",
    "displayName": "Advanced",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "timeout",
        "displayName": "Timeout (ms)",
        "simpleValueType": true,
        "valueHint": "2000",
        "valueValidators": [
          {
            "type": "POSITIVE_NUMBER"
          }
        ],
        "defaultValue": "2000"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

const getAllEventData = require('getAllEventData');
const getCookieValues = require('getCookieValues');
const getType = require('getType');
const JSON = require('JSON');
const logToConsole = require('logToConsole');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const Object = require('Object');
const sendHttpRequest = require('sendHttpRequest');

// Event data keys that only describe the GA4 request or are top-level fields of the Heap Track API.
const INTERNAL_KEYS = ['event_name', 'ip_override', 'user_agent', 'client_id', 'user_id', 'engagement_time_msec',
  'ga_session_id', 'ga_session_number', 'session_engaged', 'session_id', 'screen_name'];

const ECOMMERCE_EVENTS = ['add_payment_info', 'add_shipping_info', 'add_to_cart', 'add_to_wishlist', 'begin_checkout',
  'purchase', 'refund', 'remove_from_cart', 'select_item', 'select_promotion', 'view_cart', 'view_item',
  'view_item_list', 'view_promotion'];
const TRANSACTION_KEYS = ['transaction_id', 'tax', 'shipping', 'coupon', 'affiliation'];
const SINGLE_ITEM_KEYS = ['item_id', 'item_name', 'item_brand', 'item_category', 'item_variant', 'price', 'quantity'];

// Heap rejects keys and values with 1024 or more characters.
const MAX_LENGTH = 1023;

const eventData = getAllEventData();

/* ---------- helpers ---------- */

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value).trim() !== '';
}

function splitList(value) {
  if (getType(value) === 'array') return value.map(str).filter(isSet);
  return str(value).split(',')
    .map(function (s) { return s.trim(); })
    .filter(function (s) { return s !== ''; });
}

function hasKeys(obj) {
  return Object.keys(obj).length > 0;
}

function envId() {
  return str(data.envId).trim();
}

// Heap accepts strings and numbers. Booleans become strings, arrays of plain values are kept
// (Heap stores them as "a||b"), objects are dropped.
function heapValue(value) {
  const type = getType(value);
  if (type === 'number') return value === value ? value : undefined;
  if (type === 'string') return value.length > MAX_LENGTH ? value.slice(0, MAX_LENGTH) : value;
  if (type === 'boolean') return makeString(value);
  if (type === 'array') {
    const values = [];
    for (let i = 0; i < value.length; i++) {
      const itemType = getType(value[i]);
      if (itemType !== 'string' && itemType !== 'number' && itemType !== 'boolean') return undefined;
      values.push(itemType === 'boolean' ? makeString(value[i]) : value[i]);
    }
    return values;
  }
  return undefined;
}

function setProperty(props, key, value) {
  const k = str(key).trim();
  const v = heapValue(value);
  if (k === '' || k.length > MAX_LENGTH || v === undefined || v === '') return;
  props[k] = v;
}

function tableToObject(rows) {
  const result = {};
  (rows || []).forEach(function (row) { setProperty(result, row.key, row.value); });
  return result;
}

/* ---------- user ---------- */

// Metadata cookie of heap.js 5: URI-encoded JSON with userId, sessionId and identity.
// Not readable with compressed cookies or metadata in localStorage.
function cookieMetadata() {
  const values = getCookieValues('_hp5_meta.' + envId());
  for (let i = 0; i < values.length; i++) {
    // Only plain JSON is parsed: compressed cookies are base64 encoded gzip data ("H4sI...").
    if (str(values[i]).trim().charAt(0) !== '{') continue;
    const meta = JSON.parse(values[i]);
    if (getType(meta) === 'object' && isSet(meta.userId)) {
      return { userId: str(meta.userId), sessionId: str(meta.sessionId) };
    }
  }
  if (values.length > 0) {
    log('Heap cookie cannot be read (compressed cookies or other format). Use Heap user from field instead.');
  }
  return {};
}

// Heap user ID and session ID from cookie or fields.
function heapUser() {
  if (data.userSource === 'none') return {};
  if (data.userSource === 'field') {
    return { userId: str(data.heapUserId).trim(), sessionId: str(data.sessionId).trim() };
  }
  return cookieMetadata();
}

// Empty field: user_id of the event, if any.
function identity() {
  return str(isSet(data.identity) ? data.identity : eventData.user_id).trim();
}

/* ---------- track ---------- */

function sourceEventName() {
  return str(eventData.event_name).trim();
}

function eventName() {
  return isSet(data.eventName) ? str(data.eventName).trim() : sourceEventName();
}

function isEcommerceEvent() {
  return data.ecommerceEnabled !== false && ECOMMERCE_EVENTS.indexOf(sourceEventName()) >= 0;
}

function isTransaction() {
  return sourceEventName() === 'purchase' || sourceEventName() === 'refund';
}

function copyDefined(target, source, keys) {
  keys.forEach(function (key) { setProperty(target, key, source[key]); });
}

// Flat summary instead of the items array, which Heap cannot store.
function addItemSummary(props) {
  const items = eventData.items;
  if (getType(items) !== 'array' || items.length === 0) return;
  const ids = [];
  const names = [];
  let count = 0;
  items.forEach(function (item) {
    if (getType(item) !== 'object') return;
    if (isSet(item.item_id)) ids.push(str(item.item_id));
    if (isSet(item.item_name)) names.push(str(item.item_name));
    const quantity = makeNumber(item.quantity);
    count += getType(quantity) === 'number' && quantity === quantity ? quantity : 1;
  });
  setProperty(props, 'item_ids', ids.join(','));
  setProperty(props, 'item_names', names.join(','));
  props.item_count = count;
  if (items.length === 1 && getType(items[0]) === 'object') copyDefined(props, items[0], SINGLE_ITEM_KEYS);
}

function isInternalKey(key) {
  return INTERNAL_KEYS.indexOf(key) >= 0 || key.indexOf('x-') === 0 || key.indexOf('x_') === 0;
}

function eventProperties() {
  const props = {};
  const mode = data.paramsMode;
  if (mode === 'all') {
    const excluded = splitList(data.paramsExcluded);
    Object.keys(eventData).forEach(function (key) {
      if (isInternalKey(key) || excluded.indexOf(key) >= 0) return;
      if (key === 'items' && isEcommerceEvent()) return;
      setProperty(props, key, eventData[key]);
    });
  } else if (mode === 'list') {
    splitList(data.paramsIncluded).forEach(function (key) { setProperty(props, key, eventData[key]); });
  }
  if (isEcommerceEvent()) {
    copyDefined(props, eventData, ['value', 'currency']);
    addItemSummary(props);
    if (isTransaction()) copyDefined(props, eventData, TRANSACTION_KEYS);
  }
  const extra = tableToObject(data.eventProperties);
  Object.keys(extra).forEach(function (key) { props[key] = extra[key]; });
  return props;
}

// Empty field: purchase / refund with transaction ID are sent only once per event name and transaction.
function idempotencyKey() {
  if (isSet(data.idempotencyKey)) return str(data.idempotencyKey).trim();
  if (isEcommerceEvent() && isTransaction() && isSet(eventData.transaction_id)) {
    return sourceEventName() + '-' + str(eventData.transaction_id).trim();
  }
  return '';
}

/* ---------- requests ---------- */

function buildRequest() {
  const action = data.action || 'track';
  const base = { app_id: envId() };

  if (action === 'track') {
    const name = eventName();
    if (name === '') return { error: 'event name is missing' };
    const payload = base;
    payload.event = name;
    // Heap expects either user_id or identity, not both. A Heap user keeps browser user and session.
    const user = heapUser();
    if (isSet(user.userId)) {
      payload.user_id = user.userId;
      if (isSet(user.sessionId)) payload.session_id = user.sessionId;
    } else if (identity() !== '') {
      payload.identity = identity();
    } else {
      return { error: 'neither Heap user ID nor identity available' };
    }
    const props = eventProperties();
    if (hasKeys(props)) payload.properties = props;
    const key = idempotencyKey();
    if (key !== '') payload.idempotency_key = key;
    return { path: '/api/track', payload: payload };
  }

  if (action === 'identify') {
    const user = heapUser();
    if (!isSet(user.userId)) return { error: 'Heap user ID is missing' };
    if (identity() === '') return { error: 'identity is missing' };
    base.user_id = user.userId;
    base.identity = identity();
    return { path: '/api/v1/identify', payload: base };
  }

  if (action === 'user_properties') {
    if (identity() === '') return { error: 'identity is missing' };
    const props = tableToObject(data.userProperties);
    // Lowercase key "email" fills Heap's built-in Email property.
    setProperty(props, 'email', str(data.email).trim());
    if (!hasKeys(props)) return { error: 'no user properties' };
    base.identity = identity();
    base.properties = props;
    return { path: '/api/add_user_properties', payload: base };
  }

  if (action === 'account_properties') {
    if (!isSet(data.accountId)) return { error: 'account ID is missing' };
    const props = tableToObject(data.accountProperties);
    if (!hasKeys(props)) return { error: 'no account properties' };
    base.account_id = str(data.accountId).trim();
    base.properties = props;
    return { path: '/api/add_account_properties', payload: base };
  }

  return { error: 'unknown action ' + action };
}

function apiHost() {
  return data.region === 'us' ? 'https://heapanalytics.com' : 'https://c.eu.heap-api.com';
}

function log(msg, value) {
  if (value === undefined) {
    logToConsole('[Heap tag] ' + msg);
  } else {
    logToConsole('[Heap tag] ' + msg, value);
  }
}

const request = envId() === '' ? { error: 'environment ID is missing' } : buildRequest();

if (request.error) {
  log('ERROR: request not sent: ' + request.error);
  data.gtmOnFailure();
} else {
  sendHttpRequest(apiHost() + request.path, function (statusCode, headers, responseBody) {
    if (statusCode >= 200 && statusCode < 300) {
      data.gtmOnSuccess();
    } else {
      log('ERROR: Heap responded with status ' + statusCode, responseBody);
      data.gtmOnFailure();
    }
  }, {
    headers: { 'content-type': 'application/json' },
    method: 'POST',
    timeout: makeNumber(data.timeout) || 2000
  }, JSON.stringify(request.payload));
}


___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "read_event_data",
        "versionId": "1"
      },
      "param": [
        {
          "key": "eventDataAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "cookieAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "send_http",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedUrls",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://c.eu.heap-api.com/api/*"
              },
              {
                "type": 1,
                "string": "https://heapanalytics.com/api/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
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
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Event is sent with Heap user and session from cookie
  code: |-
    runCode(mockData);

    assertThat(cookieNames).isEqualTo(['_hp5_meta.123456']);
    assertThat(requests.length).isEqualTo(1);
    assertThat(requests[0].url).isEqualTo('https://c.eu.heap-api.com/api/track');
    assertThat(requests[0].options.method).isEqualTo('POST');
    assertThat(requests[0].options.headers).isEqualTo({'content-type': 'application/json'});
    assertThat(requests[0].body).isEqualTo({app_id: '123456', event: 'page_view', user_id: '7654321',
      session_id: '1111'});
    assertApi('gtmOnSuccess').wasCalled();
- name: Without Heap cookie identity is used
  code: |-
    cookies = [];
    eventData.user_id = 'u-1';

    runCode(mockData);
    mockData.identity = 'max@example.com';
    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({app_id: '123456', event: 'page_view', identity: 'u-1'});
    assertThat(requests[1].body.identity).isEqualTo('max@example.com');
- name: Compressed or invalid cookie and no identity fails
  code: |-
    cookies = ['H4sIAAAAAAAAA6tWKkktLlGyUlAqzs9NVaoFAA', '{"sessionId":"1"}'];

    runCode(mockData);

    assertThat(requests.length).isEqualTo(0);
    assertApi('gtmOnFailure').wasCalled();
- name: Compressed cookie falls back to identity
  code: |-
    cookies = ['H4sIAAAAAAAAA6tWKkktLlGyUlAqzs9NVaoFAA'];
    eventData.user_id = 'u-1';

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({app_id: '123456', event: 'page_view', identity: 'u-1'});
- name: Heap user from fields and US data center
  code: |-
    mockData.userSource = 'field';
    mockData.heapUserId = ' 42 ';
    mockData.sessionId = '';
    mockData.region = 'us';

    runCode(mockData);

    assertThat(requests[0].url).isEqualTo('https://heapanalytics.com/api/track');
    assertThat(requests[0].body).isEqualTo({app_id: '123456', event: 'page_view', user_id: '42'});
- name: Empty Heap user ID field falls back to identity
  code: |-
    mockData.userSource = 'field';
    mockData.heapUserId = '';
    mockData.sessionId = '1111';
    eventData.user_id = 'u-1';

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({app_id: '123456', event: 'page_view', identity: 'u-1'});
- name: Identity only ignores cookie
  code: |-
    mockData.userSource = 'none';
    mockData.identity = 'u-2';

    runCode(mockData);

    assertThat(cookieNames).isEqualTo([]);
    assertThat(requests[0].body).isEqualTo({app_id: '123456', event: 'page_view', identity: 'u-2'});
- name: All parameters with exclusions, value types and additional properties
  code: |-
    eventData.event_name = 'sign_up';
    eventData.method = 'Google';
    eventData.debug_mode = true;
    eventData.newsletter = false;
    eventData.tags = ['a', 1, true];
    eventData.nested = {a: 1};
    eventData.mixed = ['a', {b: 1}];
    eventData.empty = '';
    eventData.session_id = 's';
    eventData['x-ga-measurement_id'] = 'G-1';
    mockData.paramsMode = 'all';
    mockData.paramsExcluded = 'debug_mode, page_referrer';
    mockData.eventName = 'Signed Up';
    mockData.eventProperties = [{key: 'plan', value: 'pro'}, {key: 'seats', value: 3}, {key: 'method', value: 'Mail'}];

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({app_id: '123456', event: 'Signed Up', user_id: '7654321',
      session_id: '1111', properties: {page_location: 'https://shop.example/p?x=1', page_title: 'Product',
      language: 'de-de', method: 'Mail', newsletter: 'false', tags: ['a', 1, 'true'], plan: 'pro', seats: 3}});
- name: Selected parameters
  code: |-
    eventData.coupon = 'XMAS';
    mockData.paramsMode = 'list';
    mockData.paramsIncluded = 'coupon, missing, page_title';

    runCode(mockData);

    assertThat(requests[0].body.properties).isEqualTo({coupon: 'XMAS', page_title: 'Product'});
- name: Purchase with transaction data, item summary and idempotency key
  code: |-
    eventData.event_name = 'purchase';
    eventData.value = 59.97;
    eventData.currency = 'EUR';
    eventData.transaction_id = 'T-1';
    eventData.tax = 9.58;
    eventData.coupon = '';
    eventData.items = [
      {item_id: 'SKU1', item_name: 'Shirt', price: 19.99, quantity: 2},
      {item_id: 'SKU2', item_name: 'Cap', price: 19.99}
    ];
    mockData.paramsMode = 'all';

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({app_id: '123456', event: 'purchase', user_id: '7654321',
      session_id: '1111', idempotency_key: 'purchase-T-1', properties: {page_location: 'https://shop.example/p?x=1',
      page_title: 'Product', page_referrer: 'https://google.com/', language: 'de-de', value: 59.97,
      currency: 'EUR', transaction_id: 'T-1', tax: 9.58, item_ids: 'SKU1,SKU2', item_names: 'Shirt,Cap',
      item_count: 3}});
- name: Single item fields and own idempotency key
  code: |-
    eventData.event_name = 'add_to_cart';
    eventData.value = 19.99;
    eventData.items = [{item_id: 'SKU1', item_name: 'Shirt', item_brand: 'Acme', price: 19.99}];
    mockData.idempotencyKey = 'evt-1';

    runCode(mockData);

    assertThat(requests[0].body.idempotency_key).isEqualTo('evt-1');
    assertThat(requests[0].body.properties).isEqualTo({value: 19.99, item_ids: 'SKU1', item_names: 'Shirt',
      item_count: 1, item_id: 'SKU1', item_name: 'Shirt', item_brand: 'Acme', price: 19.99});
- name: Ecommerce conversion can be switched off
  code: |-
    eventData.event_name = 'purchase';
    eventData.transaction_id = 'T-1';
    eventData.value = 10;
    mockData.ecommerceEnabled = false;

    runCode(mockData);

    assertThat(requests[0].body).isEqualTo({app_id: '123456', event: 'purchase', user_id: '7654321',
      session_id: '1111'});
- name: Identify assigns Heap user from cookie to identity
  code: |-
    mockData.action = 'identify';
    eventData.user_id = 'u-1';

    runCode(mockData);

    assertThat(requests[0].url).isEqualTo('https://c.eu.heap-api.com/api/v1/identify');
    assertThat(requests[0].body).isEqualTo({app_id: '123456', user_id: '7654321', identity: 'u-1'});
- name: Identify without Heap user or identity fails
  code: |-
    mockData.action = 'identify';
    cookies = [];
    eventData.user_id = 'u-1';
    runCode(mockData);
    cookies = ['{"userId":"7654321"}'];
    eventData.user_id = undefined;
    runCode(mockData);
    mockData.userSource = 'none';
    mockData.identity = 'u-1';
    runCode(mockData);

    assertThat(requests.length).isEqualTo(0);
    assertApi('gtmOnSuccess').wasNotCalled();
- name: User properties with email
  code: |-
    mockData.action = 'user_properties';
    mockData.identity = 'u-1';
    mockData.email = ' max@example.com ';
    mockData.userProperties = [{key: 'plan', value: 'pro'}, {key: 'beta', value: true}, {key: 'none', value: ''}];

    runCode(mockData);

    assertThat(cookieNames).isEqualTo([]);
    assertThat(requests[0].url).isEqualTo('https://c.eu.heap-api.com/api/add_user_properties');
    assertThat(requests[0].body).isEqualTo({app_id: '123456', identity: 'u-1', properties: {plan: 'pro',
      beta: 'true', email: 'max@example.com'}});
- name: User properties without properties fail
  code: |-
    mockData.action = 'user_properties';
    mockData.identity = 'u-1';

    runCode(mockData);

    assertThat(requests.length).isEqualTo(0);
    assertApi('gtmOnFailure').wasCalled();
- name: Account properties
  code: |-
    mockData.action = 'account_properties';
    mockData.accountId = ' acme ';
    mockData.accountProperties = [{key: 'tier', value: 'enterprise'}, {key: 'seats', value: 12}];

    runCode(mockData);

    assertThat(requests[0].url).isEqualTo('https://c.eu.heap-api.com/api/add_account_properties');
    assertThat(requests[0].body).isEqualTo({app_id: '123456', account_id: 'acme', properties: {
      tier: 'enterprise', seats: 12}});
- name: Error status and missing environment ID call gtmOnFailure
  code: |-
    responseStatus = 400;
    runCode(mockData);
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();

    responseStatus = 200;
    mockData.envId = ' ';
    runCode(mockData);
    assertThat(requests.length).isEqualTo(1);
setup: |-
  const JSON = require('JSON');

  let requests = [];
  let responseStatus = 200;
  let cookies = ['{"userId":"7654321","pageviewId":"2222","sessionId":"1111","lastEventTime":1733500000000}'];
  let cookieNames = [];

  const eventData = {
    event_name: 'page_view',
    page_location: 'https://shop.example/p?x=1',
    page_title: 'Product',
    page_referrer: 'https://google.com/',
    ip_override: '203.0.113.7',
    user_agent: 'Mozilla/5.0 Test',
    client_id: '123.456',
    language: 'de-de'
  };

  const mockData = {
    envId: '123456',
    region: 'eu',
    action: 'track',
    userSource: 'cookie',
    paramsMode: 'none',
    ecommerceEnabled: true
  };

  mock('getAllEventData', function () {
    return eventData;
  });

  mock('getCookieValues', function (name) {
    cookieNames.push(name);
    return cookies;
  });

  mock('sendHttpRequest', function (url, callback, options, body) {
    requests.push({url: url, options: options, body: JSON.parse(body)});
    callback(responseStatus, {}, '{}');
  });


___NOTES___

Created on 07.12.2026, 23:21:05
