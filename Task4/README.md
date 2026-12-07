# Облачная инфраструктура на IaaS и Terraform

Terraform-проект создаёт IaaS-фундамент платформы данных «Будущего 2.0» в Yandex Cloud:

- VPC `future20-data` с публичной и тремя приватными подсетями в зонах `ru-central1-a`, `ru-central1-b`, `ru-central1-d`;
- NAT-шлюз и таблицу маршрутов для выхода приватных узлов в интернет;
- статический публичный IP и bastion-хост в целевой конфигурации;
- три узла платформы данных с отдельными SSD-дисками в целевой конфигурации;
- security groups с доступом SSH только через bastion в целевой конфигурации;
- S3-совместимый бакет для lakehouse с версионированием и запретом публичного доступа.

> Текущий `terraform.tfvars` сокращён под доступные квоты: создаётся один data-узел `data-01` в `ru-central1-a`, bastion не создаётся. Целевая архитектура с тремя зонами и bastion описана в `justification.md`.

## Состав

| Файл | Назначение |
|---|---|
| `main.tf` | Провайдер, сеть, подсети, NAT, security groups, ВМ, диски, бакет. |
| `variables.tf` | Описание переменных и значений по умолчанию. |
| `outputs.tf` | ID сети, подсетей, IP узлов, имя бакета и команда SSH. |
| `terraform.tfvars` | Значения для продуктивного контура. |
| `diagram.png` | Диаграмма автоматизации: что управляется Terraform, а что настраивается вручную. |
| `diagram.dot` | Исходник диаграммы для Graphviz. |
| `justification.md` | Обоснование ресурсов, размеров, NAT, дисков и IaC. |

## Предварительные требования

1. Аккаунт Yandex Cloud, организация, платёжный аккаунт и каталог.
2. Установленный Terraform 1.5+.
3. Права на создание VPC, подсетей, ВМ, дисков, security groups и бакетов в каталоге.
4. Авторизованный ключ сервисного аккаунта и переменные окружения:

```bash
export YC_SERVICE_ACCOUNT_KEY_FILE="$HOME/.config/yandex/sa-key.json"
export YC_CLOUD_ID="<cloud-id>"
export YC_FOLDER_ID="<folder-id>"
```

Вместо ключа можно использовать `YC_TOKEN`, но одновременно `token` и `service_account_key_file` не задаются.

5. Замените в `terraform.tfvars`:
   - `admin_cidr` — на CIDR офиса или VPN (значение `203.0.113.0/24` является документационным примером);
   - `ssh_public_key` — на публичный SSH-ключ администратора, если нужен вход на bastion;
   - при необходимости `image_id` — на актуальный ID образа Ubuntu 22.04 LTS OSLogin.

## Запуск

```bash
terraform init
terraform fmt
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

Проверка результатов:

```bash
terraform output
terraform output -json bastion_public_ip
```

Удаление инфраструктуры:

```bash
terraform destroy
```

## Проверка

В локальном окружении выполнены `terraform fmt`, `terraform init`, `terraform validate`, `terraform plan` и `terraform apply`.

- `terraform validate` — `Success! The configuration is valid.`
- Целевой план до сокращения под квоты — `Plan: 18 to add, 0 to change, 0 to destroy.`
- Фактический тестовый `apply` — `Apply complete! Resources: 2 added, 0 changed, 0 destroyed.`
- Повторный `terraform plan` — `No changes. Your infrastructure matches the configuration.`

Тестовый запуск выполнен с одним data-узлом `data-01` в `ru-central1-a` (`2 vCPU / 4 ГБ RAM`, boot 15 ГБ, data 20 ГБ). Bastion не создавался из-за лимита `2 vCPU` на зону. Для полноценной целевой конфигурации нужно увеличить квоты Compute Cloud и вернуть три data-узла и bastion.

Для командной работы рекомендуется вынести state в Object Storage (S3-backend) и запускать `plan/apply` из CI, чтобы избежать параллельных изменений.
