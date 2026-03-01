#  Advanced SQL Finance Project: Credit Card Risk Intelligence Dashboard

A comprehensive end-to-end data analytics project demonstrating advanced SQL techniques, automated fraud detection, AI-powered insights, and interactive Power BI dashboards for credit card transaction analysis.

---

##  Project Overview

This project showcases real-world financial data analysis capabilities including:
- **442,465 transactions** analyzed across multiple dimensions
- **1,112 unique customers** profiled with risk segmentation
- **$18.55M total revenue** tracked and visualized
- **AI-automated fraud detection** saving hours of manual investigation
- **4 interactive Power BI dashboards** for business intelligence

---

##  Business Objectives

1. **Sales Performance Monitoring** - Track revenue trends, transaction patterns, and geographic distribution
2. **Risk Management** - Identify and segment customers by risk profile (High/Medium/Low)
3. **Customer Value Analysis** - Identify top customers and repeat purchase behavior
4. **Spending Behavior Intelligence** - Understand merchant category preferences and transaction patterns
5. **Fraud Detection** - Automated anomaly detection with AI-powered investigation summaries

---

##  Project Structure

```
advanced-sql-finance-project/
│
├── ai_automation/                    # AI-powered analysis workflows
│   ├── CASE_1/
│   │   ├── outputs/                  # Julius AI fraud investigation summaries
│   │   └── Case1.sql                 # Fraud detection SQL query
│   ├── CASE_2/
│   │   ├── outputs/
│   │   └── Case2.sql
│   └── CASE_3/
│       ├── outputs/
│       └── Case3.sql
│
├── data/                             # Raw data files
│   ├── raw/
│   │   ├── cards_data.csv
│   │   ├── mcc_codes.json           # Merchant Category Codes
│   │   ├── transactions_data.csv
│   │   ├── transactions_sample.csv
│   │   └── users_data.csv
│
├── PowerBI/
│   ├── Dashboards/                   # Dashboard screenshots
│   │   ├── Customer Value dashboard.png
│   │   ├── Risk profile dashboard.png
│   │   ├── Sales dashboard.png
│   │   └── Spending behaviour dashboard.png
│   └── processed_data/               # Cleaned data for Power BI
│       ├── dim_cards.csv
│       ├── dim_mcc.csv
│       ├── dim_users.csv
│       └── fact_transactions.csv
│
├── queries.sql                       # Main SQL analysis queries
├── US_Credit_Card_Risk_Intelligence_Dashboard.sql  # Dashboard data prep
│
└── SQL Scripts (Ordered workflow):
    ├── 01_Schema_design.sql          # Database schema creation
    ├── 02_Data_cleaning.sql          # Data quality & transformations
    ├── 03_Json_structuring.sql       # JSON MCC code processing
    ├── 04_Foundation_queries.sql     # Base analytical queries
    ├── 05_Customer_risk_profiling.sql # Risk segmentation logic
    ├── 06_Transaction_anomaly_detection.sql  # Fraud detection
    ├── 07_Geographic_trend_intelligence.sql  # Location analysis
    └── 08_performance_optimization.sql       # Query performance tuning
```

---

## 🚀 Key Features

### 1. **Advanced SQL Techniques**
- ✅ Window functions (ROW_NUMBER, RANK, AVG OVER PARTITION)
- ✅ CTEs (Common Table Expressions) for complex queries
- ✅ JSON data processing and structuring
- ✅ Star schema data modeling (fact & dimension tables)
- ✅ Data cleaning and transformation pipelines
- ✅ Performance optimization with indexing

### 2. **AI-Powered Automation** 🤖
Instead of manually analyzing hundreds of suspicious transactions, this project uses **Julius AI** to:
- Analyze fraud patterns in 1-2 prompts
- Generate risk assessments (High/Medium/Low)
- Provide explanations for flagged transactions
- Recommend actions (Block card / Contact customer / Monitor)
- **Time saved: Hours → Minutes**

**Workflow:**
```
SQL Query → Extract suspicious_transactions.csv 
    → Upload to Julius AI 
    → AI analyzes patterns 
    → Download insights.txt 
    → Import back to PostgreSQL 
    → Visualize in Power BI
```

### 3. **Interactive Power BI Dashboards**

#### 📈 Sales Dashboard
- Total revenue tracking ($18.55M)
- Geographic revenue distribution (by merchant state)
- Monthly revenue trends with drill-down capability
- Average transaction value ($41.48)
- High-value transaction percentage (0.31)

