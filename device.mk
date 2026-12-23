#
# Device configuration for Skyworth E900V21E (AOSP 9 Android TV)
# All hardware configs, firmware, IR, audio, media, ueventd, and rc files derived from A7 unpack.
#
DEVICE_PATH := device/skyworth/e900v21e

# Init scripts & ueventd
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/init.amlogic.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.amlogic.rc \
    $(DEVICE_PATH)/init.amlogic.usb.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.amlogic.usb.rc \
    $(DEVICE_PATH)/init.amlogic.board.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.amlogic.board.rc \
    $(DEVICE_PATH)/init.amlogic.media.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.amlogic.media.rc \
    $(DEVICE_PATH)/init.amlogic.wifi.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.amlogic.wifi.rc \
    $(DEVICE_PATH)/captive_portal_init.sh:$(TARGET_COPY_OUT_VENDOR)/bin/captive_portal_init.sh \
    $(DEVICE_PATH)/ueventd.amlogic.rc:$(TARGET_COPY_OUT_VENDOR)/ueventd.rc

ifeq ($(AB_OTA_UPDATER),true)
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/fstab.ab.amlogic:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.amlogic
else
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/fstab.system.amlogic:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.amlogic
endif

# MT7668NSR WiFi/BT firmware & configs (from stock Android 7 unpack)
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/files/firmware/EEPROM_MT7668.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/EEPROM_MT7668.bin \
    $(DEVICE_PATH)/files/firmware/EEPROM_MT7668_e1.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/EEPROM_MT7668_e1.bin \
    $(DEVICE_PATH)/files/firmware/mt7668_patch_e1_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/mt7668_patch_e1_hdr.bin \
    $(DEVICE_PATH)/files/firmware/mt7668_patch_e2_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/mt7668_patch_e2_hdr.bin \
    $(DEVICE_PATH)/files/firmware/TxPwrLimit_MT76x8.dat:$(TARGET_COPY_OUT_VENDOR)/firmware/TxPwrLimit_MT76x8.dat \
    $(DEVICE_PATH)/files/firmware/wifi.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/wifi.cfg \
    $(DEVICE_PATH)/files/firmware/WIFI_RAM_CODE_MT7668.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/WIFI_RAM_CODE_MT7668.bin \
    $(DEVICE_PATH)/files/firmware/WIFI_RAM_CODE2_SDIO_MT7668.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/WIFI_RAM_CODE2_SDIO_MT7668.bin \
    $(DEVICE_PATH)/files/firmware/woble_setting.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/woble_setting.bin \
    $(DEVICE_PATH)/files/wifi/wpa_supplicant.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant.conf \
    $(DEVICE_PATH)/files/wifi/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf \
    $(DEVICE_PATH)/files/wifi/p2p_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/p2p_supplicant_overlay.conf \
    $(DEVICE_PATH)/files/bluetooth/auto_pairing.conf:$(TARGET_COPY_OUT_VENDOR)/etc/bluetooth/auto_pairing.conf \
    $(DEVICE_PATH)/files/bluetooth/blacklist.conf:$(TARGET_COPY_OUT_VENDOR)/etc/bluetooth/blacklist.conf \
    $(DEVICE_PATH)/files/bluetooth/bt_did.conf:$(TARGET_COPY_OUT_VENDOR)/etc/bluetooth/bt_did.conf \
    $(DEVICE_PATH)/files/bluetooth/bt_stack.conf:$(TARGET_COPY_OUT_VENDOR)/etc/bluetooth/bt_stack.conf

# Media, Display, PQ & Audio configs (from stock Android 7 unpack)
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/files/media/media_codecs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs.xml \
    $(DEVICE_PATH)/files/media/media_codecs_performance.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_performance.xml \
    $(DEVICE_PATH)/files/media/media_profiles.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles.xml \
    $(DEVICE_PATH)/files/media/media_profiles_V1_0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_V1_0.xml \
    $(DEVICE_PATH)/files/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml \
    $(DEVICE_PATH)/files/mesondisplay.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/mesondisplay.cfg \
    $(DEVICE_PATH)/files/filteredid.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/filteredid.cfg \
    $(DEVICE_PATH)/files/lowmemorykiller.txt:$(TARGET_COPY_OUT_VENDOR)/etc/lowmemorykiller.txt \
    $(DEVICE_PATH)/files/PQ/pq.db:$(TARGET_COPY_OUT_VENDOR)/etc/tvconfig/pq/pq.db \
    $(DEVICE_PATH)/files/PQ/pq_default.ini:$(TARGET_COPY_OUT_VENDOR)/etc/tvconfig/pq/pq_default.ini

