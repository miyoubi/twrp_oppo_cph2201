#
# Copyright (C) 2026 The TWRP Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_SHIPPING_API_LEVEL := 33

# The stock super partition is dynamic, but the device is not A/B.
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_RETURN_DYNAMIC_PARTITIONS := true

# Userspace fastboot (fastbootd).
PRODUCT_PACKAGES += \
    fastbootd \
    android.hardware.fastboot@1.0-impl-mock \
    android.hardware.fastboot@1.0-impl-mock.recovery

# Health HAL used by recovery.
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service \
    android.hardware.health@2.1-impl.recovery

# DRM.
PRODUCT_PACKAGES += \
    android.hardware.drm@1.4

# Keystore / keymaster.
PRODUCT_PACKAGES += \
    android.system.keystore2 \
    android.hardware.keymaster@4.1
