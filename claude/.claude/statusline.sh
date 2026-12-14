#!/usr/bin/env bash
# Statusline-Einstieg für Claude Code (alle Systeme).
#
# Ist die Herdr-App mit dem agent-usage-Mod installiert, läuft die Statusline
# über dessen Helfer: Er speichert die Limits für die App und gibt die Eingabe
# an statusline-command.sh weiter. Sonst läuft statusline-command.sh direkt.

own="$HOME/.claude/statusline-command.sh"
mod="$HOME/.config/herdr-app/mods/agent-usage/claude-statusline.mjs"

node="$(command -v node 2>/dev/null)"
if [[ -z "$node" ]]; then
  for n in /opt/homebrew/bin/node /usr/local/bin/node; do
    [[ -x "$n" ]] && { node="$n"; break; }
  done
fi

if [[ -f "$mod" && -n "$node" ]]; then
  exec "$node" "$mod" -- bash "$own"
fi
exec bash "$own"
