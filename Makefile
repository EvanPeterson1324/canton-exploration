# Canton / Daml learning playground.
# Most targets take APP=<name> to scope to one app under apps/; omit it to act on all apps.
SHELL := /bin/bash
.DEFAULT_GOAL := help
APP ?=
APP_DIR = apps/$(APP)

define require_app
	@if [ -z "$(APP)" ]; then echo "error: pass APP=<name> (see: make list)"; exit 1; fi
	@if [ ! -d "$(APP_DIR)" ]; then echo "error: $(APP_DIR) does not exist"; exit 1; fi
endef

.PHONY: help doctor new list build test sandbox studio clean

help: ## Show this help
	@grep -E '^[a-z-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN{FS=":.*?## "}{printf "  \033[36m%-10s\033[0m %s\n",$$1,$$2}'
	@echo ""
	@echo "  Examples:"
	@echo "    make new NAME=token-basics"
	@echo "    make new NAME=intro-choices TEMPLATE=daml-intro-choices"
	@echo "    make test APP=token-basics"

doctor: ## Check that dpm and JDK 17+ are installed
	@scripts/doctor.sh

new: ## Create an app: NAME=<name> [TEMPLATE=<dpm-template>]
	@if [ -z "$(NAME)" ]; then echo "error: pass NAME=<name>"; exit 1; fi
	@scripts/new-app.sh "$(NAME)" "$(TEMPLATE)"

list: ## List apps registered in multi-package.yaml
	@grep -E '^[[:space:]]*-[[:space:]]*\./apps/' multi-package.yaml | sed -E 's#.*\./apps/##'

build: ## Build DARs: all apps, or APP=<name>
ifeq ($(APP),)
	dpm build --all
else
	$(require_app)
	cd $(APP_DIR) && dpm build
endif

test: ## Run Daml Script tests: all apps, or APP=<name>
ifeq ($(APP),)
	@scripts/for-each-app.sh dpm test
else
	$(require_app)
	cd $(APP_DIR) && dpm test
endif

sandbox: ## Start a local single-participant Canton sandbox
	dpm sandbox

studio: ## Open the repo in VS Code with the Daml extension
	dpm studio

clean: ## Remove build artifacts: all apps, or APP=<name>
ifeq ($(APP),)
	@scripts/for-each-app.sh dpm clean
else
	$(require_app)
	cd $(APP_DIR) && dpm clean
endif
