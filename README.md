# Analyst Gym plugin

Connects Claude Code or Codex to your Analyst Gym account, so you can practice analytics judgment
drills from the assistant you already work in. You need a free account at https://analystgym.com.

## What it installs

- One MCP server, `analyst-gym`, at https://analystgym.com/mcp. You sign in to your own account
  when you connect.
- Two skills: `get-started` (how to ask for drills, and how to turn the optional features on or
  off) and `suggest-a-drill` (the rules for the optional drill offers).
- Nothing that runs on your computer: no scripts and no programs.

## What it sends and fetches

- Drill requests go to https://analystgym.com/mcp and nothing else. Your answers to drills go there
  too, and are scored on the server.
- If you turn suggestions on, the assistant may send the slug of one skill name (for example
  `stress-testing-your-findings`) to pick a drill. It never sends your work, files or prompts.
- Suggestions and the daily offer are both off until you turn them on, and you can turn them off
  by asking the assistant to stop suggesting.
- Nothing is fetched at install time beyond this repository.

## Install

Claude Code: `/plugin marketplace add analystgym/plugin`, then `/plugin install analyst-gym@analyst-gym`.

Codex: `codex plugin marketplace add analystgym/plugin`, then run `codex` and type `/plugins` to install Analyst Gym.

## Help

Support: https://analystgym.com/support. Privacy: https://analystgym.com/privacy.
Terms: https://analystgym.com/terms. License: MIT, covering the files in this repository only.
