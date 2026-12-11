# terraform.tfvars
nodes = {
  "k3s-server"  = { vm_id = 211, role = "server", ip = "192.168.178.211", cores = 2, memory = 4096, disk = 30 }
  "k3s-agent-1" = { vm_id = 212, role = "agent", ip = "192.168.178.212", cores = 2, memory = 3072, disk = 30 }
  "k3s-agent-2" = { vm_id = 213, role = "agent", ip = "192.168.178.213", cores = 2, memory = 3072, disk = 30 }
}
