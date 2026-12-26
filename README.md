# release-test-app

A tiny web server that [Staxa](https://staxa.dev) deploys to itself after each
release, to prove that building and running an app still works.

It answers `/` with the time it started and `/healthz` with `ok`. It stores
nothing and has no secrets.
