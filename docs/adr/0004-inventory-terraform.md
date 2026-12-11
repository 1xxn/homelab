# 0004. Generate Ansible inventory from Terraform

- Status: accepted
- Date: 2026-12-11

## Context

VM names and IPs are already defined in Terraform.

## Decision

Generate `ansible/inventory.yaml` via `terraform output -raw ansible_inventory > ../ansible/inventory.yaml`

## Alternatives considered

- Manual inventory: Duplicates host data and extra toil.
- Proxmox dynamic inventory plugin: Extra dependencies necessary

## Consequences

`ansible/inventory.yaml` lives as a generated file inside the repo and must be regenerated whenever `nodes` is changed.
