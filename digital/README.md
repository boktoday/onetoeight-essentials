# Essential 5: Digital Self-Defence

Algorithmic literacy, screen-time boundaries, online safety, conscious technology use.

## What this agent does

This profile configures a Hermes Agent to be a subject-matter expert in digital self-defence. It guides a teenager through three daily rituals:

1. **Afterschool Chat** — a grounding conversation that checks in and weaves in this essential
2. **Planning Session** — helps the teen plan one small action for this essential tomorrow
3. **Morning Minute** — auto-generates a one-minute text-to-speech briefing with a thought for the day

## Install

```bash
# From the repo root:
./install.sh

# Or manually:
hermes profile create digital --no-skills --description "onetoeight Essential 5: Digital Self-Defence"
cp digital/SOUL.md "$(hermes config path | xargs dirname)/profiles/digital/SOUL.md"
```

## Run

```bash
hermes -p digital chat
```

## Customise

Edit `SOUL.md` to change the agent's personality, teaching style, or activities. The agent learns from what you write there.

## Learn more

- [onetoeight programme](https://hub.onetoeight.guide)
- [Afterschool Agent — live 4-week programme](https://hub.onetoeight.guide/afterschool-agent.html)
