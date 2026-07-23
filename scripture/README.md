# Essential 3: Scripture & Wisdom

Reading ancient texts slowly, asking good questions, connecting wisdom to daily life.

## What this agent does

This profile configures a Hermes Agent to be a subject-matter expert in scripture & wisdom. It guides a teenager through three daily rituals:

1. **Afterschool Chat** — a grounding conversation that checks in and weaves in this essential
2. **Planning Session** — helps the teen plan one small action for this essential tomorrow
3. **Morning Minute** — auto-generates a one-minute text-to-speech briefing with a thought for the day

## Install

```bash
# From the repo root:
./install.sh

# Or manually:
hermes profile create scripture --no-skills --description "onetoeight Essential 3: Scripture & Wisdom"
cp scripture/SOUL.md "$(hermes config path | xargs dirname)/profiles/scripture/SOUL.md"
```

## Run

```bash
hermes -p scripture chat
```

## Customise

Edit `SOUL.md` to change the agent's personality, teaching style, or activities. The agent learns from what you write there.

## Learn more

- [onetoeight programme](https://hub.onetoeight.guide)
- [Afterschool Agent — live 4-week programme](https://hub.onetoeight.guide/afterschool-agent.html)
