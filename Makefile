# Soul Cinnamon Theme Makefile
# Build requirements: sassc

SASSC = sassc
SRC_DIR = src/sass
ASSETS_DIR = src/assets
TEMPLATES_DIR = src/templates
OUT_DIR = dist
THEMES_DIR = $(HOME)/.themes
THEMES = Soul-Dark Soul-Light

.PHONY: all clean dark light check install

all: dark light

# Builds a variant from scratch, so files removed from src don't linger.
# $(1): variant (dark or light), $(2): theme name
define build_theme
	@echo "Building $(2)..."
	@rm -rf "$(OUT_DIR)/$(2)"
	@mkdir -p "$(OUT_DIR)/$(2)/cinnamon"
	$(SASSC) $(SRC_DIR)/soul-$(1).scss "$(OUT_DIR)/$(2)/cinnamon/cinnamon.css"
	@cp -r $(ASSETS_DIR)/common-assets $(ASSETS_DIR)/$(1)-assets "$(OUT_DIR)/$(2)/cinnamon/"
	@cp $(TEMPLATES_DIR)/index-$(1).theme "$(OUT_DIR)/$(2)/index.theme"
	@cp $(TEMPLATES_DIR)/thumbnail-$(1).png "$(OUT_DIR)/$(2)/cinnamon/thumbnail.png"
	@echo "$(2) built in $(OUT_DIR)/$(2)"
endef

dark:
	$(call build_theme,dark,Soul-Dark)

light:
	$(call build_theme,light,Soul-Light)

check: all
	@scripts/check-assets.sh $(addprefix $(OUT_DIR)/,$(THEMES))

# Only replaces what the build produces, other files in the theme folder are kept
install: check
	@echo "Installing Soul Cinnamon Theme..."
	@set -e; for theme in $(THEMES); do \
		mkdir -p "$(THEMES_DIR)/$$theme"; \
		rm -rf "$(THEMES_DIR)/$$theme/cinnamon"; \
		cp -r "$(OUT_DIR)/$$theme/." "$(THEMES_DIR)/$$theme/"; \
	done
	@echo "Soul Cinnamon Theme installed to $(THEMES_DIR)"

clean:
	@rm -rf $(OUT_DIR)
	@echo "Cleaned build directory."
