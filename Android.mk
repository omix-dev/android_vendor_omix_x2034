# Stage the complete stock vendor blob tree into the vendor staging directory.
#
# The per-file Soong modules generated into Android.bp/X2034-vendor.mk do not
# cover every blob: proprietary-files.txt filters some entries, and files in
# bin/hw/<soc> subdirectories plus symlinks (lib/modules, etc/mdota) are not
# represented by modules.  Copying the whole tree is therefore the single
# source of truth for the vendor image.
#
# This also installs the prebuilt APKs under app/, priv-app/ and overlay/.
# They used to have separate BUILD_PREBUILT modules in this file (class ETC)
# *and* be copied here, i.e. installed twice for no benefit.  Do not add
# per-APK modules back: a prebuilt vendor APK only needs to be present on the
# partition for PackageManager to scan it.
LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)
LOCAL_MODULE := x2034_vendor_lib_modules_symlink
LOCAL_MODULE_CLASS := FAKE
LOCAL_MODULE_TAGS := optional
LOCAL_POST_INSTALL_CMD := \
    mkdir -p $(TARGET_OUT_VENDOR) && \
    cp -a -f -T $(LOCAL_PATH)/proprietary/vendor $(TARGET_OUT_VENDOR) && \
    ln -sf /vendor_dlkm/lib/modules $(TARGET_OUT_VENDOR)/lib/modules && \
    ln -sf /mnt/vendor/mdota $(TARGET_OUT_VENDOR)/etc/mdota
include $(BUILD_SYSTEM)/base_rules.mk
