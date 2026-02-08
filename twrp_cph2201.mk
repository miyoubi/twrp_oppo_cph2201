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
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from ossi device
$(call inherit-product, device/oplus/twrp_oppo_cph2201/device.mk)

PRODUCT_DEVICE := cph2201
PRODUCT_NAME := twrp_cph2201
PRODUCT_BRAND := oppo
PRODUCT_MODEL := cph2201
PRODUCT_MANUFACTURER := oppo

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_DEVICE=OP4EA3 \
    PRODUCT_NAME=CPH2201

