# Build and tests

```sh
cd mac
./scripts/build_app.sh              # fetch engine + harness, release build, dist/AGENTGATE Studio.app
open "dist/AGENTGATE Studio.app"
swift test                          # unit tests
```

- Needs Apple Silicon and macOS 14+. The app is ad-hoc signed; right-click, Open on first launch.
- `swift run AgentGateStudio` starts without the bundled engine; use the built app for real runs.
- Tests use Swift Testing, in `Tests/AgentGateCoreTests`. `TestHTTPServer` cuts, stalls and corrupts downloads on purpose; fixtures replay recorded agent streams.
- CI runs the Mac build and tests on every push.

**Source:** [build_app.sh](../../mac/scripts/build_app.sh), [fetch_runtime.sh](../../mac/scripts/fetch_runtime.sh), [fetch_opencode.sh](../../mac/scripts/fetch_opencode.sh), [Tests](../../mac/Tests/AgentGateCoreTests)
