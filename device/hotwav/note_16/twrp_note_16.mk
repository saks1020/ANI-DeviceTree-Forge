# Inherit from common AOSP/TWRP configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/hotwav/note_16/device.mk)

PRODUCT_DEVICE := note_16
PRODUCT_NAME := twrp_note_16
PRODUCT_BRAND := HOTWAV
PRODUCT_MODEL := Note 16
PRODUCT_MANUFACTURER := hotwav

BUILD_FINGERPRINT := google/lineage_arm64_bvN4/tdgsi_arm64_ab:15/BP1A.250505.005/eng.andrew:userdebug/release-keys
