# Shrikant Kalar's skills

These are the skills I use for my day-to-day engineering work, shipped as the `shrikant` plugin.

## Skills

- [research](skills/research/SKILL.md): Ask DeepSeek, Opus, Astra, Neon, and GLM the same question in parallel. Verify claims against sources, combine the findings, and report refusals, failures, and confirmed model substitutions.
- [cleanup](skills/cleanup/SKILL.md): Clean up after a finished task. Remove worktrees, branches, temporary files, processes, and credentials the task created. Report what was removed, what was kept, and why, then settle the thread.

## Install

Claude Code:

```bash
claude plugin marketplace add shrikantkalar023/skills
claude plugin install shrikant@shrikant
```

Codex:

```bash
codex plugin marketplace add shrikantkalar023/skills
codex plugin add shrikant@shrikant
```

Grok Build CLI:

```bash
grok plugin marketplace add shrikantkalar023/skills
grok plugin install shrikant --trust
```

Update in Grok Build with `grok plugin update shrikant`.

Start a new agent session after install.

## Use

- Claude Code: `/shrikant:research <question>` or `/shrikant:cleanup`
- Codex: `$shrikant:research <question>` or `$shrikant:cleanup`
- Grok Build: `/research` and `/cleanup` in the slash menu, or `/shrikant:research` and `/shrikant:cleanup` when a name is ambiguous
- T3 Code: pick the skill from the slash menu with any of these providers

`research` needs an agent that can delegate to the listed models. T3 Code supports it. Model access depends on your configured providers.

## Customize

Edit [skills/research/SKILL.md](skills/research/SKILL.md) to change the research panel and reasoning effort. Use the nearest supported value when an effort setting is not supported.

Licensed under the [MIT License](LICENSE).
