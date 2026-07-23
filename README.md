# onetoeight Essentials — Local-First Agent Profiles

Eight Hermes Agent profiles for the [onetoeight](https://hub.onetoeight.guide) youth formation programme. Each profile is a subject-matter expert agent that teaches one of the eight essentials through personalised activities and three daily rituals: Afterschool Chat, Planning Session, and Morning Minute.

**Runs 100% locally. No API keys. No cloud costs. No accounts.**

## The Eight Essentials

| # | Profile | Directory | What it teaches |
|---|---------|-----------|------------------|
| 1 | Silence & Stillness | `silence/` | Contemplation, stillness before God, the practice of being quiet |
| 2 | Body as Temple | `body/` | Sleep, movement, nourishment, boundaries — stewardship of the body |
| 3 | Life Skills | `life/` | Feed, fix, build, grow, finance — real-world competence |
| 4 | Digital Self-Defence | `digital/` | Guarding mind, privacy, and freedom online |
| 5 | Real Community | `community/` | Belonging, friendship, the 2am test, load-bearing relationships |
| 6 | Knowledge Without Wi-Fi | `scripture/` | Owned vs rented knowledge, Scripture in the heart, offline capability |
| 7 | Prescribe Nature | `nature/` | Creation care, outdoor life, sunlight, soil, slow rhythm |
| 8 | Tested Faith | `character/` | Trust in Christ that holds under pressure, load-bearing faith |

## Quick Start

```bash
# 1. Clone the repo
git clone https://github.com/boktoday/onetoeight-essentials.git
cd onetoeight-essentials

# 2. Install the 8 Hermes profiles (SOUL.md + skill + curriculum)
./install.sh

# 3. Download the local model and dependencies (~1.4 GB, one-time)
./setup.sh

# 4. Start any essential agent
hermes -p silence chat
```

That's it. Everything runs on your machine after step 3.

## Requirements

| Requirement | Details |
|-------------|---------|
| **Hermes Agent** | [Install guide](https://hermes-agent.nousresearch.com/docs) |
| **Python** | 3.10 or newer (3.11 recommended) |
| **Disk space** | ~4 GB free (model + PyTorch + dependencies) |
| **Internet** | Needed once for download. Runs fully offline after. |
| **RAM** | 4 GB minimum (model uses ~3 GB in float32) |
| **OS** | Windows, macOS, or Linux |

No API keys. No accounts. No cloud services.

## How It Works: The Local Model

The agents run on [LiquidAI/LFM2-700M](https://huggingface.co/LiquidAI/LFM2-700M), a 742-million parameter language model designed for edge devices. It runs on CPU — no GPU needed.

**What the model does well:**
- Conversational Q&A and check-ins
- Summarising and rephrasing curriculum content
- Generating structured text from templates (activity plans, Morning Minute scripts)
- Following the skill's 4-phase workflow

**What it's not:**
- It's not GPT-4. It won't write essays or do complex multi-step reasoning.
- It doesn't "know" the onetoeight curriculum. It reads it from files (see below).
- Generation speed is ~3 tokens/second on CPU. A Morning Minute script takes about 30 seconds.

**Why this model:**
- Free. No API key, no per-token billing, no rate limits.
- Runs offline. A teen in a rural area with no internet can still use their agent.
- Small enough to run on a school laptop or family desktop.
- Good enough for the structured, template-driven tasks the skill requires.

If you want a more capable model (and have an API key), you can switch any profile:
```bash
hermes -p silence setup   # choose a cloud provider
```

## How the Curriculum Works

**The model does NOT have the curriculum in its weights.** This is by design.

Every time the agent generates content, it reads the curriculum file for its essential from disk. The curriculum is fed into the prompt as context, and the model personalises based on what the teen told it during onboarding.

```
Teen says "plan my week"
  ↓
Agent reads curriculum/<essential>.md  (the teaching content)
  ↓
Agent reads the teen's onboarding answers  (from memory)
  ↓
Both go into the prompt as context
  ↓
Model generates personalised activities grounded in the curriculum
```

Each curriculum file (`curriculum/silence.md`, `curriculum/body.md`, etc.) contains:
- Scripture anchor and scenario
- Full teaching content (why this essential matters, key concepts)
- Discussion questions
- Weekly challenges (Level 1-3/4)
- Wisdom reflections (7 daily verses)
- Checklist

The agent adapts the curriculum to the teen. It never invents teaching content.

**Why this approach:**
- Works with any model, no matter how small — the curriculum is in the files, not the weights
- Easy to update — edit a markdown file, no retraining
- Transparent — you can read exactly what the agent is teaching from
- The same repo works for Christian and Universal editions (swap the curriculum files)

## Text-to-Speech (Morning Minute)

Morning Minutes use [Piper TTS](https://github.com/rhasspy/piper) — a fully offline, open-source text-to-speech engine. **No API key. No internet. Runs on CPU.**

```bash
# 1. Generate audio with Piper
echo "Good morning. Today is a good day." | piper -m piper-voices/en/en_US/lessac/medium/en_US-lessac-medium.onnx -f morning-minute.wav

# 2. Convert to OGG Opus for messaging apps (Telegram, Discord voice bubble)
ffmpeg -i morning-minute.wav -c:a libopus -b:a 32k morning-minute.ogg

# Or MP3 for universal compatibility
ffmpeg -i morning-minute.wav -codec:a libmp3lame -qscale:a 2 morning-minute.mp3
```

Piper outputs WAV files. **OGG Opus is the default delivery format** for messaging apps — small (~100-300 KB per minute), plays inline as a voice bubble. Use MP3 if the teen wants to download and listen in any player.

The agent generates a 60-90 second audio briefing each morning. The teen plays it when they wake up instead of checking their phone.

To use a different voice, download another from [rhasspy/piper-voices](https://huggingface.co/rhasspy/piper-voices) and point the command at the new `.onnx` file. Available voices include en_US, en_GB, and many other languages.

## Talking to Your Agent from Your Phone

The teen needs to chat with their agent from their phone, not from a terminal. Hermes supports several messaging apps. Pick one — they're all free.

### Telegram (recommended — voice bubbles work natively)

Telegram is the easiest because Morning Minute audio plays inline as a voice bubble.

**One-time setup:**

1. **Create a Telegram bot:**
   - Open Telegram, search for `@BotFather`
   - Send `/newbot`
   - Give it a name (e.g. "Alex's Silence Guide") and a username (e.g. `alex_silence_bot`)
   - BotFather replies with an HTTP API token — copy it

2. **Configure the profile:**
   ```bash
   hermes -p silence config set platforms.telegram.bot_token "YOUR_BOT_TOKEN_HERE"
   ```

3. **Start the agent with Telegram enabled:**
   ```bash
   hermes -p silence serve --platform telegram
   ```

4. **Pair your phone:**
   - Open Telegram on your phone
   - Search for your bot's username
   - Send `/start`
   - The bot replies — you're connected

Now you can message the agent from Telegram like a friend. Morning Minutes arrive as voice bubbles each morning. Voice notes from the teen are transcribed and answered.

### Discord (good for gaming-oriented essentials)

Best for teens already in Discord. Works for text and voice.

1. **Create a Discord bot:**
   - Go to https://discord.com/developers/applications
   - Click "New Application", give it a name
   - Go to "Bot" tab, click "Add Bot"
   - Copy the bot token

2. **Invite the bot to your server:**
   - OAuth2 → URL Generator
   - Scopes: `bot`, `applications.commands`
   - Permissions: `Send Messages`, `Read Messages`, `Attach Files`
   - Open the generated URL, add the bot to your server

3. **Configure:**
   ```bash
   hermes -p silence config set platforms.discord.bot_token "YOUR_BOT_TOKEN"
   hermes -p silence serve --platform discord
   ```

### WhatsApp / Signal

These require running the Hermes TUI on the host machine. The teen uses the messaging app on their phone; Hermes relays messages.

```bash
hermes -p silence config set platforms.whatsapp.phone_number "+61XXXXXXXXX"
hermes -p silence serve --platform whatsapp
```

Note: WhatsApp requires QR-code pairing (one-time, on the host machine). Signal requires `signal-cli` installed.

### CLI (default — testing only)

For development and testing, the CLI is fastest:

```bash
hermes -p silence chat
```

Type messages, press Enter, get responses. No phone needed.

---

## What's in the Repo

```
onetoeight-essentials/
├── install.sh              # Creates 8 Hermes profiles, copies everything
├── setup.sh                # Downloads LFM2-700M + installs dependencies
├── README.md               # This file
├── .gitignore              # Excludes .env, sessions, logs, model files
│
├── silence/                # Essential 1: Silence & Stillness
│   ├── SOUL.md             # Agent personality and instructions
│   └── README.md           # Essential-specific guide
├── body/                   # Essential 2: Body as Temple
├── life/                   # Essential 3: Life Skills
├── digital/                # Essential 4: Digital Self-Defence
├── community/              # Essential 5: Real Community
├── scripture/              # Essential 6: Knowledge Without Wi-Fi
├── nature/                 # Essential 7: Prescribe Nature
├── character/              # Essential 8: Tested Faith
│
├── curriculum/             # Full teaching content for all 8 essentials
│   ├── README.md           # How curriculum files work
│   ├── silence.md          # Extracted from the onetoeight guide
│   ├── body.md
│   ├── life.md
│   ├── digital.md
│   ├── community.md
│   ├── scripture.md
│   ├── nature.md
│   └── character.md
│
├── skill/                  # Shared learning skill (installed into every profile)
│   ├── SKILL.md            # 4-phase workflow: onboarding → plan → pitch → TTS
│   └── references/
│       ├── onboarding-questions.md
│       ├── activity-templates.md
│       └── morning-minute-templates.md
│
├── models/                 # Downloaded by setup.sh (gitignored)
│   └── LFM2-700M/         # ~1.4 GB model files
│
├── piper-voices/           # Downloaded by setup.sh (gitignored)
│   └── en/en_US/lessac/medium/
│       ├── en_US-lessac-medium.onnx       # ~60 MB voice model
│       └── en_US-lessac-medium.onnx.json  # voice config
│
└── .venv/                  # Python virtual environment (gitignored)
```

## The Personalised Learning Loop

Every essential agent runs a 4-phase workflow:

### Phase 1 — Onboarding
The agent asks 7 questions (one at a time, conversationally):
- Name, age, interests, challenges, energy pattern, learning style
- One essential-specific question (e.g., "When was the last time you sat in silence?")
- Saves all answers to memory so it never re-asks

### Phase 2 — Research & Plan
The agent reads the curriculum file, then generates 5 personalised activities (Mon-Fri):
- Each grounded in the curriculum's teaching content and challenges
- Each connects to the teen's interests
- Matches their learning style (reading / listening / doing)
- Scheduled during their high-energy window
- Scaled to their comfort level (Level 1 for anxious teens, Level 2-3 for confident ones)

### Phase 3 — Pitch
The agent pitches each activity as a short hook:
> **Monday: The Quiet Minute** — 5 min | Doing
> Sit in silence for 60 seconds before opening any screen.

The teen accepts, rejects, or swaps. The plan is theirs.

### Phase 4 — Morning Minute
The agent generates a 60-90 second TTS audio briefing for each day:
- Opens with the teen's name and today's activity
- One thought to carry (drawn from the curriculum's Wisdom Reflections)
- One practical nudge (when to do it)
- Saved as MP3 files, played when the teen wakes up

### Daily Rhythm
1. **Wake up** → play the Morning Minute audio
2. **Do the activity** during the day
3. **4:30 PM** → Afterschool Chat (check in, reflect)
4. **Evening** → Planning Session (tomorrow confirmed)
5. **Overnight** → next Morning Minute generated

### Next Week
The teen says "plan my week" and the agent returns to Phase 2 with everything it's learned.

## Install Options

### Option A: Automated (recommended)
```bash
git clone https://github.com/boktoday/onetoeight-essentials.git
cd onetoeight-essentials
./install.sh    # creates profiles
./setup.sh      # downloads model + dependencies
```

### Option B: Manual (one profile at a time)
```bash
hermes profile create silence --no-skills --description "onetoeight Essential 1: Silence & Stillness"
cp silence/SOUL.md "$(hermes config path | xargs dirname)/profiles/silence/SOUL.md"
hermes -p silence chat
```

### Option C: Import from export
```bash
hermes profile import silence.tar.gz
```

## Usage

```bash
# Start any essential agent
hermes -p silence chat        # Essential 1: Silence & Stillness
hermes -p body chat           # Essential 2: Body as Temple
hermes -p life chat           # Essential 3: Life Skills
hermes -p digital chat        # Essential 4: Digital Self-Defence
hermes -p community chat      # Essential 5: Real Community
hermes -p scripture chat      # Essential 6: Knowledge Without Wi-Fi
hermes -p nature chat         # Essential 7: Prescribe Nature
hermes -p character chat      # Essential 8: Tested Faith

# List all profiles
hermes profile list

# Switch default profile
hermes profile use silence
hermes chat                   # now runs the silence agent
```

## Export and Share

```bash
# Export a profile (creates silence.tar.gz)
hermes profile export silence -o silence.tar.gz

# Import on another machine
hermes profile import silence.tar.gz
```

Or share this repo and let others clone + run `install.sh` + `setup.sh`.

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `hermes` command not found | Install Hermes: https://hermes-agent.nousresearch.com/docs |
| `No access token found` | Run `./setup.sh` to configure the local model, or `hermes -p <name> setup` for cloud |
| Model download fails | Check internet connection. Delete `models/` and re-run `./setup.sh` |
| Out of memory | Close other apps. LFM2-700M needs ~3 GB RAM in float32 |
| Slow generation | Normal on CPU (~3 tok/s). A full response takes 20-60 seconds |
| Edge TTS not working | Piper TTS is used instead (fully offline). Run `pip install piper-tts` in the venv |
| Curriculum not found | Make sure `./install.sh` copied curriculum files to each profile |

## About onetoeight

onetoeight is a youth formation programme teaching eight essentials for a screen-born generation. It's education and awareness, not sales or religion. Christian and Universal editions available.

- **Website:** [hub.onetoeight.guide](https://hub.onetoeight.guide)
- **Programme:** [Afterschool Agent](https://hub.onetoeight.guide/afterschool-agent.html) — live 4-week programme where teens build their own agent

## License

MIT — free to use, modify, and share. No accounts, no cloud, no tracking.

## Contributing

Pull requests welcome. If you improve a SOUL.md, add a skill, or refine the curriculum, open a PR.