#### ⚠️ Risk Profile Dashboard
- Customer segmentation by risk level
- Revenue analysis by risk segment
- Scatter plot: Yearly income vs Total debt by risk category
- Unique customer distribution across risk tiers

#### 💰 Customer Value Dashboard
- Top 10 customers by revenue ($709.53K)
- Repeat customer tracking (1,108 customers)
- Top 10 customers revenue percentage (0.04)
- Average revenue per customer by risk segment
- Customer treemap visualization

#### 🛒 Spending Behaviour Dashboard
- Top category revenue ($2.06M - Money Transfer)
- Top category revenue percentage (0.11)
- Revenue distribution across merchant categories
- Transaction value analysis by category
- Quadrant chart for strategic merchant positioning

### 4. **Fraud Detection System**
Automated anomaly detection using statistical thresholds:
- Flags transactions **3x higher** than card's average spending
- Calculates spike multiplier for prioritization
- AI-powered investigation summaries
- Risk level classification
- Recommended actions for fraud prevention

---

## 🛠️ Technologies Used

| Category | Tools |
|----------|-------|
| **Database** | PostgreSQL |
| **SQL IDE** | pgAdmin / psql |
| **Data Processing** | SQL, JSON parsing |
| **AI Analysis** | Julius AI (fraud investigation) |
| **Visualization** | Power BI Desktop |
| **Data Modeling** | Star Schema (Fact & Dimension tables) |
| **Version Control** | Git |

---

##  Data Model

### Star Schema Design

**Fact Table:**
- `fact_transactions` - Central transaction data (442K+ rows)

**Dimension Tables:**
- `dim_cards` - Card information
- `dim_users` - Customer demographics & risk profiles
- `dim_mcc` - Merchant Category Codes

**Relationships:**
```
fact_transactions.card_id → dim_cards.card_id
fact_transactions.client_id → dim_users.client_id
fact_transactions.mcc → dim_mcc.mcc
```

---

## 🔍 Sample Insights

### Key Metrics
- **Total Transactions:** 442,465
- **Total Revenue:** $18.55M
- **Average Transaction:** $41.93
- **Unique Customers:** 1,112
- **Repeat Customers:** 1,108 (99.6%)
- **Top Category:** Money Transfer ($2.06M)

### Risk Segmentation
- **Medium Risk:** Highest customer count (~800 customers)
- **Low Risk:** Second highest volume (~300 customers)
- **High Risk:** Smallest segment but flagged for monitoring

### Geographic Insights
- **Top State by Revenue:** Requires state code analysis
- Revenue concentration in specific merchant locations
- Cross-state transaction patterns

---

## 🎓 Skills Demonstrated

### SQL Proficiency
 Complex joins and subqueries  
 Window functions and analytics  
 Data cleaning and ETL processes  
 Performance optimization  
 JSON data handling  

### Data Analysis
 Statistical anomaly detection  
 Customer segmentation  
 Behavioral pattern analysis  
 Risk profiling methodologies  

### Business Intelligence
 Dashboard design principles  
 KPI identification and tracking  
 Data storytelling  
 Stakeholder-focused visualizations  

### AI Integration
 Workflow automation with AI  
 Prompt engineering for data analysis  
 AI-augmented decision making  
 Time-saving process optimization  

---

## 🚧 Future Enhancements

- [ ] Real-time fraud detection with streaming data
- [ ] Predictive modeling for customer churn
- [ ] Machine learning for risk scoring
- [ ] Automated email alerts for high-risk transactions
- [ ] Mobile dashboard version
- [ ] Integration with actual credit card APIs
- [ ] A/B testing framework for marketing campaigns

---

## 📝 Key Learnings

1. **AI saves massive time:** Julius AI reduced fraud investigation from hours to minutes
2. **Star schema is powerful:** Enables flexible, fast dashboard queries
3. **Window functions are essential:** For advanced analytics like running totals and rankings
4. **Visualization matters:** Good dashboards tell stories, not just show data
5. **Data quality first:** Cleaning data upfront prevents downstream issues

---


## 📜 License

This project is created for educational and portfolio purposes. The dataset is synthetic and does not contain real customer information.

---

## 🙏 Acknowledgments

- PostgreSQL Documentation
- Power BI Community
- Julius AI for fraud analysis automation
- SQL best practices from real-world financial analytics

---

** If you found this project helpful, please star the repository!**

