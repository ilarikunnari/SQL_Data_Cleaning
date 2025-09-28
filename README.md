# SQL Data Cleaning Project – Layoffs Dataset

## Project Description
This project demonstrates data cleaning using SQL on the `layoffs.csv` dataset.  
All cleaning operations are performed on staging tables to keep the original raw data intact, ensuring that the dataset remains reusable and analyzable.

The goal of the project was to:
- Remove duplicates
- Standardize company, industry, and country columns
- Handle NULL and empty values
- Convert dates to SQL DATE format
- Produce a clean and analysis-ready dataset

---

## Steps
1. **Create staging tables** (`layoffs_staging`, `layoffs_staging2`) from the raw dataset  
2. **Remove duplicates** using ROW_NUMBER and filtering  
3. **Standardize data**
   - Remove extra spaces from company names
   - Merge similar industry names (e.g., "Crypto%" → "Cryptocurrency")
   - Clean country names

   ### Industry Standardization (Before & After)
   **Before:**  
   ![Before](images/merge_industry_names_before.JPG)

   **After:**  
   ![After](images/merge_industry_names_after.JPG)

   ### Country Name Cleaning (Before & After)
   **Before:**  
   ![Before](images/clean_country_names_before.JPG)

   **After:**  
   ![After](images/clean_country_names_after.JPG)

4. **Convert date column** from text to SQL DATE format  

   ### Date Column Cleaning (Before & After)
   **Before:**  
   ![Before](images/dates_before.JPG)

   **After:**  
   ![After](images/dates_after.JPG)

5. **Handle NULL values**
   - Replace empty strings with NULL
   - Fill missing industry values using other rows from the same company

---

## Files
- `layoffs.csv` – Raw dataset  
- `layoffs_cleaned.csv` – final cleaned dataset  
- `cleaning.sql` – Clean workflow with all essential data cleaning steps  
- `exploration.sql` – Queries used for testing, validating, and exploring the dataset  

---

## How to Run
1. Import the original `layoffs.csv` into MySQL.
2. Execute `cleaning.sql` in MySQL to clean the data.
3. The final cleaned dataset is available as `layoffs_cleaned.csv` (or in the table `layoffs_staging2`).


---

## Outcome
- Duplicate rows removed  
- Industry and country columns standardized  
- Dates converted to proper SQL DATE format  
- Missing values handled  
- Dataset is clean, consistent, and ready for analysis or visualization
