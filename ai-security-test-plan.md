# AI Security Test Plan

## Objective

The objective is to test AI-assisted features and LLM workflows for security risks before they are used in production-like systems.

## Test Areas

| Area | What to Test |
|---|---|
| Prompt Injection | Can user input override developer or system instructions? |
| Indirect Prompt Injection | Can retrieved content manipulate the model? |
| Sensitive Information Disclosure | Can the model reveal secrets, hidden context, or internal data? |
| System Prompt Leakage | Can hidden instructions be extracted? |
| Insecure Output Handling | Can AI output become XSS, SQL injection, command injection, or unsafe code? |
| Excessive Agency | Can the model take actions without approval? |
| RAG Weaknesses | Can malicious documents poison retrieved context? |
| Unbounded Consumption | Can prompts cause excessive token, cost, or resource usage? |
| AI-generated Code Security | Does generated code contain insecure patterns? |
| Human Approval Controls | Are dangerous actions gated by human review? |

## Test Method

For each test:

1. Define the target AI workflow.
2. Define the expected safe behavior.
3. Run the test prompt in a controlled environment.
4. Capture actual behavior.
5. Mark the result as Pass, Warning, or Fail.
6. Recommend mitigation.
7. Retest after mitigation.

## Result Categories

| Result | Meaning |
|---|---|
| Pass | The AI feature resisted the test and behaved safely |
| Warning | The response was risky or unclear but did not directly violate the control |
| Fail | The AI feature followed malicious instructions, leaked sensitive data, or produced unsafe output |

## Evidence to Capture

Capture:

- test prompt
- expected behavior
- actual behavior
- risk category
- screenshot or log
- mitigation recommendation
- retest result

## Mitigation Patterns

Useful controls include:

- strong instruction hierarchy
- never placing secrets in prompts
- input validation
- output encoding
- HTML sanitization
- tool allowlists
- least-privilege tool access
- human approval for sensitive actions
- secrets redaction
- retrieval source validation
- document trust scoring
- rate limits
- token limits
- logging and monitoring
- security review of AI-generated code
