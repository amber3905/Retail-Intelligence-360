-- =============================================
-- Project: Retail Intelligence 360
-- Author: Amber Betts
-- Date: 2026-12-08
-- Script: 01_Database_Setup.sql
-- Purpose: Establish the database environment
-- =============================================

-- 1. Create project database
-- Execute while connected to postgres

CREATE DATABASE retail_intelligence;


-- 2. Create project schemas
-- Execute while connected to retail_intelligence

CREATE SCHEMA raw;
CREATE SCHEMA staging;
CREATE SCHEMA analytics;


-- 3. Verify database connection

SELECT current_database();


-- 4. Validate project schemas

SELECT schema_name
FROM information_schema.schemata
WHERE schema_name IN ('raw', 'staging', 'analytics')
ORDER BY schema_name;