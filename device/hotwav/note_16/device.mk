LOCAL_PATH := device/hotwav/note_16

# Device shipped with Android 14 (shipping API 33).
PRODUCT_SHIPPING_API_LEVEL := 33

# Dynamic partitions and vendor_boot-based recovery.
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_BUILD_VENDOR_BOOT_IMAGE := true

# A/B and Virtual A/B.
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    product \
    system \
    system_ext \
    vendor \
    vendor_boot \
    init_boot \
    vendor_dlkm \
    system_dlkm

PRODUCT_PACKAGES += \
    update_engine_sideload \
    otapreopt_script \
    android.hardware.fastboot@1.1-impl-mock \
    fastbootd
