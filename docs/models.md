# Modely

Tento súbor bude slúžiť ako katalóg testovaných modelov.

## Tabuľka modelov

| Model | Veľkosť | Runtime | Použitie | Stav |
| --- | --- | --- | --- | --- |
| qwen3:8b | stredný, cca 5.2 GB | Ollama | hlavný univerzálny kandidát: text, slovenčina/čeština, reasoning, ľahšie kódovanie | otestované |
| llama3.2:3b | malý | Ollama | rýchly všeobecný prvý test | kandidát |
| qwen2.5-coder:7b | stredný | Ollama | kódovanie a vysvetľovanie kódu | kandidát |
| mistral:7b | stredný | Ollama | všeobecné textové úlohy | kandidát |
| TBD | TBD | Ollama | slovenčina/čeština | plánované |

## Čo pri každom modeli zapisovať

- názov modelu,
- veľkosť modelu,
- runtime,
- rýchlosť odpovedí,
- kvalita slovenčiny/češtiny,
- kvalita pri kódovaní,
- silné stránky,
- slabé stránky,
- odporúčané použitie.

## Poznámky z testov

### qwen3:8b

- benchmark: `benchmarks/ollama-qwen3-8b-20260524-124114.md`
- hardvér: Mac mini M4, 24 GB RAM
- runtime: Ollama 0.24.0
- thinking režim: v benchmarku vypnutý cez Ollama API parameter `think=false`
- rýchlosť: 9 úloh, spolu 254.9 s, priemer 28.3 s, najpomalšia odpoveď 50.1 s
- silné stránky: dlhšie vysvetlenia, základné kódové úlohy, nájdenie jednoduchej chyby v Pythone
- slabé stránky: slovenčina nie je bezchybná, pri krátkom prepise použil nesprávne "ránou"; občas odpovedá zbytočne dlho a pridáva follow-up otázky
- predbežné odporúčanie: dobrý prvý univerzálny model na porovnanie, ale treba otestovať rýchlejší 3B/4B baseline a samostatný kodovací model
