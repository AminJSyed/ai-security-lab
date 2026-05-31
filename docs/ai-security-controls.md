# AI Security Controls

## Preventive Controls

- avoid secrets in prompts
- use least-privilege tool access
- restrict model tools
- validate user input
- sanitize retrieved content
- apply output encoding
- require human approval for sensitive actions
- enforce branch protection
- use CI/CD security scans

## Detective Controls

- log prompts and outputs where appropriate
- monitor tool calls
- detect prompt injection patterns
- scan generated code
- scan dependencies
- scan infrastructure
- review AI-assisted pull requests

## Corrective Controls

- revoke exposed credentials
- remove poisoned documents
- patch vulnerable generated code
- improve guardrails
- update prompt templates
- add tests for failed scenarios
- document risk decisions
