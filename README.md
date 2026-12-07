# rbb SDK

Programmatic clients for the rustbb forum's JSON API. One [OpenAPI contract](openapi.json)
generates TypeScript, Python, Go and Rust clients. No rustbb server changes required.

**Compatibility:** derived from [rustbb 0.7.0 at `c3115b3`](https://github.com/lookatme01/rustbb/blob/c3115b337edd6c71f5d02cf69da040feb6d441f4/src/routes/api.rs).
All 14 operations in the v1 router are modeled. The shared integration suite runs against a local fixture, not a deployed board.

| Client | Location | Use from a checkout |
|---|---|---|
| TypeScript / Node | [clients/typescript](clients/typescript) | `npm ci --prefix clients/typescript && npm run build --prefix clients/typescript` |
| Python | [clients/python](clients/python) | `python -m pip install -e ./clients/python` in a virtual environment |
| Go | [clients/go](clients/go) | Import `github.com/lookatme01/rbb-sdk/clients/go`; use a local `replace` until the repo is pushed |
| Rust | [clients/rust](clients/rust) | `rbb-sdk = { path = "path/to/rbb-sdk/clients/rust" }` |

### Start with a read token

Set `RBB_URL` to the board base URL **without** `/api/v1` or a trailing slash;
the clients append the API path. Use HTTPS outside local development. Set
`RBB_TOKEN` from your environment or a secret store, not in source. Omit the
token for guest calls. Read/write scopes and forum permissions still apply on
the server; use write tokens only for calls that need them.

<details><summary>TypeScript (Node 20+)</summary>

```js
const { Configuration, RbbApi } = require('./clients/typescript/dist');
const api = new RbbApi(new Configuration({
  basePath: process.env.RBB_URL ?? 'http://127.0.0.1:8080',
  accessToken: process.env.RBB_TOKEN,
}));
api.listForumThreads({ fid: 9, perPage: 25 })
  .then(page => console.log(page.threads, page.next))
  .catch(err => { console.error(err); process.exitCode = 1; });
```

</details>

<details><summary>Python</summary>

```python
import os
from rbb_sdk import ApiClient, Configuration, RbbApi

with ApiClient(Configuration(
    host=os.environ.get("RBB_URL", "http://127.0.0.1:8080"),
    access_token=os.environ.get("RBB_TOKEN"),
)) as client:
    page = RbbApi(client).list_forum_threads(9, per_page=25)
    print(page.threads, page.next)
```

</details>

<details><summary>Go</summary>

```go
package main

import (
    "context"
    "fmt"
    "log"
    "os"

    sdk "github.com/lookatme01/rbb-sdk/clients/go"
)

func main() {
    cfg := sdk.NewConfiguration()
    if origin := os.Getenv("RBB_URL"); origin != "" {
        cfg.Servers = sdk.ServerConfigurations{{URL: origin}}
    }
    api := sdk.NewAPIClient(cfg).RbbAPI
    ctx := context.Background()
    if token := os.Getenv("RBB_TOKEN"); token != "" {
        ctx = context.WithValue(ctx, sdk.ContextAccessToken, token)
    }
    page, _, err := api.ListForumThreads(ctx, 9).PerPage(25).Execute()
    if err != nil { log.Fatal(err) }
    fmt.Println(page.Threads, page.Next.Get())
}
```

</details>

<details><summary>Rust</summary>

```rust
use rbb_sdk::apis::{configuration::Configuration, rbb_api::list_forum_threads};

async fn first_page() -> Result<(), Box<dyn std::error::Error>> {
    let mut config = Configuration::new();
    if let Ok(origin) = std::env::var("RBB_URL") {
        config.base_path = origin.trim_end_matches('/').into();
    }
    config.bearer_access_token = std::env::var("RBB_TOKEN").ok();
    let page = list_forum_threads(&config, 9, None, Some(25), None).await?;
    println!("{} threads, next: {:?}", page.threads.len(), page.next);
    Ok(())
}
```

</details>

### API behavior

- **Pagination:** list threads and thread posts with `per_page` (1–100). Pass
  the returned `next` unchanged as `after`. Stop on null or an empty page.
  Offset-based `page` is also supported, but don't combine it with cursors.
- **Errors:** handle status codes and content types; a failed request is not
  guaranteed to have JSON. Don't automatically retry writes after uncertain
  failures. Respect board rate limits (HTTP 429).
- **Auth:** use an unauthenticated client/context for discovery or token
  creation. Revocation invalidates the current bearer token. This SDK uses
  bearer auth, not the browser cookie/CSRF workflow. Keep passwords and tokens
  out of logs, including debug prints of SDK configuration and token responses.
- **Content:** `message` is original content; `html` is rendered content. Use
  your app's normal safe rendering policy. TypeScript represents integer
  values as JavaScript numbers, not arbitrary-precision integers.

### Develop and test

```sh
npm ci --prefix clients/typescript
npm run build --prefix clients/typescript
python3 -m venv .venv
. .venv/bin/activate
python -m pip install -r clients/python/requirements.txt
scripts/test.sh
```

The one command starts an ephemeral loopback board and checks all four clients
for discovery, unauthenticated and authenticated calls, cursor forwarding,
a JSON reply write, encoded search parameters and HTTP 401/429 handling.
Use `scripts/test.sh python` (or `typescript`, `go`, `rust`) to run only one.
Writes here go to a fixture, never to a real board.

Change `openapi.json`, then regenerate using the pinned OpenAPI Generator
7.13.0 [release JAR](https://repo.maven.apache.org/maven2/org/openapitools/openapi-generator-cli/7.13.0/openapi-generator-cli-7.13.0.jar):

```sh
OPENAPI_GENERATOR_JAR=/path/to/openapi-generator-cli-7.13.0.jar scripts/generate.sh
```

Don't hand-edit generated clients. The generation script applies small,
repeatable packaging adjustments, including HTTPS support in the Rust client.
