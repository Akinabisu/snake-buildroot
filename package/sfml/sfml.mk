################################################################################
#
# sfml
#
################################################################################

SFML_VERSION = 2.5.1
SFML_SITE = https://www.sfml-dev.org/files
SFML_SOURCE = SFML-$(SFML_VERSION)-sources.zip

SFML_DEPENDENCIES = xlib_libX11 xlib_libXrandr libgl udev freetype openal libogg libvorbis flac

define SFML_EXTRACT_CMDS
	mkdir -p $(@D)/tmp
	unzip -d $(@D)/tmp $(SFML_DL_DIR)/$(SFML_SOURCE)
	mv $(@D)/tmp/SFML-$(SFML_VERSION)/* $(@D)/
	-mv $(@D)/tmp/SFML-$(SFML_VERSION)/.* $(@D)/ 2>/dev/null
	rm -rf $(@D)/tmp
endef

SFML_INSTALL_STAGING = YES

$(eval $(cmake-package))