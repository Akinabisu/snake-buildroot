################################################################################
#
# snake
#
################################################################################

SNAKE_VERSION = feature/factory
SNAKE_BRANCH = feature/factory

SNAKE_SOURCE = snake-feature_factory.tar.gz

SNAKE_SITE = https://github.com/Akinabisu/snake.git
SNAKE_SITE_METHOD = git

SNAKE_DEPENDENCIES = ncurses sfml

define SNAKE_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/snake $(TARGET_DIR)/usr/bin/snake
endef

$(eval $(cmake-package))