# onetoeight Curriculum Files

These files contain the full teaching content for each of the Eight Essentials,
extracted from the onetoeight Christian Edition guide.

Each agent profile reads its own curriculum file at runtime to ground its
personalised content generation. The small local model (LFM2-700M) does NOT
have this curriculum in its weights. It reads these files as context.

## Files

| File | Essential | Profile |
|------|-----------|---------|
| silence.md | 1. Silence & Stillness | silence |
| body.md | 2. Body as Temple | body |
| life.md | 3. Life Skills | life |
| digital.md | 4. Digital Self-Defence | digital |
| community.md | 5. Real Community | community |
| scripture.md | 6. Knowledge Without Wi-Fi | scripture |
| nature.md | 7. Prescribe Nature | nature |
| character.md | 8. Tested Faith | character |

## Structure per file

Each curriculum file follows the same structure:
- Scripture anchor
- Scenario (relatable story)
- Why This Essential Matters (teaching)
- Key concepts and frameworks
- Discussion Questions
- Weekly Challenges (Level 1-3/4)
- Wisdom Reflections (7 daily verses)
- Checklist

## How the agent uses these

1. Teen starts a session with their Essential agent
2. Agent reads this curriculum file (read_file)
3. Agent reads the teen's onboarding answers (from memory)
4. Both go into the prompt as context
5. Agent generates personalised activities grounded in the curriculum

The agent NEVER invents teaching content. It adapts from these files.
