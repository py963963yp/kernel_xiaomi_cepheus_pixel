# AnyKernel3 Ramdisk Mod Script
# Mi 9 boot test package for the Android 17 / Linux 6.18 bring-up

properties() { '
kernel.string=Cepheus Linux 6.18 boot test
do.devicecheck=0
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=cepheus
device.name2=Cepheus
device.name3=cepheus-user
device.name4=Mi 9
device.name5=Mi9
supported.versions=
supported.patchlevels=
'; }

block=auto
is_slot_device=auto
ramdisk_compression=auto

. tools/ak3-core.sh

split_boot
mv "$home/rd-new.cpio" "$home/ramdisk-new.cpio"
flash_boot
