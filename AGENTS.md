# Engineering instructions

Read roadmap.md and docs/progress.md before changes. Keep this preview optional and offline. Use only synthetic data and disposable test runners. Use development branches, PRs into release/X.Y.Z and manual promotion. Preserve review checks and do not change administration or publish without authorization. Record validation and limitations.

Core candidate · Set reviewed-example to true. Require the single, byte-identical provider-free main.tf from examples/basic/infra before init. Keep generic provider and module support out of this route. CI exercises both modes.
