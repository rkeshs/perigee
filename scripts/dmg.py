# How the Mac download looks when it's opened. Read by dmgbuild; see mac-dmg.sh.
files = ["dist/Perigee.app"]
symlinks = {"Applications": "/Applications"}
icon_locations = {"Perigee.app": (180, 180), "Applications": (480, 180)}
# Not hide_extensions: it labels the app in a way that breaks its signature.
background = "scripts/art/dmg.tiff"
window_rect = ((200, 200), (660, 420))
default_view = "icon-view"
show_status_bar = show_tab_view = show_toolbar = show_pathbar = show_sidebar = False
icon_size = 112
text_size = 13
format = "ULFO"
filesystem = "HFS+"
