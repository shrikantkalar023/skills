#!/usr/bin/env bash
set -euo pipefail

plugin_dir="${HOME}/.cursor/plugins/local/shrikant"
repo_url="https://github.com/shrikantkalar023/skills.git"

if [[ -d "$plugin_dir/.git" ]]; then
  [[ "$(git -C "$plugin_dir" remote get-url origin)" == "$repo_url" ]]
  [[ -z "$(git -C "$plugin_dir" status --porcelain)" ]]
  git -C "$plugin_dir" pull --ff-only
else
  git clone "$repo_url" "$plugin_dir"
fi

for skill_dir in "$plugin_dir"/skills/*/; do
  skill="$(basename "$skill_dir")"
  description="$(sed -n 's/^description: //p' "$skill_dir/SKILL.md" | head -n 1)"
  alias_dir="${HOME}/.cursor/skills/shrikant:${skill}"
  mkdir -p "$alias_dir"
  cat > "$alias_dir/SKILL.md" <<EOF
---
name: shrikant:${skill}
description: ${description}
disable-model-invocation: true
---

Read \`${skill_dir}SKILL.md\` and follow it for the user's request.
EOF
  printf 'Installed /shrikant:%s alias.\n' "$skill"
done

printf 'Installed Cursor plugin. Start a new session.\n'
