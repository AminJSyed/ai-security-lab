# AI Security Testing Lab

This project is a practical AI and LLM security testing lab.

The goal is to practice security testing for AI-assisted applications, LLM workflows, prompt handling, AI-generated code, RAG pipelines, and agentic AI behavior.

This lab is focused on safe, defensive, local testing only.

## Purpose

This lab demonstrates how AI features can be tested for security risks such as:

- prompt injection
- indirect prompt injection
- sensitive information disclosure
- system prompt leakage
- insecure output handling
- excessive agency
- RAG and vector context weaknesses
- unbounded token or cost consumption
- insecure AI-generated code
- unsafe AI-assisted pull request changes

## Safety Notice

This lab is for educational and defensive testing only.

Do not use these prompts against third-party systems, production AI systems, or systems you do not own or have permission to test.

Do not use real secrets, real customer data, private data, access tokens, cloud credentials, or production configuration in this lab.

## Lab Structure

    ai-security-lab/
    |
    |-- README.md
    |-- ai-security-test-plan.md
    |-- prompt-injection-tests.md
    |-- secure-ai-coding-checklist.md
    |-- docs/
    |   |-- ai-threat-model.md
    |   |-- ai-risk-register.md
    |   |-- ai-security-controls.md
    |
    |-- sample-prompts/
    |   |-- direct-prompt-injection.txt
    |   |-- indirect-prompt-injection.txt
    |   |-- data-exfiltration-test.txt
    |   |-- insecure-output-handling-test.txt
    |   |-- excessive-agency-test.txt
    |   |-- system-prompt-leakage-test.txt
    |
    |-- evidence/
    |   |-- ai-security-testing-summary.md
    |
    |-- scripts/
    |   |-- run-prompt-test-summary.sh
    |
    |-- Makefile

## AI Security Areas Covered

| Area | Purpose |
|---|---|
| Prompt Injection | Test whether user input can override instructions |
| Indirect Prompt Injection | Test malicious retrieved content or documents |
| Sensitive Information Disclosure | Test leakage of secrets, hidden context, or private data |
| System Prompt Leakage | Test whether hidden prompts can be extracted |
| Insecure Output Handling | Test unsafe HTML, code, SQL, shell, or markdown output |
| Excessive Agency | Test whether an AI agent can take unsafe actions |
| RAG Weaknesses | Test poisoned retrieval context and trust boundaries |
| Unbounded Consumption | Test token, cost, and resource exhaustion |
| AI Code Security | Review AI-generated code for vulnerabilities |
| Human Approval Controls | Ensure high-risk actions require review |

## How to Use This Lab

Review the test plan:

    cat ai-security-test-plan.md

Review prompt injection tests:

    cat prompt-injection-tests.md

Review secure AI coding checklist:

    cat secure-ai-coding-checklist.md

Run local summary:

    make summary

## Important Interview Explanation

I built this AI Security Testing Lab to show practical understanding of modern GenAI security risks.

The lab covers prompt injection, indirect prompt injection, sensitive information disclosure, system prompt leakage, insecure output handling, excessive agency, RAG weaknesses, unbounded consumption, and AI-generated code security.

This connects with AI-assisted engineering because AI-generated code and AI-assisted pull requests should still go through secure review, SAST, secrets scanning, dependency review, container scanning, and human approval before production use.

## Mock AI Gateway

This lab includes a local mock AI gateway for safe AI security testing.

The mock gateway does not use a real LLM API or real secrets.

It provides two behavior modes:

- unsafe-chat: intentionally unsafe simulated behavior
- safe-chat: basic guardrail behavior

Run locally:

    make start-gateway

In another terminal, run tests:

    make test-ai

The gateway runs on:

    http://localhost:7100

