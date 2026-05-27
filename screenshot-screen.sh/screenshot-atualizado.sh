if [ -n "${NIRI_SOCKET:-}" ] && command -v niri >/dev/null 2>&1; then
  if [ "$mode" = "active-screen" ] || [ "$mode" = "screen" ] || [ "$mode" = "fullscreen" ]; then
    exec niri msg action screenshot-screen
  else
    exec niri msg action screenshot
  fi
fi
