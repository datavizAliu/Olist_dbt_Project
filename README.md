## Overview

This project builds a structured analytics warehouse using the Brazilian E-Commerce Public Dataset by Olist. The objective was to design and implement a reliable transformation pipeline that converts raw marketplace data into well-modelled datasets suitable for reporting and business analysis.

Rather than focusing only on visualisation, the project prioritises building trustworthy, well-tested, and maintainable data models that can support multiple analytical use cases across customer analytics, sales performance, and logistics monitoring.

---

## Why I Built This

I built this project to practise analytics engineering in a way that reflects real production workflows.

Most analytics portfolios focus on dashboards or individual SQL analyses. I wanted to focus instead on designing the data layer that dashboards and reporting tools depend on. This involved modelling raw data into consistent business definitions, implementing automated testing, and creating documentation that makes the data understandable and reusable.

The project also allowed me to practise working with imperfect real-world datasets and making modelling decisions that balance accuracy, usability, and transparency.

---


## Tech Stack

- **dbt Core**  
  Used for transformation orchestration, testing, documentation, and dependency management.

- **Databricks SQL Warehouse**  
  Used as the data warehouse environment for storing and querying transformed datasets.

- **Delta / Iceberg Tables**  
  Used for storage performance and versioned data management.

- **dbt-utils Package**  
  Used for helper macros, surrogate key generation, and additional testing utilities.

- **Tableau (Planned)**  
  Will be used as the downstream business intelligence layer consuming the marts datasets.

---

## Architecture

            Raw Sources (Databricks / CSV)
                    ↓
            Staging Layer
                    ↓
            Intermediate Layer
                    ↓
            Dimensional Marts
                    ↓
            Marketing / Sales / Operations Analytics
                    ↓
            Tableau Dashboards (Soon)

## Project Structure

The transformation pipeline follows a layered modelling approach designed to separate responsibilities across transformation stages.


### Staging Layer

The staging layer prepares raw source tables for downstream use.

This layer focuses on:

- Renaming columns to consistent naming conventions  
- Converting data types and timestamps  
- Basic data hygiene and standardisation  
- Preserving the original meaning of source data  

No business logic is applied at this stage.

Example staging models include:

- `stg_olist__orders`
- `stg_olist__order_items`
- `stg_olist__customers`
- `stg_olist__order_reviews`
- `stg_olist__products`

---

### Intermediate Layer

The intermediate layer contains reusable transformation logic that is shared across multiple marts.

This layer prevents duplication of business rules and keeps marts simpler and easier to maintain.

Typical transformations in this layer include:

- Order lifecycle standardisation
- Payment aggregation logic
- Review score validation
- Order item enrichment
- Deduplication and surrogate key generation

Example intermediate models:

- `int_orders`
- `int_order_items`
- `int_order_payments`
- `int_order_reviews`

---

### Marts Layer

The marts layer contains business-ready tables organised by analytical domain. These tables are designed to be consumed directly by reporting tools and analysts.

---

#### Core Marts

Core marts provide foundational dimensional models built using star schema principles.

Fact tables:

- `fct_orders`
- `fct_order_items`
- `fct_payments`

Dimension tables:

- `dim_customers`
- `dim_products`
- `dim_sellers`
- `dim_geography`
- `dim_dates`

These models provide consistent definitions for core business metrics and act as the base layer for most analytics use cases.

---

#### Marketing Marts

Marketing marts focus on customer behaviour and retention analysis.

Models include:

- `customer_rfm_scores`
- `customer_ltv`
- `customer_cohorts`

---

#### Sales Marts

Sales marts support revenue monitoring and product performance analysis.

Models include:

- `sales_daily`
- `sales_monthly`
- `sales_by_category`
- `sales_by_region`
- `sales_by_payment_method`

---

#### Operations Marts

Operations marts focus on logistics and fulfilment monitoring.

Models include:

- `delivery_performance`
- `seller_performance`
- `payment_analysis`
- `logistics_summary`

---

## Dimensional Modelling Decisions

The marts layer follows dimensional modelling principles to support analytical performance and usability.

### Fact Table Grain

| Table | Grain |
|----------|-----------|
| fct_orders | One row per order |
| fct_order_items | One row per order item |
| fct_payments | One row per payment transaction |

