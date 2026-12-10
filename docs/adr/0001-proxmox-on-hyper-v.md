# 0001. Run Proxmox VE as a Hyper-V VM on my workstation

- Status: accepted
- Date: 2026-12-10

## Context

I want a Kubernetes lab on Proxmox VE, like a small on-premises setup.
I have one PC (Intel Core i5-13500, 32 GB RAM, one SSD with one partition)
and no budget for extra hardware right now. Windows stays my daily
system (for now).

## Decision

I run Proxmox VE as a Gen 2 Hyper-V VM with nested virtualization,
16 GB of static memory and a 150 GB dynamic disk. It is connected to my
home network through an external virtual switch.

## Alternatives considered

- Mini PC or second SSD: best isolation, but costs money I dont want to spend yet. Is on my TODO list and a small Mini PC will probably be used in the next few weeks.
- vServer: too small and the lab would be reachable from the internet.
- Kubernetes in Docker (k3d, kind): fast, but no Proxmox, no real VMs and no realistic failures.
- Managed Kubernetes in the cloud: monthly costs $and$ the VM layer is hidden from me.

## Consequences

- No extra cost. The whole lab is a file on C: and easy to delete.
- RAM is shared with Windows, so the lab runs when I need it, not 24/7.
- Nested virtualization adds overhead. Some failures, for example a power cut, can only be simulated.
- If I buy dedicated hardware later, the Terraform and Ansible code stays the same. Only the Proxmox host moves.
