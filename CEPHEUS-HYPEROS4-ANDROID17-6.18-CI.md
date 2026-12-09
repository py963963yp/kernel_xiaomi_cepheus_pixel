# Xiaomi Mi 9 (cepheus): HyperOS 4 / Android 17 kernel bring-up

This branch is based on Google's Android common `android17-6.18` kernel source. The root tree is Linux 6.18.39. It includes the initial Cepheus SM8150 device tree and a GKI config fragment, with a GitHub Actions workflow that builds the arm64 `Image` and Cepheus DTB.

This is an unofficial community kernel bring-up, not an official Xiaomi Mi 9 HyperOS 4 release. A successful build confirms compilation only. Boot-image integration, vendor modules, display, touchscreen, camera, audio, SELinux policy, and on-device testing still need to be completed.
