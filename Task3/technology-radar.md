# Технологический радар

Интерактивная версия радара на базе AOE Technology Radar: [`tech_radar/`](./tech_radar/). Запуск: `cd tech_radar && npm install && npm run serve` (нужен Node.js 18+).

- **Эпохи** = кольца радара: Тёмные века (Hold) → Феодальная (Assess) → Замковая (Trial) → Имперская (Adopt) → Чудо света (бизнес-результат).
- **Ветки** = квадранты: Университет (Techniques), Кузница (Tools), Замок (Platforms), Гильдия (Languages & Frameworks).
- **Стрелки** показывают технологические предпосылки и путь к порталу самообслуживания.

## 1. Как читать радар

| Кольцо | Значение | Как действуем |
|---|---|---|
| **Adopt** | Проверенная технология/практика, даёт ценность | Используем по умолчанию в целевой архитектуре |
| **Trial** | Перспективно, есть пилоты и понятный риск | Пилотируем на ограниченном домене |
| **Assess** | Изучаем, решаем позже | Исследуем, не строим на этом критичные сценарии |
| **Hold** | Не развиваем, выводим или не берём новое | Не начинаем новые проекты; планируем вывод |

Квадранты: **Techniques** (методологии), **Tools** (инструменты), **Platforms** (платформы), **Languages & Frameworks** (языки и фреймворки).

## 2. Сводный радар: текущее → целевое

| Компонент | Квадрант | Сейчас | Цель | Бизнес-сценарии, которые поддерживает |
|---|---|---|---|---|
| DWH SQL Server 2008 | Platforms | Adopt (legacy) | **Hold** | Сейчас — вся отчётность; цель — только история на переходе |
| PowerBuilder | Languages | Adopt (legacy) | **Hold** | Интерфейс операторов клиник; заменяется |
| Apache Camel ESB | Tools | Adopt (legacy) | **Hold** | Текущие интеграции; заменяется Kafka/API |
| Хранимые процедуры как бизнес-логика | Techniques | Adopt (legacy) | **Hold** | Текущие расчёты; выносятся в домены и dbt |
| On-prem инфраструктура | Platforms | Adopt | **Hold** | Текущий хостинг; заменяется облаком |
| Пакетные ETL | Techniques | Adopt | **Hold** | Текущая загрузка; заменяется CDC/ELT |
| Power BI | Tools | Trial | **Trial (embedded)** | Отчётность и дашборды; сохраняем как слой визуализации |
| Python | Languages | Adopt | **Adopt** | ИИ-сервисы, ML-пайплайны |
| Golang / Java | Languages | Adopt | **Adopt** | Финтех-сервисы, банковское ядро |
| Data Mesh / domain ownership | Techniques | — | **Adopt** | Независимое развитие доменов, новые бизнесы |
| Data products и контракты | Techniques | — | **Adopt** | Быстрая отчётность, интеграция партнёров |
| DDD / bounded contexts | Techniques | — | **Adopt** | Границы доменов, снижение связанности |
| Event-driven architecture | Techniques | — | **Adopt** | Финтех/ИИ-интеграция, near-real-time |
| ELT + dbt | Techniques | — | **Adopt** | Логика вне DWH, скорость отчётности |
| Каталог, lineage, governance | Techniques | — | **Adopt** | Доверие к данным, self-service, аудит |
| Privacy engineering / деидентификация | Techniques | — | **Adopt** | Безопасность медицинских данных |
| Zero-trust, ABAC/RLS | Techniques | — | **Adopt** | Compliance, доступ по уровню пользователя |
| Data quality SLO | Techniques | — | **Trial** | Качество отчётности и сервисов |
| SRE / observability | Techniques | — | **Trial** | Надёжность критичных сервисов |
| FinOps | Techniques | — | **Trial** | Контроль затрат на облако |
| MLOps / feature store | Techniques | — | **Assess → Trial** | Промышленное развитие ИИ |
| S3 + Apache Iceberg | Platforms | — | **Adopt** | Lakehouse, масштаб на сотни ТБ |
| Облачная landing zone | Platforms | — | **Adopt** | Масштабирование, изоляция сред доменов |
| Kubernetes | Platforms | — | **Adopt** | Независимый деплой доменов |
| Managed Kafka | Platforms | — | **Trial** | Событийная интеграция |
| Secrets management / KMS | Platforms | — | **Adopt** | Защита PHI и финансовых данных |
| Partner DMZ / API Gateway | Platforms | — | **Adopt** | Подключение фармы и электроники |
| Apache Kafka | Tools | — | **Adopt** | Доменные события, CDC-потоки |
| API Gateway (Kong/Apigee) | Tools | — | **Adopt** | Синхронные API, контракты, лимиты |
| Debezium (CDC) | Tools | — | **Trial** | Потоковая репликация из legacy |
| Airflow | Tools | — | **Adopt** | Оркестрация загрузок и трансформаций |
| dbt | Tools | — | **Adopt** | Трансформации как код, тесты, lineage |
| Great Expectations | Tools | — | **Trial** | Проверки качества данных |
| DataHub / OpenMetadata | Tools | — | **Trial** | Каталог, lineage, владельцы |
| Keycloak | Tools | — | **Adopt** | IAM, SSO, роли |
| Trino / Snowflake | Tools | — | **Trial** | Эластичный SQL по озеру |
| Superset | Tools | — | **Assess** | Альтернативная BI-визуализация |
| MLflow / Feast | Tools | — | **Assess** | Модели и признаки |
| Terraform + GitLab CI | Tools | — | **Adopt** | IaC, воспроизводимые среды, CI/CD |
| Prometheus / Grafana / OTel | Tools | — | **Trial** | Наблюдаемость |
| Vault / KMS | Tools | — | **Adopt** | Шифрование и секреты |
| React + TypeScript | Languages | — | **Adopt** | Портал самообслуживания |
| SQL + dbt | Languages | — | **Adopt** | Аналитические трансформации |

