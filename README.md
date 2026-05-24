# local-ai-lab

Lokálne AI laboratórium pre testovanie LLM modelov na Mac mini a neskôr aj na pracovnom notebooku.

Cieľ projektu je šetriť platené API tokeny, skúšať modely na vlastných úlohách, porovnávať ich kvalitu a mať všetky poznámky, konfigurácie a testy uložené v Gite.

## Ciele

- Spustiť lokálne LLM modely na Mac mini.
- Mať opakovateľný setup pre ďalší počítač.
- Testovať modely na rovnakých promptoch a úlohách.
- Porovnať rýchlosť, kvalitu odpovedí a použiteľnosť pre kódovanie.
- Vytvoriť základ pre vlastné lokálne AI workflow.

## Odporúčaný prvý stack

- Runtime: Ollama
- UI: Open WebUI alebo LM Studio
- CLI testovanie: `scripts/run-ollama-benchmark.sh`
- Dokumentácia: priečinok `docs/`
- Benchmarky a testovacie úlohy: priečinky `benchmarks/` a `tasks/`

## Štruktúra projektu

```text
local-ai-lab/
├── benchmarks/
├── configs/
│   ├── mac-mini/
│   └── work-laptop/
├── docs/
├── notes/
├── prompts/
├── scripts/
└── tasks/
```

## Prvý míľnik

1. Nainštalovať Ollama na Mac mini.
2. Stiahnuť prvý malý model.
3. Otestovať základné úlohy zo súboru `tasks/starter-tasks.md`.
4. Zapísať výsledky do `benchmarks/`.
5. Vybrať modely, ktoré dávajú zmysel pre denné použitie.

## Rýchly benchmark cez Ollama

Po nainštalovaní Ollama a stiahnutí modelu:

```bash
ollama pull MODEL
./scripts/run-ollama-benchmark.sh MODEL
```

Skript použije prompty z `prompts/starter-prompts.json` a vytvorí Markdown report v `benchmarks/`.

Pri modeloch Qwen3 skript v predvolenom režime používa `--think=false`, aby sa do benchmarkov nemiešala interná reasoning časť. Thinking režim sa dá zapnúť cielene:

```bash
OLLAMA_THINKING_MODE=on ./scripts/run-ollama-benchmark.sh qwen3:8b
```

Pre DevOps/Kubernetes testy:

```bash
./scripts/run-ollama-benchmark.sh qwen3:8b prompts/k8s-helm-prompts.json
```

## Kandidáti na prvé modely

Presný výber závisí od RAM a typu Mac mini. Začneme konzervatívne:

- rýchly všeobecný model na bežné textové úlohy,
- model vhodný na kódovanie,
- menší model na rýchle experimenty,
- prípadne model lepší pre slovenčinu a češtinu.

Konkrétne modely budú zapísané v `docs/models.md`.

## Stav projektu

Projekt je v počiatočnej fáze. Najprv pripravujeme lokálny setup pre Mac mini, potom ho rozšírime na pracovný notebook.
