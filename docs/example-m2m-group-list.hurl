POST https://idp-dev.iam.mozilla.com/oauth/token
Content-Type: application/json

{
  "audience": "api.dev.sso.allizom.org",
  "scope": "",
  "grant_type": "client_credentials",
  "client_id": "{{ client_id }}",
  "client_secret": "{{ client_secret }}"
}

HTTP 200
[Captures]
access_token: jsonpath "$.access_token" redact

GET https://dev.people.allizom.org/groups/api/v1/groups/nda/details
Content-Type: application/json
x-auth-token: {{ access_token }}
x-auth-subject: your|auth0|id

HTTP 200
