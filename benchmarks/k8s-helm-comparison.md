# K8s/Helm comparison

Date: 2026-05-24

Hardware: Mac mini M4, 24 GB RAM

Runtime: Ollama 0.24.0

Prompt set: `prompts/k8s-helm-prompts.json`

## Compared reports

| Model | Report | Total | Average | Max |
| --- | --- | ---: | ---: | ---: |
| qwen3:8b | `benchmarks/ollama-qwen3-8b-20260524-130023.md` | 284.8 s | 40.7 s | 68.8 s |
| qwen2.5-coder:7b | `benchmarks/ollama-qwen2.5-coder-7b-20260524-150417.md` | 207.8 s | 29.7 s | 44.7 s |

## Early findings

### qwen3:8b

Strengths:

- More detailed explanations.
- Generally useful for broad Kubernetes explanations and review-style answers.
- Catches many production-readiness concerns in risky manifests.

Weaknesses:

- Slow for daily DevOps chat use.
- Made a factual mistake in the Helm values task: it claimed `Service.spec.ports[].port` is a string, but Kubernetes expects an integer there. `targetPort` can be an integer or a named port string.
- Often verbose, which increases latency and makes answers harder to scan.
- Slovak wording is sometimes unnatural.

### qwen2.5-coder:7b

Strengths:

- Faster than `qwen3:8b` on this benchmark set.
- Good at listing common operational risks: label mismatch, `latest` tag, secrets, missing resources, missing probes, low replica count.
- Produces compact code/YAML-oriented answers.

Weaknesses:

- Missed the intended Helm values bug and focused on possibly undefined helper templates instead.
- Generated an invalid improved Deployment in the risky YAML task by placing `readinessProbe` and `livenessProbe` outside the container spec.
- Slovak explanations are weaker and contain more awkward language than expected.
- Can be confidently wrong in a way that looks plausible.

## Practical conclusion

Local models are useful for first drafts, checklists, explanations, and brainstorming Kubernetes/Helm fixes. They are not yet safe as the final authority for production YAML.

Recommended workflow:

1. Use local models for first-pass analysis and cheap iteration.
2. Always review generated YAML manually or validate it with tools like `helm template`, `helm lint`, `kubectl apply --dry-run=server`, `kubeconform`, or `kubeval`.
3. Use a stronger cloud model for high-risk production changes, ambiguous incidents, or when the local model gives conflicting advice.

Current recommendation:

- `qwen2.5-coder:7b` is the better local candidate when speed matters.
- `qwen3:8b` is better for broader explanations but too slow and still makes technical mistakes.
- Neither model should be trusted blindly for Helm/Kubernetes correctness.
