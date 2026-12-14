ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = Byano
Byano_FILES = k.mm CheatState.cpp
Byano_CFLAGS = -fobjc-arc -w
Byano_CXXFLAGS = -std=c++17 -w
Byano_LIBRARIES = substrate

include $(THEOS_MAKE_PATH)/tweak.mk
