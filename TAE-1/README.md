# TAE-1: Retail & Customer Analytics Database Assignment

## Overview
This assignment focuses on creating a retail and customer analytics database system with comprehensive SQL queries for data analysis and business intelligence.

## Database Schema

The database consists of 6 interconnected tables:

| Table | Purpose |
|-------|---------|
| **customers** | Customer demographics, contact info, and registration data |
| **transactions** | Purchase history with products, prices, and store locations |
| **interactions** | Digital behavior logs (page views, cart additions, etc.) |
| **campaigns** | Marketing campaign performance metrics |
| **customer_reviews_complete** | Product reviews and ratings |
| **support_tickets** | Customer service tickets and support metrics |

## Files & Queries

### Q1.sql - Database Creation
- Creates all 6 tables with proper data types
- Defines primary and foreign key relationships
- Sets up indexes for optimal query performance
- Includes comprehensive comments for each table

### Q2.sql - Data Retrieval & Aggregation
**Q2a (Easy):** Basic filtering and ordering
- Retrieves customers from California or Texas who registered after Jan 1, 2023
- Sorted alphabetically by name

**Q2b (Intermediate):** Multi-table aggregation
- Identifies high-value customers (>$1,000 spent)
- Requires minimum 3 Online store transactions
- Displays total spending and transaction count

### Q3.sql - Advanced Analytics
**Q3a (Intermediate):** Support metrics analysis
- Analyzes high-priority resolved support tickets
- Calculates average resolution time and satisfaction scores
- Groups by issue category (only categories with 5+ tickets)

**Q3b (Very Hard):** Cross-channel behavioral analysis
- Uses CTEs to analyze activity across communication channels
- Calculates registered customers, add-to-cart interactions, revenue, and support tickets
- Includes all channels even with zero values
- Sorted by total revenue descending

## Key Features

✅ Accurate schema matching the provided CSV datasets  
✅ Proper use of JOINs and GROUP BY clauses  
✅ Advanced CTEs for complex queries  
✅ ROUND() and COALESCE() for data formatting  
✅ Comprehensive comments and documentation  
✅ Optimized for query performance with indexes  

## Execution

1. Load data into MySQL using the provided CSV files
2. Run Q1.sql to create all tables
3. Import CSV data into respective tables
4. Execute Q2.sql and Q3.sql for analysis queries

## Notes

- All column names and data types match the actual dataset structure
- Queries handle NULL values appropriately
- Results are ordered as per assignment requirements
