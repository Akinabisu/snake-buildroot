################################################################################
#
# sfml
#
################################################################################

SFML_VERSION = 2.5.1
SFML_SITE = https://www.sfml-dev.org/files
SFML_SOURCE = SFML-$(SFML_VERSION)-sources.zip

SFML_INSTALL_STAGING = YES

$(eval $(cmake-package))