# Shared config for the psql SSH-tunnel wrappers (zsh/wrappers.zsh) and the
# idle reaper (scripts/pg-tunnel-reaper.sh). Sourced by both, so the
# service -> port/host table only lives in one place.

typeset -gA PG_TUNNEL_SERVICES=(
    db1 "5435:db1.example.com"
    db2 "5436:db2.example.com"
)

PG_TUNNEL_STATE_DIR="$HOME/.cache/pg-tunnels"
PG_TUNNEL_IDLE_TIMEOUT=1800
