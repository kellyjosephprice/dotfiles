{ pkgs, ... }:

{
  home.packages = [
    pkgs.zenity
    (pkgs.writeShellScriptBin "paperwm-hotkeys" ''
      zenity --list --title="PaperWM Hotkeys" --width=760 --height=850 \
        --column="Keys" --column="Action" \
        "── Focus / switch windows ──" "" \
        "Super + ←/→/↑/↓" "Focus window left/right/up/down" \
        "Super + Home / End" "Focus first/last window" \
        "Super + , / ." "Focus previous/next window" \
        "Super+Tab or Alt+Tab" "Cycle windows (live preview)" \
        "Super+Shift+Tab or Alt+Shift+Tab" "Cycle windows backwards" \
        "Ctrl+Alt+Tab" "Cycle scratch windows" \
        "Ctrl+Super+C" "Switch focus mode" \
        "── Move windows ──" "" \
        "Super+Ctrl + ←/→/↑/↓" "Move window left/right/up/down" \
        "── Resize / position ──" "" \
        "Super+C / Super+V" "Center horizontally / vertically" \
        "Super+R / Super+Alt+R" "Cycle widths / backwards" \
        "Super+Shift+R / Super+Alt+Shift+R" "Cycle heights / backwards" \
        "Super+Plus / Minus" "Grow / shrink width" \
        "Super+Shift+Plus / Minus" "Grow / shrink height" \
        "Super+F" "Maximize width" \
        "Super+Shift+F" "Toggle fullscreen" \
        "Super+[ / ]" "Drift window left/right" \
        "Super+I" "Slurp window into column" \
        "Super+O / Super+Shift+O" "Barf window out of column" \
        "── Windows (general) ──" "" \
        "Super+Return or Super+N" "New window" \
        "Super+BackSpace" "Close window" \
        "Super+T" "Take window (move while navigating)" \
        "Super+Shift+W" "Cycle window open position" \
        "── Monitors ──" "" \
        "Super+Shift + ←/→/↑/↓" "Focus monitor" \
        "Super+Alt + ←/→/↑/↓" "Swap window to monitor" \
        "Super+Shift+Ctrl + ←/→/↑/↓" "Move window to monitor" \
        "Ctrl+Alt+Shift + ←/→/↑/↓" "Move workspace to monitor" \
        "── Workspaces ──" "" \
        "Super+Page_Up / Page_Down" "Switch workspace up/down" \
        "Super+Ctrl+Page_Up / Page_Down" "Move window to workspace up/down" \
        "Super + key left of 1" "Cycle workspace stack (Shift = backwards)" \
        "Super+Ctrl + key left of 1" "Move window + cycle stack (Shift = backwards)" \
        "── Scratch layer ──" "" \
        "Super+S" "Toggle current window's scratch state" \
        "Super+Shift+S" "Toggle scratch layer visibility" \
        "Super+Shift+Escape" "Toggle scratch layer (alt binding)" \
        "── Misc ──" "" \
        "Super+Ctrl+B" "Toggle top bar + position bar"
    '')
  ];

  dconf.settings = {
    "org/gnome/settings-daemon/plugins/media-keys".custom-keybindings = [
      "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
    ];
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
      name = "PaperWM Hotkeys";
      command = "paperwm-hotkeys";
      binding = "<Super>question";
    };
  };
}
