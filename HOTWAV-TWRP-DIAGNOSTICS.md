# HOTWAV Note 16 TWRP diagnostics

The first test image reached an ADB recovery transport but shell subprocesses
aborted with "Could not set SELinux context for subprocess". The on-screen
error and full recovery log were not captured. The reason for the UI error
remains unconfirmed.

Offline libsepol checks of the compiled policies found that the TWRP policy
allows adbd -> adbd process setcurrent and adbd -> shell process dyntransition.
The stock platform policy denies setcurrent. This difference does not prove
which policy the device loaded during recovery. AOSP recovery adbd explicitly
sets the shell context. See Android system/core adb/daemon/shell_service.cpp
and system/sepolicy private/adbd.te.

The stock vendor_boot contains a platform fragment and bootconfig. The first
raw TWRP build replaced the platform fragment with an empty one and omitted
bootconfig. graft_vendor_boot.py preserves the stock non-recovery fragments,
DTB and bootconfig, then adds the built recovery fragment. The output has an
unsigned AVB footer and requires hardware testing. This graft alone already
failed in one test and is not a verified fix for the SELinux error.

The workflow emits the graft as a separate experimental artifact. It does
not change any phone partitions. The policy checker is a host utility;
compile with gcc and the libsepol static development library and run with
the extracted binary policy as its only argument.

Before another device test, capture the exact screen error and recovery logs
when available. Verify the stock restoration path and preserve the original
vendor_boot. Do not disable SELinux or reuse the previously failed image.
