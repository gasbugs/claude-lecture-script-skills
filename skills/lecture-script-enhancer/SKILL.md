---
name: lecture-script-enhancer
description: Revise an existing Korean lesson for a real learner or instructor. Use for a weak practical tutorial that needs executable steps and evidence, or for a theory script that needs natural narration; preserve the course's actual plan and verified results.
---

# Lecture Script Enhancer

Improve the **existing** activity without changing the course it belongs to. Read the relevant plan, preceding and following activity, original source files, and available execution evidence. Identify the output mode from the user's request; do not convert a student tutorial into a TTS script or a theory script into a lab by default.

## Practical tutorial mode

When the generator is installed beside this skill, its [hands-on guidance](../lecture-script-generator/references/hands-on-tutorial.md) and, for the user's vulnerability research course, its [course profile](../lecture-script-generator/references/vulnscan-course.md) add useful context. This skill's checklist below also works on its own.

Revise one activity at a time:

1. Check that the activity has one learner outcome and the necessary starting state. Connect its input, command or UI action, observation, interpretation, likely failure, recovery, and handoff. Add missing links to the exact code, advisory, version, or log used.
2. Preserve tested commands, exact outputs, version and run identity. Correct a command only after verifying the actual source or execution path. Keep `실측`, `예상`, `모의`, and `미확인` explicit; do not rewrite an old rehearsal as a new student's result.
3. Remove schedule prose, repeated objectives, unsupported success claims, and duplicated command blocks. Retain useful troubleshooting as a conditional branch. Keep the student path readable and copyable; do not pad it to a character target.
4. Where a claim depends on a security boundary, compare normal/candidate/negative inputs and vulnerable/fixed versions as available. A scanner warning or AI summary is a lead, not a local exploit or impact verdict. Preserve task-specific scope and human review before any active test.
5. Inspect the saved lesson after the edit. Check headings, code fences, links, raw evidence references, cleanup command scope, and continuity with the next activity. Report what is observed and what still needs a human pilot.

An authorized full-course task can proceed to the next activity after each review. Do not ask for a new “continue” instruction after every unit unless the user requested a checkpoint. Do not expose internal 15-minute segmentation labels in student-facing prose when the course asks to hide them.

## Narrated theory mode

Use the package's [normalization rules](references/normalization-rules.md), [instructor phrasing](references/instructor-line-catalog.md), and [expansion strategies](references/expansion-strategies.md) when the user actually wants a spoken script. Preserve the original learning objective and factual limits. Natural transitions and examples should clarify a point; arbitrary word counts, forced analogies, repeated Q&A, and conversational filler are not evidence of teaching quality.

## Boundaries

- Do not substitute another course's infrastructure, lab, or publishing destination because it is a useful writing example.
- Do not invent a test run, approval, zero-day finding, patch, student completion time, or external disclosure.
- Keep existing user content outside the requested activity intact. If a source is inaccessible or a command cannot be verified, mark that step unverified and explain the required check instead of silently changing it.
- Follow the user's requested file or external destination. Save and verify any requested Notion or other connected artifact with that connection's workflow; this skill does not itself authorize publication.
