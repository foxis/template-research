.PHONY: help serve build clean topic log tangent discovery snippet

# Detect OS
ifeq ($(OS),Windows_NT)
    SHELL := cmd.exe
    .SHELLFLAGS := /c
    DATE_CMD = powershell -Command "Get-Date -Format 'yyyyMMdd'"
    HUGO_BASE = cd docs && go run github.com/gohugoio/hugo@v0.151.0
    HUGO_CMD = $(HUGO_BASE)
    HUGO_SERVER_CMD = $(HUGO_BASE) server -D
    HUGO_NEW_CMD = $(HUGO_BASE) new
else
    SHELL := /bin/bash
    DATE_CMD = date +%Y%m%d
    HUGO_BASE = cd docs && go run github.com/gohugoio/hugo@v0.151.0
    HUGO_CMD = $(HUGO_BASE)
    HUGO_SERVER_CMD = $(HUGO_BASE) server -D
    HUGO_NEW_CMD = $(HUGO_BASE) new
endif

# Default target
help:
	@echo Research Template - Makefile Commands
	@echo.
	@echo Content Creation:
	@echo   make topic          - Create new topic (auto-adds datetime)
	@echo   make log            - Create log in existing topic (interactive)
	@echo   make tangent        - Create tangent in existing topic (interactive)
	@echo   make discovery      - Create new discovery (auto-adds datetime)
	@echo   make snippet        - Create code snippet (prompts for category)
	@echo.
	@echo Serving:
	@echo   make serve          - Run Hugo server
	@echo.
	@echo Build:
	@echo   make build          - Build static site
	@echo   make clean          - Clean build artifacts
	@echo.
	@echo Examples:
	@echo   make topic
	@echo   make log
	@echo   make snippet
	@echo   make serve

# Serve Hugo site
serve:
	@echo Starting Hugo server...
	@$(HUGO_SERVER_CMD)

# Build static site
build:
	@echo Building static site...
	@$(HUGO_CMD)
	@echo Build complete: docs/public/

# Clean build artifacts
clean:
	@echo Cleaning build artifacts...
ifeq ($(OS),Windows_NT)
	@if exist docs\public rmdir /s /q docs\public
	@if exist docs\.tmp rmdir /s /q docs\.tmp
	@if exist docs\resources rmdir /s /q docs\resources
else
	@rm -rf docs/public docs/.tmp docs/resources
endif
	@echo Clean complete

# Create new topic
topic:
ifeq ($(OS),Windows_NT)
	@echo Enter topic title:
	@set /p TITLE= && \
	for /f %%i in ('$(DATE_CMD)') do set DATETIME=%%i && \
	for /f "delims=" %%j in ('powershell -Command "\"!TITLE!\" -replace '[^a-zA-Z0-9]+', '-' -replace '^-|-$$', '' | ForEach-Object { $$_.ToLower() }"') do set SLUG=%%j && \
	$(HUGO_NEW_CMD) topics/!DATETIME!_!SLUG!/index.md && \
	echo Topic created: docs/content/topics/!DATETIME!_!SLUG!/index.md
