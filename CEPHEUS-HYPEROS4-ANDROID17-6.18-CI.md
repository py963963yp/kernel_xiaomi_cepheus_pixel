# Xiaomi Mi 9 HyperOS 4 kernel CI target

This CI branch keeps the existing Android 16 / Linux 6.12 repository tree and builds the Cepheus device tree and GKI configuration against Google's `android17-6.18` common kernel branch in a temporary checkout. This is an experimental kernel build target, not an official Xiaomi Mi 9 HyperOS 4 release.

A successful build only proves that the generic kernel image and device tree compile. Boot image integration, Xiaomi vendor modules and proprietary display, touch, camera, and audio support still require separate porting and device testing.
