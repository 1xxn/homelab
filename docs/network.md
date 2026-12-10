| What | Value |
|---|---|
| Home network | 192.168.178.0/24 (FRITZ!Box) |
| Gateway and DNS | 192.168.178.1 |
| DHCP range of the FRITZ!Box | 192.168.178.20 – 192.168.178.200 |
| Windows host | 192.168.178.20 (DHCP) |
| Proxmox VE (`pve.home.arpa`) | 192.168.178.210 |
| k3s-server | 192.168.178.211 |
| k3s-agent-1 | 192.168.178.212 |
| k3s-agent-2 | 192.168.178.213 |
| Pod network (k3s default) | 10.42.0.0/16 |
| Service network (k3s default) | 10.43.0.0/16 |

## Names

The `home.arpa` domain is reserved for home networks.
Names resolve through the hosts file on Windows:

| Name | IP |
|---|---|
| podinfo.home.arpa | 192.168.178.211 |
| argocd.home.arpa | 192.168.178.211 |
| grafana.home.arpa | 192.168.178.211 |
