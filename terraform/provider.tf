# provider.tf
provider "proxmox" {
  # Endpoint and API token come from the environment:
  # PROXMOX_VE_ENDPOINT and PROXMOX_VE_API_TOKEN (~/.config/homelab/proxmox.env)
  insecure = true # Proxmox uses a self-signed certificate in this lab
}