## 3. Радар по квадрантам

### 3.1. Techniques (методологии)

| Кольцо | Практика | Зачем бизнесу | Поддерживаемые сценарии |
|---|---|---|---|
| **Adopt** | Data Mesh / domain ownership | Направления развиваются независимо | Клиника, финтех, ИИ, партнёры |
| **Adopt** | Data products и контракты | Новые данные подключаются без правок DWH | Отчётность, партнёры, self-service |
| **Adopt** | DDD / bounded contexts | Понятные границы и ответственность | Все домены |
| **Adopt** | Event-driven architecture | Быстрая и слабосвязанная интеграция | Финтех, ИИ, оборудование |
| **Adopt** | ELT + dbt | Логика вне DWH, скорость изменений | Отчётность, витрины |
| **Adopt** | Data governance / catalog / lineage | Доверие к данным и аудит | Self-service, compliance |
| **Adopt** | Privacy engineering / деидентификация | Безопасное использование медданных | ИИ, аналитика |
| **Adopt** | Zero-trust + ABAC/RLS | Доступ по уровню пользователя | Безопасность, self-service |
| **Trial** | Data quality SLO | Предсказуемое качество отчётов | Отчётность, финансы |
| **Trial** | SRE / observability | Надёжность критичных сервисов | Клиника, финтех |
| **Trial** | FinOps | Контроль облачных затрат | Масштабирование |
| **Assess** | MLOps / feature store | Промышленный ИИ | ИИ-диагностика |
| **Hold** | Бизнес-логика в хранимых процедурах | Тормозит изменения | — |
| **Hold** | Пакетные ETL «на всё» | Задержки и дубли | — |

### 3.2. Tools (инструменты)

