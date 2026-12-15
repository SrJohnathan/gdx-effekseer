LOCAL_PATH := $(abspath $(call my-dir)/..)

include $(CLEAR_VARS)

LOCAL_ARM_MODE  := arm
LOCAL_MODULE    := efk
LOCAL_CFLAGS    := -O2 -D__EFFEKSEER_RENDERER_GLES2__
LOCAL_LDLIBS    := -llog -landroid -lEGL -lGLESv2

LOCAL_C_INCLUDES += \
	$(LOCAL_PATH)/Effekseer/Dev/Cpp/Effekseer \
	$(LOCAL_PATH)/Effekseer/Dev/Cpp/EffekseerRendererCommon \
	$(LOCAL_PATH)/Effekseer/Dev/Cpp/EffekseerRendererGL \
	$(LOCAL_PATH)/Effekseer/Dev/Cpp/3rdParty/flatbuffers/include

LOCAL_SRC_FILES := \
	dll.cpp \
	lib/EffekseerSettingCore.cpp \
	lib/EffekseerBackendCore.cpp \
	lib/EffekseerEffectCore.cpp \
	lib/RefWrappers.cpp \
	lib/EffekseerManagerCore.cpp \
	lib/Vector4Map.cpp \
	lib/distortion.cpp

# Collect every .cpp file in a directory and its immediate subdirectories.
# (all-cpp-files-under was removed from recent NDK releases.)
define collect-cpp-files
$(patsubst $(LOCAL_PATH)/%,%,$(wildcard $(LOCAL_PATH)/$(1)/*.cpp $(LOCAL_PATH)/$(1)/*/*.cpp))
endef

# Effekseer core
LOCAL_SRC_FILES += $(call collect-cpp-files, Effekseer/Dev/Cpp/Effekseer/Effekseer)

# Effekseer renderer common
LOCAL_SRC_FILES += $(call collect-cpp-files, Effekseer/Dev/Cpp/EffekseerRendererCommon/EffekseerRendererCommon)

# Effekseer OpenGL renderer
LOCAL_SRC_FILES += $(call collect-cpp-files, Effekseer/Dev/Cpp/EffekseerRendererGL/EffekseerRendererGL)

# Effekseer material compiler (OpenGL / GLSL)
LOCAL_SRC_FILES += $(call collect-cpp-files, Effekseer/Dev/Cpp/EffekseerMaterialCompiler/OpenGL)
LOCAL_SRC_FILES += $(call collect-cpp-files, Effekseer/Dev/Cpp/EffekseerMaterialCompiler/GLSLGenerator)
LOCAL_SRC_FILES += $(call collect-cpp-files, Effekseer/Dev/Cpp/EffekseerMaterialCompiler/Common)

include $(BUILD_SHARED_LIBRARY)
