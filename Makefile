.PHONY: help summary tree

help:
	@echo "AI Security Testing Lab Commands"
	@echo ""
	@echo "make summary  - Show AI security lab files and checklist"
	@echo "make tree     - Show project structure"

summary:
	./scripts/run-prompt-test-summary.sh

tree:
	find . -maxdepth 3 -type f | sort
