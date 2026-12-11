# variables.tf
variable "proxmox_node" {
  description = "Name of the Proxmox node"
  type        = string
  default     = "pve"
}

variable "gateway" {
  description = "Default gateway and DNS server for the VMs"
  type        = string
  default     = "192.168.178.1"
}

variable "ssh_public_key_path" {
  description = "Public SSH key that may log in as user ubuntu"
  type        = string
  default     = "~/.ssh/homelab.pub"
}

variable "nodes" {
  description = "k3s VMs, keyed by VM name"
  type = map(object({
    vm_id  = number
    role   = string # "server" or "agent"
    ip     = string # without prefix length, e.g. 192.168.178.211
    cores  = number
    memory = number # MB
    disk   = number # GB
  }))
}
