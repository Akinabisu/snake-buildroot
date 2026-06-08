################################################################################
#
# snake
#
################################################################################

SNAKE_SITE = $(call github,Akinabisu,snake-buildroot,feature/factory)

SNAKE_DEPENDENCIES = ncurses sfml

define SNAKE_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) $(TARGET_CONFIGURE_OPTS) -C $(@D)
endef

define SNAKE_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/snake $(TARGET_DIR)/usr/bin/snake
endef

$(eval $(cmake-package))