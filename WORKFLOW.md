# Learning and demonstration guide

1. Run schema and inspect `SHOW TABLES;` and `DESCRIBE loans;`.
2. Insert data and check counts with `SELECT COUNT(*) FROM loans;`.
3. Run analysis queries individually. Explain why LEFT JOIN preserves books without loans and why COUNT(loan_id) ignores NULL.
4. Explain that WHERE filters rows before grouping, HAVING filters groups afterwards.
5. Explain the CTE as a named temporary query result and DENSE_RANK as a ranking that gives ties the same rank without gaps.
6. Explain the inventory view: filter open loans in the JOIN so books with no open loans remain visible. Aggregate reservations after loan counts to prevent fan-out.
7. Explain the index: it can help date-range lookups, but MySQL may prefer a full scan on a tiny dataset.
8. Capture your actual Workbench results and optionally add them to README. Do not claim real-world impact from synthetic data.

## GitHub upload
Create an empty repository named booktrack-mysql-analytics, then run these commands inside the extracted project folder:
```bash
git init
git add .
git commit -m "Add MySQL library analytics project"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/booktrack-mysql-analytics.git
git push -u origin main
```
Replace YOUR_USERNAME with your GitHub username.
