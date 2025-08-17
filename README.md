# Task 5 – SQL Joins

## 🎯 Objective
Learn how to combine data from multiple tables using different types of **SQL Joins**.

## 📂 Tables Created
1. **Customers**
   - `customer_id` (Primary Key)
   - `name`
   - `city`
2. **Orders**
   - `order_id` (Primary Key)
   - `customer_id` (Foreign Key → Customers.customer_id)
   - `product`

## 📊 Sample Data
- Customers: Alice, Bob, Charlie, David
- Orders: Laptop, Mouse, Keyboard, Monitor (with an orphan record for testing)

## 🔗 Queries Implemented
1. **INNER JOIN** → Only matching rows  
2. **LEFT JOIN** → All customers + matching orders  
3. **RIGHT JOIN** → All orders + matching customers (MySQL only)  
4. **FULL OUTER JOIN** → All customers and all orders (using `UNION`)  

## ✅ Expected Outputs
- **INNER JOIN** → Alice’s 2 orders + Bob’s order  
- **LEFT JOIN** → All customers, including Charlie & David with NULL orders  
- **RIGHT JOIN** → All orders, including Monitor with NULL customer  
- **FULL OUTER JOIN** → Combines LEFT & RIGHT join results  

## ⚡ Tools Used
- DB Browser for SQLite / MySQL Workbench

---

📤 After running these queries, take screenshots of outputs and push them along with this code to GitHub.
