#!/bin/sh

set -e

. /usr/share/openmediavault/scripts/helper-functions

xpath="/config/services/snapraid"

if ! omv_config_exists "${xpath}/snapshot"; then
    omv_config_add_key "${xpath}" "snapshot" "0"
fi

exit 0
