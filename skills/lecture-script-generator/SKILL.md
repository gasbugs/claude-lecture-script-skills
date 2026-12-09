---
name: lecture-script-generator
description: Write one lesson or hands-on activity at a time from a course plan and its real project files. Use for Korean IT course scripts, lab tutorials, and student-facing lesson notes; follow the course's chosen format and destination.
---

# Lecture Script Generator

Write from the course that the user named. A different course may be a useful **quality example**, but its topic, infrastructure, sequence, commands, and publishing destination do not transfer to this course. Treat the current plan and verified project files as the authority for scope and order.

## Select the output mode

- **Hands-on tutorial:** The learner follows commands or UI steps. Put the necessary explanation next to each action. Read [hands-on tutorial guidance](references/hands-on-tutorial.md); for `vulnscan-monorepo`, also read its [course profile](references/vulnscan-course.md).
- **Narrated theory script:** The user asks for speech or video narration. Use [style and tone](references/script-style-and-tone.md) and the relevant [template](references/lecture-templates.md). Do not force this mode on a practical course.
- **Mixed activity:** If the plan combines a short explanation with execution, keep them together when that is the user's intended teaching unit. Do not halt merely because a plan says `이론·실습`.

Do not impose TTS, filming, emoji headings, a fixed word count, or a root-level `plan.md` on a course that uses another format. Preserve a course's established filenames, chapter structure, terminology, and official sources. Read `terms.json` when that course uses it; do not create one as a gate for a practical lesson.

## Ground one activity

1. Read the current plan **and** the immediately preceding and following activities. Resolve the actual lesson source, lab files, version pins, and evidence before writing. If a requested URL or local file is inaccessible, say so and use only material whose state can be checked.
2. Choose one meaningful learner outcome that fits the planned activity. Explain its start state and the exact file, shell, account, container, or authorized target. Carry forward values and resources from earlier activities instead of silently rebuilding them.
3. Give copyable commands or complete configuration where the learner needs them. Identify placeholders and their source. For each consequential command, show the observation that would prove the intended change and explain the output field or state transition.
4. Compare before/after or normal/candidate/negative controls when the mechanism depends on a contrast. Keep original requests, responses, logs, file hashes, versions, and environment identity connected to the same run. Label `실측`, `예상`, `모의`, and `미확인` correctly.
5. Include the likely failure branch and recovery or reset. Say what remains for the next activity and what is removed now. If a long install, build, or scan exceeds the activity, give the learner a checkpoint and a safe continuation path; do not claim an unmeasured duration is proven.
6. Review against the current plan and source files. Check commands, paths, versions, result interpretation, necessary citations, and whether the text is a student-usable tutorial rather than a schedule or checklist. Correct errors before publishing.

Create or revise **one activity, then inspect it** before the next. When the user has already authorized the whole course, continue the sequence without asking for permission after every activity. A user request to stop, narrow the work, or review an intermediate result takes priority. Follow the user's destination: local file, Notion page, or another requested artifact. External publication uses the available connection and its own verification workflow.

## Boundaries

- Do not turn a reference course's tools or cloud environment into requirements for the active course.
- Do not invent successful executions, a new zero-day, a student completion time, or a fixed output from a different version. A syntax check, tool warning, or AI summary is narrower evidence than an observed vulnerable path.
- When security testing is involved, retain the course's authorized scope and task-specific human review. A broad approval or an AI-generated plan does not authorize later targets or methods.
- Do not pad with repetitive prose, mandatory analogies, or an arbitrary minimum character count. The activity is complete when a learner can act, observe, interpret, recover, and hand off within its intended scope.

## Existing references

- [Workflow rules](references/workflow-rules.md) and [lecture templates](references/lecture-templates.md) describe the package's earlier narration and filming conventions. Use them only when the active course asks for that mode; the user's format and the current plan take precedence.
- [Style and tone](references/script-style-and-tone.md) contains optional Korean narration and pronunciation guidance.
