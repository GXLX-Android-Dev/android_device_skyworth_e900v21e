#
# Kernel build rules for Skyworth E900V21E (64-bit arm64 Linux 4.9)
#
KERNEL_ROOTDIR := common
KERNEL_KO_OUT := $(PRODUCT_OUT)/obj/lib_vendor
KCFLAGS := -Wno-error
export KCFLAGS

INSTALLED_KERNEL_TARGET := $(PRODUCT_OUT)/kernel
BOARD_MKBOOTIMG_ARGS := --kernel_offset $(BOARD_KERNEL_OFFSET) --header_version $(BOARD_BOOTIMG_HEADER_VERSION)

INSTALLED_2NDBOOTLOADER_TARGET := $(PRODUCT_OUT)/2ndbootloader
INSTALLED_BOARDDTB_TARGET := $(PRODUCT_OUT)/dt.img
ifeq ($(PRODUCT_BUILD_SECURE_BOOT_IMAGE_DIRECTLY),true)
	INSTALLED_BOARDDTB_TARGET := $(INSTALLED_BOARDDTB_TARGET).encrypt
endif

KERNEL_DEVICETREE := gxl_p271_1g
KERNEL_DEFCONFIG := kvim_defconfig
KERNEL_ARCH := arm64
DTBO_DEVICETREE := android_p_overlay_dt
KERNEL_OUT := $(TARGET_OUT_INTERMEDIATES)/KERNEL_OBJ
INTERMEDIATES_KERNEL := $(KERNEL_OUT)/arch/$(KERNEL_ARCH)/boot/Image.gz
KERNEL_CONFIG := $(KERNEL_OUT)/.config

PREFIX_CROSS_COMPILE := $(CURDIR)/prebuilts/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/bin/aarch64-linux-android-
PREFIX_CROSS_COMPILE_ARM32 ?= $(CURDIR)/prebuilts/gcc/linux-x86/arm/arm-linux-androideabi-4.9/bin/arm-linux-androideabi-
BUILD_CONFIG := $(KERNEL_DEFCONFIG)

-include device/skyworth/e900v21e/media_modules.mk
-include device/khadas/common/tb_modules.mk
-include hardware/amlogic/wifi/configs/wifi_modules.mk
-include hardware/amlogic/bluetooth/configs/bluetooth_modules.mk

BOARD_VENDOR_KERNEL_MODULES += \
	$(PRODUCT_OUT)/obj/lib_vendor/ddr_window_64.ko \
	$(DEFAULT_MEDIA_KERNEL_MODULES) \
	$(DEFAULT_WIFI_KERNEL_MODULES) \
	$(DEFAULT_TB_DETECT_KERNEL_MODULES)

$(KERNEL_OUT):
	mkdir -p $(KERNEL_OUT)

$(KERNEL_CONFIG): $(KERNEL_OUT)
	$(MAKE) -C $(KERNEL_ROOTDIR) O=$(CURDIR)/$(KERNEL_OUT) ARCH=$(KERNEL_ARCH) \
		CROSS_COMPILE=$(PREFIX_CROSS_COMPILE) CROSS_COMPILE_ARM32=$(PREFIX_CROSS_COMPILE_ARM32) \
		KCFLAGS=-Wno-error $(BUILD_CONFIG)

$(INTERMEDIATES_KERNEL): $(KERNEL_CONFIG)
	mkdir -p $(KERNEL_KO_OUT)
	$(MAKE) -C $(KERNEL_ROOTDIR) O=$(CURDIR)/$(KERNEL_OUT) ARCH=$(KERNEL_ARCH) \
		CROSS_COMPILE=$(PREFIX_CROSS_COMPILE) CROSS_COMPILE_ARM32=$(PREFIX_CROSS_COMPILE_ARM32) \
		KCFLAGS=-Wno-error modules Image.gz dtbs
	$(MAKE) -C $(CURDIR)/$(KERNEL_OUT) M=$(CURDIR)/hardware/wifi/mtk/drivers/mt7668 \
		ARCH=$(KERNEL_ARCH) CROSS_COMPILE=$(PREFIX_CROSS_COMPILE) \
		CROSS_COMPILE_ARM32=$(PREFIX_CROSS_COMPILE_ARM32) modules
	cp -f $(CURDIR)/hardware/wifi/mtk/drivers/mt7668/drv_wlan/MT6632/wlan/wlan_mt76x8_sdio.ko \
		$(KERNEL_KO_OUT)/
	$(MAKE) KERNEL_ARCH=$(KERNEL_ARCH) CROSS_COMPILE=$(PREFIX_CROSS_COMPILE) \
		CROSS_COMPILE_ARM32=$(PREFIX_CROSS_COMPILE_ARM32) PRODUCT_OUT=$(PRODUCT_OUT) \
		-f hardware/amlogic/bluetooth/configs/bluetooth_driver.mk \
		BLUETOOTH_INF=$(BLUETOOTH_INF) $(BLUETOOTH_MODULE)
	cp -f device/khadas/common/tb_detect/tb_detect.ko $(KERNEL_KO_OUT)/tb_detect.ko
	$(media-modules)

$(INSTALLED_KERNEL_TARGET): $(INTERMEDIATES_KERNEL) | $(ACP)
	@echo "Installing kernel Image.gz"
	$(transform-prebuilt-to-target)

$(INSTALLED_BOARDDTB_TARGET): $(INTERMEDIATES_KERNEL) | $(ACP)
	@echo "Installing DTB $(KERNEL_DEVICETREE).dtb"
	cp -f $(KERNEL_OUT)/arch/$(KERNEL_ARCH)/boot/dts/amlogic/$(KERNEL_DEVICETREE).dtb $@

$(INSTALLED_2NDBOOTLOADER_TARGET): $(INSTALLED_BOARDDTB_TARGET) | $(ACP)
	cp -f $(INSTALLED_BOARDDTB_TARGET) $@

-include device/khadas/common/gpu/mali450-kernel.mk

$(BOARD_VENDOR_KERNEL_MODULES): $(INSTALLED_KERNEL_TARGET)
	@echo "BOARD_VENDOR_KERNEL_MODULES: $(BOARD_VENDOR_KERNEL_MODULES)"
