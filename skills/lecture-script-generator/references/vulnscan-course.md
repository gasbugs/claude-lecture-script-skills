# `vulnscan-monorepo` course profile

Read this only when authoring the user's AI-assisted OSS vulnerability research course. The current checkout is authoritative; do not assume this snapshot stays current.

## Find the course

- Plan: `docs/lecture-35h-2026-v2/plan.md`; course context: its adjacent `lecture-context.md`.
- Current teaching material: `docs/lecture-35h-2026-v2/v3/modules/`. The older `modules/` tree is historical material, not a replacement for `v3`.
- The course is eight days with 42 hours of instruction. It moves from AI/CWE and ChatGPT/Daybreak through Git, project memory and approval harnesses, local Compose/Juice Shop tutorial, NVD/GHSA reading skills, Trivy/Semgrep CE/ZAP, ten public OSS CWE labs, isolated PentAGI comparison, disclosure, Chainlit seven-gate repetition, sibling patterns, and conditional remediation.
- The requested Notion destination is the user's own course page: `https://app.notion.com/p/430b4138eb8880dfb757de27bf41813e`. Do not publish to another course's page.

## What a lab must distinguish

- **Practice vs discovery:** Juice Shop is an intentionally vulnerable tutorial; the ten CWE labs reproduce public N-day cases with fixed vulnerable and patched versions. Neither is a newly discovered zero-day. A real OSS candidate stays `HOLD` until its version, reachability, controls, original output, and public identity are checked.
- **Scope and approval:** Students write a plan for each attack test. A human reviews target, method, effect, limit, stop condition, and recovery before that task runs. A plan or approval for one target never applies to all subsequent tasks. Use isolated local targets and synthetic data for executable lessons.
- **Controls and proof:** Use normal, candidate, and negative requests or inputs; then apply the same check to vulnerable and fixed versions when available. HTTP status alone, a scanner alert, or AI prose does not prove impact. Preserve response body, state, logs, ASan or parser output as appropriate.
- **Status:** The plan records strong technical rehearsal for ten Compose labs and selected tools, plus PentAGI and Chainlit local runs. It also records unverified student account access and human completion time. Copy the actual current status and evidence link; do not promote technical rehearsal to student-ready success.

## Lesson progression and publication

Follow the current plan's module and activity order. Do not import SAT, EKS, GPU, AWS, or unrelated examples into this course. Give each 15-minute internal activity a reachable outcome, but omit internal time-range labels from student-facing prose. Preserve the course's existing 8-day timetable; do not impose a 24-period hourly grid from another project. Publish only to the authorized course page and its topic pages, preserving unrelated content and verifying the written result.
