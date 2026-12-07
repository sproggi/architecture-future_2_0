variable "cloud_id" {
  description = "Идентификатор облака Yandex Cloud. Если не задан, провайдер использует YC_CLOUD_ID."
  type        = string
  default     = null
}

variable "folder_id" {
  description = "Идентификатор каталога Yandex Cloud. Если не задан, провайдер использует YC_FOLDER_ID."
  type        = string
  default     = null
}

variable "zone" {
  description = "Зона доступности по умолчанию для провайдера."
  type        = string
  default     = "ru-central1-a"
}

variable "project_name" {
  description = "Короткое имя проекта, используется в именах ресурсов."
  type        = string
  default     = "future20"
}

variable "environment" {
  description = "Имя среды: prod, stage, dev."
  type        = string
  default     = "prod"

  validation {
    condition     = contains(["prod", "stage", "dev"], var.environment)
    error_message = "environment должен быть одним из: prod, stage, dev."
  }
}

variable "vpc_cidr" {
  description = "CIDR всей VPC, используется для внутренних security group."
  type        = string
  default     = "10.10.0.0/16"
}

variable "public_subnet" {
  description = "Публичная подсеть для bastion-хоста."
  type = object({
    zone = string
    cidr = string
  })
  default = {
    zone = "ru-central1-a"
    cidr = "10.10.1.0/24"
  }
}

variable "private_subnets" {
  description = "Приватные подсети по зонам доступности для узлов данных."
  type = map(object({
    zone = string
    cidr = string
  }))
  default = {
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
}

variable "admin_cidr" {
  description = "CIDR офиса или VPN, с которого разрешён SSH на bastion. Замените на реальный."
  type        = string
  default     = "203.0.113.0/24"
}

variable "platform_id" {
  description = "Платформа ВМ Yandex Cloud."
  type        = string
  default     = "standard-v3"
}

variable "image_id" {
  description = "ID публичного образа Ubuntu 22.04 LTS OSLogin. Можно переопределить на актуальный."
  type        = string
  default     = "fd8dlvgiatiqd8tt2qke"
}

variable "boot_disk_type" {
  description = "Тип загрузочного диска для всех ВМ."
  type        = string
  default     = "network-ssd"
}

variable "ssh_user" {
  description = "Пользователь для SSH-ключа в metadata ВМ."
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ администратора. Пустая строка отключает добавление ключа."
  type        = string
  default     = ""
}

variable "bastion" {
  description = "Параметры bastion-хоста."
  type = object({
    cores          = number
    memory         = number
    core_fraction  = number
    boot_disk_size = number
  })
  default = {
    cores          = 2
    memory         = 2
    core_fraction  = 100
    boot_disk_size = 20
  }
}

variable "data_nodes" {
  description = "Узлы платформы данных: по одному в каждой зоне доступности."
  type = list(object({
    name           = string
    zone           = string
    subnet_key     = string
    cores          = number
    memory         = number
    core_fraction  = number
    boot_disk_size = number
    data_disk_size = number
    disk_type      = string
  }))
  default = [
    {
      name           = "data-01"
      zone           = "ru-central1-a"
      subnet_key     = "a"
      cores          = 4
      memory         = 16
      core_fraction  = 100
      boot_disk_size = 50
      data_disk_size = 100
      disk_type      = "network-ssd"
    },
    {
      name           = "data-02"
      zone           = "ru-central1-b"
      subnet_key     = "b"
      cores          = 4
      memory         = 16
      core_fraction  = 100
      boot_disk_size = 50
      data_disk_size = 100
      disk_type      = "network-ssd"
    },
    {
      name           = "data-03"
      zone           = "ru-central1-d"
      subnet_key     = "d"
      cores          = 4
      memory         = 16
      core_fraction  = 100
      boot_disk_size = 50
      data_disk_size = 100
      disk_type      = "network-ssd"
    }
  ]
}

variable "bucket_prefix" {
  description = "Префикс имени бакета lakehouse. Уникальный суффикс добавляет Yandex Cloud."
  type        = string
  default     = "future20-lakehouse-"
}

variable "bucket_max_size" {
  description = "Максимальный размер lakehouse-бакета в байтах (по умолчанию 1 ТиБ)."
  type        = number
  default     = 1099511627776
}

variable "labels" {
  description = "Общие метки для всех ресурсов."
  type        = map(string)
  default = {
    project     = "future-2-0"
    owner       = "data-platform"
    criticality = "high"
  }
}
