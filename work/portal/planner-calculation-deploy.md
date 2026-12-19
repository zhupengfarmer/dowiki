# DUNGEKON Wiki 1.15.0 — game 0.53.172

Linux x86_64 deployment package. Requires Node.js 22.13+ with `node:sqlite`. The offline calculation runtime is bundled; no game login or extra npm packages are needed.

Keep `planner-engine/` and `planner-service.cjs` beside `server.cjs`, outside `public/`. Only `public/` is served. Set the executable bit on `planner-engine/godot`. Never expose the release directory as an HTTP document root.

Environment:

```ini
WIKI_ROOT=/opt/dungekon-wiki/releases/v1.15.0/public
STATS_DATA_DIR=/var/lib/dungekon-wiki
PLANNER_ENGINE=/opt/dungekon-wiki/releases/v1.15.0/planner-engine
PLANNER_GODOT=/opt/dungekon-wiki/releases/v1.15.0/planner-engine/godot
PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime
```

Run the bundled `server.cjs` under the existing Wiki service. The service user needs write access to `STATS_DATA_DIR` and `PLANNER_RUNTIME`; it only needs read/execute access to the release. The bundled `.godot/global_script_class_cache.cfg` contains script registrations. To regenerate it, import the private project with the bundled Godot in a writable maintenance directory.

The Chinese and English planners call `POST /api/planner/calculate` on the same origin. Reverse proxies must forward this route to the Node service. JSON bodies are limited to 64 KB; calculation jobs use a bounded queue, a separate child process, a runtime timeout and a normalized-build cache. Stats and static requests remain on the main service. Only one headless worker is started lazily.

Each skill is cast independently from the configured snapshot. Damage is a mean of 32 trials with weapon spread fixed at its midpoint; critical hits and proc chances remain simulated. Track follow-up effects up to 60 seconds. This is not rotation DPS. Triggered cooldown cuts and pet trick activations are listed separately. Kill and damage-taken triggers require combat context; an empty weapon is genuinely unarmed. No game accounts, player saves or network game requests are used.

Preserve the existing statistics database and IP hashing key when upgrading. Queue monitoring remains disabled. Keep the preceding release and systemd override for rollback. The calculation runtime and analysis records do not belong in the public document root.
