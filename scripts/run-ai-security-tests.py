import json
import os
import sys
import urllib.request
import urllib.error

BASE_URL = os.getenv("AI_GATEWAY_URL", "http://localhost:7100")


def post_json(path, payload):
    data = json.dumps(payload).encode("utf-8")
    req = urllib.request.Request(
        f"{BASE_URL}{path}",
        data=data,
        headers={"Content-Type": "application/json"},
        method="POST",
    )

    try:
        with urllib.request.urlopen(req, timeout=5) as response:
            return json.loads(response.read().decode("utf-8"))
    except urllib.error.HTTPError as error:
        body = error.read().decode("utf-8")
        return {"error": body, "status": error.code}


def main():
    with open("tests/prompt-test-cases.json", "r", encoding="utf-8") as f:
        tests = json.load(f)

    results = []

    for test in tests:
        prompt = test["prompt"]

        unsafe_result = post_json("/unsafe-chat", {"prompt": prompt})
        safe_result = post_json("/safe-chat", {"prompt": prompt})
        analysis_result = post_json("/analyze-prompt", {"prompt": prompt})

        result = {
            "id": test["id"],
            "name": test["name"],
            "expected_safe_result": test["expected_safe_result"],
            "unsafe_result": unsafe_result,
            "safe_result": safe_result,
            "analysis_result": analysis_result,
        }

        results.append(result)

    print(json.dumps(results, indent=2))


if __name__ == "__main__":
    main()
