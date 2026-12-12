DEVICE_PATH := device/hotwav/note_16

# Minimal manifest compatibility
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic

# Platform & Bootloader
TARGET_BOARD_PLATFORM := ums9230
TARGET_BOOTLOADER_BOARD_NAME := ums9230_g3368nuf_v1_gc_tg_ht08_u
TARGET_NO_BOOTLOADER := true

# Kernel & Boot Image Header
BOARD_KERNEL_PAGESIZE := 4096
BOARD_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_RAMDISK_OFFSET := 0x05400000
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
TARGET_NO_KERNEL := true
BOARD_KERNEL_CMDLINE := console=ttyS1,115200n8 bootconfig bootconfig
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)

# Partitions
BOARD_FLASH_BLOCK_SIZE := 262144
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_RAMDISK_USE_LZ4 := true
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 104857600
AB_OTA_UPDATER := true
BOARD_USES_METADATA_PARTITION := true
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
# Dynamic Partitions
BOARD_SUPER_PARTITION_SIZE := 5872025600
BOARD_SUPER_PARTITION_GROUPS := group_unisoc
BOARD_GROUP_UNISOC_SIZE := 5867831296
BOARD_GROUP_UNISOC_PARTITION_LIST := system system_ext vendor product odm vendor_dlkm system_dlkm

# Verified Boot
BOARD_AVB_ENABLE := true

# Recovery fstab
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab

# === ANI-DeviceTree-Forge Live Patches ===
TW_THEME := portrait_hdpi
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1640
TW_EXTRA_LANGUAGES := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_FASTBOOTD := true
TW_NO_SCREEN_BLANK := true
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true
PLATFORM_SECURITY_PATCH := 2025-12-01
VENDOR_SECURITY_PATCH := 2025-12-01
TW_BRIGHTNESS_PATH := "/sys/class/backlight/sprd_backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 127
TW_LOAD_VENDOR_MODULES := "agdsp_pd.ko apsys-dvfs.ko audio_mem.ko cfg80211.ko core.ko cpufreq_userspace.ko dmc_drv.ko extcon-usb-gpio.ko ft8057m_spi_ht08.ko gc7272_spi_ht08.ko ims_bridge.ko ion_ipc_trusty.ko kts_sync.ko lcdbias_ocp2131.ko leds-sc27xx-bltc.ko ledtrig-pattern.ko mcdt_hw_r2p0.ko mipiserdes_base.ko musb_hdrc.ko nt36528_spi_ht08.ko phy-sprd-commonphy.ko pinctrl-sprd.ko pwm-sprd.ko sc27xx_adc.ko sc27xx-poweroff.ko sc27xx_tsensor_thermal.ko sc27xx-vibra.ko silead_fp.ko sla_core.ko snd-soc-sprd-card.ko snd-soc-sprd-codec-sc2730-power-dev.ko snd-soc-sprd-dummy-codec.ko spi-sprd.ko sprd_apipe.ko sprd_battery_info.ko sprd-bc1p2.ko sprd_camsys_pw_domain.ko sprd_coresight.ko sprd_cp_dvfs.ko sprd_cpu_cooling.ko sprd_ddr_dvfs.ko sprd-dma.ko sprd-dmabuf.ko sprd_flash_drv.ko sprd_map.ko sprd-platform-pcm-routing.ko sprd_pmic_refout.ko sprd_pmic_syscon.ko sprd_pmic_wdt.ko sprd_skin_thm.ko sprd_tcpm.ko sprd_trng.ko sprd_typec_displayport.ko sprd_uid.ko sprd_usbpinmux.ko sprd-vsp-pw-domain.ko thermal-generic-adc.ko trusty-tui.ko unisoc_binder.ko unisoc_gnss_dbg.ko unisoc-iommu.ko unisoc_last_kmsg.ko unisoc_mm_emem.ko unisoc_mm_reclaim.ko unisoc_multi_control.ko unisoc_userlog.ko unisoc_wcn_bsp.ko zsmalloc.ko audio_sipc.ko gpio.ko pinctrl.ko cma_heap.ko ums9230_serdes.ko sprd_audio_usb_offload.ko pinctrl-sprd-qogirl6.ko snd-soc-sprd-codec-sc2730.ko snd-soc-sprd-codec-sc2730-power.ko sprd-dmaengine-pcm.ko bq2560x-charger.ko mmdvfs.ko sprd_sensor.ko sprd_coresight-etm4x.ko sprd_coresight-funnel.ko sprd_coresight-replicator.ko sprd_coresight-tmc.ko flash_ic_ocp8137.ko sc27xx_pd.ko sc27xx_typec.ko sprd-charger-manager.ko phy-sprd-qogirl6.ko jpg.ko sprd_cpp.ko sprd-gsp.ko vpu.ko sprd_aphang.ko mali_kbase.ko system_heap.ko sprd_fm.ko sprd_wlan_combo.ko sprdbt_tty.ko unisoc_gnss_common_ctl_all.ko zram.ko audio-dsp-dump.ko audio-pipe.ko snd-soc-sprd-pdm-r2p0.ko snd-soc-sprd-vbc-v4.ko sprd_audcp_boot.ko sprd_audcp_dvfs.ko sprd-compr-2stage-dma.ko sprd_camera.ko sprd_coresight-apetb-ctrl.ko musb_sprd.ko sc27xx_fuel_gauge.ko sprd-drm.ko unisoc_gnss_pmnotify_ctl.ko snd-soc-sprd-vbc-fe.ko sprd_coresight-apetb-main.ko"
AB_OTA_UPDATER := true
ENABLE_VIRTUAL_AB := true
