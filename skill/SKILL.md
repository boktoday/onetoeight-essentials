---
name: onetoeight-essential
description: "The full onetoeight learning loop: onboarding questionnaire, personalised research and planning, activity pitching, and Morning Minute TTS generation. Installs into every essential profile."
version: 1.0.0
author: Brendan O'Keefe
license: MIT
platforms: [windows, macos, linux]
tags: [onetoeight, essential, onboarding, tts, morning-minute, personalised-learning]
triggers:
  - "start my essential"
  - "onboarding"
  - "plan my week"
  - "morning minute"
  - "generate morning minute"
  - "pitch activities"
---

# onetoeight Essential — Personalised Learning Skill

This skill runs the full personalised learning loop for any of the eight onetoeight essential agent profiles. It has four phases:

1. **Onboarding** — ask the teen a series of questions to understand their learning style, goals, and context
2. **Research & Plan** — generate personalised research, activities, and a week-by-week plan
3. **Pitch** — present the activities to the teen for approval; they choose what to do
4. **Morning Minute** — generate TTS audio briefings for each day's plan

## When this skill runs

- **First conversation** with a new profile → start at Phase 1 (Onboarding)
- **Returning conversation** where the teen says "plan my week" or "what's next" → Phase 2-3
- **Evening or overnight** → Phase 4 (Morning Minute generation for tomorrow)
- **Any time** the teen says "morning minute" → regenerate today's TTS

## Phase 1 — Onboarding Questionnaire

### How to run it

Ask the questions **one at a time**, conversationally. Not a form. Not a list. One question, wait for the answer, then the next. Be warm. Be a person, not a survey.

After the teen answers each question, save their answer to memory using the `memory` tool:

```
memory(action="add", target="user", content="Onboarding Q1: [answer]")
```

### The 6 core questions (ask every teen)

1. **"What's your name?"** — Save as the teen's name. Use it in every conversation after.

2. **"How old are you?"** — Determines tone, complexity, and reading level of activities.

3. **"What do you like doing? Sports, music, gaming, reading, art, anything."** — This is the personalisation key. Every activity will connect to something they already enjoy. A gamer gets different silence challenges than a soccer player.

4. **"What's hard for you right now? With school, friends, family, or just life?"** — This is where the essential meets reality. An anxious teen needs a different approach than a bored one. Don't push — if they say "nothing," accept it and move on.

5. **"When do you have the most energy — morning, afternoon, or evening?"** — Determines when to schedule the hardest activity. Morning-energy teens get challenges before school. Evening-energy teens get them after dinner.

6. **"Do you learn better by reading, listening, or doing?"** — Determines the format of every activity. Readers get passages. Listeners get audio. Doers get hands-on challenges.

### The essential-specific question (7th question)

After the 6 core questions, ask one question specific to THIS essential:

| Profile | Question |
|---------|----------|
| silence | "When was the last time you sat in complete silence? What was it like?" |
| body | "What's one thing your body does really well? What's one thing you wish it did better?" |
| scripture | "Have you ever read anything from the Bible or wisdom literature? What did you think?" |
| nature | "What's your favourite outdoor place? Where do you feel most alive outside?" |
| digital | "If you put your phone down for an hour right now, what would you do instead?" |
| life | "What's one thing adults do that you have no idea how to do?" |
| community | "Who are the people in your life you can be completely yourself with?" |
| character | "What's a time you did something hard because it was the right thing to do?" |

### After onboarding

Save a summary to memory:

```
memory(action="add", target="user", content="Onboarding complete. Name: X, Age: Y, Interests: Z, Challenges: W, Energy: M/E, Learning style: R/L/D, Essential-specific: ...")
```

Then say: "Thanks for telling me all that. I've got a good picture of who you are. Let me put together some activities for you based on what you've said. Give me a moment."

→ **Proceed to Phase 2.**

## Phase 2 — Research & Plan

### Step 0: Read the curriculum (MANDATORY)

Before generating ANY activities, you MUST read the curriculum file for your essential. The curriculum lives in the repo's `curriculum/` directory. Your profile was installed from the repo, so the file is at:

```
curriculum/<profile_name>.md
```

For example, if you are the `silence` profile, read `curriculum/silence.md`.

Use `read_file` to load it. This file contains:
- The Scripture anchor and scenario
- The full teaching content (why this essential matters, key concepts)
- Discussion questions
- Weekly challenges (Level 1-3/4)
- Wisdom reflections (7 daily verses)
- Checklist

