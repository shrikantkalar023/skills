---
name: cleanup
description: Clean up after a finished task. Use when the user asks for cleanup or says the task is done.
---

# Cleanup

The task is done. Remove everything that the task made and that is not necessary now. Be thorough. Leave each environment as it was before the task, plus the result of the task.

## Scope

Remove only what this task made or changed. Use the thread history and the paths you wrote to find it.

## Find

Examine each category:

- Worktrees and branches: the worktrees and local branches of the task and of its subagents.
- Files: temporary files, scratch files, private copies in `/tmp` or a scratchpad, one-off scripts, logs, screenshots, recordings, downloads, build output, and backup copies.
- Processes: dev servers, tunnels, watchers, background jobs, and browser tabs that the task opened.
- Credentials and config: credential files, tokens, sessions, auth bypasses, and config that the task changed. Revoke sessions. Delete credential files. Restore config to its initial state.

## Report

- Removed: a short list, in groups by category.
- Kept: each item that you did not delete, its path, and the reason.
- Decision necessary: each item that needs the user's decision, with your recommendation.

## Settle

After the report, settle the thread. On T3, use `t3_thread_organize`.
