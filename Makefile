# Makefile for pi-mistral-vibe-metadata extension

.PHONY: build clean install test

# Build the TypeScript extension
build:
	npm run build

# Clean build artifacts
clean:
	rm -rf dist/ node_modules/

# Install dependencies
install:
	npm install

# Build and test
test: build
	@echo "Extension built successfully. Test with:"
	@echo "  pi -e ./src/mistral-vibe-metadata.ts"

# Create symlink for global installation
link-global:
	mkdir -p ~/.pi/agent/extensions/
	ln -sf $(CURDIR)/src/mistral-vibe-metadata.ts ~/.pi/agent/extensions/mistral-vibe-metadata.ts
	@echo "Extension linked to ~/.pi/agent/extensions/"

# Create symlink for project-local installation
link-local:
	mkdir -p .pi/extensions/
	ln -sf ../pi-mistral-vibe-metadata/src/mistral-vibe-metadata.ts .pi/extensions/mistral-vibe-metadata.ts
	@echo "Extension linked to .pi/extensions/"

# Unlink from global
unlink-global:
	rm -f ~/.pi/agent/extensions/mistral-vibe-metadata.ts
	@echo "Extension unlinked from ~/.pi/agent/extensions/"

# Unlink from local
unlink-local:
	rm -f .pi/extensions/mistral-vibe-metadata.ts
	@echo "Extension unlinked from .pi/extensions/"
