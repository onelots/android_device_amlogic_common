#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifneq ($(filter gxl gxm g12a g12b sm1, $(TARGET_AMLOGIC_SOC)),)

# A secure-boot box that keeps stock u-boot via the bypass must NOT ship the dtb
# in the OTA: stock u-boot owns /dev/dtb (a signed aml container used for its
# partition table + display init), and dd-ing the LineageOS kernel FDT there
# bricks it. Such a device sets TARGET_OTA_SKIP_DTB := true to opt out. The dtb
# is still built and embedded in boot/recovery (BOARD_INCLUDE_DTB_IN_BOOTIMG);
# only the OTA copy is dropped. Default (unset) is unchanged, so other gxl
# devices (e.g. beast) keep writing /dev/dtb exactly as before.
ifneq ($(TARGET_OTA_SKIP_DTB),true)
INSTALLED_RADIOIMAGE_TARGET += $(INSTALLED_DTBIMAGE_TARGET)
endif

endif
