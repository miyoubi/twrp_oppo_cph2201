#
# Copyright (C) 2026 The TWRP Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifneq ($(filter $(TARGET_DEVICE),cph2201 CPH2201 OP4EA3 mt6889),)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
