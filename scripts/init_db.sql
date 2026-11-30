/*
============================================================
Script: Database and Schema Initialization
============================================================

Script Purpose:
    This script initializes the Data Warehouse database and
    creates three schemas (bronze, silver, and gold) to support
    the development of the Medallion Architecture.

WARNING:
    Executing this script will drop the existing DataWarehouse
    database, if it exists, and permanently delete all its
    schemas, tables, and stored data.

    Do not execute this script unless you intend to completely
    reset the Data Warehouse. Ensure that a valid backup is
    available before proceeding.

============================================================
*/


-- Dropping the Database if it already Exists 

DROP DATABASE  IF EXISTS DataWarehouse WITH (FORCE);

-- Creating a New Database DataWarehouse
CREATE DATABASE DataWarehouse;


-- Create schemas for Medallion Architecture

CREATE SCHEMA IF NOT EXISTS bronze;  -- For Bronze Layer
CREATE SCHEMA IF NOT EXISTS silver;  -- For Silver Layer
CREATE SCHEMA IF NOT EXISTS gold;    -- For Gold Layer
