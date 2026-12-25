LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)
LOCAL_MODULE := faceunlock_utils
LOCAL_SRC_FILES := FaceUnlockUtils.java
LOCAL_SDK_VERSION := current
include $(BUILD_STATIC_JAVA_LIBRARY)
