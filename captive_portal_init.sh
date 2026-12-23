#!/system/bin/sh
# SettingsProvider may not be ready immediately when sys.boot_completed fires.
# Retry until the default global setting has been persisted.
i=1
while [ "$i" -le 15 ]; do
    /system/bin/cmd settings put global captive_portal_mode 0 >/dev/null 2>&1
    if [ "$(/system/bin/cmd settings get global captive_portal_mode 2>/dev/null)" = "0" ]; then
        exit 0
    fi
    /system/bin/sleep 2
    i=$((i + 1))
done
