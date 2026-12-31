# 3 Core Privacy Toolkit

The 3 privacy & security repos collected by Muhammad (3 Core), combined in
one place: what each is used for, its license, adapted skill files in
`skills/`, and a one-click downloader for Windows.

## Download all 3 on your PC

Double-click `Download-Privacy-Repos.bat`. It downloads all 3 repos from
their original GitHub homes to `D:\3CorePrivacy`, unpacks each one, skips
finished ones, and resumes interrupted downloads. Nothing is installed or
executed. Upstream code is fetched from the original repos instead of
copied here, so licenses, updates, and authorship stay correct.

## The repos

| Repo | Used for | License |
|---|---|---|
| [agent-skill-auditor](https://github.com/nopeakbar/agent-skill-auditor) | Audit untrusted AI agent skills/repos for malware, prompt injection, hidden Unicode and encoded payloads BEFORE installing — read-only, fail-closed | MIT |
| [software-audit-skill](https://github.com/luigimorel/software-audit-skill) | Read-only security & privacy audit of a website/app: leaked secrets, broken access control, data exposure | MIT |
| [tons-of-skills-marketplace](https://github.com/jeremylongshore/tons-of-skills-marketplace) | Large skill collection; the piece used here is OpenRouter data privacy — PII redaction and no-data-collection routing for AI API calls | MIT |

## Adapted skills in this repo

`skills/` contains the adapted skill files used by 3 Core:
`agent_skill_auditor.md`, `software_audit.md`, `openrouter_data_privacy.md`.
Guardrails included: inspect before installing, folder-only installs, never
run unknown repo scripts without explicit approval, API keys only via
secure storage — never in chat.

## Also by 3 Core

- [3core-game-dev-toolkit](https://github.com/mfabdulrab1/3core-game-dev-toolkit) — 10 game-development repos combined
- [3core-agent-os](https://github.com/mfabdulrab1/3core-agent-os) — AI agents on your own PC with a dashboard

All upstream projects belong to their authors under the licenses shown.
This collection only indexes and downloads them.
