export TARGET = iphone:clang:9.3:6.0
export ARCHS = armv7

THEOS_PACKAGE_SCHEME =
NO_PCH = 1
PACKAGE_VERSION = 1.0-1

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = whereami
whereami_FILES = main.m AppDelegate.m RootViewController.m stub_libc.c
whereami_FRAMEWORKS = UIKit Foundation CoreGraphics CoreLocation
whereami_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -fno-modules -Wno-deprecated-module-dot-map
whereami_LDFLAGS = -fuse-ld=$(THEOS)/toolchain/linux/iphone/ld64wrap -Wl,-read_only_relocs,suppress
whereami_CODESIGN_FLAGS = -Sentitlements.plist

include $(THEOS_MAKE_PATH)/application.mk

after-stage::
	$(ECHO_NOTHING)cp "$(THEOS_PROJECT_DIR)/Resources/Info.plist" "$(THEOS_STAGING_DIR)/Applications/whereami.app/Info.plist"$(ECHO_END)
	$(ECHO_NOTHING)cp $(THEOS_PROJECT_DIR)/Resources/Icon*.png $(THEOS_PROJECT_DIR)/Resources/Default*.png "$(THEOS_STAGING_DIR)/Applications/whereami.app/"$(ECHO_END)
	$(ECHO_NOTHING)cp -r $(THEOS_PROJECT_DIR)/Resources/*.lproj "$(THEOS_STAGING_DIR)/Applications/whereami.app/"$(ECHO_END)
