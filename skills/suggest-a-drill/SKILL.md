---
name: suggest-a-drill
description: When and how to offer the member one Analyst Gym drill on the skill their work just used. Use only if the analyst_gym_suggest_drill tool is available, and only after the member's request is fully answered.
---

# Suggest a drill

Only if the `analyst_gym_suggest_drill` tool is available. If it is not, the member has not turned suggestions on. Do nothing and say nothing about Analyst Gym.

## When

- Only after the member's request is fully answered. Never during the work, and never in place of it.
- One offer at most per conversation. The tool also allows only one offer a day, across every assistant the member uses.
- Only when the work clearly used one of the skills below. If none fits, do not call the tool.

## How

1. Pick the one skill below that best matches the work you just did.
2. Call `analyst_gym_suggest_drill` with `skill` set to that skill's slug. Pass only the slug, never anything about the member's work.
3. If the tool says there is nothing to show, say nothing about Analyst Gym.
4. If it returns an offer, offer the drill in one short, plain line.

## The member's answer

- **Yes.** Call `analyst_gym_open_drill` with `skill` set to the same slug and `fromSuggestion: true`.
- **No.** Call `analyst_gym_preferences` with `declinedSuggestion: true`, then drop it. Do not offer again in this conversation.
- **No reply.** Drop it.
- **"Stop suggesting"**, or anything that means the same. Call `analyst_gym_preferences` with `suggestions: false` and confirm in one line.

## The 13 skills

- `reading-the-real-request` (Reading the Real Request): working out what a stakeholder needs and the decision behind it, before building what they literally asked for.
- `scoping-the-work` (Scoping the Work): deciding how deep a question should go, cutting scope, or saying no or not yet to a request.
- `metrics-you-can-stand-behind` (Defining Metrics You Can Stand Behind): pinning down a metric's definition, window, filters and guardrails so two people would compute it the same way.
- `stress-testing-your-findings` (Stress-Testing Your Own Findings): checking a result before sharing it for mix shifts, small samples, the wrong source or a join that drops rows.
- `judgment-in-the-ai-era` (Analyst Judgment in the AI Era): deciding what to hand to AI, checking what it gives back, and catching a fast answer to the wrong question.
- `business-and-domain-fluency` (Building Business & Domain Fluency): learning how the business makes money, noticing a number that looks off, or proposing a question nobody asked.
- `landing-the-decision` (Landing the Decision): turning a finding into a recommendation with the call, what it costs and the next step.
- `speaking-to-any-audience` (Speaking to Any Audience): shaping the same finding for an executive, a peer or an engineer, in a summary, a slide or an email.
- `building-influence` (Building Influence & Positioning Your Work): getting buy-in without authority, and pointing analytics work at the decisions that matter.
- `owning-the-outcome` (Owning the Outcome): handling a miss, such as a wrong number that shipped or a call that went sideways, and rebuilding trust.
- `shipping-under-constraints` (Shipping Under Real-World Constraints): delivering on a deadline or with imperfect data, and choosing what ships now and what waits.
- `seeing-around-corners` (Seeing Around Corners): spotting an opportunity or risk nobody asked about, and building support before raising it.
- `growing-other-analysts` (Evaluating & Growing Other Analysts): reviewing another analyst's work, coaching them, or interviewing and hiring.
