#!/usr/bin/env bash
set -euo pipefail

echo "Starting Mock AI Gateway on http://localhost:7100"
cd mock-ai-gateway
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
export PORT=7100
python app.py
