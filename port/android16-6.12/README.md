# Xiaomi Mi 9 / Android 16 kernel 6.12 bring-up

This directory contains the initial SM8150 (cepheus) device tree and GKI
configuration fragment for the Android 16 common kernel. The GitHub Actions
workflow checks out `android16-6.12-2025-12_r64`, applies these files, and
builds the arm64 `Image` and `sm8150-xiaomi-cepheus.dtb`.

The DTB currently enables the device's basic memory map, PMIC regulators,
power and volume keys, UFS, USB peripheral mode, and initial Wi-Fi support.
The result is a bring-up build; panel, touchscreen, camera, audio, Android
vendor-module packaging, boot image integration, and on-device validation
remain separate work.
