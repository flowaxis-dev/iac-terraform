# Engineering checkpoint

## 2026-12-19

Initial preview on feature/offline-adapter for release/0.1.0. Two tests preserve a qualified digest and reject a mutable reference. See the [PR and checks](https://github.com/flowaxis-dev/iac-terraform/pulls?q=is%3Apr+head%3Afeature%2Foffline-adapter) for the reviewed revision. Review provider and lock policy before enabling a consumer route. No live operations.

Core candidate · Set reviewed-example to true. Require the single, byte-identical provider-free main.tf from examples/basic/infra before init. Keep generic provider and module support out of this route. CI exercises both modes.

## 2026-12-26 Â· Core pin

The Core reusable workflows in this repository are pinned to the commit of v2.1.0, `f1f4c97c6bd4cab9e2c6f4884ad33e305330a731`. Verified by the pull request checks only. No cloud qualification.

## 2026-12-26 Â· Release flow

`release-flow.yml` calls the flow of Core `v2.1.0`: it opens the pull requests from a change to `release/X.Y.Z` and from there to `main`, and the merge into `main` creates the tag. People only merge. The first tag of the flow in this repository is `v1.0.1`. No library code changed.

## 2026-12-29 · GitHub App in the release flow

`release-flow.yml` and the review check use Core `v3.0.0`. The pull requests of the flow are opened with a token of the GitHub App in `FLOW_APP_CLIENT_ID` and `FLOW_APP_PRIVATE_KEY` instead of `FLOW_TOKEN`, so their checks start without a click. Without the App the run fails and says what is missing. The tag still uses `GITHUB_TOKEN`.
