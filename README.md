<p align="center">
  <h1 align="center">📊 DataForge Analytics</h1>
  <p align="center"><strong>BI, dimensional modeling & semantic layer</strong></p>
</p>

---

## Architecture

```mermaid
graph TB
    subgraph "Data Sources"
        SILVER["🥈 Silver Layer<br/>(from dataforge-core)"]
    end

    subgraph "DataForge Analytics"
        subgraph "Data Modeling"
            STG["📥 Staging Models<br/>stg_orders, stg_customers"]
            INT["🔄 Intermediate<br/>int_order_items, int_customer_lifetime"]
            MART["📊 Data Marts<br/>fct_revenue, fct_fulfillment"]
            DIM["📐 Dimensions<br/>dim_customer, dim_product, dim_date"]
            STG --> INT --> MART
            STG --> DIM
        end

        subgraph "Semantic Layer"
            METRICS["📏 Metrics<br/>Revenue, LTV, Velocity"]
            ENTITIES["🏷️ Entities<br/>Customer, Order, Product"]
        end

        subgraph "BI Layer"
            DASH["📈 Dashboards<br/>Executive, Operations"]
        end
    end

    subgraph "Consumers"
        ANALYST["👩‍💼 Analysts"]
        EXEC["👔 Executives"]
        DS["🧪 Data Scientists"]
    end

    SILVER --> STG
    MART & DIM --> METRICS & ENTITIES
    METRICS --> DASH
    DASH --> ANALYST & EXEC
    MART --> DS
```

## Data Models

### Dimensional Model (Star Schema)

```mermaid
erDiagram
    fct_revenue ||--o{ dim_customer : customer_id
    fct_revenue ||--o{ dim_product : product_id
    fct_revenue ||--o{ dim_date : order_date_id

    fct_revenue {
        string order_id PK
        string customer_id FK
        string product_id FK
        int order_date_id FK
        float total_amount
        int quantity
        string status
    }

    dim_customer {
        string customer_id PK
        string name
        string email
        string segment
        date first_order_date
        float lifetime_value
    }

    dim_product {
        string product_id PK
        string name
        string category
        float price
        string brand
    }

    dim_date {
        int date_id PK
        date full_date
        int year
        int quarter
        int month
        string day_of_week
        boolean is_weekend
    }
```

### Model Layers

| Layer | Purpose | Example |
|---|---|---|
| **Staging** | 1:1 source mapping, column renaming | `stg_orders`, `stg_customers` |
| **Intermediate** | Business logic, joins, calculations | `int_order_items`, `int_customer_lifetime` |
| **Marts** | Fact tables for specific business areas | `fct_revenue`, `fct_fulfillment` |
| **Dimensions** | Descriptive attributes for analysis | `dim_customer`, `dim_product`, `dim_date` |

## Quick Start

```bash
pip install -e ".[dev]"
# Run models against DuckDB (local)
python -m dataforge_analytics.runner --target duckdb
```

## Part of the DataForge Platform

| Repo | Purpose |
|---|---|
| [dataforge-core](https://github.com/Vipul19feb/dataforge-core) | Batch processing framework |
| [dataforge-streaming](https://github.com/Vipul19feb/dataforge-streaming) | Real-time processing |
| [dataforge-ai](https://github.com/Vipul19feb/dataforge-ai) | AI/ML data engineering |
| **dataforge-analytics** (this repo) | BI & analytics |
| [dataforge-platform](https://github.com/Vipul19feb/dataforge-platform) | Infrastructure |

---
<p align="center">Built by <a href="https://www.linkedin.com/in/vipul-singhal-2ba042ba">Vipul Singhal</a></p>
