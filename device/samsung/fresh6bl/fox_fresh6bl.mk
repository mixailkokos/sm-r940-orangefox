#
# OrangeFox-specific settings for Samsung Galaxy Watch6 44mm (SM-R940 / fresh6bl)
#
# This file is included from twrp_fresh6bl.mk (like fox_<device>.mk in official
# OrangeFox device trees). Shell/export build vars live in vendorsetup.sh.
#

# No notification LED on the watch
OF_USE_GREEN_LED := 0

# No MIUI/Treble compatibility stuff
OF_DONT_PATCH_ENCRYPTED_DEVICE := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
OF_NO_MIUI_PATCH_WARNING := 1

# No flashlight on the watch
OF_FLASHLIGHT_ENABLE := 0

# Quick backup selection (partitions that exist in recovery.fstab)
OF_QUICK_BACKUP_LIST := /boot;/recovery;/data;

# Splash image limit (KB)
OF_SPLASH_MAX_SIZE := 4096

# Screen: 432x432 square AMOLED.
# OrangeFox theme base width is 1080; square aspect = 9/9 -> 9*120 = 1080.
OF_SCREEN_H := 1080
OF_STATUS_H := 72
OF_STATUS_INDENT_LEFT := 48
OF_STATUS_INDENT_RIGHT := 48
OF_HIDE_NOTCH := 0
OF_CLOCK_POS := 0
OF_ALLOW_DISABLE_NAVBAR := 1

# List options before scrollbar
OF_OPTIONS_LIST_NUM := 8
