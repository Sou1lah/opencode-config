# OpenCode Config

My portable [OpenCode](https://opencode.ai) setup: MCP servers, the runtime
model-fallback chain, and the "mother/son" CTF agents.

## Contents

| File | What it is |
|---|---|
| `opencode.jsonc` | Main config: plugins + MCP servers (github, supabase, cloudflare, zapier, figma, telegram, browse, deskdive) |
| `opencode-fallback.jsonc` | Auto model-switch chain for `opencode-runtime-fallback` |
| `package.json` / `package-lock.json` | Plugin dependencies (`@opencode-ai/plugin`, `opencode-runtime-fallback`) |
| `agent/ctf-mother.md` | Primary "mother" agent: owns the CTF board, dispatches sons, validates flags |
| `agent/ctf-solver.md` | Subagent "son": solves exactly one challenge, writes a write-up, returns a validated flag or blocked report |
| `agent/remotecontrol.md` | Primary agent for driving the desktop from a phone/browser session |
| `install.sh` | Copies everything to `~/.config/opencode` with backups, then `npm install` |

## Install on a new machine

```bash
git clone <this-repo> ~/Projects/opencode-config
cd ~/Projects/opencode-config
./install.sh
```

Then add your secrets (they are **not** in this repo):

```bash
mkdir -p ~/.config/opencode/secrets
printf '%s' 'ghp_your_token' > ~/.config/opencode/secrets/github_token
chmod 600 ~/.config/opencode/secrets/github_token
```

Fill in the Figma OAuth placeholders in `opencode.jsonc` if you use that MCP
server, and adjust any `${HOME}/.local/bin/...` tool paths to match the new
machine.

## Model fallback

`opencode-fallback.jsonc` is read by the `opencode-runtime-fallback` plugin.
When the current model fails or is rate-limited, OpenCode tries the next entry
in `fallback_models` (free OpenCode models), with a 60 s cooldown per model and
at most 9 attempts. Edit the list to match the models available to you.

## Mother/son workflow

- **Mother** (`ctf-mother`) is the orchestrator: it reads the challenge board,
  dispatches one `ctf-solver` task per challenge in parallel, validates returned
  flags verbatim, and maintains `FLAGS.md`.
- **Sons** (`ctf-solver`) each solve exactly one challenge end-to-end, record
  evidence in `writeups/<slug>.md`, and return
  `{status, flag, method, evidence_path, blockers}`. They never touch the board
  or each other's write-ups.

## Notes

- `opencode.json` was merged into `opencode.jsonc` (single source of truth).
- Logs, backups (`*.bak*`), `node_modules/`, and everything under `secrets/`
  are gitignored.
