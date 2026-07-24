# Worktide — local dev umbrella

DDEV orchestration repo for the Worktide stack. It holds **only** the shared
`.ddev/` config. The three application repos are nested here and each is tracked
as its own separate git repo (see `.gitignore`):

| Dir | Repo | URL |
|-----|------|-----|
| `api/`    | worktide (Symfony backend)        | https://api.worktide.ddev.site · https://worktide.ddev.site |
| `web/`    | worktide-web (staff SPA)          | https://worktide-web.ddev.site |
| `portal/` | worktide-portal (customer portal) | https://worktide-portal.ddev.site |

## Layout

- **DDEV project root = this directory.** `docroot: api/public`, `composer_root: api`
  — the container mounts the whole parent at `/var/www/html`, so `bin/console`
  lives at `/var/www/html/api` (reflected in `.ddev/config.worker.yaml` and the
  `.ddev/web-build/*.cron` files).
- The two SPAs run as **dedicated `node:22` services** inside this project
  (`.ddev/docker-compose.frontend-web.yaml` / `-portal.yaml`), bind-mounting
  `web/` and `portal/`, each on its own Traefik host (VIRTUAL_HOST + HTTPS_EXPOSE
  on :443). The SPA hosts are intentionally **not** in `additional_hostnames`
  (that would let the Symfony web container hijack them → 404); the router's
  `*.ddev.site` cert + wildcard DNS already cover TLS and resolution.

## Getting started

```bash
git clone git@github.com:Worktide-IO/worktide-ddev.git worktide
cd worktide
./setup.sh          # clones api/ web/ portal/ (idempotent) — or: ddev get-repos
ddev start          # one start brings up backend + both SPAs
```

`setup.sh` (and the equivalent `ddev get-repos` command) clone the three
application repos into `api/`, `web/`, `portal/`. They are **independent git
repos**, not submodules — the umbrella only pins their SSH URLs, so each stays on
its own branches and updates with a normal `git pull`. Re-running `setup.sh` skips
repos that are already cloned.
