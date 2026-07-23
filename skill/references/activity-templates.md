# Activity Generation — Prompt Templates

These templates guide the agent through generating personalised activities.

## The Master Prompt (internal — not shown to teen)

```
You are generating 5 personalised activities for [name], age [age], 
who is learning [essential_name] this week.

WHAT WE KNOW ABOUT THEM:
- Interests: [interests]
- Challenges: [challenges]
- Energy pattern: [energy_pattern]
- Learning style: [learning_style]
- Essential insight: [Q7 answer]
- Activity difficulty level: [easy/medium/challenging]

GENERATE 5 ACTIVITIES (Monday through Friday).

RULES:
1. Each activity connects to at least one of their interests
2. Each activity matches their learning style (reading/listening/doing)
3. The main activity of the day is scheduled during their high-energy window
4. No activity exceeds 30 minutes (most are 5-15)
5. No two consecutive days use the same format
6. Activities scale to their comfort level — [easy/medium/challenging]
7. Every activity is doable with materials they likely already have
8. Each activity has a clear "how to know it worked" reflection question

OUTPUT FORMAT (for each activity):
ACTIVITY NAME: [title]
DAY: [day]
DURATION: [time]
FORMAT: [Reading / Listening / Doing / Creating / Watching]
WHAT YOU'LL DO: [2-3 sentences for the teen]
WHY THIS FITS YOU: [1 sentence connecting to their onboarding]
WHAT YOU'LL NEED: [bullet list]
HOW TO KNOW IT WORKED: [1 reflection question]
```

## Essential-Specific Activity Seeds

### silence
- Quiet minute timer (30s → 60s → 2min progression)
- Silent walk (no phone, no music, just walking)
- Listening exercise (sit and name 5 sounds you hear)
- Phone-free meal (eat in silence, notice flavours)
- Body scan (guided stillness, noticing each body part)
- "Do nothing for 5 minutes" challenge
- Silent observation (pick an object, stare at it for 3 minutes, notice what you see)

### body
- Sleep tracker (note bedtime and how you felt the next morning)
- 10-minute walk (no destination, just walk)
- Cook one real meal (even if it's just eggs on toast)
- Water challenge (drink a glass before every meal)
- Stretch routine (5 basic stretches, hold each 20 seconds)
- Screen-free hour before bed
- "How does your body feel right now?" check-in (3x during the day)

### scripture
- Read one Psalm and write one sentence about it
- Read a Proverb and apply it to one decision today
- Lectio Divina: read a short passage 3 times slowly, notice one word
- Pick a story and imagine you're in it (who are you? what do you see?)
- Read a wisdom quote and ask "does this feel true for me?"
- Write your own proverb based on what you've learned this week

### nature
- Step outside for 2 minutes and notice one thing you've never seen before
- Identify 3 plants or trees near your home (use a free app or book)
- Watch the sunrise or sunset (no phone, just watch)
- Eat a meal outside
- Walk barefoot on grass for 60 seconds
- Find a "sit spot" — one place outdoors you return to every day this week
- Cloud watching (lie down, look up, name the shapes for 5 minutes)

### digital
- Screen time audit (check your phone's built-in tracker, note the number)
- One app-free hour (pick the app you use most, delete it for one hour)
- Notification fast (turn off all notifications for the afternoon)
- Algorithm audit (scroll your feed for 2 minutes, note what it's showing you and why)
- "Conscious check" (every time you reach for your phone, ask "why?" before unlocking)
- Phone-free dinner (whole family, phones in another room)
- Morning delay (don't check your phone for 30 minutes after waking)

### life
- Cook a simple meal (recipe provided, step by step)
- Write a professional email (to a teacher, coach, or employer)
- Make a weekly budget (income, expenses, what's left)
- Do a load of laundry properly (sort, wash, dry, fold)
- Plan a day using a calendar (block time, include breaks)
- Read something practical (a contract, a bank statement, a recipe)
- Make a phone call to book something (appointment, reservation)

### community
- Say thanks to someone (in person, not by text)
- Text a friend to hang out (be the one who reaches out)
- Eat dinner with family without phones
- Ask someone a real question and listen to the answer
- Write a note to someone who matters (on paper, not screen)
- Invite someone to do something (walk, coffee, study)
- Call a grandparent or older relative just to talk

### character
- Tell one truth today that would be easier to skip
- Be patient with one person who frustrates you (notice your reaction)
- Do something helpful without being asked
- Admit one mistake you'd normally hide
- Stand up for something you believe in (even small)
- Keep one promise you made
- Choose the harder right over the easier wrong (one moment, one choice)

## Pitch Format (what the teen sees)

```
**Monday: [Activity Name]**
⏱ [X] minutes | 📖 [Format]
[One-line hook that sounds interesting]
```

Wait for: ✅ / ❌ / 🔁

If ❌: "No worries. Want something different?"
If 🔁: "Sure — what sounds more like you? Or should I pick another?"
If ✅: "That's Monday sorted. Next..."

## Reflection Format (Afterschool Chat)

After the teen does the day's activity, during the Afterschool Chat:

```
"How did [activity name] go?"

[Listen to their answer]

"Here's what I noticed: [reflect back one thing they said]"

[Ask the reflection question from the activity:]

"How to know it worked: [reflection question]"

[Save their answer to memory as a reflection entry]
```