| Кольцо | Инструмент | Зачем бизнесу | Поддерживаемые сценарии |
|---|---|---|---|
| **Adopt** | Apache Kafka | События вместо центральной ESB | Финтех, ИИ, партнёры |
| **Adopt** | API Gateway | Контракты, лимиты, изоляция | Партнёры, домены |
| **Adopt** | Airflow | Надёжная оркестрация | Загрузка, витрины |
| **Adopt** | dbt | Версионируемая логика и тесты | Отчётность |
| **Adopt** | Keycloak | Единый вход и роли | Все пользователи |
| **Adopt** | Terraform + GitLab CI | Быстрые воспроизводимые среды | Новые домены |
| **Adopt** | Vault / KMS | Шифрование секретов | PHI, финтех |
| **Trial** | Debezium | Потоковые данные из legacy | Отчётность near-real-time |
| **Trial** | Great Expectations | Контроль качества | Отчётность, финансы |
| **Trial** | DataHub / OpenMetadata | Каталог и lineage | Self-service |
| **Trial** | Trino / Snowflake | Эластичные запросы | Отчётность |
| **Trial** | Prometheus / Grafana / OTel | Мониторинг | Надёжность |
| **Trial** | Power BI (embedded) | Привычная визуализация | Дашборды |
| **Assess** | Superset | Альтернатива BI | Дашборды |
| **Assess** | MLflow / Feast | Модели и признаки | ИИ |
| **Hold** | Apache Camel ESB | Центральная связанность | — |

### 3.3. Platforms (платформы)

| Кольцо | Платформа | Зачем бизнесу | Поддерживаемые сценарии |
|---|---|---|---|
| **Adopt** | Облачная landing zone | Масштабирование и изоляция сред | Все домены |
| **Adopt** | S3 + Iceberg (lakehouse) | Хранение сотен ТБ, разделение compute/storage | Аналитика |
| **Adopt** | Kubernetes | Независимый деплой сервисов | Домены |
| **Adopt** | Secrets management / KMS | Защита чувствительных данных | PHI, финтех |
| **Adopt** | Partner DMZ / API Gateway | Безопасный onboarding партнёров | Фарма, электроника |
| **Trial** | Managed Kafka | Управляемая событийная шина | Интеграция |
| **Trial** | Managed SQL / Trino | Эластичный compute | Отчётность |
| **Assess** | Feature store (managed) | Промышленный ИИ | ИИ |
| **Hold** | On-prem оборудование | Высокая стоимость поддержки | — |
| **Hold** | DWH SQL Server 2008 | Устаревшая СУБД | — |

### 3.4. Languages & Frameworks (языки и фреймворки)

| Кольцо | Язык / фреймворк | Зачем бизнесу | Поддерживаемые сценарии |
|---|---|---|---|
| **Adopt** | Python | ИИ и ML | ИИ-диагностика |
| **Adopt** | Golang / Java | Финтех-сервисы | Банковские продукты |
| **Adopt** | React + TypeScript | Портал самообслуживания | Отчётность |
| **Adopt** | SQL + dbt | Аналитические трансформации | Витрины |
| **Assess** | Stream processing (Flink) | Потоковая аналитика | Near-real-time |
| **Hold** | PowerBuilder | Устаревший клиент | — |
| **Hold** | Хранимые процедуры как слой логики | Тормозит TTM | — |

## 4. Привязка радара к бизнес-сценариям

| Бизнес-сценарий | Ключевые элементы радара |
|---|---|
| Быстрая отчётность | Data products, dbt, lakehouse S3+Iceberg, Trino, семантический слой, портал |
| Независимое развитие финтеха | DDD, отдельная среда, Kafka, API Gateway, Golang/Java |
| Развитие ИИ | Python, feature store, MLflow, деидентификация, data products |
| Подключение партнёров | Partner DMZ, API Gateway, Kafka, контракты, Data Mesh |
| Масштабирование на новые бизнесы | Облачная landing zone, Kubernetes, Terraform, каталог, data contracts |
| Безопасность и compliance | Zero-trust, ABAC/RLS, KMS/Vault, consent registry, аудит, изоляция PHI |
| Надёжность критичных сервисов | SRE, observability, геораспределённость, резервное копирование |
| Снижение затрат | Вывод легаси, FinOps, разделение storage/compute, managed-сервисы |
