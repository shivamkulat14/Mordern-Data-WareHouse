# Data Warehouse Project

## Overview

A Data Warehouse (DWH) is a centralized system designed to collect, store, process, and organize data from multiple sources to support reporting, analysis, and informed business decisions.

This project focuses on developing a structured Data Warehouse solution, exploring data integration, data processing, transformation, and analytical data management.

## Tech Stack & Tools

| Tool | Purpose |
|---|---|
| PostgreSQL | Database development and data management |
| pgAdmin 4 | Database administration and SQL development |
| Draw.io | Data Warehouse architecture design |
| Notion | Project task management, progress tracking, and status updates |

## Project Architecture

The project follows the **Medallion Architecture**, which organizes data into three layers:

### 1. Bronze Layer – Raw Data
- Stores raw data collected from source systems.
- Data is maintained in its original structure.
- Uses batch processing and full-load operations.
- No major transformations are performed.

### 2. Silver Layer – Cleaned & Standardized Data
- Handles data cleaning and standardization.
- Performs data normalization and enrichment.
- Creates derived columns.
- Prepares consistent data for further processing.

### 3. Gold Layer – Business-Ready Data
- Provides business-ready data for analytical purposes.
- Uses views to integrate and aggregate data.
- Implements business logic.
- Supports Star Schema, flat tables, and aggregated tables.

### Data Flow

`Data Sources → Bronze → Silver → Gold → Consumers`

**Data Sources:** ERP, CRM, and CSV files.

**Consumers:** The final data is made available for analytical and reporting purposes.

## Project Management

Project planning and execution are managed through:

- **Draw.io:** Architecture design and documentation.
- **Notion:** Task tracking, completion status, and project updates.
- **GitHub:** Source code management, version control, and project documentation.

## Project Status

🚧 **Currently in Development**

This repository will be updated progressively as the project moves through its development stages.

## Project Goal

To gain practical experience in Data Warehousing, SQL development, data processing, data transformation, and analytical data management.