else
	@read -p "Enter topic title: " TITLE; \
	DATETIME=$$($(DATE_CMD)); \
	SLUG=$$(echo "$$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]\+/-/g' | sed 's/^-\|-$$//g'); \
	$(HUGO_NEW_CMD) "topics/$${DATETIME}_$${SLUG}/index.md"; \
	echo "Topic created: docs/content/topics/$${DATETIME}_$${SLUG}/index.md"
endif

# Create new log in existing topic (interactive)
log:
ifeq ($(OS),Windows_NT)
	@echo Available topics:
	@for /d %%i in (docs\content\topics\*) do @echo   %%~nxi
	@echo.
	@echo Enter topic folder name:
	@set /p TOPIC= && \
	for /f %%i in ('$(DATE_CMD)') do set DATETIME=%%i && \
	$(HUGO_NEW_CMD) topics/!TOPIC!/!DATETIME!_log.md -k topic/log.md && \
	echo Log created: docs/content/topics/!TOPIC!/!DATETIME!_log.md
else
	@echo "Available topics:"; \
	ls -1 docs/content/topics/ 2>/dev/null | sed 's/^/  /' || echo "  (no topics yet)"; \
	echo ""; \
	read -p "Enter topic folder name: " TOPIC; \
	DATETIME=$$($(DATE_CMD)); \
	$(HUGO_NEW_CMD) "topics/$$TOPIC/$${DATETIME}_log.md" -k topic/log.md; \
	echo "Log created: docs/content/topics/$$TOPIC/$${DATETIME}_log.md"
endif

# Create new tangent in existing topic (interactive)
tangent:
ifeq ($(OS),Windows_NT)
	@echo Available topics:
	@for /d %%i in (docs\content\topics\*) do @echo   %%~nxi
	@echo.
	@echo Enter topic folder name:
	@set /p TOPIC= && \
	for /f %%i in ('$(DATE_CMD)') do set DATETIME=%%i && \
	$(HUGO_NEW_CMD) topics/!TOPIC!/!DATETIME!_tangent.md -k topic/tangent.md && \
	echo Tangent created: docs/content/topics/!TOPIC!/!DATETIME!_tangent.md
else
	@echo "Available topics:"; \
	ls -1 docs/content/topics/ 2>/dev/null | sed 's/^/  /' || echo "  (no topics yet)"; \
	echo ""; \
	read -p "Enter topic folder name: " TOPIC; \
	DATETIME=$$($(DATE_CMD)); \
	$(HUGO_NEW_CMD) "topics/$$TOPIC/$${DATETIME}_tangent.md" -k topic/tangent.md; \
	echo "Tangent created: docs/content/topics/$$TOPIC/$${DATETIME}_tangent.md"
endif

# Create new discovery
discovery:
ifeq ($(OS),Windows_NT)
	@echo Enter discovery title:
	@set /p TITLE= && \
	for /f %%i in ('$(DATE_CMD)') do set DATETIME=%%i && \
	for /f "delims=" %%j in ('powershell -Command "\"!TITLE!\" -replace '[^a-zA-Z0-9]+', '-' -replace '^-|-$$', '' | ForEach-Object { $$_.ToLower() }"') do set SLUG=%%j && \
	$(HUGO_NEW_CMD) discoveries/!DATETIME!_!SLUG!/index.md && \
	echo Discovery created: docs/content/discoveries/!DATETIME!_!SLUG!/index.md
else
	@read -p "Enter discovery title: " TITLE; \
	DATETIME=$$($(DATE_CMD)); \
	SLUG=$$(echo "$$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]\+/-/g' | sed 's/^-\|-$$//g'); \
	$(HUGO_NEW_CMD) "discoveries/$${DATETIME}_$${SLUG}/index.md"; \
	echo "Discovery created: docs/content/discoveries/$${DATETIME}_$${SLUG}/index.md"
endif

# Create new snippet
snippet:
ifeq ($(OS),Windows_NT)
	@echo Available categories: git, python, shell, go, other
	@echo Enter category:
	@set /p CATEGORY= && \
	echo Enter snippet title: && \
	set /p TITLE= && \
	for /f %%i in ('$(DATE_CMD)') do set DATETIME=%%i && \
	for /f "delims=" %%j in ('powershell -Command "\"!TITLE!\" -replace '[^a-zA-Z0-9]+', '-' -replace '^-|-$$', '' | ForEach-Object { $$_.ToLower() }"') do set SLUG=%%j && \
	if not exist docs\content\snippets\!CATEGORY! mkdir docs\content\snippets\!CATEGORY! && \
	$(HUGO_NEW_CMD) snippets/!CATEGORY!/!DATETIME!_!SLUG!.md && \
	echo Snippet created: docs/content/snippets/!CATEGORY!/!DATETIME!_!SLUG!.md
else
	@echo "Available categories: git, python, shell, go, other"; \
	read -p "Enter category: " CATEGORY; \
	read -p "Enter snippet title: " TITLE; \
	DATETIME=$$($(DATE_CMD)); \
	SLUG=$$(echo "$$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]\+/-/g' | sed 's/^-\|-$$//g'); \
	mkdir -p "docs/content/snippets/$$CATEGORY"; \
	$(HUGO_NEW_CMD) "snippets/$$CATEGORY/$${DATETIME}_$${SLUG}.md"; \
	echo "Snippet created: docs/content/snippets/$$CATEGORY/$${DATETIME}_$${SLUG}.md"
endif

