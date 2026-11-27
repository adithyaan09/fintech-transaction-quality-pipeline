# FinTech Transaction Ledger & Data Quality Pipeline

A beginner-friendly data quality pipeline that stores payment records in PostgreSQL (Supabase) and separates valid completed transactions (`status = 'COMPLETED'` and `amount > 0`) from flagged/invalid records (`FAILED`, `PENDING`, or zero/negative amounts).

## Tools Used
- **Supabase (PostgreSQL):** Table schema, constraints, sample data, and SQL quality checks
- **Python & Pandas (Google Colab):** DataFrame filtering and summary reporting
- **GitHub:** Version control and project documentation

## Project Structure
- `sql/quality_check.sql` — Table definition, seed rows, and SQL quality summary query
- `src/validate_transactions.py` — Python/Pandas validation and flagging script