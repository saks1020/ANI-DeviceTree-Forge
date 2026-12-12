LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),note_16)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
