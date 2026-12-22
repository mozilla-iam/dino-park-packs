# API

* OpenAPI Spec: openapi.yml
* Admin OpenAPI Spec: sudo.yml

See also:

* [Internal docs], in the IAM Space.


[Internal docs]: https://mozilla-hub.atlassian.net/wiki/x/DwBBwQ

## Gotchas

A key's permission is tied to:

* the `groups` its a part of;
* the `userId` of the owning user.

These are properties on the app in Auth0.

## Examples using M2M

Ensure you have the 1Password CLI, `hurl`, and `jq` installed.

```
brew install 1password-cli jq hurl
# Or, using mise:
mise installl op jq hurl
```

Export the API keys:

```
export CLIENT_ID="$(op read 'op://path-to/client-id')"
export CLIENT_SECRET="$(op read 'op://path-to/client-secret')"
```

Get the details of a group:

```
hurl \
    --secret client_id="$CLIENT_ID" \
    --secret client_secret="$CLIENT_SECRET" \
    example-m2m-group-list.hurl
```

As an admin, view the logs:

```
hurl \
    --secret client_id="$CLIENT_ID" \
    --secret client_secret="$CLIENT_SECRET" \
    example-m2m-logs.hurl
```
