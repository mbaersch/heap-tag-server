# Heap (unofficial) – Server-side GTM Tag Template

An **unofficial** server-side Google Tag Manager tag template for [Heap](https://www.heap.io/) product
analytics. It sends data via the [Heap server-side API](https://developers.heap.io/reference/server-side-apis-overview):

- **Track events** – events from a client (e.g. GA4) in the same Heap user and session as heap.js, GA4
  ecommerce conversion included
- **Identify** – assign the anonymous Heap user to a known identity
- **User and account properties** – enrich users and accounts from the server

Built as companion to heap.js or the [Heap (unofficial) web template](https://github.com/mbaersch/heap-tag):
send confirmed orders or backend data from the server, while regular tracking runs in the browser.

This template is not affiliated with or supported by Heap.

[![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-published-green)](https://tagmanager.google.com/gallery/#/owners/mbaersch/templates/heap-tag-server) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/heap-tag-server) ![License](https://img.shields.io/github/license/mbaersch/heap-tag-server)

## Setup

1. Import `template.tpl` in your server container under *Templates → Tag Templates → New → ⋮ → Import*.
2. Create a tag, enter environment ID (number in `heap.load("...")` of your snippet) and data center, choose
   an action and add a trigger.

The Heap server-side API needs no API key.

## Same user and session as in the browser

heap.js stores its anonymous user ID and session ID in the first-party cookie `_hp5_meta.<environment ID>`.
If the server container runs on a subdomain of your website, requests from the browser carry this cookie.
With *Heap user: From Heap cookie* (default), the tag reads both IDs and sends them as `user_id` and
`session_id`: server events then appear in the user's session timeline, like events from heap.js.

The cookie cannot be read if the web setup uses *Compressed cookies* (`compressCookies`) or stores metadata in
localStorage (`metadataStorage`). In that case, the tag writes a hint to the console in preview mode
and uses the identity, if any. Alternatives:

- *From field*: Heap user ID and session ID from event data, e.g. `heap_user_id` and `heap_session_id` of the
  ready event of the [web template](https://github.com/mbaersch/heap-tag#events-to-datalayer), sent along
  to the server container. If the field is empty, track uses the identity. Heap accepts only its own
  numeric user IDs (0 to 2^53 - 1) here: other IDs such as GA4 `client_id` belong in *Identity*.
- *None (identity only)*: events are sent for a known identity only.

## Actions

| Action | Heap API | Required |
|---|---|---|
| Track event | [`/api/track`](https://developers.heap.io/reference/track-1) | event name, Heap user or identity |
| Identify | [`/api/v1/identify`](https://developers.heap.io/reference/identify-1) | Heap user, identity |
| Add user properties | [`/api/add_user_properties`](https://developers.heap.io/reference/add-user-properties) | identity, properties |
| Add account properties | [`/api/add_account_properties`](https://developers.heap.io/reference/add-account-properties) | account ID, properties |

*Identity* defaults to `user_id` of the event. Identify assigns all events of the anonymous Heap user to the
identity. Heap allows only one identity per Heap user. User properties work for identified users only; the
field *Email* fills Heap's built-in Email property. Account properties require the Account ID setting in Heap.

Heap accepts property values as strings or numbers. The tag sends booleans as strings and lists of plain
values as arrays, which Heap stores as `a||b`. Objects are dropped, values are cut to 1023 characters.

Heap limits requests to 30 per 30 seconds per identity.

## Track event

Heap expects either a Heap user ID or an identity. The tag uses the Heap user (cookie or field) with session
ID, if available, else the identity. Without both, the event is not sent.

| Field | Heap |
|---|---|
| *Event name*, else `event_name` of event | `event` |
| *Event parameters as properties*: none, all (except GA4 internals such as `client_id`, `ga_session_id`, `x-ga-*`) or selected | `properties` |
| *Additional properties* | `properties` (overwrite event parameters with same key) |
| *Idempotency key* | `idempotency_key`: Heap ignores further events with same key |

Event parameters `user_id`, `session_id` and `screen_name` are reserved by Heap and never sent as properties.

### GA4 ecommerce

With *Convert GA4 ecommerce events* (default on), GA4 ecommerce events such as `add_to_cart` or `purchase`
keep their name and get flat properties instead of the `items` array, which Heap cannot store:

| Property | Content |
|---|---|
| `value`, `currency` | from event |
| `transaction_id`, `tax`, `shipping`, `coupon`, `affiliation` | `purchase` and `refund` only |
| `item_ids`, `item_names` | comma separated |
| `item_count` | sum of `quantity` (1 per item without quantity) |
| `item_id`, `item_name`, `item_brand`, `item_category`, `item_variant`, `price`, `quantity` | single item only |

If *Idempotency key* is empty, `purchase` and `refund` with `transaction_id` get the key
`<event name>-<transaction_id>`: a repeated purchase hit is not counted twice.

## Debugging

The tag fails if required data is missing (e.g. identify without Heap user) or if Heap responds with a status
other than 2xx. The reason is written to the console in preview mode, prefixed with `[Heap tag]`.

## Permissions

| Permission | Scope |
|---|---|
| Reads event data | any |
| Reads cookie values | any – the name `_hp5_meta.<environment ID>` depends on the tag settings; no other cookie is read |
| Sends HTTP requests | `https://c.eu.heap-api.com/api/*`, `https://heapanalytics.com/api/*` |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
