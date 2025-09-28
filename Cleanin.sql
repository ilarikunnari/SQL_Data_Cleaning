-- ============================================================
-- SQL Data Cleaning Project – layoffs.csv
-- ============================================================
-- Steps:
-- 1. Create staging table from raw data
-- 2. Remove duplicates
-- 3. Standardize data (company, industry, country)
-- 4. Convert date column to DATE format
-- 5. Handle NULL values
-- 6. Drop unnecessary columns
-- Final result: a clean table layoffs_staging2
-- ============================================================


-- 1. Create staging table from the original layoffs.csv data
CREATE TABLE layoffs_staging LIKE layoffs;

INSERT INTO layoffs_staging
SELECT * FROM layoffs;


-- 2. Create a new staging table with row numbers for duplicate removal
CREATE TABLE layoffs_staging2 (
  company TEXT,
  location TEXT,
  industry TEXT,
  total_laid_off INT DEFAULT NULL,
  percentage_laid_off TEXT,
  date TEXT,
  stage TEXT,
  country TEXT,
  funds_raised_millions INT DEFAULT NULL,
  row_num INT
);

INSERT INTO layoffs_staging2
SELECT * ,
       ROW_NUMBER() OVER(
         PARTITION BY company, location, industry, total_laid_off,
                      percentage_laid_off, date, stage, country,
                      funds_raised_millions
       ) AS row_num
FROM layoffs_staging;


-- 3. Remove duplicates
DELETE 
FROM layoffs_staging2
WHERE row_num > 1;


-- 4. Standardize company names (remove extra spaces)
UPDATE layoffs_staging2
SET company = TRIM(company);


-- 5. Standardize industries (e.g. all "Crypto%" → "Crypto")
UPDATE layoffs_staging2 
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';


-- 6. Standardize countries (e.g. "United States." → "United States")
UPDATE layoffs_staging2 
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';


-- 7. Convert date column from text to DATE format
UPDATE layoffs_staging2 
SET date = STR_TO_DATE(date, '%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN date DATE;


-- 8. Handle NULL values
-- Convert empty industry values → NULL
UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';


-- Fill missing industry values using other rows from the same company
UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
  ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
  AND t2.industry IS NOT NULL;


-- Remove rows with no layoff information at all
DELETE 
FROM layoffs_staging2
WHERE total_laid_off IS NULL
  AND percentage_laid_off IS NULL;


-- 9. Drop the technical column row_num
ALTER TABLE layoffs_staging2
DROP COLUMN row_num;


-- ============================================================
-- Final Result: layoffs_staging2 is a clean dataset
-- ============================================================
