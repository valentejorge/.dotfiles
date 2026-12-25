#!/bin/sh
# Launch HyprPanel with Dart Sass 2.x compatibility shim and gjs fallback.
export PATH="$HOME/.config/hyprpanel/bin:$PATH"

if [ -x /usr/share/hyprpanel/hyprpanel-app ]; then
    exec /usr/bin/hyprpanel "$@"
else
    exec gjs -m /usr/share/hyprpanel/hyprpanel-app
fi
