if [ -n "${NIRI_SOCKET:-}" ] && command -v niri >/dev/null 2>&1; then
  exec niri msg action screenshot
fi
