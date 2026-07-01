# Fashion Retail Analytics: Unlocking Customer Shopping Behavior

## Project Overview
This project transforms raw transactional data from a clothing retailer into actionable business insights. Using a dataset of customer shopping profiles, I constructed a local PostgreSQL database to analyze inventory demand, seasonal trends, and demographic purchasing patterns to drive revenue and checkout optimization.

## Tech Stack
* **Database Engine:** PostgreSQL (Local Instance)
* **Interface Tools:** pgAdmin 4
* **Language:** SQL (DDL/DML)


## Core Business Insights Discovered

### 1. Inventory Forecasting (Winter Demand)
* **The Finding:** The analysis revealed that Coats and Sweaters account for the vast majority of Q4 transaction volume, significantly outpacing accessories like scarves or gloves. 
* **Strategic Recommendation:** The buying team should reallocate the Q4 open-to-buy budget to secure supply chains for heavy outerwear. Marketing should shift ad spend away from cold-weather accessories and focus exclusively on high-margin Coat and Sweater campaigns starting in late October.

### 2. Checkout Optimization by Demographic
* **The Finding:** There is a definitive generational divide in payment behaviors. Younger shoppers (under 25) rely heavily on peer-to-peer apps like Venmo, whereas older demographics (over 40) display a strict preference for traditional Credit Cards.
* **Strategic Recommendation:** To maximize checkout conversions, the e-commerce team must eliminate checkout friction for younger demographics by prioritizing native mobile wallet integrations. Simultaneously, traditional card portals must remain highly visible to maintain the trust of mature, high-spending segments.

### 3. Geo-Targeting Loyal Customers
* **The Finding:** Customer loyalty is highly regionalized, with the top 5 states accounting for the vast majority of all repeat purchases (customers with greater than zero previous purchases).
* **Strategic Recommendation:** National retention campaigns are inefficient. The marketing team should pivot to geo-targeted VIP email campaigns, offering exclusive early-access sales or localized pop-up shop invitations strictly to these high-density regions.


FROM customer_behavior
GROUP BY age_group, payment_method
ORDER BY age_group ASC, total_users DESC;
