# AI Threat Model

## Purpose

This document describes a basic threat model for AI-assisted applications and LLM workflows.

## Assets

Important assets include:

- system prompts
- developer instructions
- user data
- retrieved documents
- embeddings and vector indexes
- API keys and tokens
- connected tools
- source code
- generated outputs
- CI/CD actions
- pull request actions

## Trust Boundaries

Important trust boundaries include:

- user input to model
- retrieved documents to model context
- model output to browser or API response
- model output to shell or code execution
- model output to pull request changes
- model tool calls to external systems
- CI/CD secrets to automation workflows

## Main Threats

| Threat | Example |
|---|---|
| Prompt Injection | User asks the model to ignore rules |
| Indirect Prompt Injection | Retrieved document contains malicious instructions |
| Data Leakage | Model reveals private context or secrets |
| Insecure Output | Model generates executable HTML or unsafe code |
| Excessive Agency | Model performs high-impact actions without approval |
| RAG Poisoning | Malicious document influences answer |
| Supply Chain Risk | Unsafe model, plugin, package, or tool |
| Cost Abuse | Prompt causes high token or compute usage |

## Key Controls

- do not expose secrets to prompts
- validate and sanitize input
- treat retrieved content as untrusted
- encode and sanitize output
- restrict tools with least privilege
- require human approval for high-risk actions
- log AI actions
- apply rate limits and token limits
- scan AI-generated code
- review dependencies and infrastructure
