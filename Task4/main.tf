terraform {
  required_version = ">= 1.5.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.130.0, < 1.0.0"
    }
  }
}

provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_labels = merge(var.labels, {
    environment = var.environment
    managed_by  = "terraform"
  })

  data_nodes = { for node in var.data_nodes : node.name => node }

  instance_metadata = var.ssh_public_key == "" ? {} : {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }
}

resource "yandex_vpc_network" "main" {
  name        = "${local.name_prefix}-vpc"
  description = "VPC для доменной платформы данных"
  labels      = local.common_labels
}

resource "yandex_vpc_subnet" "public" {
  name           = "${local.name_prefix}-public-${var.public_subnet.zone}"
  description    = "Публичная подсеть для bastion-хоста"
  zone           = var.public_subnet.zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [var.public_subnet.cidr]
  labels         = merge(local.common_labels, { tier = "public" })
}

resource "yandex_vpc_subnet" "private" {
  for_each = var.private_subnets

  name           = "${local.name_prefix}-private-${each.key}"
  description    = "Приватная подсеть для узлов платформы данных"
  zone           = each.value.zone
  network_id     = yandex_vpc_network.main.id
  route_table_id = yandex_vpc_route_table.private.id
  v4_cidr_blocks = [each.value.cidr]
  labels         = merge(local.common_labels, { tier = "private", az = each.key })
}

resource "yandex_vpc_gateway" "nat" {
  name        = "${local.name_prefix}-nat"
  description = "Shared egress gateway для приватных подсетей"
  labels      = local.common_labels

  shared_egress_gateway {}
}

resource "yandex_vpc_route_table" "private" {
  name        = "${local.name_prefix}-private-rt"
  description = "Маршрут по умолчанию в NAT для приватных подсетей"
  network_id  = yandex_vpc_network.main.id
  labels      = local.common_labels

  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat.id
  }
}

resource "yandex_vpc_address" "bastion" {
  name        = "${local.name_prefix}-bastion-ip"
  description = "Статический публичный IP bastion-хоста"
  labels      = local.common_labels

  external_ipv4_address {
    zone_id = var.public_subnet.zone
  }
}

resource "yandex_vpc_security_group" "bastion" {
  name        = "${local.name_prefix}-sg-bastion"
  description = "Доступ к bastion только с административного CIDR"
  network_id  = yandex_vpc_network.main.id
  labels      = local.common_labels

  ingress {
    description    = "SSH с административного CIDR"
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = [var.admin_cidr]
  }

  egress {
    description    = "Разрешён весь исходящий трафик"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_vpc_security_group" "data" {
  name        = "${local.name_prefix}-sg-data"
  description = "Внутренний трафик узлов данных и SSH только с bastion"
  network_id  = yandex_vpc_network.main.id
  labels      = local.common_labels

  ingress {
    description    = "Трафик между узлами внутри VPC"
    protocol       = "ANY"
    v4_cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    description       = "SSH только с bastion"
    protocol          = "TCP"
    port              = 22
    security_group_id = yandex_vpc_security_group.bastion.id
  }

  egress {
    description    = "Исходящий трафик через NAT"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_compute_disk" "data" {
  for_each = local.data_nodes

  name        = "${local.name_prefix}-${each.key}-data"
  description = "Data-диск узла ${each.key}"
  zone        = each.value.zone
  type        = each.value.disk_type
  size        = each.value.data_disk_size
  labels      = merge(local.common_labels, { node = each.key, role = "data" })
}

resource "yandex_compute_instance" "data" {
  for_each = local.data_nodes

  name        = "${local.name_prefix}-${each.key}"
  hostname    = "${local.name_prefix}-${each.key}"
  description = "Узел платформы данных ${each.key}"
  platform_id = var.platform_id
  zone        = each.value.zone
  labels      = merge(local.common_labels, { node = each.key, role = "data-platform" })

  resources {
    cores         = each.value.cores
    memory        = each.value.memory
    core_fraction = each.value.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id
      size     = each.value.boot_disk_size
      type     = var.boot_disk_type
    }
  }

  secondary_disk {
    disk_id     = yandex_compute_disk.data[each.key].id
    auto_delete = false
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.private[each.value.subnet_key].id
    nat                = false
    security_group_ids = [yandex_vpc_security_group.data.id]
  }

  metadata = local.instance_metadata
}

resource "yandex_storage_bucket" "lakehouse" {
  bucket_prefix         = var.bucket_prefix
  folder_id             = var.folder_id
  max_size              = var.bucket_max_size
  default_storage_class = "STANDARD"
  force_destroy         = false

  versioning {
    enabled = true
  }

  anonymous_access_flags {
    read = false
    list = false
  }

  lifecycle_rule {
    id                                     = "abort-incomplete-multipart-upload"
    enabled                                = true
    abort_incomplete_multipart_upload_days = 7
  }
}
