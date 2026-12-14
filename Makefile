ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = Byano
Byano_FILES = k.mm CheatState.cpp \
              imgui/imgui.cpp \
              imgui/imgui_draw.cpp \
              imgui/imgui_tables.cpp \
              imgui/imgui_widgets.cpp \
              imgui/backends/imgui_impl_metal.mm \
              imgui/backends/imgui_impl_opengl3.cpp

Byano_CFLAGS = -w -I. -Iimgui -Iimgui/backends
Byano_CCFLAGS = -fobjc-arc -w -I. -Iimgui -Iimgui/backends -std=c++17
Byano_CXXFLAGS = -std=c++17 -w -I. -Iimgui -Iimgui/backends -DIMGUI_IMPL_OPENGL_ES2

Byano_LIBRARIES = substrate
Byano_FRAMEWORKS = UIKit Foundation Metal MetalKit QuartzCore OpenGLES CoreGraphics

include $(THEOS_MAKE_PATH)/tweak.mk
