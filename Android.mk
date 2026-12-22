ifeq ($(TARGET_PRODUCT),aosp_e900v21e)
DEVICE_LOCAL_PATH := $(call my-dir)
include $(DEVICE_LOCAL_PATH)/prebuilt/AerialLauncher/Android.mk
include $(call all-makefiles-under,$(DEVICE_LOCAL_PATH))
endif
