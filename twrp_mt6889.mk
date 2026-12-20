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

# PDSM00 is kept as the product device so that existing Reno5 Pro
# flashable zips and recoveries keep their expected ro.product.device.
# The OTA assert list in BoardConfig.mk also accepts CPH2201/OP4EA3.
PRODUCT_DEVICE := PDSM00
PRODUCT_NAME := twrp_mt6889
PRODUCT_BRAND := OPPO
PRODUCT_MODEL := OPPO MT6889
PRODUCT_MANUFACTURER := OPPO
