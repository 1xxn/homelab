# 0002. Use an external Hyper-V virtual switch for the lab network

- Status: accepted
- Date: 2026-12-10

## Context

The VMs need internet access and must be reachable from both WSL and the browser on my Windows host.

## Decision

I connect the lab VMs to my home network using an external virtual switch in Hyper-V.

## Alternatives considered

- Hyper-V Default Switch: uses NAT, assigns changing addresses and is not reachable from the home network.
- Internal virtual switch with custom NAT: requires extra configuration
  on Windows.

## Consequences

- The lab sits directly in the home network.
- MAC spoofing must be enabled on the virtual network adapter.
- Static IP addresses must stay outside the FRITZ!Box DHCP range.
