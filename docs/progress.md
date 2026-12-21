# Engineering checkpoint

## 2026-12-19

Initial preview on feature/offline-adapter for release/0.1.0. Two tests preserve a qualified digest and reject a mutable reference. See the [PR and checks](https://github.com/flowaxis-dev/iac-terraform/pulls?q=is%3Apr+head%3Afeature%2Foffline-adapter) for the reviewed revision. Review provider and lock policy before enabling a consumer route. No live operations.

Core candidate · Set reviewed-example to true. Require the single, byte-identical provider-free main.tf from examples/basic/infra before init. Keep generic provider and module support out of this route. CI exercises both modes.
