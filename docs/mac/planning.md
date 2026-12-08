# Hardware and model planning

1. `HardwareProbe` measures the Mac at run time: chip, memory, CPU cores, Metal's GPU working-set limit, free disk. Nothing is hard-coded per machine.
2. `MemoryBudget` gives the bytes one model may use: memory minus a system reserve, capped at the GPU limit, minus a harness reserve.
3. `ModelPlanner` sizes each model as weights + KV cache + overhead. It tries contexts 32K, 16K, 8K and the best quantization that fits.
4. Tiers pick the first candidate that fits their share of the budget: Fast 50%, Balanced 75%, Smart 100%.

The catalog (13 models) is fixed on purpose; the plan adapts to the hardware. New models need `scripts/build_catalog.py` and an app update.

**Source:** [HardwareProbe.swift](../../mac/Sources/AgentGateCore/HardwareProbe.swift), [MemoryBudget.swift](../../mac/Sources/AgentGateCore/MemoryBudget.swift), [ModelPlanner.swift](../../mac/Sources/AgentGateCore/ModelPlanner.swift), [Catalog.swift](../../mac/Sources/AgentGateCore/Catalog.swift), [catalog.json](../../mac/Sources/AgentGateCore/Resources/catalog.json)
