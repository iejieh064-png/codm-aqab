ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = Byano
Byano_FILES = k.mm CheatState.cpp \
              imgui/imgui.cpp \
              imgui/imgui_draw.cpp \
              imgui/imgui_tables.cpp \
              imgui/imgui_widgets.cpp
Byano_CFLAGS = -fobjc-arc -w -I$(THEOS_PROJECT_DIR)
Byano_CXXFLAGS = -std=c++17 -w -I$(THEOS_PROJECT_DIR)
Byano_LIBRARIES = substrate
Byano_FRAMEWORKS = UIKit Foundation Metal MetalKit QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
