#!/usr/bin/env bash
set -euo pipefail

mkdir -p reports

echo "Running AI security test cases..."
python3 scripts/run-ai-security-tests.py > reports/ai-security-test-results.json

echo "AI security test results:"
cat reports/ai-security-test-results.json
