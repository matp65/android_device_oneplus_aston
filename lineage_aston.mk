#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from aston device
$(call inherit-product, device/oneplus/aston/device.mk)

# Synkaeon
SYNK_BUILD_TYPE := Official

# The QTI vendor stack supplies WfdCommon on the boot class path.
TARGET_PROVIDES_WFD := true
PRODUCT_SYSTEM_EXT_PROPERTIES += persist.debug.wfd.enable=1
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_aston
PRODUCT_DEVICE := aston
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := CPH2585

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi-user 17 CP2A.260605.016 1795257998208 release-keys" \
    BuildFingerprint=OnePlus/CPH2585IN/OP5D35L1:17/TP1A.220905.001/U.R4T3.2642430_e2c1d_d401a:user/release-keys \
    DeviceName=OP5D35L1 \
    DeviceProduct=CPH2585 \
    SystemDevice=OP5D35L1 \
    SystemName=CPH2585
