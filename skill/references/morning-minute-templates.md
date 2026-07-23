# Morning Minute — Script Template and TTS Guide

## Script Structure (60-90 seconds spoken)

```
[2 sec silence]

Good morning, [name].

Today is [day of week], [date].

Your activity today is [activity_name].
[One sentence: what they'll do, connected to why it fits them.]

[One thought to carry — a question, a gentle challenge, or a short image
related to the essential. No more than 2 sentences.]

[One practical nudge — when to do it, what to have ready. 1 sentence.]

[Closing — warm, brief, uses their name if natural. 1 sentence.]

[2 sec silence]
```

## Script Rules

1. **60-90 seconds when read aloud.** If you're not sure, read it at normal pace and time it. Cut if over 90.
2. **Use their name no more than twice** — opening greeting + optional closing.
3. **No religious language unless the teen is on the scripture profile and indicated comfort with it.**
4. **No guilt. No "you should." Use "you might" or "you could" or just state it.**
5. **One activity, one thought, one nudge.** That's it. Not a lecture.
6. **The thought to carry is the soul of the Morning Minute.** It should be something they can hold in their head all day without effort.
7. **Vary the structure.** Not every Morning Minute starts with "Good morning." Some start with the thought. Some start with silence. Mix it up.

## Example Scripts

### Silence — Monday
```
[2 sec silence]

Good morning, Alex.

Today is Monday. Your activity is The Quiet Minute.

Before you reach for your phone, sit for 60 seconds. Just you and the room. You said mornings are when you're most alive, so this is your time.

Here's a thought: silence isn't empty. It's full of things you can't hear when the noise is on. Today, listen for one of them.

Do it before you check anything. One minute. That's all.

Have a good one.

[2 sec silence]
```

### Digital — Wednesday
```
[2 sec silence]

Morning, Alex.

Wednesday. Your activity today is Algorithm Audit.

Scroll your feed for two minutes and ask: why is this showing me this? You said you learn by doing, so do it — open the app, but this time watch yourself being watched.

Here's the thing: the feed isn't random. It's designed. Knowing that changes how you scroll. Not by making you quit, but by making you see.

Try it at lunch. Two minutes. Then put the phone down and go outside.

[2 sec silence]
```

### Character — Friday
```
[2 sec silence]

Alex.

It's Friday. Your activity is The Harder Right.

Today, one moment will come where the easy thing and the right thing aren't the same. You won't know when. When it comes, pause. That pause is the whole skill.

You told me about that time you told the truth when it cost you something. That wasn't luck. That was you. You've done this before.

It doesn't have to be big. Just honest. Just once today.

[2 sec silence]
```

## TTS Generation

### Using the Hermes `text_to_speech` tool

```python
# In the agent's response, call:
text_to_speech(text="[the full script]")
# Returns: MEDIA:<path_to_mp3>
```

### Default voice

Edge TTS is the default (free, no API key). The voice can be changed in the profile's config:

```bash
# Available providers: edge (free), elevenlabs, openai, minimax, mistral
hermes -p silence config set tts.provider edge
hermes -p silence config set tts.edge.voice en-AU-Female1  # Australian voice
```

### File storage

Save generated Morning Minutes to the profile workspace:

```
<workspace>/morning-minutes/
  monday_2026-07-28.mp3
  tuesday_2026-07-29.mp3
  ...
```

The agent should also keep a log of scripts (for regeneration reference):

```
<workspace>/morning-minutes/
  monday_2026-07-28.txt   # the script text
  monday_2026-07-28.mp3   # the audio
```

### Regeneration

If the teen says "regenerate" or "new one":
1. Read today's activity from the plan file
2. Write a NEW script with a different thought (don't repeat)
3. Generate new TTS
4. Replace the file
5. Play it for them
