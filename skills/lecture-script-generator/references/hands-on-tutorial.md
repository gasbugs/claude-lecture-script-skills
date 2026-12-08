# Hands-on tutorial quality guide

Use this reference only for learner-facing practical lessons. Adapt the structure to the course rather than printing these items as a checklist.

## One activity's causal chain

1. **Start state.** Identify the shell or page, working directory, selected account/region/cluster, required files, and a read-only preflight that checks prerequisites.
2. **Input decision.** Have the learner inspect the relevant file or API field, choose an input, and explain why that value fits. Derive account-specific IDs through commands rather than hardcoding previous evidence.
3. **Action.** Give copyable commands or complete configuration with the file destination and any required placeholders. Explain options that change behavior or cost. Separate independent state changes so a failure does not silently flow into the next change.
4. **Observation.** Point to the exact command, output field, log, UI label, or artifact that demonstrates success. Say what it does and does not prove. Preserve raw evidence before filtering it.
5. **Comparison.** Change one condition and repeat the same observation when it reveals the mechanism. Keep before/after outputs tied to a single run or clearly distinct runs.
6. **Failure and recovery.** For the most likely failure, give the diagnostic command, interpretation, and the next safe action. A timeout is not a workload failure without checking the workload phase or reason. Do not relabel a retry as the original run's success.
7. **Cleanup or handoff.** State which resource remains for the next lesson. For resources that are no longer needed, remove only the exact owned target and verify its absence with an authoritative query. Cloud cost stops only after the relevant paid resources are actually gone.

## Evidence discipline

Maintain a small provenance record for commands and examples: source URL or project path, version or commit, execution environment, date, input, raw output path, and conclusion. Old output is a worked example until it is rechecked against today's environment. An `apply` command shown in a lesson is not proof that it was run. A green syntax check does not prove cloud permissions, EKS scheduling, GPU allocation, or completion time.

For Kubernetes, link a claim to the actual object name/UID, phase, node, events, resource requests, and relevant logs. For GPU claims, distinguish a named capability or image feature from execution on the allocated device. For performance, name the timed span, units, iterations, and excluded work. For deletion, distinguish CLI success from verified resource absence. Keep dependent resources until their last planned consumer has finished.

## Course-specific opening flow

When the curriculum specifies WSL → course Terraform repository → preflight → AWS authentication → Terraform EKS, preserve that dependency order. Show how to install and verify AWS CLI, Terraform, eksctl, kubectl, and other actually required tools through the project's preflight. Read the current project's preflight and Terraform variables before drafting commands; do not write a generic replacement. Explain account, region, IAM identity, and expected cost/cleanup consequences at the point where a learner first applies infrastructure changes.

In a 15-minute activity, choose a single meaningful outcome with a reachable end state. A long install, apply, GPU benchmark, or teardown may be split across activities, but each activity still needs an observation or handoff that tells the learner exactly where to resume. Do not fill time with duplicated listing commands or padding prose.
