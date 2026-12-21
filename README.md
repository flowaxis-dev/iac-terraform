# Backend-free Terraform adapter preview

The candidate validates a provider-free example with Terraform 1.13.5. Run only on a disposable runner with no cloud identity. The checked-in Terraform tests use plan mode with local values only. No state backend, provider, credentials, real infrastructure is included.

```sh
cd examples/basic/infra && terraform init -backend=false -lockfile=readonly && terraform validate && terraform test
```

Two tests preserve a qualified digest and reject a mutable reference. See [progress](docs/progress.md) and [roadmap](roadmap.md).
The local composite action expects Linux, Bash, jq and Terraform 1.13.5 on PATH. Its directory input defaults to infra. The guard rejects links, stale providers and state. A backend-free init can still fetch modules or providers from other inputs.

Core candidate · Set reviewed-example to true. Require the single, byte-identical provider-free main.tf from examples/basic/infra before init. Keep generic provider and module support out of this route. CI exercises both modes.
