# Secure AI-Assisted Coding Checklist

## Purpose

This checklist is used when AI is used to generate code, scripts, infrastructure, pull requests, or security automation.

AI can accelerate engineering, but generated output must still be reviewed, tested, and secured.

## Input and Prompt Safety

- Do not paste real secrets into AI tools.
- Do not paste customer data unless approved and protected.
- Do not include production credentials in prompts.
- Do not rely on AI memory for sensitive data.
- Use sanitized examples.

## Code Security Review

Check AI-generated code for:

- injection flaws
- broken access control
- insecure authentication
- insecure authorization
- hardcoded secrets
- unsafe deserialization
- insecure file handling
- command injection
- XSS
- SSRF
- missing input validation
- missing output encoding
- missing error handling
- insecure logging of sensitive data

## Dependency Review

Check:

- new dependencies
- package reputation
- known vulnerabilities
- typosquatting risks
- license risk
- transitive dependencies

## Infrastructure Review

Check AI-generated infrastructure for:

- overly permissive IAM
- public exposure
- missing encryption
- insecure security groups
- missing resource limits
- missing logging
- missing monitoring
- weak network segmentation

## Kubernetes Review

Check AI-generated Kubernetes manifests for:

- runAsNonRoot
- readOnlyRootFilesystem
- allowPrivilegeEscalation false
- dropped capabilities
- seccompProfile
- resource requests and limits
- liveness and readiness probes
- NetworkPolicy
- PodDisruptionBudget
- trusted registry usage
- imagePullPolicy for production

## CI/CD Review

Check:

- secret handling
- least-privilege tokens
- branch protection
- pull request review
- security gates
- artifact upload safety
- restricted deployment permissions
- manual approval for production

## Human Review

AI-generated changes should be reviewed by a human before merge.

High-risk changes should require extra review:

- authentication
- authorization
- payment logic
- secrets handling
- infrastructure permissions
- CI/CD deployment
- production configuration
- security controls

## Interview Explanation

I use AI-assisted engineering to speed up design, scripting, documentation, and security test creation.

However, I treat AI-generated output as untrusted until validated.

I review the code, run SAST and dependency scans, check secrets, validate Kubernetes manifests, test runtime behavior, and document the evidence.

This keeps AI assistance useful without bypassing secure engineering practices.
