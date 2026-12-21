#
# Copyright (C) 2026 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#


# Inherit from those products. Most specific first.
#$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_m.mk)
# Dalvik heap
PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.heapminfree=4m \
    dalvik.vm.heapmaxfree=16m

$(call inherit-product, frameworks/native/build/phone-xhdpi-2048-dalvik-heap.mk)

# Inherit common device configuration
$(call inherit-product, device/samsung/universal7870-common/common.mk)

# Inherit device-specific vendor blobs
$(call inherit-product, vendor/samsung/j7xelte/j7xelte-vendor.mk)

# Inherit device-specific configuration
$(call inherit-product, device/samsung/j7xelte/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifiers. These must come after all inclusions.
PRODUCT_DEVICE := j7xelte
PRODUCT_MODEL := SM-J710
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := Samsung
PRODUCT_NAME := lineage_j7xelte
PRODUCT_GMS_CLIENTID_BASE := android-samsung

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="j7xelteub-user 8.1.0 M1AJQ J710MNUBS4CTF2 release-keys" \
    PRODUCT_NAME="j7xelteub"

# Set the build fingerprint
BUILD_FINGERPRINT := samsung/j7xelteub/j7xelte:8.1.0/M1AJQ/J710MNUBS4CTF2:user/release-keys
