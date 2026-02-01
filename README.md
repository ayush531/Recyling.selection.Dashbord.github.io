# Recycling Production Line Manager Selection System

This repository contains a minimal standalone system for ranking candidates for a recycling production line manager role.

Contents:
- `sql/schema.sql` — MySQL-compatible schema (tables, stored procedure, trigger).
- `sql/seed.sql` — Sample dataset with 40 candidates and their evaluations.
- `scripts/generate_candidates.js` — Faker.js generator to produce sample data and SQL inserts.
- `prompts/prompts.md` — Three AI evaluation prompts with rubrics.
- `frontend/` — React + Vite dashboard scaffold using Mantine; uses local sample JSON for data.

Setup

1. SQL
- Import `sql/schema.sql` into a MySQL-compatible database.
- Import `sql/seed.sql` to populate sample data.

2. Frontend
- cd `frontend`
- `npm install`
- `npm run dev`

Notes
- The frontend uses mock AI responses saved in `frontend/src/data/sample_data.json`.
- You can run `node scripts/generate_candidates.js` to regenerate `sql/seed.sql` and `frontend/src/data/sample_data.json` (requires Node.js).

Submission
- Include this repository folder in a GitHub repo and attach screenshots or a short video of the dashboard.

Deadline: [Insert date]
