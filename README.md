# proprietary_vendor_xiaomi_camera

Prebuilt MIUI Camera to include in custom ROM builds.

### How to use?

1. Clone this repo to `vendor/xiaomi/camera`

2. Inherit it from `device.mk` in device tree:

```
# Camera
$(call inherit-product-if-exists, vendor/xiaomi/camera/miuicamera.mk)
```
# THIS IS A WIP SOURCE FOR SAPPHIRE; THIS PORT HAS SOME ERRORS ON SAPPHIRE; DEVS ARE WOEKING ON IT
### Know Bugs:
* Green screnn on portrait mode
* Stuck on Beautifull mode (This cause front camera crahs, because beauti mode enabled by default)
