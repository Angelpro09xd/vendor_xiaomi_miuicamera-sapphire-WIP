#
# Copyright (C) 2023 Paranoid Android
#
# SPDX-License-Identifier: Apache-2.0
#

CAMERA_PACKAGE_NAME := com.android.camera

# HIDL
PRODUCT_PACKAGES += \
    android.hidl.memory.block@1.0 \
    android.hidl.memory.block@1.0.vendor

# Overlays
PRODUCT_PACKAGES += \
    MiuiCameraOverlay \
    MiuiCameraOverlayIcon \
    MiuiCameraOverlayLeicaed

PRODUCT_PACKAGES += \

# Permissions
PRODUCT_COPY_FILES += \
    vendor/xiaomi/camera/configs/permissions/default-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/default-permissions/default-permissions-miuicamera.xml \
    vendor/xiaomi/camera/configs/permissions/miuicamera-hiddenapi-package-whitelist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera-hiddenapi-package-whitelist.xml \
    vendor/xiaomi/camera/configs/permissions/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-miuicamera.xml

PRODUCT_COPY_FILES += \
    vendor/xiaomi/camera/configs/public.libraries-xiaomi.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/public.libraries-xiaomi.txt

# Properties
TARGET_SYSTEM_PROP += vendor/xiaomi/camera/configs/properties/system.prop

$(call inherit-product, vendor/xiaomi/camera/camera-vendor.mk)

PRODUCT_COPY_FILES += \
# --- CONFIGURACIÓN AUTOMÁTICA (SAPPHIRE) ---

# 1. Copiar Configuraciones XML/JSON/TXT (Detectar automáticamente)
# Esto copiará camxoverridesettings.txt, sceneDetection.xml y toda la carpeta xiaomi/
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,vendor/xiaomi/camera/proprietary/vendor/etc/camera,$(TARGET_COPY_OUT_VENDOR)/etc/camera)

# 2. Copiar Drivers de Sensor y Calibración (.bin)
# Detectar todos los .bin que copiamos en lib64
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*.bin,vendor/xiaomi/camera/proprietary/system/lib64,$(TARGET_COPY_OUT_SYSTEM)/lib64)

# --- FIN DE BLOQUE ---