ifeq ($(USE_XML_AUDIO_POLICY_CONF), 1)
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/files/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml \
    $(DEVICE_PATH)/files/audio/audio_policy_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_volumes.xml \
    $(DEVICE_PATH)/files/audio/a2dp_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/a2dp_audio_policy_configuration.xml
else
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/files/audio/audio_policy.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy.conf
endif

# IR remote tables (all 7 tables from stock Android 7 unpack) & keylayouts/idc
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/files/ir/remote.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/remote.cfg \
    $(DEVICE_PATH)/files/ir/remote.conf:$(TARGET_COPY_OUT_VENDOR)/etc/remote.conf \
    $(DEVICE_PATH)/files/ir/remote.tab:$(TARGET_COPY_OUT_VENDOR)/etc/remote.tab \
    $(DEVICE_PATH)/files/ir/remote-mouse-94ca-01-common.tab:$(TARGET_COPY_OUT_VENDOR)/etc/remote-mouse-94ca-01-common.tab \
    $(DEVICE_PATH)/files/ir/remote-mouse-BJff00.tab:$(TARGET_COPY_OUT_VENDOR)/etc/remote-mouse-BJff00.tab \
    $(DEVICE_PATH)/files/ir/remote-mouse-ChinaMobile.tab:$(TARGET_COPY_OUT_VENDOR)/etc/remote-mouse-ChinaMobile.tab \
    $(DEVICE_PATH)/files/ir/remote-mouse-d728.tab:$(TARGET_COPY_OUT_VENDOR)/etc/remote-mouse-d728.tab \
    $(DEVICE_PATH)/files/ir/remote-mouse-mxq.tab:$(TARGET_COPY_OUT_VENDOR)/etc/remote-mouse-mxq.tab \
    $(DEVICE_PATH)/files/ir/remote-mouseHHdf00.tab:$(TARGET_COPY_OUT_VENDOR)/etc/remote-mouseHHdf00.tab \
    $(DEVICE_PATH)/keylayout/Vendor_0001_Product_0001.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/Vendor_0001_Product_0001.kl \
    $(DEVICE_PATH)/keylayout/Generic.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/Generic.kl \
    $(DEVICE_PATH)/keylayout/AVRCP.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/AVRCP.kl \
    $(DEVICE_PATH)/idc/AVRCP.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/AVRCP.idc \
    device/khadas/common/products/mbox/Vendor_1915_Product_0001.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/Vendor_1915_Product_0001.kl

# Recovery assets
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/recovery/init.recovery.amlogic.rc:root/init.recovery.amlogic.rc \
    $(DEVICE_PATH)/recovery/recovery.kl:recovery/root/etc/recovery.kl \
    $(DEVICE_PATH)/files/mesondisplay.cfg:recovery/root/etc/mesondisplay.cfg \
    $(DEVICE_PATH)/recovery/remotecfg:recovery/root/sbin/remotecfg \
    $(DEVICE_PATH)/files/ir/remote.cfg:recovery/root/etc/remote.cfg \
    $(DEVICE_PATH)/files/ir/remote.conf:recovery/root/etc/remote.conf \
    $(DEVICE_PATH)/files/ir/remote.tab:recovery/root/etc/remote.tab \
    device/khadas/common/recovery/busybox:recovery/root/sbin/busybox \
    device/khadas/common/recovery/resize2fs:recovery/root/sbin/resize2fs \
    $(DEVICE_PATH)/recovery/sh:recovery/root/sbin/sh

# Health HAL
PRODUCT_PACKAGES += \
    android.hardware.health@2.0-service.override \
    android.hardware.health@2.0-service
DEVICE_FRAMEWORK_MANIFEST_FILE += \
    system/libhidl/vintfdata/manifest_healthd_exclude.xml

# Overlays & 1GB Dalvik heap
DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay
PRODUCT_AAPT_CONFIG := xlarge hdpi xhdpi
PRODUCT_AAPT_PREF_CONFIG := hdpi
PRODUCT_TAGS += dalvik.gc.type-precise
$(call inherit-product, frameworks/native/build/tablet-7in-hdpi-1024-dalvik-heap.mk)

# Prebuilt launcher permissions
PRODUCT_COPY_FILES += \
    device/skyworth/e900v21e/prebuilt/privapp-permissions-e900v21e.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-e900v21e.xml

PRODUCT_PACKAGES += FileBrowserPrebuilt LatinIMEGoogleTvPrebuilt
