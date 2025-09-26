Myntra Products SQL Analysis  

This repository contains SQL scripts and queries for analyzing a Myntra products dataset. The dataset contains information about products, brands, prices, colors, and categories. Using these queries, users can perform data exploration, aggregation, filtering, joining with related brand data, and optimization with indexes.  

The goal of this project is to demonstrate key SQL concepts:  
Selecting, filtering, ordering, and grouping data  
Performing JOIN operations (INNER, LEFT, RIGHT)  

Using subqueries  
Applying aggregate functions (SUM, AVG)  
Creating views for analysis  
Optimizing queries with indexes  

Dataset Structure  
Table: products  
Column Name       Data Type       	      Description  
ProductID	       INT (Primary Key)	      Unique identifier for each product  
ProductName	     VARCHAR(255)	               Name of the product  
ProductBrand	   VARCHAR(100)	             Brand name of the product  
Gender	         VARCHAR(20)	             Target gender (Men, Women, Unisex)  
Price	           DECIMAL(10,2)	           Price of the product in INR  
NumImages	         INT	                   Number of product images  
Description	       TEXT	                   Product description  
PrimaryColor	     VARCHAR(50)	          Main color of the product  

Table: brands    
Column Name       Data Type	         Description  
BrandName	        VARCHAR(100, PK)	  Brand name  
Country	          VARCHAR(50)	        Brand origin country  
