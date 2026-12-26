# StudioDrave Org-Level Secrets

These secrets are set at the org level and available to all repos automatically.
Settings → Secrets and variables → Actions → New organization secret.

| Secret | Purpose | Required by |
|---|---|---|
| DOCS_PUSH_TOKEN | Trigger docs site rebuild | notify-docs.yml |
| DOCS_GITHUB_TOKEN | Read private repos during docs fetch | StudioDrave/docs |
| MAVEN_CENTRAL_USERNAME | Publish Android artifacts | drave-ui |
| MAVEN_CENTRAL_PASSWORD | Publish Android artifacts | drave-ui |
| SIGNING_KEY | GPG artifact signing | drave-ui |
| SIGNING_PASSWORD | GPG passphrase | drave-ui |
| CF_TEST_TOKEN, CF_TEST_ZONE | Cloudflare contract tests | meshpost |
| NETBIRD_TEST_TOKEN, NETBIRD_TEST_ZONE | NetBird contract tests | meshpost |
| BOT_APP_ID, BOT_PRIVATE_KEY | studiodrave-release GitHub App, so release PRs and tags trigger other workflows | every repo using release-please |
| GHCR_LEGACY_TOKEN | Keep pushing images to their old `ghcr.io/wolf-infra/*` paths (passed as `registry_token` to docker-publish.yml) | repos moved from wolf-infra, until their next major |

## DOCS_PUSH_TOKEN scopes
- `actions:write` on StudioDrave/docs (to trigger workflow_dispatch)
- `contents:read` on all source repos (to fetch docs)

## Syncing from 1Password
Secrets listed in [secrets.txt](secrets.txt) live in the 1Password vault `StudioDrave`, one item per
secret, named like the secret, with the value in its `credential` field. To set or refresh them,
or after adding a repo to a line:

```sh
gh auth refresh -h github.com -s admin:org   # once
.github/sync-secrets.sh
```

Empty items are skipped. To add a secret: create its item, add a line to `secrets.txt`, run the script.

## GHCR_LEGACY_TOKEN scopes
- Classic PAT (GHCR does not accept fine-grained tokens) with `write:packages`
- Its account must be able to write packages in both studiodrave and wolf-infra

## Recommendation
Create a `studiodrave-bot` machine account, add it to the org,
and generate the token from that account rather than a personal account.

## TODO
Add SSO secrets here once work emails and home server are configured.
