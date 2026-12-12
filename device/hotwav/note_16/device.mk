LOCAL_PATH := device/hotwav/note_16

# Dynamic Partitions & Shipping API Level
PRODUCT_SHIPPING_API_LEVEL := 33
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_BUILD_VENDOR_BOOT_IMAGE := true

# A/B & Virtual A/B Support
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
    otapreopt_script

# Fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.1-impl-mock \
    fastbootd

# Copy task profiles into system so recovery can include them in its ramdisk.
PRODUCT_COPY_FILES += \
    system/core/libprocessgroup/profiles/task_profiles.json:system/etc/task_profiles.json
