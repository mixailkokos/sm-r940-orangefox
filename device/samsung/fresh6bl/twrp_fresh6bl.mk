#
# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common TWRP stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from fresh6bl device
$(call inherit-product, device/samsung/fresh6bl/device.mk)

# Inherit any OrangeFox-specific settings
$(call inherit-product-if-exists, device/samsung/fresh6bl/fox_fresh6bl.mk)

PRODUCT_DEVICE := fresh6bl
PRODUCT_NAME := twrp_fresh6bl
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-R940
PRODUCT_MANUFACTURER := samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung-wear

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="fresh6blue-user 16 BP2A.250325.020 R940XXS2CZF5 release-keys"

BUILD_FINGERPRINT := samsung/fresh6blue/fresh6bl:16/BP2A.250325.020/R940XXS2CZF5:user/release-keys
