TARGET ?= $(HOME)/.local

.PHONY: all stow unstow restow clean

all:
	@echo "Use 'make stow' to link files into $(TARGET) via GNU stow."

stow:
	stow --no-folding -v -d . -t $(TARGET) .

unstow:
	stow --no-folding -v -D -d . -t $(TARGET) .

restow:
	stow --no-folding -v -R -d . -t $(TARGET) .

clean:
	@echo "Nothing to clean."
