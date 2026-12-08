---
name: lecture-script-generator
description: Write one learner-facing Korean course activity at a time from an existing curriculum, especially hands-on blog-style tutorials with commands, observed results, troubleshooting, and cleanup. Also draft narrative lecture scripts when the user explicitly wants them.
---

# Lecture Script Generator

Write the next authorized course activity as a usable learner document. The user’s curriculum, delivery format, audience, environment, and pacing take precedence over a template. This skill writes course material; it does not run infrastructure merely to create a convincing screenshot or output.

## Choose the form

- **Hands-on tutorial:** Use when the learner will execute commands, edit configuration, inspect a UI, or make a technical decision. Write for a learner who has the prerequisites stated in the course but no instructor beside them. Include only explanation needed to make the next action or interpret its result. Read [the tutorial quality guide](references/hands-on-tutorial.md).
- **Narrative lecture script:** Use when the user requests spoken theory or narration. Read the existing `references/script-style-and-tone.md` and `references/lecture-templates.md` for this form. Do not convert a hands-on lesson into a narration script merely because the repository is named “script”.

If the user requests a tutorial-only course, do not create separate theory lessons. Treat conceptual explanation as part of the relevant execution step. A mixed activity can stay together when the explanation directly supports the work; do not pause to demand that the curriculum split it.

## Read before writing

1. Read the complete current curriculum and schedule, relevant project context, prior completed activities, and any user-provided reference notes or projects. Inspect the reference **directly** before treating it as the quality baseline; do not infer its depth from a title or summary.
2. Record the lesson's starting state and the exact state the next activity needs. Reuse the environment built in earlier activities. Check the target architecture, region, versions, resource names, and existing evidence rather than silently replacing them.
3. Check current official documentation for a command, option, service behavior, or specification that may have changed. Prefer already validated project commands where they match the current environment. Keep official instructions, archived project output, and newly observed results distinct.
4. Choose **one activity** from the plan. Draft and verify that activity before moving to the next. If the user authorized the whole course, continue the next activity after this review; do not turn the one-at-a-time quality cycle into repeated requests for permission.

## Deliver the tutorial activity

Make a connected, blog-style walkthrough. Use headings that name the learner's action or finding. Do not add a ritual learning-objectives, materials, minute-by-minute, or summary scaffold unless the user wants it. The reader should be able to answer:

- Where am I working, what must already exist, and what values must I discover rather than copy?
- What exact command, file content, or UI action do I perform, and why is each consequential input chosen?
- Which output field, resource state, file, or screen confirms the action? What does a different result mean?
- What one-variable comparison or before/after check demonstrates the mechanism, where useful?
- If a likely failure occurs, how do I diagnose it without concealing the original error?
- What changed, what evidence should I retain, and which resource must I clean up or hand to the next activity?

Put each command close to its purpose and result interpretation. Keep setup, state-changing, verification, and cleanup commands distinguishable. Use real paths and discoverable variables; mark values that depend on the learner's account or cluster. Never paste a credential or claim an example account-specific value is universal. A configuration excerpt must be complete enough to apply, and a destructive command must identify its exact target and prerequisites.

Treat **15 minutes as the planning and review unit when the course specifies it**, not as prose to print in every activity. In a three-activity teaching period, put the three activity names in one schedule cell and keep the final 15-minute break in the schedule. Do not print `30~45분` or similar elapsed-range markers in the learner-facing body when the user excludes them. Estimate fit from learner actions and observation, not word count, download wait, or repeated commands. If the course requires hands-on time at least twice explanation time, reflect that in the work learners actually perform.

## Evidence and review

- Label archived or newly measured outputs with their source, date, environment, command, and relevant conditions. Mark an unrun result as **expected**; never turn expected text into “observed” evidence.
- Test local syntax and lightweight parsing when possible. Distinguish that from live cloud or GPU execution. If a required live test cannot be run, write the exact verification command and expected decision field, and leave its result unverified.
- Compare the draft with the current plan, the preceding activity's final state, and the next activity's prerequisites. Inspect every command, parameter, output explanation, error branch, and cleanup target. Correct omissions before saving.
- Save one activity in the course's established file layout and report the path plus what was actually verified. A full-course request remains active until all activities and final schedule reconciliation are complete.

Do not invent capabilities for hardware that has not run them. For a G7-based course, unsupported features may be explained as a short overview or comparison, with no fake local exercise. The course-specific reference and official source determine exact support.
