#
# Product makefile for Skyworth E900V21E (Android TV, 64-bit kernel + 32-bit ABI)
#

PRODUCT_DIR := e900v21e
BOARD_COMPILE_ATV := true
TARGET_BUILD_GOOGLE_ATV := true
ANDROID_BUILD_TYPE := 32
KERNEL_A32_SUPPORT := false
PRODUCT_TYPE := tv

$(call inherit-product, device/skyworth/e900v21e/vendor_prop.mk)
$(call inherit-product, device/skyworth/e900v21e/product_tv.mk)
$(call inherit-product, device/skyworth/e900v21e/device.mk)

# Restore the full locale set and make Simplified Chinese the boot default.
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)
PRODUCT_LOCALES := zh_CN $(PRODUCT_LOCALES)

PRODUCT_NAME := aosp_e900v21e
PRODUCT_DEVICE := e900v21e
PRODUCT_BRAND := Skyworth
PRODUCT_MODEL := E900V21E
PRODUCT_MANUFACTURER := Skyworth

TARGET_KERNEL_BUILT_FROM_SOURCE := true
BOARD_AML_VENDOR_PATH := vendor/amlogic/common/
BOARD_WIDEVINE_TA_PATH := vendor/amlogic/
BOARD_AML_TDK_KEY_PATH := device/khadas/common/tdk_keys/

# Verified boot / system-as-root
BOARD_BUILD_DISABLED_VBMETAIMAGE := true
BOARD_AVB_ALGORITHM := SHA256_RSA2048
BOARD_AVB_KEY_PATH := device/khadas/common/security/testkey_rsa2048.pem
BOARD_AVB_ROLLBACK_INDEX := 0
BOARD_BUILD_SYSTEM_ROOT_IMAGE := true
TARGET_PARTITION_DTSI := partition_mbox_normal_P_32.dtsi
TARGET_FIRMWARE_DTSI := firmware_system.dtsi
BOARD_USES_SYSTEM_OTHER_ODEX := true

BOARD_CACHEIMAGE_PARTITION_SIZE := 69206016
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 25165824

# WiFi & Bluetooth: MT7668NSR (SDIO combo)
WIFI_MODULE := mt76x8_sdio
include hardware/amlogic/wifi/configs/wifi.mk

# wifi.mk sets BOARD_WLAN_DEVICE to the module name for modular builds,
# but AOSP only selects the MTK legacy WiFi HAL for the "MediaTek" value.
BOARD_WLAN_DEVICE := MediaTek

BOARD_HAVE_BLUETOOTH := true
BLUETOOTH_MODULE := MTKBT
BLUETOOTH_INF := SDIO
include hardware/amlogic/bluetooth/configs/bluetooth.mk

# Audio (TinyALSA) & Media
BOARD_ALSA_AUDIO := tiny
include device/khadas/common/audio.mk
$(call inherit-product, device/khadas/common/media.mk)

# DRM & Software packages
BOARD_WIDEVINE_OEMCRYPTO_LEVEL := 3

# Widevine CAS
BUILD_WITH_WIDEVINECAS := true
ifeq ($(BUILD_WITH_WIDEVINECAS),true)
PRODUCT_PACKAGES += libwvmediacas \
                    liboemcrypto_cas
PRODUCT_PACKAGES += e043cde0-61d0-11e5-9c260002a5d5c5ca
endif

BOARD_USES_USB_PM := true
include device/khadas/common/software.mk
# ATV target: keep AOSP TV orientation/Widevine defaults instead of tablet-only
# software.mk branch defaults, and drop non-TV permission declarations.
PRODUCT_PROPERTY_OVERRIDES := $(filter-out persist.sys.app.rotation=%,$(PRODUCT_PROPERTY_OVERRIDES))
PRODUCT_PROPERTY_OVERRIDES += \
    persist.sys.app.rotation=original \
    media.amplayer.widevineenable=true
PRODUCT_PACKAGES := $(filter-out libfwdlockengine,$(PRODUCT_PACKAGES))
PRODUCT_COPY_FILES := $(filter-out \
    frameworks/native/data/etc/tablet_core_hardware.xml:% \
    frameworks/native/data/etc/android.software.freeform_window_management.xml:% \
    frameworks/native/data/etc/android.software.sip.voip.xml:% \
    frameworks/native/data/etc/android.software.sip.xml:% \
    frameworks/native/data/etc/android.hardware.screen.portrait.xml:% \
    frameworks/native/data/etc/android.hardware.location.gps.xml:% \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.xml:% \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.distinct.xml:% \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:% \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:% \
    , $(PRODUCT_COPY_FILES))
$(call inherit-product, device/khadas/common/tb_detect.mk)
include device/khadas/common/gpu/mali450-user-arm64.mk

PRODUCT_PACKAGES += AerialLauncher
# ATV provisioning sets TV_USER_SETUP_COMPLETE so HOME key is not blocked.
PRODUCT_PACKAGES += TvProvision
