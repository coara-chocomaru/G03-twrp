#
# Copyright (C) 2024 The Android Open Source Project
# Copyright (C) 2024 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Omni stuff.
$(call inherit-product, vendor/omni/config/common.mk)

# Inherit from a04br3 device
$(call inherit-product, device/kyocera/kyv41/device.mk)

PRODUCT_DEVICE := kyv41
PRODUCT_NAME := omni_kyv41
PRODUCT_BRAND := kyocera
PRODUCT_MODEL := KYV41
PRODUCT_MANUFACTURER := kyocera

PRODUCT_GMS_CLIENTID_BASE := android-kyocera

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="KYV41_jp_kdi-user 8.1.0 3.140BE.62.a 3.140BE.62.a release-keys"
BUILD_FINGERPRINT := KYOCERA/KYV41_jp_kdi/KYV41:8.1.0/3.140BE.62.a/3.140BE.62.a:user/release-keys
