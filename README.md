# BookTrack – Library Demand & Reader Behaviour Analytics

A beginner-to-intermediate MySQL project exploring borrowing patterns, reader activity and inventory demand in a fictional library.

## Setup
1. Install MySQL 8.0.16+ and MySQL Workbench.
2. Connect to your local server.
3. Open and execute each SQL file in order: `01_schema.sql`, `02_data.sql`, `03_analysis.sql`, `04_inventory.sql`.
4. Run individual SELECT statements to inspect results. Use a fresh database for the schema, seed and index scripts; analysis queries can be rerun.

## Database design
```mermaid
erDiagram
 BOOKS ||--o{ LOANS : has
 MEMBERS ||--o{ LOANS : borrows
 BOOKS ||--o{ RESERVATIONS : receives
 MEMBERS ||--o{ RESERVATIONS : requests
```
Each loan represents one borrowed copy. A NULL return date means the loan is open. Reservations record waiting, fulfilled or cancelled requests.

## Workflow
Define tables → insert synthetic data → analyse borrowing and returns → calculate availability → identify purchase candidates.

## Questions answered
- Most borrowed books and genres, never borrowed books
- Active and above-average readers
- Monthly borrowing trends and late-return percentage
- Overdue loans and waiting lists
- Genre-wise popularity rankings
- Available copies and purchase recommendations

## SQL concepts
Primary/foreign keys, joins, aggregation, HAVING, CASE, date functions, CTEs, subqueries, DENSE_RANK, views and an index.

## Example findings to verify locally
Jane Eyre has two open loans and three waiting reservations; it meets the illustrative purchasing rule. Middlemarch, The Invisible Man and The Secret Garden have no loans. Neel Verma has no borrowing history.

## Assumptions and limitations
Data is synthetic, not real library research. The analysis snapshot is June 30, 2026. The inventory view assumes the dataset is frozen at that date. The purchase rule is a simple heuristic, not a forecast. Copies are tracked as counts, not individual barcodes. The database does not enforce availability at loan insertion or automate reservation fulfilment. No frontend is included. SQL has been reviewed but not executed on a MySQL server in the generation environment.
