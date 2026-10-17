# Prebuilt modules for the blobs the MediaTek RIL source links against by
# module name (librilmtk, mtk-ril). The other RIL blobs are only needed at
# runtime and are copied by meizu_m6-vendor-blobs.mk.

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),meizu_m6)

include $(CLEAR_VARS)
LOCAL_MODULE := librilmtk
LOCAL_SRC_FILES_64 := proprietary/vendor/lib64/librilmtk.so
LOCAL_SRC_FILES_32 := proprietary/vendor/lib/librilmtk.so
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MULTILIB := both
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := mtk-ril
LOCAL_SRC_FILES_64 := proprietary/vendor/lib64/mtk-ril.so
LOCAL_SRC_FILES_32 := proprietary/vendor/lib/mtk-ril.so
LOCAL_PROPRIETARY_MODULE := true
LOCAL_MULTILIB := both
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
include $(BUILD_PREBUILT)

# Preserve any sub-directory makefiles (e.g. camera_compat/).
include $(call first-makefiles-under,$(LOCAL_PATH))

endif
