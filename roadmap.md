# Roadmap

- In review â€” Backend-free Terraform adapter preview.
- Review provider and lock policy before enabling a consumer route.
- Verify compatibility with Core and obtain publication approval before making a major ref available.

Core candidate · Set reviewed-example to true. Require the single, byte-identical provider-free main.tf from examples/basic/infra before init. Keep generic provider and module support out of this route. CI exercises both modes.

- Release flow in use: pull requests and tags are created by Core `flow.yml`.
