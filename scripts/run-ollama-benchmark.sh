#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 MODEL [PROMPTS_JSON] [OUTPUT_FILE]" >&2
  echo "Example: $0 qwen3:8b prompts/starter-prompts.json" >&2
  exit 1
fi

MODEL="$1"
PROMPTS_JSON="${2:-prompts/starter-prompts.json}"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUTPUT_FILE="${3:-benchmarks/ollama-${MODEL//[:\/]/-}-${STAMP}.md}"
THINKING_MODE="${OLLAMA_THINKING_MODE:-auto}"
OLLAMA_URL="${OLLAMA_URL:-http://127.0.0.1:11434}"

if ! command -v python3 >/dev/null 2>&1; then
  echo "Error: python3 command not found." >&2
  exit 1
fi

if [[ ! -f "$PROMPTS_JSON" ]]; then
  echo "Error: prompts file not found: $PROMPTS_JSON" >&2
  exit 1
fi

mkdir -p "$(dirname "$OUTPUT_FILE")"

python3 - "$MODEL" "$PROMPTS_JSON" "$OUTPUT_FILE" "$THINKING_MODE" "$OLLAMA_URL" <<'PY'
import datetime as dt
import json
import sys
import time
import urllib.error
import urllib.request

model, prompts_json, output_file, thinking_mode, ollama_url = sys.argv[1:]

if thinking_mode not in {"auto", "off", "on", "hidden"}:
    raise SystemExit("Error: OLLAMA_THINKING_MODE must be auto, off, on, or hidden.")

with open(prompts_json, "r", encoding="utf-8") as f:
    prompts = json.load(f)


def think_value() -> bool | None:
    if thinking_mode == "off":
        return False
    if thinking_mode in {"on", "hidden"}:
        return True
    if thinking_mode == "auto" and model.startswith("qwen3"):
        return False
    return None


def ollama_generate(prompt: str) -> tuple[str, str | None]:
    payload = {
        "model": model,
        "prompt": prompt,
        "stream": False,
    }
    think = think_value()
    if think is not None:
        payload["think"] = think

    request = urllib.request.Request(
        f"{ollama_url.rstrip('/')}/api/generate",
        data=json.dumps(payload).encode("utf-8"),
        headers={"Content-Type": "application/json"},
        method="POST",
    )

    try:
        with urllib.request.urlopen(request, timeout=600) as response:
            data = json.loads(response.read().decode("utf-8"))
    except urllib.error.URLError as exc:
        raise SystemExit(f"Error calling Ollama API: {exc}") from exc

    return data.get("response", ""), data.get("thinking")


with open(output_file, "w", encoding="utf-8") as out:
    out.write(f"# Ollama benchmark: {model}\n\n")
    out.write(f"- Date: {dt.datetime.now().astimezone().isoformat(timespec='seconds')}\n")
    out.write(f"- Model: {model}\n")
    out.write(f"- Prompts: {prompts_json}\n")
    out.write(f"- Thinking mode: {thinking_mode}\n")
    out.write(f"- Ollama URL: {ollama_url}\n\n")
    out.write("## Results\n\n")

    for item in prompts:
        started = time.monotonic()
        answer, thinking = ollama_generate(item["prompt"])
        duration = round(time.monotonic() - started, 1)

        out.write(f"### {item['title']}\n\n")
        out.write(f"- ID: `{item['id']}`\n")
        out.write(f"- Category: {item['category']}\n")
        out.write(f"- Duration: {duration}s\n")
        out.write(f"- Thinking mode: {thinking_mode}\n")
        out.write("- Quality: TODO/5\n")
        out.write("- Usable in practice: TODO\n")
        out.write("- Notes: TODO\n\n")
        out.write("**Prompt**\n\n")
        out.write("```text\n")
        out.write(item["prompt"].rstrip() + "\n")
        out.write("```\n\n")

        if thinking and thinking_mode == "on":
            out.write("**Thinking**\n\n")
            out.write("```text\n")
            out.write(thinking.rstrip() + "\n")
            out.write("```\n\n")

        out.write("**Response**\n\n")
        out.write("```text\n")
        out.write(answer.rstrip() + "\n")
        out.write("```\n\n")

print(f"Benchmark written to {output_file}")
PY
