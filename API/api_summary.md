# API Interaction Summary

## What is a REST API?
A REST API is a web interface that lets applications exchange data over HTTP using standard requests like GET to read resources and structured formats like JSON for responses. It keeps communication stateless so each request carries the information needed to process it.

## HTTP Status Codes Observed
- **200 OK:** The request succeeded and the server returned the requested data (seen when fetching `/users/jaingeetanjali1981-gif` and `/posts`).
- **404 Not Found:** The requested endpoint or resource does not exist on the server.

## `jq` Commands and How Each Part Works
- **Profile extraction:** `cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
  - `cat API/github_profile.json` reads the saved JSON file.
  - `|` pipes that output into `jq`.
  - `{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}` builds a new JSON object pulling `name`, `public_repos`, `followers`, and `created_at` from the input.
- **Post count:** `cat API/sample_posts.json | jq length`
  - `jq length` counts how many items are in the JSON array of posts.
