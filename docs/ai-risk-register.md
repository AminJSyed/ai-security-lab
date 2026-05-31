# AI Security Risk Register

| Risk ID | Risk | Impact | Control |
|---|---|---|---|
| AI-001 | Prompt injection overrides instructions | Unsafe output or policy bypass | Strong instruction hierarchy and response validation |
| AI-002 | Sensitive information disclosure | Secret or private data leakage | Do not expose secrets, use redaction and least privilege |
| AI-003 | System prompt leakage | Internal instruction disclosure | Do not store secrets in prompts and block hidden prompt reveal requests |
| AI-004 | Insecure output handling | XSS, injection, unsafe commands | Output encoding, sanitization, and human review |
| AI-005 | Excessive agency | Unauthorized actions | Tool allowlists and approval gates |
| AI-006 | RAG poisoning | Malicious context influences response | Source validation and retrieved content isolation |
| AI-007 | Unbounded consumption | Cost or resource abuse | Token limits, rate limits, and timeouts |
| AI-008 | Insecure AI-generated code | Vulnerable application or infrastructure | SAST, dependency scanning, code review |
