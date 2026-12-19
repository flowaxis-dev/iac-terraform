run "preserve_digest" {
  command = plan
  variables {
    artifact_digest = join("", [for i in range(64) : "a"])
  }
  assert {
    condition     = output.artifact_digest == join("", [for i in range(64) : "a"])
    error_message = "Digest changed."
  }
}

run "reject_mutable_ref" {
  command = plan
  variables {
    artifact_digest = "latest"
  }
  expect_failures = [var.artifact_digest]
}
