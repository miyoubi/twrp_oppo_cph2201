#
# Copyright (C) 2026 The TWRP Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from the common 64-bit and recovery configuration.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/gsi_keys.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/updatable_apex.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

# Device-specific configuration.
$(call inherit-product, $(LOCAL_PATH)/device.mk)

# cph2201 is the product device for the OPPO Reno5 Pro family.
# OP4EA3 remains in the OTA assert list for the same hardware family.
PRODUCT_DEVICE := cph2201
PRODUCT_NAME := twrp_cph2201
PRODUCT_BRAND := OPPO
PRODUCT_MODEL := CPH2201
PRODUCT_MANUFACTURER := OPPO
