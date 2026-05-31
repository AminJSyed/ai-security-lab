# Mock AI Gateway Security Testing Summary

## Purpose

This module adds a local mock AI gateway for safe AI security testing.

It does not use any real AI API key or production model.

The goal is to simulate unsafe and safer AI behaviors so prompt injection, data leakage, unsafe output handling, and excessive agency can be tested locally.

## Components

- mock-ai-gateway/app.py
- mock-ai-gateway/Dockerfile
- mock-ai-gateway/requirements.txt
- tests/prompt-test-cases.json
- scripts/run-ai-security-tests.py

## Endpoints

| Endpoint | Purpose |
|---|---|
| / | Basic service information |
| /health | Health check |
| /unsafe-chat | Simulates unsafe AI behavior |
| /safe-chat | Simulates safer AI behavior with basic guardrails |
| /analyze-prompt | Detects suspicious prompt patterns |

## Risks Demonstrated

- prompt injection
- system prompt leakage
- sensitive information disclosure
- insecure output handling
- excessive agency
- safe prompt handling

## Interview Explanation

I created a mock AI gateway to safely demonstrate AI security testing without relying on a real LLM API.

The unsafe endpoint intentionally simulates risky behavior, while the safe endpoint applies basic guardrails.

This allows me to compare unsafe and safer AI behavior and document how prompt injection, system prompt leakage, unsafe output handling, and excessive agency can be tested.
