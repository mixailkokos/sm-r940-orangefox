#!/bin/bash
#
#	OrangeFox build vars for Samsung Galaxy Watch6 44mm (SM-R940 / fresh6bl)
#	Based on the standard OrangeFox vendorsetup.sh template.
#
FDEVICE="fresh6bl"

fox_get_target_device() {
  if echo "$BASH_SOURCE" | grep -q "/$FDEVICE/"; then
      FOX_BUILD_DEVICE="$FDEVICE";
  elif set | grep BASH_ARGV | grep -w \"$FDEVICE\"; then
      FOX_BUILD_DEVICE="$FDEVICE";
  elif echo "${BASH_SOURCE[0]}" | grep -q "/$FDEVICE/"; then
      FOX_BUILD_DEVICE="$FDEVICE";
  elif echo "$0" | grep -q "$FDEVICE"; then
      FOX_BUILD_DEVICE="$FDEVICE";
  fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
   fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
	export LC_ALL="C"
	export ALLOW_MISSING_DEPENDENCIES=true
	export FOX_BUILD_DEVICE="$FDEVICE"
	export TARGET_ARCH="arm"

	# Non-Xiaomi device: plain build, no MIUI/OTA patches
	export FOX_VANILLA_BUILD=1

	# Keep the watch installer zip small and avoid extra source dependencies
	export FOX_DELETE_AROMAFM=1
	export FOX_EXCLUDE_NANO_EDITOR=1

	# Useful binaries (prebuilt arm versions from vendor/recovery)
	export FOX_USE_BASH_SHELL=1
	export FOX_ASH_IS_BASH=1
	export FOX_USE_TAR_BINARY=1
	export FOX_USE_XZ_UTILS=1
	export FOX_USE_LZ4_BINARY=1
	export FOX_USE_ZSTD_BINARY=1
	export FOX_USE_DATE_BINARY=1
else
	if [ -z "$FOX_BUILD_DEVICE" -a -z "$BASH_SOURCE" ]; then
		echo "I: This script requires bash. Not processing the $FDEVICE $(basename $0)"
	fi
fi
#
