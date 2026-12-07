#!/usr/bin/env bash
set -euo pipefail

herdr="${HERDR_BIN_PATH:-herdr}"
ws="$("$herdr" workspace list)"
panes="$("$herdr" pane list)"

rows="$(jq -r -n --argjson ws "$ws" --argjson panes "$panes" --arg home "$HOME" '
  ($panes.result.panes | group_by(.workspace_id)
    | map({key: .[0].workspace_id, value: .[0]}) | from_entries) as $p
  | $ws.result.workspaces[]
  | [ .workspace_id,
      (.number | tostring),
      .label,
      (($p[.workspace_id].foreground_cwd // $p[.workspace_id].cwd // "")
        | sub("^" + $home; "~")),
      .agent_status ]
  | @tsv')"

if [ "${1:-}" = "--list" ]; then
  printf '%s\n' "$rows"
  exit 0
fi

pick="$(printf '%s\n' "$rows" |
  fzf --delimiter '\t' --with-nth 2.. --tabstop 4 \
    --reverse --prompt 'space> ')" || exit 0

"$herdr" workspace focus "$(printf '%s' "$pick" | cut -f1)" >/dev/null
