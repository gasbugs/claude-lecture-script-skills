---
name: lecture-script-enhancer
description: Review and deepen an existing Korean course activity, practical tutorial, or narrative lecture script. Repair missing learner actions, output interpretation, comparisons, troubleshooting, cleanup, or spoken flow without changing verified commands and results.
---

# Lecture Script Enhancer

Improve **one existing activity at a time** against the current curriculum and the user's reference material. Preserve the intended exercise and its evidence. This skill edits writing; it cannot promote an expected result, mock output, syntax check, or archived run into a live verification.

## Choose the review standard

- **Practical tutorial:** Read the generator's [hands-on quality guide](../lecture-script-generator/references/hands-on-tutorial.md). Improve the actual learner path: prerequisites, source file and relevant line or field, input choice, command, observed result, interpretation, before/after or one-variable comparison, failure branch, and cleanup or handoff. Remove prose that repeats a command without helping a decision. Do not create a separate theory chapter when the user wants practice-only material.
- **Narrative script:** When the user explicitly wants a spoken theoretical lesson, use `references/normalization-rules.md` and `references/expansion-strategies.md` for natural narration. Those references do not set minimum word counts, voice, or TTS requirements for a practical tutorial.

Read the entire target activity, the preceding and following activity state, the applicable plan, and any user-provided exemplar **before editing**. If an example project such as `sat-local-training` is named, inspect representative files directly and carry over its level of causal explanation, not its domain-specific commands, credentials, or results.

## Practical review loop

1. Trace each consequential claim to an exact source path, version or commit, command, and output field. Identify whether the output is newly observed, archived, expected, or unverified. Keep raw output or its cited artifact linked to the same run ID, object identity, or hash where that matters.
2. Run or inspect the commands where authorized and practical. Verify syntax with the actual parser for shell, Terraform, YAML, JSON, jq, or query language used. A local parser check is not a substitute for AWS authentication, EKS deployment, GPU allocation, or a real cleanup observation.
3. Make the learner do the work: inspect a source/configuration field, choose a value, execute, read the exact result, compare a changed condition, and record what it proves. Add an error diagnostic with a safe next step for likely failure. Name the cleanup command and verify its scope and result when the activity owns resources.
4. Keep the activity within its planned teaching unit through a coherent outcome, not a word count. For courses with three 15-minute activities per period, review each activity separately; keep time ranges and the final break in the schedule, not the learner body, when the user requests that layout. If practical work must take twice as much teaching time as explanation, assess the learner's actual actions rather than code-block count.
5. Re-read the improved activity as a first-time learner. Check the starting state, every prerequisite carried from previous work, the exact observation to look for, the next activity's starting state, and the recovery path. Save the reviewed activity, then continue to the next when the user has authorized the whole course.

Do not rewrite a correct command merely to match style, fabricate missing output, alter an observed value, silently change a resource name or region, or issue live cloud changes solely to fill a prose gap. When evidence is absent, preserve an explicit unverified state and provide the verification method.

For a course that publishes to Notion, compare the local reviewed activity and the published page after upload: title, code fences, output labels, links, order, page hierarchy, and the requested page width. A successful API response alone does not prove a faithful publication. Publication is handled by the relevant publishing workflow, not by this skill itself.
