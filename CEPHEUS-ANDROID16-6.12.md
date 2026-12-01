# Xiaomi Mi 9 (cepheus) on Android 16 common kernel 6.12

This branch is based on AOSP common kernel tag
`android16-6.12-2025-12_r64` (base commit
`7d13456e459e1ed22794efad0898c8f6569c52f5`). The root `Makefile` is Linux
6.12.58.

The initial device bring-up adds `sm8150-xiaomi-cepheus.dts`, registers its
DTB with the Qualcomm build, and provides `cepheus_gki.fragment`. GitHub
Actions builds the arm64 `Image` and Cepheus DTB, then uploads both as
artifacts.

This is a bring-up baseline. Display-panel, touchscreen, camera, audio,
vendor-module packaging, boot-image integration, and on-device validation
remain to be ported.
