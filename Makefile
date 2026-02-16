.PHONY: build install uninstall clean

APP_NAME = Euphoric
BUNDLE_ID = com.euphoric.app
VERSION = 1.0
INSTALL_PATH = /Applications/$(APP_NAME).app
BINARY_PATH = .build/release/$(APP_NAME)

build:
	swift build -c release

install: build
	@echo "Installing $(APP_NAME).app..."
	install -d "$(INSTALL_PATH)/Contents/MacOS"
	install -d "$(INSTALL_PATH)/Contents/Resources"
	install -m 755 "$(BINARY_PATH)" "$(INSTALL_PATH)/Contents/MacOS/$(APP_NAME)"
	@echo '<?xml version="1.0" encoding="UTF-8"?>' > "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '<plist version="1.0">' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '<dict>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<key>CFBundleName</key>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<string>$(APP_NAME)</string>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<key>CFBundleIdentifier</key>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<string>$(BUNDLE_ID)</string>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<key>CFBundleVersion</key>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<string>$(VERSION)</string>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<key>CFBundleShortVersionString</key>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<string>$(VERSION)</string>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<key>CFBundleExecutable</key>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<string>$(APP_NAME)</string>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<key>CFBundlePackageType</key>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<string>APPL</string>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<key>LSUIElement</key>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<true/>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<key>LSMinimumSystemVersion</key>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<string>13.0</string>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<key>NSHighResolutionCapable</key>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '	<true/>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '</dict>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo '</plist>' >> "$(INSTALL_PATH)/Contents/Info.plist"
	@echo "Installation complete: $(INSTALL_PATH)"

uninstall:
	@echo "Removing $(INSTALL_PATH)..."
	rm -rf "$(INSTALL_PATH)"
	@echo "Uninstall complete"

clean:
	swift package clean
