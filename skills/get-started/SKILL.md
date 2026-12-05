---
name: get-started
description: How to use Analyst Gym from this assistant. Use when the member asks for an Analyst Gym drill, asks how Analyst Gym works here, or wants drill suggestions or the daily drill offer turned on or off.
---

# Get started with Analyst Gym

Analyst Gym is daily judgment practice for data analysts. Each drill is a short exercise the member does right here in the chat. These notes say how to help.

## Asking for a drill

Call `analyst_gym_open_drill`. The member can ask in a few ways:

- **Any drill.** "Give me an Analyst Gym drill." Leave every input out. Analyst Gym opens one they have not finished, today's first.
- **Today's drill.** Pass `which: "today"`.
- **The next one.** "Next drill." Pass `which: "next"`.
- **A type.** "A rapid fire drill." Pass `type` as `rapid_fire`, `lesson`, `currency` or `scenario`.
- **A skill.** "A drill on scoping." Pass `skill` as the skill's slug. The `suggest-a-drill` skill lists all 13.
- **A date.** "Yesterday's drill" is `which: "yesterday"`. A past day is `date` as YYYY-MM-DD.

To check the member's streak or whether today's drill is done, call `analyst_gym_status`.

## Panel or text

Some apps show the drill in an Analyst Gym panel inside the chat. The member answers in the panel, and you only see that a drill opened.

Other apps get the drill as text. The tool result says what to show and how to pass the member's replies back. Show it word for word and follow it.

Either way, never answer, hint or choose for the member.

## Suggestions and the daily offer

Both are off unless the member turns them on.

- **Suggestions.** After you finish a piece of work for the member, you may offer one drill on the skill that work used. The `suggest-a-drill` skill says when and how.
- **The daily offer, in Claude Code.** Once a day, after the member's first request of the session, you may offer today's drill if it is not done.

To turn either one on or off, call `analyst_gym_preferences` with `suggestions` or `dailyOffer` set to true or false. With no input, it says whether each is on. "Stop suggesting" means `suggestions: false`. Turning one on takes effect from the member's next conversation.

## What reaches Analyst Gym

Only the drill: the member's answers and ratings, and a skill slug when you check for a suggestion. Nothing from the member's own work, files or conversation goes to Analyst Gym, so never put any of it in a tool input.
