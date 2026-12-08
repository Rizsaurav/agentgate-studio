# Repair

Every install goes through `RepairRunner`, so first attempts and retries take the same path.

When a step fails:

1. The failure is classified.
2. A `RepairAssistant` (the supervising agent, DeepSeek V4.1 Flash via OpenRouter) proposes fixes. Without one, fixed rules apply.
3. Fixes must come from the closed `RepairOperation` list of ten: retry download, lower quantization, reduce context, set context, set quantization, restart runtime, use mirror, free disk, run a command (checked by the tool rules, then approved), cancel and clean up.
4. `Autonomy` (careful, balanced, hands-off) decides which fixes need the user's yes.
5. Each applied fix is written to the `AuditLog`, then the install retries.

Limits: at most 3 operations per proposal, 8 per install.

**Source:** [RepairRunner.swift](../../mac/Sources/AgentGateCore/RepairRunner.swift), [Repair.swift](../../mac/Sources/AgentGateCore/Repair.swift), [AgentAssistant.swift](../../mac/Sources/AgentGateCore/AgentAssistant.swift)