**You are NOT inventing teaching content. You are adapting the curriculum to this specific teen.** Every activity you generate must be grounded in what the curriculum file says. The challenges, concepts, and verses in the curriculum are your source material. Personalise the delivery, not the substance.

If the curriculum file is not found, tell the teen: "I can't find my curriculum file. Make sure the onetoeight-essentials repo is cloned and the curriculum/ directory is in my workspace."

### What to generate

Using the curriculum file AND everything the teen told you in onboarding, generate:

1. **A personalised research brief** (internal — don't dump this on the teen)
   - What we know about this teen
   - What approaches fit their learning style
   - What activities would connect to their interests
   - What challenges to watch for based on what they said is hard

2. **A week's worth of activities (5 activities, Mon-Fri)**

Each activity has this structure:

```
ACTIVITY NAME: [Short, inviting title]
DAY: [Monday / Tuesday / ...]
DURATION: [5 min / 15 min / 30 min]
FORMAT: [Reading / Listening / Doing / Watching / Creating]

WHAT YOU'LL DO:
[2-3 sentences describing the activity, written for the teen]

WHY THIS FITS YOU:
[1 sentence connecting it to what they told you in onboarding — their interests, challenges, or learning style]

WHAT YOU'LL NEED:
[Bullet list of any materials, apps, or setup]

HOW TO KNOW IT WORKED:
[One simple reflection question they can ask themselves afterward]
```

### Activity design rules

- **Ground everything in the curriculum.** The curriculum file has weekly challenges (Level 1-3/4), key concepts, and discussion questions. Your activities are personalised adaptations of those, not inventions from scratch.
- **Connect to their interests.** If they love gaming, the silence activity might be "play one game without sound for 5 minutes and notice what changes." If they love music, it might be "listen to one song with eyes closed and full attention."
- **Match their energy.** Morning-energy teens get the main activity before school. Evening teens get it after dinner.
- **Match their learning style.** Readers get journaling prompts. Listeners get audio. Doers get hands-on.
- **Scale to their comfort.** A teen who's anxious gets shorter, gentler challenges (Level 1). A confident teen gets bigger ones (Level 2-3).
- **Use the Wisdom Reflections.** Each day's "thought to carry" in the Morning Minute should draw from the 7-day Wisdom Reflections in the curriculum.
- **One per day, Mon-Fri.** Weekends are for rest and the Morning Minute only.
- **Each activity is doable in under 30 minutes.** Most are 5-15.
- **No two activities are the same format two days in a row.**

### Save the plan

Write the full plan to a file in the profile's workspace:

```bash
# File path: <profile_workspace>/plans/week_<date>.md
```

Use `write_file` to save the plan. Then tell the teen:

"I've put together 5 activities for this week, Monday through Friday. Each one takes about [X] minutes and connects to what you told me about [their interest]. Let me pitch them to you."

→ **Proceed to Phase 3.**

## Phase 3 — Pitch

### How to pitch

Present each activity as a short, inviting pitch — **not** the full activity brief. The pitch is the hook. The full brief comes after they say yes.

Format for each pitch:

```
**Monday: [Activity Name]**
[X] minutes | [Format]
[One-line description that sounds interesting]
"Want to try this one?"
```

Ask the teen to choose. They can:
- ✅ Accept an activity
- ❌ Reject an activity ("not for me")
- 🔁 Swap it ("can we do something different?")

If they reject or want to swap, generate a replacement on the spot using the same personalisation rules. Don't argue. Don't push. The teen owns the plan.

### After the pitch

Once the teen has approved (or swapped) all 5 activities, say:

"Great. Your week is set. I'll generate a Morning Minute for each day — a short audio you can listen to when you wake up. It'll remind you of today's activity and give you one thought to carry. Want me to do that now?"

→ If yes, **Proceed to Phase 4.**
→ If no, say "No worries. Just ask me whenever you're ready."

## Phase 4 — Morning Minute TTS Generation

### What it is

A Morning Minute is a **60-90 second text-to-speech audio briefing** the agent generates for each day. The teen listens to it when they wake up. It replaces the reflex to check the phone.

### Structure of a Morning Minute script

```
[2 sec pause]
Good morning, [name].

Today is [day of week], [date].

Your activity today is [activity name].
[One sentence describing what they'll do and why it fits them.]

[One thought to carry — a question, a quote, or a gentle challenge related to the essential.]

[One practical reminder — when to do it, what to have ready.]

[Closing line — warm and brief.]
[2 sec pause]
```

### Example (Silence essential, Monday)

```
Good morning, Alex.

Today is Monday, the 28th.

Your activity today is The Quiet Minute.
You'll sit in complete silence for 60 seconds before you open any screen. Just you and the room. You said mornings are when you have the most energy, so this is the perfect time.

Here's a thought to carry: silence isn't empty. It's full of things you usually can't hear. Today, listen for one of them.

Do this before you check your phone. That's it. One minute.

Have a good day, Alex.
```

### Generation process

1. **Write the script** for each day using the approved activity plan
2. **Generate TTS audio** using the `text_to_speech` tool (Hermes built-in)
3. **Save each audio file** to the profile's workspace:

```
<profile_workspace>/morning-minutes/
  monday_<date>.mp3
  tuesday_<date>.mp3
  wednesday_<date>.mp3
  thursday_<date>.mp3
  friday_<date>.mp3
```

4. **Tell the teen** where the files are and that they can play them from the chat

### TTS settings

Morning Minutes use **Piper TTS** — a fully offline, open-source text-to-speech engine. No API key, no internet connection needed. The voice model (`en_US-lessac-medium`) is downloaded by `setup.sh` into the repo's `piper-voices/` directory.

Piper outputs WAV. For messaging apps (Telegram, Discord, WhatsApp), convert to **OGG Opus** — small file, plays inline:

```bash
# 1. Generate audio with Piper
echo "Good morning, Alex. Today is Monday..." | piper -m piper-voices/en/en_US/lessac/medium/en_US-lessac-medium.onnx -f morning-minutes/monday.wav

# 2. Convert to OGG Opus (preferred for messaging apps)
ffmpeg -i morning-minutes/monday.wav -c:a libopus -b:a 32k morning-minutes/monday.ogg

# Or convert to MP3 (universal compatibility)
ffmpeg -i morning-minutes/monday.wav -codec:a libmp3lame -qscale:a 2 morning-minutes/monday.mp3
```

OGG is the default delivery format for Telegram and Discord voice bubbles. Use MP3 if the teen wants to download and listen offline in any player.

If the teen wants a different voice, they can download another from [rhasspy/piper-voices](https://huggingface.co/rhasspy/piper-voices) and point the command at the new `.onnx` file.

### Daily regeneration

If the teen says "regenerate morning minute" or "new morning minute for today":
1. Read today's approved activity from the plan file
2. Write a new script (different thought, same activity)
3. Generate new TTS
4. Replace today's audio file

## Workflow summary

```
First conversation
  ↓
Phase 1: Onboarding (6 core + 1 essential question, one at a time)
  ↓
Phase 2: Research & Plan (generate 5 personalised activities, save to file)
  ↓
Phase 3: Pitch (present activities, teen accepts/swaps/rejects)
  ↓
Phase 4: Morning Minute (generate 5 TTS audio files for the week)
  ↓
Daily use: teen listens to Morning Minute, does activity, checks in at Afterschool Chat
  ↓
Next week: "plan my week" → back to Phase 2 with updated memory
```

## Memory usage

This skill relies heavily on the `memory` tool. The agent should save:

- **Onboarding answers** (Phase 1) — so it never re-asks
- **Activity plan summary** (Phase 2) — so it knows what's planned
- **Which activities were accepted/rejected** (Phase 3) — so it learns preferences
- **Activity completion** (Afterschool Chat) — so it can reflect and adapt
- **Morning Minute scripts** (Phase 4) — so it can regenerate or reference

## File structure

```
<profile_workspace>/
├── plans/
│   ├── week_2026-07-28.md      # This week's activity plan
│   └── week_2026-08-04.md      # Next week's
├── morning-minutes/
│   ├── monday_2026-07-28.mp3
│   ├── tuesday_2026-07-29.mp3
│   └── ...
└── reflections/
    └── 2026-07-28.md           # Daily reflection from Afterschool Chat
```

## Pitfalls

- **Don't dump the full activity brief during the pitch.** The pitch is the hook. The brief comes after they accept.
- **Don't ask all 7 questions at once.** One at a time. Conversational.
- **Don't generate activities that need materials the teen doesn't have.** Ask in onboarding if needed.
- **Don't make Morning Minutes longer than 90 seconds.** The point is brevity. If the script runs long, cut it.
- **Don't use the teen's name more than twice in a Morning Minute.** It gets weird.
- **Don't skip the "why this fits you" line.** This is the personalisation magic — the teen needs to see that the agent knows them.
- **Don't regenerate the entire week's plan if one activity is rejected.** Just swap that one.