---

### Key Modelling Considerations

- Surrogate keys are generated where composite natural keys were unreliable.
- Order-level and item-level facts are separated to support both aggregated and granular analysis.
- Payment data is stored at both transaction and aggregated levels depending on analytical requirements.
- Null-safe KPI logic is implemented to prevent misleading operational metrics.

---

## Testing Strategy

Data quality is enforced using both schema tests and business logic tests.

### Schema Tests

These tests ensure structural integrity of the data, including:

- Primary key uniqueness
- Not-null constraints
- Referential integrity between facts and dimensions

---

### Business Logic Tests

Singular SQL tests are implemented to validate analytical correctness, including:

- Logical consistency of customer lifetime value calculations
- Cohort indexing validation
- Delivery metric sanity checks
- Payment and freight anomaly detection

Tolerance-based tests are used when the source dataset contains known data quality inconsistencies.

---

## Snapshots

Snapshots are used to track historical changes in selected dimension attributes using Slowly Changing Dimension Type 2 logic.

Customer and seller location attributes are versioned to support historical analysis of geographic behaviour over time.

Snapshots allow downstream analytics to reflect attribute values as they existed at the time of an event rather than only showing current values.

---

## Macros

Custom macros are implemented to standardise recurring transformation logic and improve model consistency.

Examples include:

- `safe_divide`  
  Prevents division errors and standardises handling of zero denominators.

- `bool_rate`  
  Standardises percentage-based KPI calculations across marts.

- Custom schema generation macro  
  Ensures modelling layers are deployed into separate warehouse schemas for improved organisation and discoverability.

---

## Data Lineage

The project uses dbt to enforce clear transformation dependencies and data quality checks.

![dbt Lineage](docs/images/dbt-dag.png)

Interactive project documentation and lineage graph:
🔗 https://datavizAliu.github.io/Olist_dbt_Project/

---

## Business Intelligence Layer

Interactive dashboards will be built using Tableau using the marts layer as the semantic source.

Planned dashboard coverage includes:

- Customer retention and segmentation
- Revenue and sales performance
- Delivery and logistics efficiency
- Seller performance analytics

(Screenshots will be added after dashboard implementation.)

---
## Design Tradeoffs

Several modelling decisions were intentionally made to balance analytical accuracy, usability, and performance.

### Handling Missing Delivery Dates
Some orders are marked as delivered but lack delivery timestamps.  
Instead of removing these records, the pipeline preserves them and flags them using `is_delivery_date_missing`.  
This prevents misleading delivery KPIs while maintaining source fidelity.

### Aggregated vs Transaction Payment Models
Both aggregated payment metrics and transaction-level payment tables are retained.  
This supports high-level reporting and detailed payment behaviour analysis.

### Layered Transformation Design
Business logic is isolated in the intermediate layer to avoid duplication across marts.  
This improves maintainability and testability as the project scales.

### Schema Separation
Each modelling layer is deployed to separate warehouse schemas.  
This improves discoverability and enforces ownership boundaries across data layers.
 
---

## Future Work

The next phase of this project will involve building interactive dashboards using Tableau powered by the marts layer.

Planned dashboard coverage includes:

- Customer segmentation and retention analytics  
- Revenue and sales performance monitoring  
- Delivery and logistics efficiency tracking  
- Seller performance benchmarking  

---

## Acknowledgements

This project was inspired by the dbt Analytics Engineering Bootcamp organised by the Young Data Professionals (YDP) community.

The bootcamp provided the initial project framework and dataset exploration guidance. The modelling design, testing strategy, snapshot implementation, and marts architecture were independently extended and implemented as part of personal portfolio development.

Bootcamp repository:
https://github.com/uforodavid/dbt_bootcamp

---

## Contact

If you are reviewing this project and would like to discuss modelling decisions, architecture choices, or implementation details, feel free to reach out.

LinkedIn: [Aliu Adekola](https://linkedin.com/in/adekolaaliu)
Email: [email me](adekolaaliu@gmail.com)
Tableau Public: [Aliu Adekola](https://public.tableau.com/app/profile/aliuadekola)


<!-- ### Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [chat](https://community.getdbt.com/) on Slack for live discussions and support
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices -->
