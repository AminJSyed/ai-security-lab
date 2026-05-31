.PHONY: help summary tree

help:
	@echo "AI Security Testing Lab Commands"
	@echo ""
	@echo "make summary  - Show AI security lab files and checklist"
	@echo "make tree          - Show project structure"
	@echo "make start-gateway - Start local mock AI gateway"
	@echo "make test-ai       - Run AI security test cases"
	@echo "make docker-build  - Build mock AI gateway image"
	@echo "make docker-run    - Run mock AI gateway container"

summary:
	./scripts/run-prompt-test-summary.sh

tree:
	find . -maxdepth 3 -type f | sort


start-gateway:
	./scripts/start-mock-ai-gateway.sh

test-ai:
	./scripts/run-ai-tests.sh

docker-build:
	docker build -t mock-ai-gateway:local mock-ai-gateway

docker-run:
	docker run --rm -p 7100:7100 mock-ai-gateway:local
