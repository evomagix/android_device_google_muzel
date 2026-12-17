#
# SPDX-FileCopyrightText: 2021 The Android Open-Source Project
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The Calyx Institute
# SPDX-License-Identifier: Apache-2.0
#

# Kernel
TARGET_LINUX_KERNEL_VERSION := 6.6
TARGET_KERNEL_DEVICE := muzel
TARGET_KERNEL_DIR := device/google/$(TARGET_KERNEL_DEVICE)-kernels/$(TARGET_LINUX_KERNEL_VERSION)
TARGET_KERNEL_PLATFORM_SOURCE := google/gs-$(TARGET_LINUX_KERNEL_VERSION)

ifneq ($(TARGET_BOOTS_16K),true)
PRODUCT_16K_DEVELOPER_OPTION := true
endif

# Inherit from laguna
include device/google/laguna/common.mk

# Audio
PRODUCT_COPY_FILES += \
    frameworks/av/services/audiopolicy/config/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/config/default_volume_tables.xml

# Overlays
PRODUCT_PACKAGES += \
    FrameworkResOverlayProductMuzel \
    FrameworkResOverlayVendorMuzel \
    PixelNfcOverlayMuzel \
    SafetyRegulatoryInfoOverlayProductMuzel \
    SystemUIGoogleOverlayVendorMuzel

PRODUCT_PACKAGES += \
    ConnectivityResourcesOverlayMuzelOverride \
    DMServiceOverlayVendorBlazer \
    FrameworkResOverlayProductBlazer \
    FrameworkResOverlayVendorBlazer \
    PixelDisplayServiceOverlayProductBlazer \
    PixelNfcOverlayBlazer \
    PixelUwbOverlayRG5 \
    PixelWifiOverlay2025Blazer \
    SettingsBlazerOverlay \
    SystemUIGoogleOverlayVendorBlazer

PRODUCT_PACKAGES += \
    ApertureOverlayBlazer

# PowerShare
include hardware/google/pixel/powershare/device.mk

# Preinstalled packages
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/sysconfig/preinstalled-packages-prebuilt-product.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/preinstalled-packages-prebuilt-product.xml \
    $(DEVICE_PATH)/sysconfig/preinstalled-packages-prebuilt-system_ext.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/sysconfig/preinstalled-packages-prebuilt-system_ext.xml

PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/sysconfig/preinstalled-packages-prebuilt-thermometer-product.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/preinstalled-packages-prebuilt-thermometer-product.xml

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/$(DEVICE_CODENAME)/product.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/$(DEVICE_CODENAME)/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/$(DEVICE_CODENAME)/vendor.prop

# Recovery
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/recovery/init.recovery.device.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.blazer.rc

PRODUCT_PACKAGES += \
    init.recovery.muzel.touch.rc

# Satellite
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/conf/allowlist_satellite.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/allowlist_satellite.xml \
    frameworks/native/data/etc/android.hardware.telephony.satellite.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/android.hardware.telephony.satellite.xml

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# Thread HAL
PRODUCT_PACKAGES += \
    com.android.hardware.threadnetwork

$(call soong_config_set,threadnetwork_apex,init_rc_namespace,device/google/muzel)

# VINTF
DEVICE_PRODUCT_COMPATIBILITY_MATRIX_FILE += \
    $(DEVICE_PATH)/vintf/device_framework_matrix_product.xml

PRODUCT_COPY_FILES += \
    device/google/muzel/privapp-permissions-launcher3.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-launcher3.xml \
    device/google/muzel/privapp-permissions-settings.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-settings.xml

# Android 18-inspired enhancements (PWA installer, desktop windowing & memory/ART tuning)
PRODUCT_PRODUCT_PROPERTIES += \
    persist.sys.webapp_installer.enabled=true \
    persist.wm.debug.desktop_mode_2=true \
    persist.wm.debug.caption_on_shell=true \
    ro.config.max_starting_bg=8 \
    dalvik.vm.usejit=true \
    dalvik.vm.dex2oat-filter=speed-profile

# Default Play Integrity fingerprint
PRODUCT_COPY_FILES += \
    device/google/muzel/pif.json:$(TARGET_COPY_OUT_PRODUCT)/etc/pif.json

# Bluetooth Hi-Res, SurfaceFlinger fluidity, idle battery & haptics tuning
PRODUCT_PRODUCT_PROPERTIES += \
    persist.bluetooth.a2dp_offload.disabled=false \
    persist.bluetooth.bluetooth_audio_hal.disabled=false \
    debug.sf.latch_unsignaled=1 \
    debug.sf.enable_gl_backpressure=1 \
    wifi.supplicant_scan_interval=180 \
    persist.sys.haptics.enabled=true

# Visual polish: native SurfaceFlinger background blur & smooth window transitions
PRODUCT_PRODUCT_PROPERTIES += \
    ro.surface_flinger.supports_background_blur=1 \
    persist.sys.sf.disable_blurs=0 \
    ro.launcher.blur.appLaunch=1 \
    persist.sys.ui.hw=true

# Network (BBR/TCP) & memory (MGLRU/VM) runtime tuning
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/conf/init.custom.rc:$(TARGET_COPY_OUT_PRODUCT)/etc/init/init.custom.rc

# Pre-compile Settings with speed filter
PRODUCT_DEXPREOPT_SPEED_APPS += \
    Settings

# Telemetry/logd reduction & LTPO idle refresh timer
PRODUCT_PRODUCT_PROPERTIES += \
    persist.traced.enable=0 \
    ro.logd.size=262144 \
    ro.surface_flinger.set_idle_timer_ms=1000

# Finer media & call volume steps
PRODUCT_PRODUCT_PROPERTIES += \
    ro.config.media_vol_steps=25 \
    ro.config.vc_call_vol_steps=10
