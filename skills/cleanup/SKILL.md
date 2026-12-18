---
name: cleanup
description: Clean up after a finished task. Remove the worktrees, branches, temporary files, processes, and credentials that the task made, then report what is kept and why. Use when the user asks for cleanup or says the task is done.
---

# Cleanup

The task is done. Remove everything that the task made and that is not necessary now. Be thorough. Leave each environment as it was before the task, plus the result of the task.

## Scope

Remove only what this task made or changed. Use the thread history, shell history, `git worktree list`, `git status`, and the paths you wrote to find it. Check every machine, server, and cloud account that the task touched. Do not remove files that existed before the task or work that belongs to a different thread.

## Find

Examine each category:

- Worktrees and branches: the worktrees and local branches of the task and of its subagents.
- Files: temporary files, scratch files, private copies in `/tmp` or a scratchpad, one-off scripts, logs, screenshots, recordings, downloads, build output, and backup copies.
- Processes: dev servers, tunnels, watchers, background jobs, and browser tabs that the task opened.
- Credentials and config: credential files, tokens, sessions, auth bypasses, and config that the task changed. Revoke sessions. Delete credential files. Restore config to its initial value.
- Remote resources: one-off jobs, ConfigMaps, files copied to pods or servers, test data, temporary cloud resources, and scheduled tasks that are not necessary now.
- Removed apps: when the task removed an app or tool, also remove its caches, settings, and support files.

## Before you delete

- Do not delete the only copy of work. Keep uncommitted or unmerged work and report it.
- Data that is not in git, such as history, backups, or sign-ins: move it to the location the user gives, or ask.
- Ask before you permanently delete data that the task did not make.
- Keep an item that a different thread or process uses now.

## Delete

Delete the items. Run `git worktree prune`. Then make sure that each item is gone (`git worktree list`, `git branch`, `ls`, `ps`). Do not commit or push cleanup changes unless the user asks. Mask secrets in all output.

## Report

- Removed: a short list, in groups by category.
- Kept: each item that you did not delete, its path, and the reason.
- Decision necessary: each item that needs the user's decision, with your recommendation.
