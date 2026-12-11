# outputs.tf
output "ansible_inventory" {
  description = "Ansible inventory in YAML, generated from var.nodes"
  value = yamlencode({
    all = {
      children = {
        server = {
          hosts = { for name, n in var.nodes : name => { ansible_host = n.ip } if n.role == "server" }
        }
        agent = {
          hosts = { for name, n in var.nodes : name => { ansible_host = n.ip } if n.role == "agent" }
        }
      }
    }
  })
}
