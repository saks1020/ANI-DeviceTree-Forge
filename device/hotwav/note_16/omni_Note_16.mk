#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Omni stuff.
$(call inherit-product, vendor/omni/config/common.mk)

# Inherit from Note_16 device
$(call inherit-product, device/hotwav/Note_16/device.mk)

PRODUCT_DEVICE := Note_16
PRODUCT_NAME := omni_Note_16
PRODUCT_BRAND := HOTWAV
PRODUCT_MODEL := Note 16
PRODUCT_MANUFACTURER := hotwav

PRODUCT_GMS_CLIENTID_BASE := android-hongxiangyuan

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="ussi_arm64_full-user 14 UP1A.231005.007 2026262 release-keys"

BUILD_FINGERPRINT := HOTWAV/Note_16/Note_16:14/UP1A.231005.007/2026262:user/release-keys
