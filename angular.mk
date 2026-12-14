.PHONY: build clean force-build run dev test lint preview version deploy

PROJECT_NAME ?= project
DEPLOY_SCRIPT ?= ~/.make/scripts/angular/deploy.sh

NVM_DIR ?= $(HOME)/.nvm
NODE_VERSION := $(shell [ -f .nvmrc ] && cat .nvmrc)

ifneq ($(NODE_VERSION),)
NODE_BIN := $(NVM_DIR)/versions/node/$(shell \
	. $(NVM_DIR)/nvm.sh && nvm version $(NODE_VERSION))/bin

export PATH := $(NODE_BIN):$(PATH)
endif

include ~/.make/git.mk

build:
	npm run build

clean:
	rm -rf dist
	rm -rf .angular/cache

force-build:  clean build

run:
	npm start

dev:
	npm run dev

test:
	npm test

lint:
	npm run lint

preview:
	cd dist/$(PROJECT_NAME)/browser && python3 -m http.server 8080

version:
	npm version $(VERSION) --no-git-tag-version
