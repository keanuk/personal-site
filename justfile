# Personal Site Justfile
# Node.js / npm workflow for SvelteKit
# Use 'just <command>' to run commands

# Show all available commands
help:
    @just --list

# === CORE COMMANDS ===

# Install dependencies
install:
    npm install

# Start development server
dev:
    npm run dev

# Build for production
build:
    npm run build

# Preview production build locally
preview:
    npm run preview

# Check types
check:
    npm run check

# Watch mode for type checking
check-watch:
    npm run check:watch

# Lint code (Prettier + ESLint)
lint:
    npm run lint

# Format code with Prettier
format:
    npm run format

# Clean build artifacts
clean:
    rm -rf build/ .svelte-kit/

# Clean build artifacts and node_modules
clean-all:
    rm -rf build/ .svelte-kit/ node_modules/

# Fresh install (clean-all + install)
fresh: clean-all install

# Deploy to GitHub Pages
deploy:
    ./deploy-to-gh-pages.sh

# Update dependencies interactively
update:
    npx npm-check-updates --interactive

# Run all checks (lint + type check)
verify: lint check

# Full CI pipeline (clean install, verify, build)
ci:
    npm ci
    npm run lint
    npm run check
    npm run build

# Development setup (install + dev)
setup: install dev

# === UTILITY COMMANDS ===

# View build size analysis
analyze:
    @echo "Build size analysis:"
    @du -sh build/
    @echo ""
    @echo "Largest files:"
    @find build -type f -exec du -h {} + | sort -hr | head -10

# === DEVELOPMENT HELPERS ===

# Quick development cycle (format + lint + build)
quick: format lint build

# Full quality check (format + lint + type checking)
quality: format lint check

# Development with auto-reload (alias for dev)
watch: dev

# === DEFAULT COMMANDS ===

# Default task points to setup
default: setup

# Common aliases for faster typing
alias d := dev
alias b := build
alias p := preview
alias c := check
alias l := lint
alias f := format
alias q := quick
