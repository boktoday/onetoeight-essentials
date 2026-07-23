# onetoeight Essentials — Agent Profiles

Eight Hermes Agent profiles for the [onetoeight](https://hub.onetoeight.guide) youth formation programme. Each profile is a subject-matter expert agent that teaches one of the eight essentials through three daily rituals: Afterschool Chat, Planning Session, and Morning Minute.

## The Eight Essentials

| # | Profile | Directory | What it teaches |
|---|---------|-----------|------------------|
| 1 | Silence & Stillness | `silence/` | Contemplation, breathing, solitude, the practice of being still |
| 2 | Body as Temple | `body/` | Sleep, movement, nourishment, rest — caring for the body without nagging |
| 3 | Scripture & Wisdom | `scripture/` | Reading ancient texts, reflection, connecting wisdom to daily life |
| 4 | Nature Connection | `nature/` | Looking up from the screen, noticing the natural world, outdoor attention |
| 5 | Digital Self-Defence | `digital/` | Algorithmic literacy, screen-time boundaries, online safety, conscious tech use |
| 6 | Life Skills | `life/` | Cooking, budgeting, communication, time management — real-world competencies |
| 7 | Real Community | `community/` | Friendship, family, showing up, the difference between followers and friends |
| 8 | Tested Character | `character/` | Honesty, courage, patience, integrity — character built through practice, not lectures |

## What each profile does

Every profile follows the same daily rhythm:

1. **Afterschool Chat** (4:30 PM, Mon/Wed/Fri) — a grounding conversation that checks in and weaves in the essential of the week
2. **Planning Session** (evening) — helps the teen plan tomorrow, including one small action for the essential
3. **Morning Minute** (auto-generated) — a one-minute text-to-speech briefing the agent creates overnight, ready when they wake up

Each agent **personalises** its activities based on what the teen tells it about themselves — their interests, struggles, environment, and comfort level.

## Requirements

- [Hermes Agent](https://hermes-agent.nousresearch.com) installed on your computer
- An LLM API key (OpenRouter, Anthropic, OpenAI, or any of [20+ providers](https://hermes-agent.nousresearch.com/docs/integrations/providers))
- Python 3.11+

## Install

### Option A: Automated install (recommended)

```bash
git clone https://github.com/boktoday/onetoeight-essentials.git
cd onetoeight-essentials
./install.sh
```

This creates all 8 Hermes profiles and copies the SOUL.md files into each one.

### Option B: Manual install (one at a time)

```bash
# Create a profile
hermes profile create silence --no-skills --description "onetoeight Essential 1: Silence & Stillness"

# Copy the SOUL.md
cp silence/SOUL.md "$(hermes config path | xargs dirname)/profiles/silence/SOUL.md"

# Run it
hermes -p silence chat
```

### Option C: Import from tar.gz

If you have a `.tar.gz` export:

```bash
hermes profile import silence.tar.gz
```

## Usage

```bash
# Start any essential agent
hermes -p silence chat        # Essential 1: Silence & Stillness
hermes -p body chat           # Essential 2: Body as Temple
hermes -p scripture chat      # Essential 3: Scripture & Wisdom
hermes -p nature chat         # Essential 4: Nature Connection
hermes -p digital chat        # Essential 5: Digital Self-Defence
hermes -p life chat           # Essential 6: Life Skills
hermes -p community chat     # Essential 7: Real Community
hermes -p character chat     # Essential 8: Tested Character

# Switch default profile
hermes profile use silence
hermes chat                   # now runs the silence agent

# List all profiles
hermes profile list
```

## Configuration

Each profile needs an API key to talk to an LLM. After install:

```bash
# Set your API key (e.g., OpenRouter)
hermes -p silence config edit  # opens config.yaml
# OR add to the .env file:
# OPENROUTER_API_KEY=sk-or-...

# Or run the setup wizard
hermes -p silence setup
```

The same API key works for all 8 profiles. Only the SOUL.md (personality) differs.

## What's in each profile directory

```
silence/
├── SOUL.md          # The agent's personality and instructions
└── README.md        # Essential-specific guide

skill/               # The shared learning skill (installed into every profile)
├── SKILL.md         # 4-phase workflow: onboarding → plan → pitch → TTS
└── references/
    ├── onboarding-questions.md    # Question templates per essential
    ├── activity-templates.md      # Activity seeds + pitch format
    └── morning-minute-templates.md # TTS script structure + examples
```

## The Personalised Learning Loop

Every essential agent runs a 4-phase workflow:

### Phase 1 — Onboarding
The agent asks 7 questions (one at a time, conversationally):
- Name, age, interests, challenges, energy pattern, learning style
- One essential-specific question (e.g., "When was the last time you sat in silence?")
- Saves all answers to memory so it never re-asks

### Phase 2 — Research & Plan
Using the onboarding answers, the agent generates 5 personalised activities (Mon-Fri):
- Each connects to the teen's interests
- Each matches their learning style (reading / listening / doing)
- Scheduled during their high-energy window
- Scaled to their comfort level

### Phase 3 — Pitch
The agent pitches each activity as a short hook:
> **Monday: The Quiet Minute** — 5 min | Doing
> Sit in silence for 60 seconds before opening any screen.

The teen accepts (✅), rejects (❌), or swaps (🔁). The plan is theirs.

### Phase 4 — Morning Minute
The agent generates a 60-90 second TTS audio briefing for each day:
- Opens with the teen's name and today's activity
- One thought to carry through the day
- One practical nudge (when to do it)
- Saved as MP3 files in the profile workspace
- Played when the teen wakes up — replaces the reflex to check the phone

### Daily Use
1. **Wake up** → play the Morning Minute audio
2. **Do the activity** during the day
3. **4:30 PM** → Afterschool Chat (check in, reflect, save to memory)
4. **Evening** → Planning Session (tomorrow's activity confirmed)
5. **Overnight** → next Morning Minute auto-generated

### Next Week
The teen says "plan my week" and the agent returns to Phase 2 with everything it's learned.

## Export and share

Hermes supports exporting profiles as portable archives:

```bash
# Export a profile (creates silence.tar.gz)
hermes profile export silence -o silence.tar.gz

# Import on another machine
hermes profile import silence.tar.gz
```

Or share this GitHub repo and let others clone + run `install.sh`.

## About onetoeight

onetoeight is a youth formation programme teaching eight essentials for a screen-born generation: silence, body, scripture, nature, digital self-defence, life skills, real community, and tested character. It's education and awareness, not sales or religion. Christian and Universal editions available.

- **Website:** [hub.onetoeight.guide](https://hub.onetoeight.guide)
- **Programme:** [Afterschool Agent](https://hub.onetoeight.guide/afterschool-agent.html) — live 4-week programme where teens build their own agent

## License

MIT — free to use, modify, and share. No accounts, no cloud, no tracking.

## Contributing

Pull requests welcome. If you improve a SOUL.md or add a skill, open a PR.
