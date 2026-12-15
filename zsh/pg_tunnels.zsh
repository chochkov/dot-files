# Shared config for the psql SSH-tunnel wrappers (zsh/wrappers.zsh) and the
# idle reaper (scripts/pg-tunnel-reaper.sh). Sourced by both.
#
# This repo is public, so the service -> port/host table lives in a private
# file, ~/.config/pg-tunnels/services.zsh. It looks like this:
#
#   PG_TUNNEL_SERVICES=(
#       db1 "5435:db1.example.com"
#   )

typeset -gA PG_TUNNEL_SERVICES=()
if [[ -f "$HOME/.config/pg-tunnels/services.zsh" ]]; then
    source "$HOME/.config/pg-tunnels/services.zsh"
fi

PG_TUNNEL_STATE_DIR="$HOME/.cache/pg-tunnels"
PG_TUNNEL_IDLE_TIMEOUT=1800
