# AGENTS.md

## Scope

This repository is a **demo wrapper** around the [Drafter](drafter-2026) Git submodule. Root-level shell scripts, docs, and runtime config run the app locally; the application source lives in submodules.

## Hard constraints

- **Never modify source code inside any Git submodule.** This includes tracked files under paths listed in `.gitmodules` (currently `drafter-2026/`).
- Do not add, edit, or delete application source, config, or assets inside a submodule to fix demo, deploy, auth, or Vite issues.
- If a change is required inside a submodule, stop and tell the user it must be made in that submodule’s own repository. Document workarounds at the wrapper level when possible.
- Submodule `node_modules/`, build output, and other generated files are also out of scope—do not patch them.

## Allowed changes (wrapper repo only)

- Root shell scripts: `install.sh`, `run-3039.sh`, `log-monitoring.sh`
- Root docs: `README.md`, `AGENTS.md`
- Wrapper env files: `.env`, `.secrets` (gitignored)
- Runtime dirs created by scripts: `logs/`

## Submodule policy

- Initialize or update with `git submodule update --init --recursive`.
- Bump the submodule commit only when the user explicitly asks to pin a new upstream version.
- Do not commit local edits inside a submodule directory.

## When the user reports app bugs

1. Prefer wrapper-level fixes (port, env injection via `.secrets`, host/proxy notes in docs).
2. If the fix requires editing submodule source (e.g. `vite.config.ts`, React components, Firebase client code), explain that constraint and propose the change for the upstream `drafter-2026` repo instead of applying it here.

For Drafter app architecture and product rules, see `drafter-2026/AGENTS.md` if present, or `drafter-2026/prd/`.
