# Essential 1: Silence & Stillness

Contemplation, breathing, solitude, the practice of being still in a noisy world.

## What this agent does

This profile configures a Hermes Agent to be a subject-matter expert in silence & stillness. It guides a teenager through three daily rituals:

1. **Afterschool Chat** — a grounding conversation that checks in and weaves in this essential
2. **Planning Session** — helps the teen plan one small action for this essential tomorrow
3. **Morning Minute** — auto-generates a one-minute text-to-speech briefing with a thought for the day

## Install

```bash
# From the repo root:
./install.sh

# Or manually:
hermes profile create silence --no-skills --description "onetoeight Essential 1: Silence & Stillness"
cp silence/SOUL.md "$(hermes config path | xargs dirname)/profiles/silence/SOUL.md"
```

## Run

```bash
hermes -p silence chat
```

## Customise

Edit `SOUL.md` to change the agent's personality, teaching style, or activities. The agent learns from what you write there.

## Learn more

- [onetoeight programme](https://hub.onetoeight.guide)
- [Afterschool Agent — live 4-week programme](https://hub.onetoeight.guide/afterschool-agent.html)
