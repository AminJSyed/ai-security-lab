# AI Security Testing Summary

## Purpose

This project adds AI and LLM security testing to the AppSec and DevSecOps portfolio.

It focuses on testing AI-assisted applications and LLM workflows for prompt injection, data leakage, unsafe output handling, excessive agency, RAG weaknesses, and AI-generated code risks.

## Areas Covered

- prompt injection
- indirect prompt injection
- sensitive information disclosure
- system prompt leakage
- insecure output handling
- excessive agency
- RAG and vector weakness testing
- unbounded consumption
- AI-generated code review
- secure AI-assisted engineering controls

## Why This Matters

AI features introduce new security risks beyond traditional web application vulnerabilities.

An AI system may be vulnerable if it follows malicious user instructions, leaks sensitive context, mishandles generated output, uses tools with excessive permissions, or trusts poisoned retrieved content.

AI-generated code can also introduce traditional vulnerabilities such as SQL injection, XSS, command injection, hardcoded secrets, and insecure infrastructure configuration.

## Interview Explanation

I created an AI Security Testing Lab to show that my security work covers both traditional AppSec and modern GenAI security risks.

The lab includes safe prompt payloads, a test plan, a threat model, a risk register, security controls, and a secure AI-assisted coding checklist.

This demonstrates that AI-assisted engineering should still include security review, SAST, secrets scanning, dependency scanning, container scanning, and human approval for high-risk actions.
