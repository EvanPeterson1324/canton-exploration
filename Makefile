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

.PHONY: help where doctor new exercise check list build test sandbox studio clean

help: ## Show this help
	@grep -E '^[a-z-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN{FS=":.*?## "}{printf "  \033[36m%-10s\033[0m %s\n",$$1,$$2}'
	@echo ""
	@echo "  Start here each session:  make where   (or, in Claude:  /study)"
	@echo ""
	@echo "  Examples:"
	@echo "    make new NAME=token-basics"
	@echo "    make new NAME=intro-choices TEMPLATE=daml-intro-choices"
	@echo "    make test APP=token-basics"

where: ## Where am I? Progress, cards due, last session
	@scripts/status.sh

doctor: ## Check that dpm and JDK 17+ are installed
	@scripts/doctor.sh

new: ## Create an app: NAME=<name> [TEMPLATE=<dpm-template>]
	@if [ -z "$(NAME)" ]; then echo "error: pass NAME=<name>"; exit 1; fi
	@scripts/new-app.sh "$(NAME)" "$(TEMPLATE)"

exercise: ## Create a practice exercise: NAME=<mN-slug>
	@if [ -z "$(NAME)" ]; then echo "error: pass NAME=<mN-slug>"; exit 1; fi
	@scripts/new-exercise.sh "$(NAME)"

check: ## Run an exercise's tests: EX=<name>
	@if [ -z "$(EX)" ]; then echo "error: pass EX=<name> (see: make list)"; exit 1; fi
	@if [ ! -d "exercises/$(EX)" ]; then echo "error: exercises/$(EX) does not exist"; exit 1; fi
	cd exercises/$(EX) && dpm test

list: ## List apps and exercises
	@echo "apps:";      grep -E '^[[:space:]]*-[[:space:]]*\./apps/' multi-package.yaml | sed -E 's#.*\./apps/#  #'
	@echo "exercises:"; grep -E '^[[:space:]]*-[[:space:]]*\./exercises/' multi-package.yaml | sed -E 's#.*\./exercises/#  #' || true

build: ## Build DARs: all packages, or APP=<name>
ifeq ($(APP),)
	dpm build --all
else
	$(require_app)
	cd $(APP_DIR) && dpm build
endif

test: ## Run Daml Script tests: all apps (not exercises), or APP=<name>
ifeq ($(APP),)
	@scripts/for-each-app.sh --only ./apps/ dpm test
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
