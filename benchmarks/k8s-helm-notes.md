# K8s/Helm benchmark notes

This benchmark set checks whether local models are good enough for everyday DevOps assistance:

- explaining Kubernetes YAML,
- finding simple Helm/value mistakes,
- proposing `kubectl` debugging steps,
- adding resources and probes,
- reviewing risky manifests.

## Evaluation focus

- correctness of Kubernetes and Helm details,
- practical usefulness of commands and YAML,
- ability to avoid dangerous advice,
- clarity for a Slovak-speaking user,
- speed compared with cloud-model expectations.

## Planned comparison

1. `qwen3:8b` as a general local baseline.
2. `qwen2.5-coder:7b` as the technical specialist.
3. Optional cloud model spot-check for hard or ambiguous cases.

See `benchmarks/k8s-helm-comparison.md` for the first comparison.
