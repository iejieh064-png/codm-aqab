ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = Byano
Byano_FILES = k.mm CheatState.cpp \
              imgui/imgui.cpp \
              imgui/imgui_draw.cpp \
              imgui/imgui_tables.cpp \
              imgui/imgui_widgets.cpp \
              imgui/backends/imgui_impl_metal.mm \
              imgui/backends/imgui_impl_opengl3.cpp
Byano_CFLAGS = -fobjc-arc -w -I.
Byano_CCFLAGS = -fobjc-arc -w -I. -std=c++17
Byano_CXXFLAGS = -std=c++17 -w -I.
Byano_LIBRARIES = substrate
Byano_FRAMEWORKS = UIKit Foundation Metal MetalKit QuartzCore OpenGLES

include $(THEOS_MAKE_PATH)/tweak.mk
