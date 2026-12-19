# Secrets (never committed)

Files in this directory are gitignored. Create them locally with mode `600`:

| File | Used by | Content |
|---|---|---|
| `github_token` | GitHub MCP server (`opencode.jsonc`) | A GitHub PAT, e.g. `ghp_...` |
| `remote.env` | Remote-control setup | Your own env vars |

```bash
mkdir -p ~/.config/opencode/secrets
printf '%s' 'ghp_xxxxxxxx' > ~/.config/opencode/secrets/github_token
chmod 600 ~/.config/opencode/secrets/github_token
```

Never commit real tokens, OAuth client secrets, or passwords to this repo.
