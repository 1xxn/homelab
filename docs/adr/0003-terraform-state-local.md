# 0003. Local Terraform state

- Status: accepted
- Date: 2026-12-11

## Context

Single person, single homelab. Proxmox uses `insecure = true` because of its self-signed local certificate.

## Decision

Keep `terraform.tfstate` local and gitignored.

## Alternatives considered

- HCP Terraform: Overkill for a tiny homelab.
- S3: Extra service we dont necessarily need.
- Git: Never, contains secrets and creates noisy diff.

## Consequences

No state locking, back up the state file manually or recover via `terraform import` if lost.
