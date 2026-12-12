# Xiaomi Mi 9 HyperOS 4 kernel profile

`arch/arm64/configs/cepheus_hyperos4_defconfig` is a HyperOS-oriented profile
for the existing Cepheus 4.14 kernel. It keeps the board and hardware choices
from `cepheus_defconfig`, while enabling the Android interfaces observed in the
HyperOS 4 kernel configuration: PSI, Android Low Memory Killer, SELinux audit
support, Xiaomi Touch Feature, the Qualcomm MSM performance driver, and kernel
module loading with symbol version checks.

Build with the repository's existing script by selecting the profile:

```sh
DEFCONFIG=cepheus_hyperos4_defconfig ./build.sh
```

Or configure it directly:

```sh
make ARCH=arm64 LLVM=1 LLVM_IAS=1 cepheus_hyperos4_defconfig
```

Pushing changes to the `ci/hyperos4` branch runs
`.github/workflows/cepheus-hyperos4-4.14.yml`. The workflow uses Android Clang
r530567 and publishes `Image.gz-dtb`, `.config`, `System.map`, and `vmlinux`
as a downloadable Actions artifact.

The source tree's `Makefile` currently identifies itself as
`4.14.353-openela`. With this profile, the kernel release is therefore
`4.14.353-openela-perf`; the profile does not claim ABI compatibility with
modules built for `4.14.357-openela-perf`. Matching that module ABI requires
the corresponding 4.14.357 source and build configuration, or rebuilding the
vendor modules against this kernel.

This profile enables kernel interfaces needed by the ROM; it does not replace
the ROM's vendor modules or validate booting on a device.
