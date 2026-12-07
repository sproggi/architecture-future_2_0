output "network_id" {
  description = "ID VPC-сети платформы данных."
  value       = yandex_vpc_network.main.id
}

output "subnet_ids" {
  description = "ID публичной и приватных подсетей."
  value = merge(
    { public = yandex_vpc_subnet.public.id },
    { for key, subnet in yandex_vpc_subnet.private : key => subnet.id }
  )
}

output "nat_gateway_id" {
  description = "ID NAT-шлюза для выхода приватных узлов в интернет."
  value       = yandex_vpc_gateway.nat.id
}

output "security_group_ids" {
  description = "ID security group для bastion и узлов данных."
  value = {
    bastion = yandex_vpc_security_group.bastion.id
    data    = yandex_vpc_security_group.data.id
  }
}

output "bastion_public_ip" {
  description = "Статический публичный IP bastion-хоста."
  value       = yandex_vpc_address.bastion.external_ipv4_address[0].address
}

output "bastion_ssh_command" {
  description = "Шаблон команды SSH на bastion. Подставьте путь к приватному ключу."
  value       = "ssh -i <path-to-private-key> ${var.ssh_user}@${yandex_vpc_address.bastion.external_ipv4_address[0].address}"
}

output "data_node_private_ips" {
  description = "Приватные IP узлов платформы данных."
  value       = { for key, node in yandex_compute_instance.data : key => node.network_interface[0].ip_address }
}

output "data_disk_ids" {
  description = "ID data-дисков узлов платформы данных."
  value       = { for key, disk in yandex_compute_disk.data : key => disk.id }
}

output "lakehouse_bucket" {
  description = "Имя созданного бакета lakehouse."
  value       = yandex_storage_bucket.lakehouse.bucket
}
