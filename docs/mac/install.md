# Install and download

`InstallPipeline` runs eight steps in order: hardware, compatibility, quantization, download, configure, load, test, ready. Each error is wrapped with its step.

Download:

- Public URL `https://huggingface.co/{repo}/resolve/main/{file}`. No account or token.
- Host can be overridden by a repair (`useMirror`) or `AGENTGATE_MODEL_HOST` (tests).
- Resumes with an HTTP `Range` header; 3 attempts; 120 s without data is a stall.
- SHA-256 of the file must match the catalog, or it is rejected.

The catalog's sizes and hashes come from the Hugging Face API at build time (`scripts/build_catalog.py`), not at run time.

**Source:** [InstallPipeline.swift](../../mac/Sources/AgentGateCore/InstallPipeline.swift), [Downloader.swift](../../mac/Sources/AgentGateCore/Downloader.swift), [ModelVerifier.swift](../../mac/Sources/AgentGateCore/ModelVerifier.swift), [build_catalog.py](../../mac/scripts/build_catalog.py)
