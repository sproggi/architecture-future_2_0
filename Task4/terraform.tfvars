project_name   = "future20"
environment    = "prod"
zone           = "ru-central1-a"
admin_cidr     = "185.170.55.60/32"
ssh_user       = "ubuntu"
ssh_public_key = ""
image_id       = "fd8dlvgiatiqd8tt2qke"
bucket_prefix  = "future20-lakehouse-"

platform_id = "standard-v3"

public_subnet = {
  zone = "ru-central1-a"
  cidr = "10.10.1.0/24"
}

private_subnets = {
  a = {
    zone = "ru-central1-a"
    cidr = "10.10.10.0/24"
  }
  b = {
    zone = "ru-central1-b"
    cidr = "10.10.11.0/24"
  }
  d = {
    zone = "ru-central1-d"
    cidr = "10.10.12.0/24"
  }
}

bastion = {
  cores          = 2
  memory         = 2
  core_fraction  = 100
  boot_disk_size = 15
}

data_nodes = [
  {
    name           = "data-01"
    zone           = "ru-central1-a"
    subnet_key     = "a"
    cores          = 2
    memory         = 4
    core_fraction  = 100
    boot_disk_size = 15
    data_disk_size = 20
    disk_type      = "network-ssd"
  }
]
