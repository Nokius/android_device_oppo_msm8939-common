LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_C_INCLUDES := \
    system/media/camera/include

LOCAL_SRC_FILES := \
    CameraWrapper.cpp

LOCAL_SHARED_LIBRARIES := \
    libhardware liblog libgui libutils

LOCAL_MODULE_RELATIVE_PATH := hw
LOCAL_MODULE := camera.$(TARGET_BOARD_PLATFORM)
LOCAL_MODULE_TAGS := optional

# The vendor camera HAL (camera.vendor.msm8916), mm-qcamera-daemon and the
# libmmcamera* blobs exist only as 32-bit. A 64-bit wrapper would be a stub
# that cannot load them, so build the wrapper for the 32-bit ABI only.
# mediaserver/cameraserver (and droidmedia's minimediaservice) are 32-bit.
LOCAL_MULTILIB := 32

include $(BUILD_SHARED_LIBRARY)
