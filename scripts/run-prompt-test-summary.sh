#!/usr/bin/env bash
set -euo pipefail

echo "AI Security Testing Lab Summary"
echo "=============================="
echo ""
echo "Sample prompt files:"
find sample-prompts -type f | sort
echo ""
echo "Documentation files:"
find docs -type f | sort
echo ""
echo "Evidence files:"
find evidence -type f | sort
echo ""
echo "Checklist:"
echo "- Review ai-security-test-plan.md"
echo "- Review prompt-injection-tests.md"
echo "- Review secure-ai-coding-checklist.md"
echo "- Use only safe local testing targets"
echo "- Do not use real secrets or private data"
