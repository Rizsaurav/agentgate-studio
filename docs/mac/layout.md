# Layout and MVC

| Layer      | Where                              | What                                                                                                         |
| ---------- | ---------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| Model      | `AgentGateCore` library            | Planning, install, repair, tool-call rules, goals, storage. Never imports SwiftUI. Mostly structs and enums. |
| Controller | `AppModel`, `CIModel`              | `@Observable @MainActor`. Own long-running work, publish state views read but do not write.                  |
| View       | SwiftUI files in `AgentGateStudio` | Render state, send gestures. No business logic.                                                              |

Flow: a button calls a controller method, the controller calls the Model, events come back, and Observation re-renders only the views that read the changed property. `AppModel.route` picks the page.

Because the Model has no UI dependency, its rules are unit-tested without a window.

**Source:** [Package.swift](../../mac/Package.swift), [AppModel.swift](../../mac/Sources/AgentGateStudio/AppModel.swift), [CIPage.swift](../../mac/Sources/AgentGateStudio/CIPage.swift), [Shell.swift](../../mac/Sources/AgentGateStudio/Shell.swift)
