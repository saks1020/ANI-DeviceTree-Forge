# HOTWAV Note 16 — OrangeFox 14.1 device configuration
# Hardware values are based on the stock firmware dump; do not invent missing kernel/DTB binaries.
# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/hotwav/note_16

# Minimal-manifest compatibility
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# A/B and Virtual A/B
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    vbmeta \
    vbmeta_vendor \
    vbmeta_system \
    boot \
    init_boot \
    vendor_boot \
    dtbo \
    system \
    system_ext \
    vendor \
    odm \
    product \
    vendor_dlkm \
    system_dlkm
ENABLE_VIRTUAL_AB := true
BOARD_USES_METADATA_PARTITION := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic

# Platform and bootloader
TARGET_BOARD_PLATFORM := ums9230
TARGET_BOOTLOADER_BOARD_NAME := ums9230_g3368nuf_v1_gc_tg_ht08_u
TARGET_NO_BOOTLOADER := true

# Boot image metadata
BOARD_KERNEL_PAGESIZE := 4096
BOARD_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_KERNEL_BASE := 0x00000000
BOARD_RAMDISK_OFFSET := 0x05400000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_KERNEL_CMDLINE := console=ttyS1,115200n8 bootconfig bootconfig
TARGET_NO_KERNEL := true
ifneq ($(wildcard $(DEVICE_PATH)/prebuilt/dtb.img),)
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)
endif

# Recovery is carried by vendor_boot v4; this device has no standalone recovery partition.
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_RAMDISK_USE_LZ4 := true
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 104857600
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_FLASH_BLOCK_SIZE := 262144

# Filesystem and dynamic-partition support
TARGET_COPY_OUT_VENDOR := vendor
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_HAS_LARGE_FILESYSTEM := true

# Display
TARGET_SCREEN_DENSITY := 320
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1640
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888

# Firmware security patch level
PLATFORM_SECURITY_PATCH := 2026-06-05
VENDOR_SECURITY_PATCH := 2026-06-05

# Verified Boot
BOARD_AVB_ENABLE := true

# Recovery fstab
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab

# OrangeFox / TWRP configuration
TW_THEME := portrait_hdpi
TW_EXTRA_LANGUAGES := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_FASTBOOTD := true
TW_NO_SCREEN_BLANK := true
TARGET_USES_LOGD := true
TW_BRIGHTNESS_PATH := "/sys/class/backlight/sprd_backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 127
TW_LOAD_VENDOR_MODULES := "agdsp_pd.ko apsys-dvfs.ko audio_mem.ko cfg80211.ko core.ko cpufreq_userspace.ko dmc_drv.ko extcon-usb-gpio.ko ft8057m_spi_ht08.ko gc7272_spi_ht08.ko ims_bridge.ko ion_ipc_trusty.ko kts_sync.ko lcdbias_ocp2131.ko leds-sc27xx-bltc.ko ledtrig-pattern.ko mcdt_hw_r2p0.ko mipiserdes_base.ko musb_hdrc.ko nt36528_spi_ht08.ko phy-sprd-commonphy.ko pinctrl-sprd.ko pwm-sprd.ko sc27xx_adc.ko sc27xx-poweroff.ko sc27xx_tsensor_thermal.ko sc27xx-vibra.ko silead_fp.ko sla_core.ko snd-soc-sprd-card.ko snd-soc-sprd-codec-sc2730-power-dev.ko snd-soc-sprd-dummy-codec.ko spi-sprd.ko sprd_apipe.ko sprd_battery_info.ko sprd-bc1p2.ko sprd_camsys_pw_domain.ko sprd_coresight.ko sprd_cp_dvfs.ko sprd_cpu_cooling.ko sprd_ddr_dvfs.ko sprd-dma.ko sprd-dmabuf.ko sprd_flash_drv.ko sprd_map.ko sprd-platform-pcm-routing.ko sprd_pmic_refout.ko sprd_pmic_syscon.ko sprd_pmic_wdt.ko sprd_skin_thm.ko sprd_tcpm.ko sprd_trng.ko sprd_typec_displayport.ko sprd_uid.ko sprd_usbpinmux.ko sprd-vsp-pw-domain.ko thermal-generic-adc.ko trusty-tui.ko unisoc_binder.ko unisoc_gnss_dbg.ko unisoc-iommu.ko unisoc_last_kmsg.ko unisoc_mm_emem.ko unisoc_mm_reclaim.ko unisoc_multi_control.ko unisoc_userlog.ko unisoc_wcn_bsp.ko zsmalloc.ko audio_sipc.ko gpio.ko pinctrl.ko cma_heap.ko ums9230_serdes.ko sprd_audio_usb_offload.ko pinctrl-sprd-qogirl6.ko snd-soc-sprd-codec-sc2730.ko snd-soc-sprd-codec-sc2730-power.ko sprd-dmaengine-pcm.ko bq2560x-charger.ko mmdvfs.ko sprd_sensor.ko sprd_coresight-etm4x.ko sprd_coresight-funnel.ko sprd_coresight-replicator.ko sprd_coresight-tmc.ko flash_ic_ocp8137.ko sc27xx_pd.ko sc27xx_typec.ko sprd-charger-manager.ko phy-sprd-qogirl6.ko jpg.ko sprd_cpp.ko sprd-gsp.ko vpu.ko sprd_aphang.ko mali_kbase.ko system_heap.ko sprd_fm.ko sprd_wlan_combo.ko sprdbt_tty.ko unisoc_gnss_common_ctl_all.ko zram.ko audio-dsp-dump.ko audio-pipe.ko snd-soc-sprd-pdm-r2p0.ko snd-soc-sprd-vbc-v4.ko sprd_audcp_boot.ko sprd_audcp_dvfs.ko sprd-compr-2stage-dma.ko sprd_camera.ko sprd_coresight-apetb-ctrl.ko musb_sprd.ko sc27xx_fuel_gauge.ko sprd-drm.ko unisoc_gnss_pmnotify_ctl.ko snd-soc-sprd-vbc-fe.ko sprd_coresight-apetb-main.ko"
