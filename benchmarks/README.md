# Benchmarky

Sem zapisujeme vysledky testovania lokalnych modelov.

Odporucany postup:

1. Spustit rovnaku sadu promptov pre kazdy model.
2. Ku kazdej odpovedi zapisat datum, model, runtime, rychlost a prakticku pouzitelnost.
3. Pri porovnani modelov hodnotit rovnake ulohy, nie nahodne rozhovory.
4. Najlepsie vysledky zhrnut v `docs/models.md`.

## Subory

- `template.md` - rucna sablona pre jeden model alebo jeden testovaci beh.
- `ollama-*.md` - automaticky generovane vystupy zo skriptu `scripts/run-ollama-benchmark.sh`.
