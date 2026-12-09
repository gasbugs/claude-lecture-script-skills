# Hands-on tutorial guidance

Use this when the learner should perform an action. The source course decides the topic, tools, duration, and destination. A reference lesson can set the **depth of explanation**, not the operational steps.

## One learner action and its proof

For each action, write a short causal chain in natural prose:

1. **Starting state:** the exact shell or screen, directory, version, account, target, sample data, and permission needed.
2. **Decision and input:** where the learner gets a variable, file, ID, or test input; why this input tests the intended boundary.
3. **Action:** a command or configuration that can be copied after placeholders are supplied. Put it next to the explanation of what it changes.
4. **Observation:** the command, response field, log line, status, state change, or artifact that shows what happened. Preserve raw evidence before summary.
5. **Interpretation:** what the observation establishes and what remains unproven. Attribute old outputs to their actual run, never to a new student's run.
6. **Comparison:** use the same input and observation method for before/after, vulnerable/patched, or normal/candidate/negative paths. Name the changed condition.
7. **Recovery and handoff:** diagnose likely failure with a specific check; reset only the owned practice resource; retain the evidence and environment needed next.

The WSL `sat-local-training` reference illustrates this level of detail: a source file and line are connected to an input path, the running job's configuration and log are inspected, and before/after results share a test identity and hash. Its SAT domain, Object Storage commands, and training parameters are **not** a template for another course.

## Evidence labels

Use explicit language for `실측` (a run with identified environment and raw output), `예상` (what a learner should see), `모의` (instructor-created input or scenario), and `미확인` (not yet tested). Note version, source commit, relevant configuration, and time when they affect reproducibility. A cited advisory describes an upstream issue; it does not prove the learner's local version is affected. A scanner alert identifies a place to inspect; it is not an exploit result.

When a step depends on previous work, reference the actual saved artifact or command output instead of saying “use the value from earlier” without a location. If the previous run failed, provide a recovery path rather than pretending the next activity starts from success.

## Scope of a short activity

Aim for one observable outcome. Keep lengthy installation, image download, native build, scan, or human approval waiting out of the claimed hands-on time unless measured. A long operation may begin in one activity and be verified in the next, provided the checkpoint, process state, and next safe action are explicit. Keep detailed troubleshooting and alternatives available without making every learner execute every branch.

Avoid standalone theory chapters inside practical notes. Explain a concept at the input or output where it changes a decision. Do not use internal time-window labels in the student body when the user has asked to keep them out.
