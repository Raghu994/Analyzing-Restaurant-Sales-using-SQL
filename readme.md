# Restaurant Sales Analysis using SQL

## Project Overview
This project analyzes restaurant order data using SQL to extract meaningful business insights. The dataset contains order transactions including menu items, categories, prices, order timestamps, and order IDs.

The goal of this project is to demonstrate data modeling, SQL querying, and business analysis skills by transforming raw data into a structured relational database and performing analytical queries.

The analysis focuses on identifying revenue trends, popular menu items, peak order times, and customer ordering behavior.

## Dataset Information
The dataset contains 12,097 order item records from January 1, 2023 to March 31, 2023.

**Columns included:**

| Column | Description |
| :--- | :--- |
| `order_details_id` | Unique ID for each item in an order |
| `order_id` | Unique identifier for each order |
| `order_date` | Date when the order was placed |
| `order_time` | Time when the order was placed |
| `item_id` | Unique identifier for menu items |
| `item_name` | Name of the menu item |
| `category` | Cuisine category of the item |
| `price` | Price of the menu item (USD) |

## Database Design
The raw dataset was normalized into three relational tables to follow proper database design principles.

### Orders Table
Stores unique order information.

| Column |
| :--- |
| `order_id` |
| `order_date` |
| `order_time` |

### Menu Items Table
Stores unique menu items and pricing information.

| Column |
| :--- |
| `item_id` |
| `item_name` |
| `category` |
| `price` |

### Order Details Table
Links each order with the items purchased.

| Column |
| :--- |
| `order_details_id` |
| `order_id` |
| `item_id` |

### Relationships


```text
Orders
   |
   | order_id
   |
Order_Details
   |
   | item_id
   |
Menu_Items